Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB3C606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 10:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T0BMEQ4T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B12CD10FD9B;
	Tue, 15 Dec 2026 10:58:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1544C10FD9B
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 10:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797332284; x=1828868284;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=kn2T7106qcj+eiOjpr5NjRv+AAg5cUbNtrwG70L2EYI=;
 b=T0BMEQ4TrsCaqEwIed2TRzPWn6zBbenSqOV5NMfMaOzkIZgyuLO/uqb2
 74K1WGaRRFu0XkmiORx/wuOrDdGNHex2UVxjA+rkAlqsN+5W1GvDiX+nN
 P5QCFTcnV8CFs5KLqDI2XuaXQ2Ts2Uv/wVIXedXK4ziU8sqxt0g5PVQ68
 GCYY9SAV0K8ME4X4s0UPXejFQt0Gi9TKzGYXIkb4QTq7njp6i/qBrJw8h
 47woWXplxrDAi/7dMhVrzxB0KeoMdWcttS5N/tVUo7uWN6cUGoDtWbqGX
 Z2PlrAsd4o8+WuB7L/ULCBSI2SOvtDh/vV74TgYULoLla39rO5isjqK0g g==;
X-CSE-ConnectionGUID: w/Cz4OUxS4mTKujINtMofw==
X-CSE-MsgGUID: BOk4da0JQKCrOe2P0gs1QA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1142676"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="1142676"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:58:03 -0800
X-CSE-ConnectionGUID: OmMJHMxpToq3sx+BGUV5ZQ==
X-CSE-MsgGUID: fRtoZ6Y5RBi6ltyx+Y8OXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18711558"
Received: from gfx-coremm-kmd02.iind.intel.com ([10.190.238.86])
 by fmviesa011.fm.intel.com with ESMTP; 15 Dec 2026 02:58:02 -0800
From: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH v8] drm/xe/hw_engine_group: Fix resume racing a pending suspend
Date: Tue, 15 Dec 2026 16:39:25 +0530
Message-ID: <20261215110925.1149926-1-krishnaiah.bommu@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Do not treat a stopped GuC as completion in suspend_wait_*(), and have
the stop remove a SUSPEND message that has not run, so the wait ends
when the stop clears suspend_pending. A later resume() then finds the
SUSPEND slot free and queues its RESUME as usual.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Suggested-by: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..f013ada107ca 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2593,8 +2593,7 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 	 * case and the queue is torn down asynchronously.
 	 */
 #define WAIT_COND \
-	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
-	 xe_guc_read_stopped(guc))
+	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))
 
 retry:
 	if (blocking) {
@@ -2790,6 +2789,7 @@ static const struct xe_exec_queue_ops guc_exec_queue_ops = {
 static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 {
 	struct xe_gpu_scheduler *sched = &q->guc->sched;
+	struct xe_sched_msg *msg = q->guc->static_msgs + STATIC_MSG_SUSPEND;
 	bool do_destroy = false;
 
 	/* Stop scheduling + flush any DRM scheduler operations */
@@ -2801,6 +2801,11 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 			do_destroy = true;
 	}
 	xe_sched_msg_lock(sched);
+	if (!list_empty(&msg->link)) {
+		list_del_init(&msg->link);
+		if (msg->opcode & MSG_PM_REF)
+			xe_pm_runtime_put(guc_to_xe(guc));
+	}
 	if (q->guc->suspend_pending) {
 		set_exec_queue_suspended(q);
 		suspend_fence_signal(q);
-- 
2.43.0

