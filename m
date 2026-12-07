Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3812A606A333
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 12:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMqrkxyA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5F4210F2AD;
	Mon,  7 Dec 2026 12:02:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2F3210E861
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 12:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796644966; x=1828180966;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=U95o1PQ6co8e815FFg4hjYIFFV9g8SAMTuwkxn8H0r4=;
 b=jMqrkxyAU0T3Ki+OYs+42pKyBNUC3bePTfzot81Usdd2rJg4rbzTYCEN
 ThEQFyhw3itD6LSvTYq3VRWGDlzjDCeuLTi+1TpQ4Al2sk+ZA1hT7zPBE
 gIdXvJ+YEEOscb2qsXnKFctlQBLFnOASfpCoWtfL2UiDdOQ0SGDmyuej0
 z/ZbsAXNhlKiX8/W0XmMBUWx2Q5GRGDU67/m3vDRVJ6QUVap8mUmhSztP
 FYFGNX64enBRWn/culAfXlvWj1hM8OpvOWdcbkHBXyK3/VcVOo2YC9as5
 DxIOf+JD4BodsHfIPB5oiUrPj7onXcbnf+CehMhhpcVVFmP3NeaWf5Gc8 A==;
X-CSE-ConnectionGUID: uXOnKcJVRjOAMDffjdVmlw==
X-CSE-MsgGUID: fG7rmwPKQf2whiZr2/zqCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5412746"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5412746"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:02:45 -0800
X-CSE-ConnectionGUID: G1V+UZQ9QPmeA7VPawV4fg==
X-CSE-MsgGUID: pi2s/65ARS2cD52RilTEEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14949194"
Received: from gfx-coremm-kmd02.iind.intel.com ([10.190.238.86])
 by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 04:02:44 -0800
From: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v3] drm/xe/hw_engine_group: Fix resume racing a pending suspend
Date: Mon,  7 Dec 2026 17:44:07 +0530
Message-ID: <20261207121407.412923-1-krishnaiah.bommu@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hw_engine_group_resume_lr_jobs_func() calls resume() on every queue with
lr.suspended set without checking that the queue's suspend has
completed. resume() requires the suspend to be done and asserts that
suspend_pending is clear unless the queue is killed, banned or wedged,
so a queue that still has a suspend in flight when the worker runs trips
it:

  Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)' failed!
  WARNING: drivers/gpu/drm/xe/xe_guc_submit.c at __guc_exec_queue_resume
  Workqueue: xe-resume-lr-jobs-wq hw_engine_group_resume_lr_jobs_func

This is hit around a GT reset. While GuC submission is stopped, a queued
SUSPEND cannot run, yet the wait for it returns early because it also
completes on xe_guc_read_stopped(), so the queue is resumed before its
suspend ran.

Drain the suspend in the worker with suspend_wait_blocking(), and make
that wait sit out a GT reset: a stop no longer counts as completion,
time spent stopped is not charged against the suspend timeout, and the
wait returns early if the device is wedged and gives up after 30s if the
GuC stays stopped. Always resume afterwards and clear lr.suspended: a
timeout bans the queue, which resume() tolerates, and skipping it would
leave the suspend counts unbalanced.

Fixes: d16ef1a18e39 ("drm/xe/exec: Switch hw engine group execution mode upon job submission")
Assisted-by: LLM
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
---
 drivers/gpu/drm/xe/xe_exec_queue_types.h |  3 +
 drivers/gpu/drm/xe/xe_guc_submit.c       | 75 ++++++++++++++++++------
 drivers/gpu/drm/xe/xe_hw_engine_group.c  | 11 +++-
 3 files changed, 69 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/xe/xe_exec_queue_types.h
index 44a41ddc7a05..d1467e6f653c 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
+++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
@@ -337,6 +337,9 @@ struct xe_exec_queue_ops {
 	 * different process than the caller: a signal to the caller must not
 	 * abandon the wait, which would leave the other process's queue
 	 * suspended forever (cross-process DoS). A timeout bans like suspend_wait.
+	 * Unlike @suspend_wait it does not return early while the GuC is stopped
+	 * for a GT reset, as the suspend has not run yet in that case. The wait
+	 * is bounded and returns early if the device is wedged.
 	 */
 	int (*suspend_wait_blocking)(struct xe_exec_queue *q);
 	/**
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..829cdeb7d6b5 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2557,11 +2557,61 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
 	}
 }
 
+/*
+ * A kill does not clear suspend_pending, the queue may still be running on the
+ * hardware, so exec_queue_killed() is what ends the wait in that case and the
+ * queue is torn down asynchronously.
+ */
+#define WAIT_DONE \
+	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))
+#define WAIT_COND (WAIT_DONE || xe_guc_read_stopped(guc))
+
+/* Longest a blocking suspend wait sits out a stopped GuC before giving up. */
+#define GUC_SUSPEND_STOPPED_MAX	(HZ * 30)
+
+/*
+ * Blocking wait that rides out GT resets. A SUSPEND queued while GuC submission
+ * is stopped cannot run, so a stop must not count as completion, and the time
+ * spent stopped is not charged against @timeout. Returns early when the device
+ * is wedged, or 0 if the GuC stays stopped for GUC_SUSPEND_STOPPED_MAX.
+ */
+static long guc_exec_queue_wait_suspend_unstopped(struct xe_exec_queue *q,
+						  long timeout)
+{
+	struct xe_guc *guc = exec_queue_to_guc(q);
+	struct xe_device *xe = guc_to_xe(guc);
+	wait_queue_head_t *wq = IS_SRIOV_VF(xe) ? &guc->ct.wq : &q->guc->suspend_wait;
+	long stopped_left = GUC_SUSPEND_STOPPED_MAX;
+	long slice, ret;
+
+	while (timeout > 0) {
+		bool stopped = xe_guc_read_stopped(guc);
+
+		if (stopped && xe_wedged(xe))
+			return 1;
+		if (stopped && stopped_left <= 0)
+			return 0;
+
+		slice = min_t(long, timeout, HZ / 4);
+		ret = wait_event_timeout(*wq, WAIT_DONE, slice);
+		if (ret)
+			return ret;
+
+		if (stopped)
+			stopped_left -= slice;
+		else
+			timeout -= slice;
+	}
+
+	return 0;
+}
+
 /*
  * Wait for @q's own suspend to complete: suspend_pending cleared, or the queue
- * killed / GuC stopped. With @blocking, wait uninterruptibly and do not handle
- * VF recovery (for callers that must complete on behalf of a possibly
- * cross-process queue); otherwise wait interruptibly.
+ * killed / GuC stopped. With @blocking, wait uninterruptibly, do not handle VF
+ * recovery (for callers that must complete on behalf of a possibly
+ * cross-process queue) and do not treat a GuC stop as completion, see
+ * guc_exec_queue_wait_suspend_unstopped(). Otherwise wait interruptibly.
  *
  * Returns 0 on completion or -ETIME on timeout. Interruptible waits may also
  * return -EAGAIN (VF recovery in progress, retry) or -ERESTARTSYS (aborted by a
@@ -2587,22 +2637,9 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 	if (q->vm)
 		timeout += msecs_to_jiffies(q->vm->preempt.min_run_period_ms);
 
-	/*
-	 * A kill does not clear suspend_pending, the queue may still be running
-	 * on the hardware, so exec_queue_killed() is what ends the wait in that
-	 * case and the queue is torn down asynchronously.
-	 */
-#define WAIT_COND \
-	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
-	 xe_guc_read_stopped(guc))
-
 retry:
 	if (blocking) {
-		if (IS_SRIOV_VF(xe))
-			ret = wait_event_timeout(guc->ct.wq, WAIT_COND, timeout);
-		else
-			ret = wait_event_timeout(q->guc->suspend_wait, WAIT_COND,
-						 timeout);
+		ret = guc_exec_queue_wait_suspend_unstopped(q, timeout);
 	} else if (IS_SRIOV_VF(xe)) {
 		ret = wait_event_interruptible_timeout(guc->ct.wq, WAIT_COND ||
 						       vf_recovery(guc), timeout);
@@ -2621,6 +2658,7 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 		goto retry;
 
 #undef WAIT_COND
+#undef WAIT_DONE
 
 	return ret < 0 ? ret : 0;
 }
@@ -2675,7 +2713,8 @@ static int guc_exec_queue_suspend_wait(struct xe_exec_queue *q)
  * process (e.g. cleanup/undo paths). An interruptible wait could return
  * -ERESTARTSYS if the calling task is signalled, leaving that queue suspended
  * forever (cross-process DoS). VF recovery is deliberately not handled (no
- * -EAGAIN) since a blocking caller cannot retry.
+ * -EAGAIN) since a blocking caller cannot retry. On bare metal it also keeps
+ * waiting while the GuC is stopped, as the suspend has not run yet.
  */
 static int guc_exec_queue_suspend_wait_blocking(struct xe_exec_queue *q)
 {
diff --git a/drivers/gpu/drm/xe/xe_hw_engine_group.c b/drivers/gpu/drm/xe/xe_hw_engine_group.c
index 418ff427ae30..fdbbd80a16e0 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine_group.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine_group.c
@@ -44,6 +44,13 @@ hw_engine_group_resume_lr_jobs_func(struct work_struct *w)
 		if (!READ_ONCE(q->lr.suspended))
 			continue;
 
+		/*
+		 * resume() needs the suspend to have completed. A failed wait
+		 * bans the queue, which resume() tolerates, so ignore the result
+		 * and always resume to keep the suspend counts balanced.
+		 */
+		q->ops->suspend_wait_blocking(q);
+
 		WRITE_ONCE(q->lr.suspended, false);
 		q->ops->resume(q);
 	}
@@ -293,8 +300,8 @@ static int xe_hw_engine_group_suspend_faulting_lr_jobs(struct xe_hw_engine_group
 	 *  - suspend_wait_blocking() fails: on a GuC timeout it bans the queue
 	 *    and triggers cleanup, so the queue is being torn down; or
 	 *  - reset_status() is true: the queue was reset/killed/banned/wedged.
-	 *    suspend_wait() can return success in this case via its killed/
-	 *    stopped wait condition while suspend_pending is still set, and the
+	 *    suspend_wait_blocking() can return success in this case via its
+	 *    killed wait condition while suspend_pending is still set, and the
 	 *    queue is being torn down anyway, so its state is resolved by
 	 *    teardown rather than by a resume here.
 	 * In either case leave the queue marked suspended.
-- 
2.43.0

