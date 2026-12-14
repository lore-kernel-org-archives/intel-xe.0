Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B413D606A33C
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dK4NlKCB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B65910E792;
	Mon, 14 Dec 2026 11:34:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0CE810E756
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797248087; x=1828784087;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=1worc5RjTepx99cFKAORA+mUzqY96FkB7OZZaF0+xZk=;
 b=dK4NlKCBZFuGz5CER9ku/euo/b1biQwygnTbpLZeU/lSUi1GgxhEzp2J
 G1RL5RUGEUTadcILiQwy3zZ4itzY14TFzlnZCqt09fL/D8v+uqqxfZ8HX
 NVQuDQlJsa6EoUbNizPoYLCP7nkj7+Y/ClD2rsiIonQUag0x9aupfP7f7
 CfCK3gBHDluzf6I6+gQhe76mYwleRmRVa96TTas/fUdFYhuPz5hhBTpYJ
 0eV7Uf7Zm6qxZ/Jvc/5ykjzowuM21GhngQOSC5eGTLIM3QNIbnqk06Yam
 VOJeGR9jrUvGRESROi8v+dJz+Ndl4ay2p5f6KEdQ/4vCU/iZsVSKapb+9 w==;
X-CSE-ConnectionGUID: NS2pi4veT6maz66npphMYA==
X-CSE-MsgGUID: eiLcqE4jSx+N2XUt8Oz67Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6288569"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6288569"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:34:45 -0800
X-CSE-ConnectionGUID: p2q2e58FQoyWeahfBKpwPg==
X-CSE-MsgGUID: q82nqewWQGqZcVJvHLVZnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16372243"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 03:34:45 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, stable@vger.kernel.org
Subject: [PATCH v2 3/3] drm/xe/guc: Don't end a suspend wait while a GT reset
 is pending
Date: Mon, 14 Dec 2026 03:34:36 -0800
Message-ID: <28e5cbd0346ec8a0ea2f844e3f331aa7349302c5.1797239233.git.shuicheng.lin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797239233.git.shuicheng.lin@intel.com>
References: <cover.1797239233.git.shuicheng.lin@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

guc_exec_queue_wait_suspend_done() returns as soon as GuC submission is
stopped, assuming the GT reset completes the pending suspend when it
walks the queues. But submission is stopped before the walk, and a
suspend can also be issued after it. The caller then resumes a queue
whose suspend is still pending:

  Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)` failed!
  ... hw_engine_group_resume_lr_jobs_func

Drop the stopped check and wait for the suspend to complete, or for the
queue to be killed or wedged. A suspend issued after the walk stays
queued and is processed once submission restarts.

So that a slow reset doesn't time the wait out and ban the queue, first
wait for an in-flight GT reset to restart submission, then restart the
suspend timeout. Bound the total time spent waiting for resets to one
suspend timeout, so a stuck reset can't block the preempt fence worker
or the hw engine group indefinitely. Wake the waiter when a queue is
wedged without a reset, and when a suspend completes or a queue is
killed while submission is stopped; the reset walk and wedging without a
reset wake the waiters for the reset once rather than for each queue.
When undoing a failed mode switch, skip a queue that is already reset or
banned, e.g. by the failed wait, instead of waiting for it again.

A stopped GuC no longer ends the wait, so make sure a user exec queue
can't be created on a device that is being wedged: such a queue is
neither wedged nor killed by the wedge, and a suspend of it would only
end at the timeout.

v2:
- Only allow the extra timeout for a stopped GuC on a device that is not
  wedged and with reset budget left, but also if a reset was queued in
  the meantime (Sashiko)
- Wake the waiters for the reset once after the reset walk and wedging
  without a reset, rather than for each queue (Sashiko)
- Fail creating a user exec queue that raced with wedging (Sashiko)

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---
 drivers/gpu/drm/xe/xe_exec_queue.c      |  14 ++
 drivers/gpu/drm/xe/xe_gt.h              |  12 ++
 drivers/gpu/drm/xe/xe_guc_submit.c      | 191 +++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_hw_engine_group.c |  17 ++-
 4 files changed, 209 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
index b1a8ef66ea47..d222342acb8d 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue.c
+++ b/drivers/gpu/drm/xe/xe_exec_queue.c
@@ -31,6 +31,7 @@
 #include "xe_trace.h"
 #include "xe_uc_fw.h"
 #include "xe_vm.h"
+#include "xe_wedge.h"
 #include "xe_pxp.h"
 
 /**
@@ -1483,6 +1484,19 @@ int xe_exec_queue_create_ioctl(struct drm_device *dev, void *data,
 		if (IS_ERR(q))
 			return PTR_ERR(q);
 
+		/*
+		 * The device may have been wedged after xe_drm_ioctl() checked,
+		 * but before the queue was published to the GuC backend, which
+		 * then neither wedged nor killed it. Its submission would never
+		 * restart, so a suspend of it would only end at the timeout.
+		 * Wedging takes the wedge reference before it walks the queues,
+		 * so checking after the queue was published is enough.
+		 */
+		if (xe_wedged(xe)) {
+			err = -ECANCELED;
+			goto put_exec_queue;
+		}
+
 		if (xe_exec_queue_is_multi_queue_secondary(q)) {
 			err = xe_exec_queue_group_add(xe, q);
 			if (XE_IOCTL_DBG(xe, err))
diff --git a/drivers/gpu/drm/xe/xe_gt.h b/drivers/gpu/drm/xe/xe_gt.h
index d4784e49420f..9a80ab5bae74 100644
--- a/drivers/gpu/drm/xe/xe_gt.h
+++ b/drivers/gpu/drm/xe/xe_gt.h
@@ -80,6 +80,18 @@ static inline bool xe_gt_wait_for_reset(struct xe_gt *gt)
 	return flush_work(&gt->reset.worker);
 }
 
+/**
+ * xe_gt_reset_in_flight - check whether gt's async reset is queued or running
+ * @gt: GT structure
+ *
+ * Return: %true if the reset worker is pending or running. This is only a
+ * snapshot, the caller must tolerate the state changing right after.
+ */
+static inline bool xe_gt_reset_in_flight(struct xe_gt *gt)
+{
+	return work_busy(&gt->reset.worker);
+}
+
 /**
  * xe_gt_reset - perform synchronous reset
  * @gt: GT structure
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index b2188eebe523..071a668d8821 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1417,6 +1417,8 @@ static void disable_scheduling_deregister(struct xe_guc *guc,
 			       G2H_LEN_DW_DEREGISTER_CONTEXT, 2);
 }
 
+static void suspend_wait_wake_queue(struct xe_exec_queue *q);
+
 /**
  * xe_guc_submit_wedge() - Wedge GuC submission
  * @guc: the GuC object
@@ -1442,9 +1444,15 @@ void xe_guc_submit_wedge(struct xe_guc *guc)
 	if (xe_wedge_mode_is_no_reset(xe)) {
 		mutex_lock(&guc->submission_state.lock);
 		xa_for_each(&guc->submission_state.exec_queue_lookup, index, q)
-			if (xe_exec_queue_get_unless_zero(q))
+			if (xe_exec_queue_get_unless_zero(q)) {
 				set_exec_queue_wedged(q);
+				/* Wedged ends a suspend wait, see WAIT_COND */
+				if (q->guc->id == index)
+					suspend_wait_wake_queue(q);
+			}
 		mutex_unlock(&guc->submission_state.lock);
+		/* And the waiters for a GT reset, see guc_wait_reset_restart() */
+		wake_up_all(&guc->ct.wq);
 	} else {
 		/* Forcefully kill any remaining exec queues, signal fences */
 		guc_submit_reset_prepare(guc);
@@ -1982,10 +1990,9 @@ static void __guc_exec_queue_process_msg_set_sched_props(struct xe_sched_msg *ms
 	kfree(msg);
 }
 
-static void suspend_wait_wake(struct xe_exec_queue *q)
+static void suspend_wait_wake_queue(struct xe_exec_queue *q)
 {
 	struct xe_guc *guc = exec_queue_to_guc(q);
-	struct xe_device *xe = guc_to_xe(guc);
 
 	/*
 	 * We use a GuC shared wait queue for VFs because the VF resfix start
@@ -1993,22 +2000,50 @@ static void suspend_wait_wake(struct xe_exec_queue *q)
 	 * prevents the VF migration worker from being starved during
 	 * scheduling.
 	 */
-	if (IS_SRIOV_VF(xe))
+	if (IS_SRIOV_VF(guc_to_xe(guc)))
 		wake_up_all(&guc->ct.wq);
 	else
 		wake_up(&q->guc->suspend_wait);
 }
 
-static void __suspend_fence_signal(struct xe_exec_queue *q)
+/*
+ * Wake @q's suspend waiters, also those waiting for a GT reset in
+ * guc_wait_reset_restart(). Callers completing the suspends of all queues
+ * use suspend_wait_wake_queue() instead, and wake ct.wq once at the end.
+ */
+static void suspend_wait_wake(struct xe_exec_queue *q)
+{
+	struct xe_guc *guc = exec_queue_to_guc(q);
+
+	suspend_wait_wake_queue(q);
+	if (IS_SRIOV_VF(guc_to_xe(guc)))
+		return;
+
+	/*
+	 * A waiter may be waiting on ct.wq for a GT reset to complete. Order
+	 * the caller's update of the queue state before the read of stopped,
+	 * pairs with the barrier in prepare_to_wait_event() after
+	 * guc_wait_reset_restart() has seen stopped set. If stopped reads as
+	 * clear here, xe_guc_submit_start() has cleared it and woken ct.wq.
+	 */
+	smp_mb();
+	if (xe_guc_read_stopped(guc))
+		wake_up_all(&guc->ct.wq);
+}
+
+static void __suspend_fence_signal(struct xe_exec_queue *q, bool wake_all)
 {
 	if (!q->guc->suspend_pending)
 		return;
 
 	WRITE_ONCE(q->guc->suspend_pending, false);
-	suspend_wait_wake(q);
+	if (wake_all)
+		suspend_wait_wake(q);
+	else
+		suspend_wait_wake_queue(q);
 }
 
-static void suspend_fence_signal(struct xe_exec_queue *q)
+static void suspend_fence_signal(struct xe_exec_queue *q, bool wake_all)
 {
 	struct xe_guc *guc = exec_queue_to_guc(q);
 
@@ -2016,7 +2051,7 @@ static void suspend_fence_signal(struct xe_exec_queue *q)
 		     xe_guc_read_stopped(guc));
 	xe_gt_assert(guc_to_gt(guc), q->guc->suspend_pending);
 
-	__suspend_fence_signal(q);
+	__suspend_fence_signal(q, wake_all);
 }
 
 static void __guc_exec_queue_process_msg_suspend(struct xe_sched_msg *msg,
@@ -2046,7 +2081,7 @@ static void __guc_exec_queue_process_msg_suspend(struct xe_sched_msg *msg,
 		}
 	} else if (q->guc->suspend_pending) {
 		set_exec_queue_suspended(q);
-		suspend_fence_signal(q);
+		suspend_fence_signal(q, true);
 	}
 }
 
@@ -2575,21 +2610,78 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
 	}
 }
 
+/*
+ * Wait for a GT reset in flight to restart GuC submission or to wedge the
+ * device, or for @q's suspend to complete or @q to be killed or wedged
+ * meanwhile, out of @budget, which is updated with the time left. Returns 1
+ * once one of these happens, 0 if there is nothing to wait for (submission
+ * not stopped, no reset in flight, device already wedged) or the budget runs
+ * out, -EAGAIN if an interruptible VF wait sees VF recovery start, or
+ * -ERESTARTSYS if it is interrupted.
+ */
+static long guc_wait_reset_restart(struct xe_exec_queue *q, bool blocking,
+				   long *budget)
+{
+	struct xe_guc *guc = exec_queue_to_guc(q);
+	struct xe_device *xe = guc_to_xe(guc);
+	long ret;
+
+	/*
+	 * Once wedged (or while a PCI FLR holds the wedge ref), the wait below
+	 * would end at once without using up the budget, and the queues are
+	 * only killed by the wedge worker, which may be stuck behind the reset
+	 * on the ordered wq. Don't wait for a restart then.
+	 */
+	if (*budget <= 0 || xe_wedged(xe) || !xe_guc_read_stopped(guc) ||
+	    !xe_gt_reset_in_flight(guc_to_gt(guc)))
+		return 0;
+
+	/*
+	 * xe_guc_submit_start(), the reset walk in xe_guc_submit_stop(),
+	 * wedging, VF recovery and suspend_wait_wake() while stopped wake
+	 * ct.wq.
+	 */
+#define RESTARTED \
+	(!xe_guc_read_stopped(guc) || xe_wedged(xe) || \
+	 !READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
+	 exec_queue_wedged(q))
+	if (blocking)
+		ret = wait_event_timeout(guc->ct.wq, RESTARTED, *budget);
+	else
+		ret = wait_event_interruptible_timeout(guc->ct.wq, RESTARTED ||
+						       vf_recovery(guc),
+						       *budget);
+#undef RESTARTED
+	if (ret < 0)
+		return ret;
+
+	*budget = ret;
+	if (!ret)
+		return 0;
+	if (!blocking && vf_recovery(guc) && !xe_wedged(xe))
+		return -EAGAIN;
+	return 1;
+}
+
 /*
  * Wait for @q's own suspend to complete: suspend_pending cleared, or the queue
- * killed / GuC stopped. With @blocking, wait uninterruptibly and do not handle
- * VF recovery (for callers that must complete on behalf of a possibly
+ * killed or wedged. With @blocking, wait uninterruptibly and do not handle VF
+ * recovery (for callers that must complete on behalf of a possibly
  * cross-process queue); otherwise wait interruptibly.
  *
+ * A GT reset in flight is waited for first, for a bounded time, see below.
+ *
  * Returns 0 on completion or -ETIME on timeout. Interruptible waits may also
- * return -EAGAIN (VF recovery in progress, retry) or -ERESTARTSYS (aborted by a
- * signal; suspend_pending may still be set, so callers must not resume()
+ * return -EAGAIN (VF recovery in progress, retry) or -ERESTARTSYS (aborted by
+ * a signal; suspend_pending may still be set, so callers must not resume()
  * without re-confirming the suspend).
  */
 static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocking)
 {
 	struct xe_guc *guc = exec_queue_to_guc(q);
 	struct xe_device *xe = guc_to_xe(guc);
+	bool stopped_retry = false;
+	long reset_budget;
 	long timeout;
 	long ret;
 
@@ -2605,14 +2697,42 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 	if (q->vm)
 		timeout += msecs_to_jiffies(q->vm->preempt.min_run_period_ms);
 
+	/*
+	 * A GT reset is expected to take far less than the suspend timeout,
+	 * also on SR-IOV PF, so give waiting for resets the same budget as the
+	 * suspend itself.
+	 */
+	reset_budget = timeout;
+
 	/*
 	 * A kill does not clear suspend_pending, the queue may still be running
 	 * on the hardware, so exec_queue_killed() is what ends the wait in that
-	 * case and the queue is torn down asynchronously.
+	 * case and the queue is torn down asynchronously. Likewise for a queue
+	 * wedged without a reset, which is kept as is for debugging.
+	 *
+	 * Don't end the wait just because submission is stopped: that is set
+	 * as soon as a GT reset is queued, before guc_exec_queue_stop()
+	 * completes the pending suspends, and a suspend issued after the stop
+	 * only completes once submission restarts and its SUSPEND message is
+	 * processed.
 	 */
 #define WAIT_COND \
 	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
-	 xe_guc_read_stopped(guc))
+	 exec_queue_wedged(q))
+
+	/*
+	 * A suspend issued while a GT reset is in flight completes only once
+	 * the reset has restarted submission, so wait for that first: time
+	 * spent in the reset is not GuC failing to respond, and must not ban
+	 * the queue. A suspend issued before the reset is completed by its walk
+	 * of the queues. Bound the time spent waiting for resets, should a
+	 * reset get stuck, possibly on something the caller holds up.
+	 */
+	if (!WAIT_COND) {
+		ret = guc_wait_reset_restart(q, blocking, &reset_budget);
+		if (ret < 0)
+			return ret;
+	}
 
 retry:
 	if (blocking) {
@@ -2632,11 +2752,36 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 	if (!blocking && vf_recovery(guc) && !xe_wedged(xe))
 		return -EAGAIN;
 
-	if (!ret)
+	if (!ret) {
+		/* Completed right at the timeout, not a timeout */
+		if (WAIT_COND)
+			goto retry;
+
+		/*
+		 * Likewise if a GT reset started while waiting: wait for it and
+		 * restart the timeout. Submission is stopped slightly before the
+		 * reset worker is queued, so allow one more timeout if it is
+		 * stopped with no reset to wait for yet, after which a reset
+		 * queued meanwhile is waited for, but no more: it may be left
+		 * stopped for good, e.g. after a failed resume. Not if the
+		 * device is wedged, as then no reset will follow, nor once the
+		 * budget was used up waiting for a reset.
+		 */
+		ret = guc_wait_reset_restart(q, blocking, &reset_budget);
+		if (ret < 0)
+			return ret;
+		if (ret)
+			goto retry;
+		if (xe_guc_read_stopped(guc) && !stopped_retry &&
+		    reset_budget > 0 && !xe_wedged(xe)) {
+			stopped_retry = true;
+			goto retry;
+		}
 		return -ETIME;
-	else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
+	} else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND) {
 		/* Corner case on RESFIX DONE where vf_recovery() changes */
 		goto retry;
+	}
 
 #undef WAIT_COND
 
@@ -2839,7 +2984,8 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 			put_pm += guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
 								   STATIC_MSG_RESUME);
 		set_exec_queue_suspended(q);
-		suspend_fence_signal(q);
+		/* xe_guc_submit_stop() wakes the waiters for the reset */
+		suspend_fence_signal(q, false);
 	}
 	xe_sched_msg_unlock(sched);
 	while (put_pm--)
@@ -2933,6 +3079,13 @@ void xe_guc_submit_stop(struct xe_guc *guc)
 
 	mutex_unlock(&guc->submission_state.lock);
 
+	/*
+	 * Once, rather than for each queue: the stop above completed the
+	 * pending suspends, so wake their waiters for the GT reset, see
+	 * guc_wait_reset_restart().
+	 */
+	wake_up_all(&guc->ct.wq);
+
 	/*
 	 * No one can enter the backend at this point, aside from new engine
 	 * creation which is protected by guc->submission_state.lock.
@@ -3475,7 +3628,7 @@ static void handle_sched_done(struct xe_guc *guc, struct xe_exec_queue *q,
 		was_pending = q->guc->suspend_pending && exec_queue_suspended(q);
 		if (was_pending) {
 			clear_exec_queue_pending_disable(q);
-			suspend_fence_signal(q);
+			suspend_fence_signal(q, true);
 		}
 		xe_sched_msg_unlock(&q->guc->sched);
 
diff --git a/drivers/gpu/drm/xe/xe_hw_engine_group.c b/drivers/gpu/drm/xe/xe_hw_engine_group.c
index 418ff427ae30..921b23952f64 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine_group.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine_group.c
@@ -290,13 +290,15 @@ static int xe_hw_engine_group_suspend_faulting_lr_jobs(struct xe_hw_engine_group
 	 * resume() requires the suspend to have completed (suspend_pending
 	 * cleared) or it trips the !suspend_pending assert. So skip the resume
 	 * when either:
-	 *  - suspend_wait_blocking() fails: on a GuC timeout it bans the queue
-	 *    and triggers cleanup, so the queue is being torn down; or
-	 *  - reset_status() is true: the queue was reset/killed/banned/wedged.
-	 *    suspend_wait() can return success in this case via its killed/
-	 *    stopped wait condition while suspend_pending is still set, and the
+	 *  - reset_status() is true: the queue was reset/killed/banned/wedged,
+	 *    e.g. banned by the suspend_wait() timeout that got us here.
+	 *    suspend_wait() can return success in this case via its killed or
+	 *    wedged wait condition while suspend_pending is still set, and the
 	 *    queue is being torn down anyway, so its state is resolved by
-	 *    teardown rather than by a resume here.
+	 *    teardown rather than by a resume here. Check it before the wait
+	 *    too, so such a queue is not waited for again; or
+	 *  - suspend_wait_blocking() fails: on a GuC timeout it bans the queue
+	 *    and triggers cleanup, so the queue is being torn down.
 	 * In either case leave the queue marked suspended.
 	 *
 	 * Use the *blocking* (uninterruptible) wait here: the queues resumed on
@@ -313,6 +315,9 @@ static int xe_hw_engine_group_suspend_faulting_lr_jobs(struct xe_hw_engine_group
 		if (!READ_ONCE(q->lr.suspended))
 			continue;
 
+		if (q->ops->reset_status(q))
+			continue;
+
 		if (q->ops->suspend_wait_blocking(q) || q->ops->reset_status(q))
 			continue;
 
-- 
2.43.0

