Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4092B606A32F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 04:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LSbwR80n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04CB510E3F9;
	Mon,  7 Dec 2026 04:45:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DBF210E8CE
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 04:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796618708; x=1828154708;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=SDs5cV6CjhiTaaOrdAJ7TU8PW93xd/E26d0FHzQsGAM=;
 b=LSbwR80nOY1dWNPa/I96lPycUdO+PAB1Fu2JzHRegqkVKy6l2hkPcwJT
 b2wKYf+EPhH12k5gXcUJ10YjlbQJRMsjq1CtRMhW/3v4tN2QGSU8nZPpq
 Jc8QzfwNPuzcFojgLDR8d3EqlOAJPCqZIJIrsytOG7EQk5zxQonlEZhYd
 HJQd9sU4RmFIeQMoSN/vxhTVgg/3n4qi9kMaJkIojyx7+oUmfmB/QXQUu
 QMXquttwn0lxtEGEWAF1IL4ouwLBGWE/B3ekEx+DNG87PGZQNfDH6QMH2
 VFiztRUtIBsMtbnyDu28e2LMgSxCiKWb8w7OCmaFhbv2f1K2RCe8MbAKW g==;
X-CSE-ConnectionGUID: 8qsgRzAoTU2F1ggS+QCz2g==
X-CSE-MsgGUID: gHm+DAzcQF+uiliFL+NXVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5531112"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5531112"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 20:45:08 -0800
X-CSE-ConnectionGUID: iyl7xhImTLukVjoGcWrYOA==
X-CSE-MsgGUID: SWev0ZtsQoyZlajLRqSEmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14409601"
Received: from gfx-coremm-kmd02.iind.intel.com ([10.190.238.86])
 by orviesa005.jf.intel.com with ESMTP; 06 Dec 2026 20:45:07 -0800
From: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v2] drm/xe/hw_engine_group: Fix resume racing a pending suspend
Date: Mon,  7 Dec 2026 10:26:29 +0530
Message-ID: <20261207045630.313395-1-krishnaiah.bommu@intel.com>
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
that wait on bare metal keep waiting while the GuC is stopped, as the
SUSPEND runs once submission restarts. Always resume afterwards and
clear lr.suspended: a timeout bans the queue, which resume() tolerates,
and skipping it would leave the suspend counts unbalanced.

Fixes: d16ef1a18e39 ("drm/xe/exec: Switch hw engine group execution mode upon job submission")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
---
 drivers/gpu/drm/xe/xe_exec_queue_types.h |  2 ++
 drivers/gpu/drm/xe/xe_guc_submit.c       | 20 ++++++++++++++------
 drivers/gpu/drm/xe/xe_hw_engine_group.c  | 11 +++++++++--
 3 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/xe/xe_exec_queue_types.h
index 44a41ddc7a05..c7c05e295caf 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
+++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
@@ -337,6 +337,8 @@ struct xe_exec_queue_ops {
 	 * different process than the caller: a signal to the caller must not
 	 * abandon the wait, which would leave the other process's queue
 	 * suspended forever (cross-process DoS). A timeout bans like suspend_wait.
+	 * Unlike @suspend_wait it does not return early while the GuC is stopped
+	 * for a GT reset, as the suspend has not run yet in that case.
 	 */
 	int (*suspend_wait_blocking)(struct xe_exec_queue *q);
 	/**
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..d40ff6e7f9b2 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2561,7 +2561,9 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
  * Wait for @q's own suspend to complete: suspend_pending cleared, or the queue
  * killed / GuC stopped. With @blocking, wait uninterruptibly and do not handle
  * VF recovery (for callers that must complete on behalf of a possibly
- * cross-process queue); otherwise wait interruptibly.
+ * cross-process queue), and on bare metal do not treat a GuC stop as
+ * completion: a SUSPEND queued while stopped has not run, so the caller could
+ * not resume() yet. Otherwise wait interruptibly.
  *
  * Returns 0 on completion or -ETIME on timeout. Interruptible waits may also
  * return -EAGAIN (VF recovery in progress, retry) or -ERESTARTSYS (aborted by a
@@ -2592,16 +2594,16 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 	 * on the hardware, so exec_queue_killed() is what ends the wait in that
 	 * case and the queue is torn down asynchronously.
 	 */
-#define WAIT_COND \
-	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
-	 xe_guc_read_stopped(guc))
+#define WAIT_DONE \
+	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q))
+#define WAIT_COND (WAIT_DONE || xe_guc_read_stopped(guc))
 
 retry:
 	if (blocking) {
 		if (IS_SRIOV_VF(xe))
 			ret = wait_event_timeout(guc->ct.wq, WAIT_COND, timeout);
 		else
-			ret = wait_event_timeout(q->guc->suspend_wait, WAIT_COND,
+			ret = wait_event_timeout(q->guc->suspend_wait, WAIT_DONE,
 						 timeout);
 	} else if (IS_SRIOV_VF(xe)) {
 		ret = wait_event_interruptible_timeout(guc->ct.wq, WAIT_COND ||
@@ -2614,6 +2616,10 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 	if (!blocking && vf_recovery(guc) && !xe_wedged(xe))
 		return -EAGAIN;
 
+	/* A GT reset in progress is not a suspend failure, keep waiting. */
+	if (!ret && blocking && !IS_SRIOV_VF(xe) && xe_guc_read_stopped(guc))
+		goto retry;
+
 	if (!ret)
 		return -ETIME;
 	else if (!blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
@@ -2621,6 +2627,7 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 		goto retry;
 
 #undef WAIT_COND
+#undef WAIT_DONE
 
 	return ret < 0 ? ret : 0;
 }
@@ -2675,7 +2682,8 @@ static int guc_exec_queue_suspend_wait(struct xe_exec_queue *q)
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

