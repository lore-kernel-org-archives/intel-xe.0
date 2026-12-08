Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1E4606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NaVzPlSQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 64AD310E342;
	Tue,  8 Dec 2026 09:15:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D27FA10F86E
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 09:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796721344; x=1828257344;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=TGLrXXVFv6cLdcWKcOP5e8U2oMhaWbARN8cOGDIwsPg=;
 b=NaVzPlSQCWsVcuo0f1JNmyRzkr691nmLx0UVssZzdVw+EEwddd5kNZy0
 tf0TGl6aRsHVkmnj1hxAt0k0XeU61WoBOvvbYmCPxb6AXcWmCsqtoWQuG
 y+E1N6y2ZfCG28MiOl8UjUlV17i4d2ewY/3GrFNnftNvnkLk/33apllzg
 BUPiJ2MpcnRywtq7v9Ek/SlF4yYoclW3Km7IzSzQ+KVNmFlVewLmU5ueW
 b5b7VdCzGg8tD+zI3I/7pZeFMnNvZA71Q06u8nD0vX4gVe8iDlpwtz75e
 1lnpKC0IGChKboi41rUPaUMj6GekgVV596VITYSCxozW9JawqSqrWNAVW g==;
X-CSE-ConnectionGUID: GYQCOvaIRcexNjhf5R2faA==
X-CSE-MsgGUID: jP0TEIdAS5yYEWsVr0dETA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5677579"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5677579"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:15:44 -0800
X-CSE-ConnectionGUID: P2ZtGgjPTMSPRjH4gy3WcQ==
X-CSE-MsgGUID: 3JWmAwm3QZmLf1UOuqvHpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15179676"
Received: from gfx-coremm-kmd02.iind.intel.com ([10.190.238.86])
 by fmviesa003.fm.intel.com with ESMTP; 08 Dec 2026 01:15:41 -0800
From: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v7] drm/xe/hw_engine_group: Fix resume racing a pending suspend
Date: Tue,  8 Dec 2026 14:57:05 +0530
Message-ID: <20261208092705.530717-1-krishnaiah.bommu@intel.com>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

This is hit around a GT reset: a SUSPEND queued while GuC submission is
stopped cannot run, yet the wait for it returns early.

Make the worker wait for the suspend, sitting out the reset with a
bounded wait, then always resume. If a reset left an earlier RESUME
queued, cancel the SUSPEND that never ran instead of queueing a second
RESUME.

Fixes: d16ef1a18e39 ("drm/xe/exec: Switch hw engine group execution mode upon job submission")
Assisted-by: LLM
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
---
 drivers/gpu/drm/xe/xe_exec_queue_types.h |   4 +
 drivers/gpu/drm/xe/xe_guc_submit.c       | 136 ++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_guc_types.h        |   7 ++
 drivers/gpu/drm/xe/xe_hw_engine_group.c  |  11 +-
 4 files changed, 131 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/xe/xe_exec_queue_types.h
index 44a41ddc7a05..601b11617510 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
+++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
@@ -337,6 +337,10 @@ struct xe_exec_queue_ops {
 	 * different process than the caller: a signal to the caller must not
 	 * abandon the wait, which would leave the other process's queue
 	 * suspended forever (cross-process DoS). A timeout bans like suspend_wait.
+	 * Unlike @suspend_wait it does not return early while the GuC is stopped
+	 * for a GT reset, as the suspend has not run yet in that case. The wait
+	 * gives up, banning the queue, if the device is wedged or the GuC stays
+	 * stopped for too long, and returns once the queue is banned or wedged.
 	 */
 	int (*suspend_wait_blocking)(struct xe_exec_queue *q);
 	/**
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..86eccc9f46c5 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -319,6 +319,8 @@ int xe_guc_submit_init(struct xe_guc *guc)
 	if (err)
 		return err;
 
+	spin_lock_init(&guc->submission_state.stopped_lock);
+
 	err = guc_id_mgr_init(guc);
 	if (err)
 		return err;
@@ -2473,10 +2475,26 @@ static bool __guc_exec_queue_resume(struct xe_exec_queue *q)
 	xe_gt_assert(guc_to_gt(guc), ge->suspend_count > 0);
 	last = (--ge->suspend_count == 0);
 	if (last) {
-		bool added = guc_exec_queue_try_add_msg(q, msg, RESUME);
+		struct xe_sched_msg *smsg = ge->static_msgs + STATIC_MSG_SUSPEND;
+		bool cancelled = false;
+
+		/* A SUSPEND trapped by a GT reset stop never ran, so cancel it. */
+		if (!list_empty(&smsg->link)) {
+			list_del_init(&smsg->link);
+			if (smsg->opcode & MSG_PM_REF)
+				xe_pm_runtime_put(guc_to_xe(guc));
+			WRITE_ONCE(ge->suspend_pending, false);
+			suspend_wait_wake(q);
+			cancelled = true;
+		}
+
+		/* The stop left the queue suspended, so a RESUME must still run. */
+		if (!cancelled || list_empty(&msg->link)) {
+			bool added = guc_exec_queue_try_add_msg(q, msg, RESUME);
 
-		/* slot must be free at 1->0 */
-		xe_gt_assert(guc_to_gt(guc), added);
+			/* slot must be free at 1->0 */
+			xe_gt_assert(guc_to_gt(guc), added);
+		}
 	}
 	xe_sched_msg_unlock(sched);
 
@@ -2544,12 +2562,13 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
 	 * so suspend_pending stays set until teardown. The waiter that timed
 	 * out is the caller, so no wake up is needed either.
 	 *
-	 * @q is the primary here; it owns the group's GuC context, so a failure
-	 * to suspend it wedges the whole group. Ban and tear down the entire
-	 * group in the multi-queue case.
+	 * A failure to suspend a multi-queue queue wedges the whole group, so
+	 * ban and tear down the entire group.
 	 */
 	if (xe_exec_queue_is_multi_queue(q)) {
 		set_exec_queue_group_banned(q);
+		/* @q may be off the group list while TDR stops its scheduler. */
+		set_exec_queue_banned(q);
 		xe_guc_exec_queue_group_trigger_cleanup(q);
 	} else {
 		set_exec_queue_banned(q);
@@ -2557,11 +2576,81 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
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
+/*
+ * A banned or wedged queue is being torn down and resume() tolerates it with a
+ * pending suspend, so the blocking wait need not sit on it either.
+ */
+#define WAIT_DONE_BLOCKING \
+	(WAIT_DONE || exec_queue_banned(q) || exec_queue_wedged(q))
+
+/* Longest a blocking suspend wait sits out a GuC stopped for a reset. */
+#define GUC_SUSPEND_STOPPED_MAX	(HZ * 30)
+
+/*
+ * Blocking wait that rides out GT resets. A SUSPEND queued while GuC submission
+ * is stopped cannot run, so a stop must not count as completion, and the time
+ * spent stopped is not charged against @timeout. Returns 0, so that the caller
+ * bans @q, if the device is wedged or the GuC has been stopped for
+ * GUC_SUSPEND_STOPPED_MAX since the reset began; that limit is per reset, not
+ * per queue.
+ */
+static long guc_exec_queue_wait_suspend_unstopped(struct xe_exec_queue *q,
+						  long timeout)
+{
+	struct xe_guc *guc = exec_queue_to_guc(q);
+	struct xe_device *xe = guc_to_xe(guc);
+	wait_queue_head_t *wq = IS_SRIOV_VF(xe) ? &guc->ct.wq : &q->guc->suspend_wait;
+	long slice, ret;
+
+	while (timeout > 0) {
+		unsigned long flags, since = 0;
+		long left = 0;
+		bool stopped;
+
+		/* Don't ban a queue that is already done or being torn down. */
+		if (WAIT_DONE_BLOCKING)
+			return 1;
+
+		spin_lock_irqsave(&guc->submission_state.stopped_lock, flags);
+		stopped = xe_guc_read_stopped(guc);
+		if (stopped)
+			since = guc->submission_state.stopped_since;
+		spin_unlock_irqrestore(&guc->submission_state.stopped_lock, flags);
+
+		slice = min_t(long, timeout, HZ / 4);
+		if (stopped) {
+			left = (long)(since + GUC_SUSPEND_STOPPED_MAX - jiffies);
+			if (xe_wedged(xe) || left <= 0)
+				return 0;
+			slice = min_t(long, slice, left);
+		}
+
+		ret = wait_event_timeout(*wq, WAIT_DONE_BLOCKING, slice);
+		if (ret)
+			return ret;
+
+		if (!stopped)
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
@@ -2587,22 +2676,9 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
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
@@ -2621,6 +2697,8 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 		goto retry;
 
 #undef WAIT_COND
+#undef WAIT_DONE
+#undef WAIT_DONE_BLOCKING
 
 	return ret < 0 ? ret : 0;
 }
@@ -2675,7 +2753,8 @@ static int guc_exec_queue_suspend_wait(struct xe_exec_queue *q)
  * process (e.g. cleanup/undo paths). An interruptible wait could return
  * -ERESTARTSYS if the calling task is signalled, leaving that queue suspended
  * forever (cross-process DoS). VF recovery is deliberately not handled (no
- * -EAGAIN) since a blocking caller cannot retry.
+ * -EAGAIN) since a blocking caller cannot retry. It also keeps waiting while
+ * the GuC is stopped, as the suspend has not run yet.
  */
 static int guc_exec_queue_suspend_wait_blocking(struct xe_exec_queue *q)
 {
@@ -2843,6 +2922,7 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 
 static int guc_submit_reset_prepare(struct xe_guc *guc)
 {
+	unsigned long flags;
 	int ret;
 
 	/*
@@ -2852,7 +2932,11 @@ static int guc_submit_reset_prepare(struct xe_guc *guc)
 	 * Atomic is not ideal, but it works to prevent against concurrent reset
 	 * and releasing any TDRs waiting on guc->submission_state.stopped.
 	 */
+	spin_lock_irqsave(&guc->submission_state.stopped_lock, flags);
 	ret = atomic_fetch_or(1, &guc->submission_state.stopped);
+	if (!ret)
+		guc->submission_state.stopped_since = jiffies;
+	spin_unlock_irqrestore(&guc->submission_state.stopped_lock, flags);
 	smp_wmb();
 	wake_up_all(&guc->ct.wq);
 
@@ -3167,12 +3251,14 @@ static void guc_exec_queue_start(struct xe_exec_queue *q)
 int xe_guc_submit_start(struct xe_guc *guc)
 {
 	struct xe_exec_queue *q;
-	unsigned long index;
+	unsigned long index, flags;
 
 	xe_gt_assert(guc_to_gt(guc), xe_guc_read_stopped(guc) == 1);
 
 	mutex_lock(&guc->submission_state.lock);
+	spin_lock_irqsave(&guc->submission_state.stopped_lock, flags);
 	atomic_dec(&guc->submission_state.stopped);
+	spin_unlock_irqrestore(&guc->submission_state.stopped_lock, flags);
 	xa_for_each(&guc->submission_state.exec_queue_lookup, index, q) {
 		/* Prevent redundant attempts to start parallel queues */
 		if (q->guc->id != index)
diff --git a/drivers/gpu/drm/xe/xe_guc_types.h b/drivers/gpu/drm/xe/xe_guc_types.h
index 6da43691e54c..9e179f8a4598 100644
--- a/drivers/gpu/drm/xe/xe_guc_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_types.h
@@ -85,6 +85,13 @@ struct xe_guc {
 		struct xarray exec_queue_lookup;
 		/** @submission_state.stopped: submissions are stopped */
 		atomic_t stopped;
+		/**
+		 * @submission_state.stopped_lock: serializes changes of @stopped with
+		 * @stopped_since, so that readers see a matching pair
+		 */
+		spinlock_t stopped_lock;
+		/** @submission_state.stopped_since: jiffies when @stopped was set */
+		unsigned long stopped_since;
 		/**
 		 * @submission_state.reset_blocked: reset attempts are blocked;
 		 * blocking reset in order to delay it may be required if running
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

