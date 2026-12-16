Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D34606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 05:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WLG1c+3q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3965E10E0AC;
	Wed, 16 Dec 2026 05:33:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E26210E0AC
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 05:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797399195; x=1828935195;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=K/C4VJdmONocscGNu8OdINld0RZTe1aLMzOOdHbsOJc=;
 b=WLG1c+3qIpY/sjhZ2sx170C2AV459j+g91imYrebG/fPBUCPNJIZhvg0
 OWLCOBc1nHiU2uFTkSZUJnSN/BIjMGxshkIuVxh3xZnFSdjVoElNlcOPY
 uvTQqflG0eRmdoE6z/79ejLjryYZBF10CWhqzGqDmaD1cTbxLQq3eqOlD
 zZsWeImLwFT4PXQRJhaEuNhhb9MYtViVFJi9GwfJ9c4SdukxxcWBvZywO
 6Pb63y4CIDE9S4FZ3ljdvDxwh/Zh1LanqnTuKTV23dN83iGyQFj3Mvnb4
 JtfGdTeX7lbXfsGVdPu1M2PRo0BeXx0XeNpp9QxrMmhmtu6BElkjuiaaa g==;
X-CSE-ConnectionGUID: OzHQjBXlQvmiRV7L5+Sw/Q==
X-CSE-MsgGUID: /d2aZdmISK6KCTo1Lncmsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6475655"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6475655"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 21:33:15 -0800
X-CSE-ConnectionGUID: koWaQ1/IR/a1bRovSRFkGg==
X-CSE-MsgGUID: IFOklVs5QBOeUr/U48KEOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="8765400"
Received: from gfx-coremm-kmd02.iind.intel.com ([10.190.238.86])
 by orviesa010.jf.intel.com with ESMTP; 15 Dec 2026 21:33:13 -0800
From: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v9] drm/xe/hw_engine_group: Fix resume racing a pending suspend
Date: Wed, 16 Dec 2026 11:14:36 +0530
Message-ID: <20261216054436.1406890-1-krishnaiah.bommu@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
it.

This is hit around a GT reset: a SUSPEND queued while GuC submission is
stopped cannot run, yet the wait for it returns early.

Do not treat a stopped GuC as completion in suspend_wait_*(). Instead
have the stop remove a SUSPEND that has not run, and a RESUME queued
ahead of it, so the wait ends when the stop clears suspend_pending and
the stale RESUME cannot undo the suspend once submission restarts.
Also end the wait for a queue wedged without a reset, as no stop
follows to complete its suspend.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Suggested-by: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358
---
 drivers/gpu/drm/xe/xe_guc_submit.c      | 29 ++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_hw_engine_group.c |  4 ++--
 2 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..49f963f223b0 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1417,6 +1417,8 @@ static void disable_scheduling_deregister(struct xe_guc *guc,
 			       G2H_LEN_DW_DEREGISTER_CONTEXT, 2);
 }
 
+static void suspend_wait_wake(struct xe_exec_queue *q);
+
 /**
  * xe_guc_submit_wedge() - Wedge GuC submission
  * @guc: the GuC object
@@ -1442,8 +1444,10 @@ void xe_guc_submit_wedge(struct xe_guc *guc)
 	if (xe_wedge_mode_is_no_reset(xe)) {
 		mutex_lock(&guc->submission_state.lock);
 		xa_for_each(&guc->submission_state.exec_queue_lookup, index, q)
-			if (xe_exec_queue_get_unless_zero(q))
+			if (xe_exec_queue_get_unless_zero(q)) {
 				set_exec_queue_wedged(q);
+				suspend_wait_wake(q);
+			}
 		mutex_unlock(&guc->submission_state.lock);
 	} else {
 		/* Forcefully kill any remaining exec queues, signal fences */
@@ -2559,7 +2563,7 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
 
 /*
  * Wait for @q's own suspend to complete: suspend_pending cleared, or the queue
- * killed / GuC stopped. With @blocking, wait uninterruptibly and do not handle
+ * killed or wedged. With @blocking, wait uninterruptibly and do not handle
  * VF recovery (for callers that must complete on behalf of a possibly
  * cross-process queue); otherwise wait interruptibly.
  *
@@ -2590,11 +2594,12 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 	/*
 	 * A kill does not clear suspend_pending, the queue may still be running
 	 * on the hardware, so exec_queue_killed() is what ends the wait in that
-	 * case and the queue is torn down asynchronously.
+	 * case and the queue is torn down asynchronously. Likewise for a queue
+	 * wedged without a reset, as no stop follows to complete its suspend.
 	 */
 #define WAIT_COND \
-	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
-	 xe_guc_read_stopped(guc))
+	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
+	 exec_queue_wedged(q))
 
 retry:
 	if (blocking) {
@@ -2787,6 +2792,17 @@ static const struct xe_exec_queue_ops guc_exec_queue_ops = {
 	.reset_status = guc_exec_queue_reset_status,
 };
 
+static void guc_exec_queue_cancel_msg_locked(struct xe_guc *guc,
+					     struct xe_sched_msg *msg)
+{
+	if (list_empty(&msg->link))
+		return;
+
+	list_del_init(&msg->link);
+	if (msg->opcode & MSG_PM_REF)
+		xe_pm_runtime_put(guc_to_xe(guc));
+}
+
 static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 {
 	struct xe_gpu_scheduler *sched = &q->guc->sched;
@@ -2801,7 +2817,10 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 			do_destroy = true;
 	}
 	xe_sched_msg_lock(sched);
+	guc_exec_queue_cancel_msg_locked(guc, q->guc->static_msgs + STATIC_MSG_SUSPEND);
 	if (q->guc->suspend_pending) {
+		/* A RESUME queued ahead of the suspend must not undo it */
+		guc_exec_queue_cancel_msg_locked(guc, q->guc->static_msgs + STATIC_MSG_RESUME);
 		set_exec_queue_suspended(q);
 		suspend_fence_signal(q);
 	}
diff --git a/drivers/gpu/drm/xe/xe_hw_engine_group.c b/drivers/gpu/drm/xe/xe_hw_engine_group.c
index 418ff427ae30..6e54205eb909 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine_group.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine_group.c
@@ -293,8 +293,8 @@ static int xe_hw_engine_group_suspend_faulting_lr_jobs(struct xe_hw_engine_group
 	 *  - suspend_wait_blocking() fails: on a GuC timeout it bans the queue
 	 *    and triggers cleanup, so the queue is being torn down; or
 	 *  - reset_status() is true: the queue was reset/killed/banned/wedged.
-	 *    suspend_wait() can return success in this case via its killed/
-	 *    stopped wait condition while suspend_pending is still set, and the
+	 *    suspend_wait() can return success in this case via its killed or
+	 *    wedged wait condition while suspend_pending is still set, and the
 	 *    queue is being torn down anyway, so its state is resolved by
 	 *    teardown rather than by a resume here.
 	 * In either case leave the queue marked suspended.
-- 
2.43.0

