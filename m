Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 809B6606A327
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ds8n5FTN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4886F10E3CA;
	Tue,  1 Dec 2026 16:32:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E51EF10E97E
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796142737; x=1827678737;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=O+3W1zRCl4LyaFEoOXRsVfnnZrP+SwBhZDscESTSLe0=;
 b=ds8n5FTNfoQ/MvmnTfPG/xVF+4c+3j2y0mNnppg1oN1UQGcr8T0FM/f0
 kkH+Lh2UeDTGXURnOfefEZydUTugQ/YjOEX+vJPmoGJk+9gxPsFu9BkxY
 w5GWM9zLFEnPA7cFuCUwrnXaXs9ZfgZc+w3Csc4VAGNWGJ9za9L4O9diy
 idbtyoNXXi/USzpQH2bRCBkiffjTPZWhWgIVPgetdl8/gIogsSkYyzC4e
 e1yJMRy0LZnDccUq22rB2I7iowlfjQILWLmERxr6PFpXZ9MmFPO4m3Gkr
 e/XxiElbaEbZhVawi4IP1AiSolVkBPFjD027YBdOnIp1bOWfrp2n9vWv/ Q==;
X-CSE-ConnectionGUID: gQZqMt8wS6K27Mf+tcBsVw==
X-CSE-MsgGUID: ZLVL69eIQTyNVo8e8QQVTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4914660"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4914660"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:32:17 -0800
X-CSE-ConnectionGUID: VhyD7/hfTWm8nz4gwKGSBg==
X-CSE-MsgGUID: Z99ky1fWSH6WOdBP0I21dg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13852763"
Received: from gkczarna.igk.intel.com ([10.211.131.163])
 by fmviesa010.fm.intel.com with ESMTP; 01 Dec 2026 08:32:15 -0800
From: Tomasz Lis <tomasz.lis@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Adam Miszczak <adam.miszczak@linux.intel.com>
Subject: [PATCH v1] drm/xe: Delay preempt fence retries during VF migration
 recovery
Date: Tue,  1 Dec 2026 17:33:29 +0100
Message-ID: <20261201163329.2766164-1-tomasz.lis@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While VF post-migration recovery is pending, the queue suspend wait in
guc_exec_queue_wait_suspend_done() returns -EAGAIN immediately.
preempt_fence_work_func() then requeues itself on the ordered preempt
fence workqueue with no delay, so it spins for the whole recovery.

This keeps a worker busy at 100% for the duration of the recovery.
On a VM with few vCPUs, this competes with the recovery worker for
CPU and makes the recovery take several times longer than it should.

Make the preempt fence work a delayed work and requeue it with a 100 ms
delay on -EAGAIN. The first run is still queued with no delay, so the
normal preemption path is unchanged.

The 100 ms is enough to perform recovery in typical operation, that is
other than stress testing. During stress tests with many active exec
queues, the recovery can take longer - however, even then, repeating
the immediately exiting worker few times should not have measurable
influence on the migration recovery duration.

Signed-off-by: Tomasz Lis <tomasz.lis@intel.com>
Tested-by: Adam Miszczak <adam.miszczak@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_preempt_fence.c       | 19 ++++++++++++++-----
 drivers/gpu/drm/xe/xe_preempt_fence_types.h |  4 ++--
 2 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_preempt_fence.c b/drivers/gpu/drm/xe/xe_preempt_fence.c
index 343f1ba1e1cd..16d5875e7a5b 100644
--- a/drivers/gpu/drm/xe/xe_preempt_fence.c
+++ b/drivers/gpu/drm/xe/xe_preempt_fence.c
@@ -12,11 +12,14 @@
 #include "xe_guc_exec_queue_types.h"
 #include "xe_vm.h"
 
+/* Delay between retries while the suspend wait can't complete (VF recovery) */
+#define PREEMPT_FENCE_RETRY_DELAY_MS	100
+
 static void preempt_fence_work_func(struct work_struct *w)
 {
 	bool cookie = dma_fence_begin_signalling();
 	struct xe_preempt_fence *pfence =
-		container_of(w, typeof(*pfence), preempt_work);
+		container_of(to_delayed_work(w), typeof(*pfence), preempt_work);
 	struct xe_exec_queue *q = pfence->q;
 
 	if (pfence->error) {
@@ -27,8 +30,14 @@ static void preempt_fence_work_func(struct work_struct *w)
 		if (err == -EAGAIN) {
 			xe_gt_dbg(q->gt, "PREEMPT FENCE RETRY guc_id=%d",
 				  q->guc->id);
-			queue_work(q->vm->xe->preempt_fence_wq,
-				   &pfence->preempt_work);
+			/*
+			 * Don't retry back to back: we get EAGAIN immediately
+			 * while VF recovery is pending, so an immediate requeue
+			 * would spin the ordered wq and could starve the recovery.
+			 */
+			queue_delayed_work(q->vm->xe->preempt_fence_wq,
+					   &pfence->preempt_work,
+					   msecs_to_jiffies(PREEMPT_FENCE_RETRY_DELAY_MS));
 			dma_fence_end_signalling(cookie);
 			return;
 		}
@@ -81,7 +90,7 @@ static bool preempt_fence_enable_signaling(struct dma_fence *fence)
 	 */
 	if (!pfence->error)
 		WRITE_ONCE(q->lr.suspended, true);
-	queue_work(q->vm->xe->preempt_fence_wq, &pfence->preempt_work);
+	queue_delayed_work(q->vm->xe->preempt_fence_wq, &pfence->preempt_work, 0);
 	return true;
 }
 
@@ -113,7 +122,7 @@ struct xe_preempt_fence *xe_preempt_fence_alloc(void)
 		return ERR_PTR(-ENOMEM);
 
 	INIT_LIST_HEAD(&pfence->link);
-	INIT_WORK(&pfence->preempt_work, preempt_fence_work_func);
+	INIT_DELAYED_WORK(&pfence->preempt_work, preempt_fence_work_func);
 
 	return pfence;
 }
diff --git a/drivers/gpu/drm/xe/xe_preempt_fence_types.h b/drivers/gpu/drm/xe/xe_preempt_fence_types.h
index ac125c697a41..fb24dc39720a 100644
--- a/drivers/gpu/drm/xe/xe_preempt_fence_types.h
+++ b/drivers/gpu/drm/xe/xe_preempt_fence_types.h
@@ -23,8 +23,8 @@ struct xe_preempt_fence {
 	struct list_head link;
 	/** @q: exec queue for this preempt fence */
 	struct xe_exec_queue *q;
-	/** @preempt_work: work struct which issues preemption */
-	struct work_struct preempt_work;
+	/** @preempt_work: work which issues preemption, delayed on retry */
+	struct delayed_work preempt_work;
 	/** @lock: dma-fence fence lock */
 	spinlock_t lock;
 	/** @error: preempt fence is in error state */
-- 
2.43.0

