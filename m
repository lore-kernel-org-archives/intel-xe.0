Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17362606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 00:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kfsa2zcH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0B0B10E151;
	Fri, 11 Dec 2026 00:10:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EA7510E151
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 00:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796947854; x=1828483854;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=7QMwph+MXR4vIEihMjMf5Fu98+Za+/4wGpmQZmLlT3Y=;
 b=Kfsa2zcHsdxIuxsaXNRFvxKPJq/2NXA/r4Mxp6TweoZuM6lbMSA1l1OZ
 lhc7MKC7jRprD9Gb/pAzIHBAhJDoTzQYm/2h/RvTql6Urf8+5ha40FBfx
 zqbocdljWSaHSwCmdm7vq9Htz7ivVwBRYpsjX8T1UxoyFE6VNQ70+Zm3C
 7zNt9PJGHidfOrAWHbROAvex+tap+FvQ4RhJnDkhK+7tjjI01krdQeZJM
 btIcXYBsn90TXvCf0OLmlnK3Y5aRWAgmKmNfs+C2ygHy7Xc7AuAyoaqLG
 HkiHdwJsTTK5fQO+kjxLzoNFQRdU59pGqPFK1EvGK7ODgTpv9Ou7Yv7lt Q==;
X-CSE-ConnectionGUID: J7bvbsMbQpGWc2+50wYfuQ==
X-CSE-MsgGUID: hbCGhT0qSfCJoZnVQ/TuZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5867145"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5867145"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 16:10:43 -0800
X-CSE-ConnectionGUID: FMBhmMwRS7eG4NjGTyiW4Q==
X-CSE-MsgGUID: akAhJv3hSU6NfYcn38PTJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15829073"
Received: from dut6290acmr.fm.intel.com ([10.36.24.111])
 by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 16:10:42 -0800
From: Brian Nguyen <brian3.nguyen@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com,
	Brian Nguyen <brian3.nguyen@intel.com>
Subject: [PATCH v2 5/6] drm/xe: Let the CPU bind queue hold every TLB
 invalidation
Date: Thu, 10 Dec 2026 16:10:47 -0800
Message-ID: <20261211001041.2772922-13-brian3.nguyen@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211001041.2772922-8-brian3.nguyen@intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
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

The CPU bind queue handles kernel rebinds of every VM, but only holds
the GTs' TLB invalidations. Give the CPU bind queue every TLB
invalidation of the device at creation. Other migrate queues may
allocate unused schedulers, but invalidation jobs are still gated by
the VM's mask.

Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
---
 drivers/gpu/drm/xe/xe_exec_queue.c |  2 +-
 drivers/gpu/drm/xe/xe_pt.c         |  9 +++------
 drivers/gpu/drm/xe/xe_tlb_inval.c  | 15 +++++++++++++++
 drivers/gpu/drm/xe/xe_tlb_inval.h  |  1 +
 drivers/gpu/drm/xe/xe_vm.c         |  8 +++-----
 5 files changed, 23 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
index 76db9e9655ab..733d2fe33b9c 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue.c
+++ b/drivers/gpu/drm/xe/xe_exec_queue.c
@@ -237,7 +237,7 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
 		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_NORMAL;
 
 	if (q->flags & EXEC_QUEUE_FLAG_MIGRATE) {
-		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_gt_mask(xe));
+		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_all_mask(xe));
 		if (err) {
 			__xe_exec_queue_free(q);
 			return ERR_PTR(err);
diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 4fce2ae0b4a4..16063f04e326 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -2133,11 +2133,9 @@ xe_pt_update_ops_rfence_interval(struct xe_vm_pgtable_update_ops *pt_update_ops,
 
 static int vma_reserve_fences(struct xe_device *xe, struct xe_vma *vma)
 {
-	int shift = xe_device_get_root_tile(xe)->media_gt ? 1 : 0;
-
 	if (!xe_vma_has_no_bo(vma) && !xe_vma_bo(vma)->vm)
 		return dma_resv_reserve_fences(xe_vma_bo(vma)->ttm.base.resv,
-					       xe->info.tile_count << shift);
+					       hweight32(xe_vma_vm(vma)->tlb_inval_mask));
 
 	return 0;
 }
@@ -2491,7 +2489,6 @@ static int __xe_pt_update_ops_prepare(struct xe_tile *tile,
 	struct xe_vm_pgtable_update_ops *pt_update_ops =
 		&vops->pt_update_ops[tile->id];
 	struct xe_vma_op *op;
-	int shift = tile->media_gt ? 1 : 0;
 	int err;
 
 	lockdep_assert_held(&vops->vm->lock);
@@ -2500,7 +2497,7 @@ static int __xe_pt_update_ops_prepare(struct xe_tile *tile,
 	xe_pt_update_ops_init(pt_update_ops);
 
 	err = dma_resv_reserve_fences(xe_vm_resv(vops->vm),
-				      tile_to_xe(tile)->info.tile_count << shift);
+				      hweight32(vops->vm->tlb_inval_mask));
 	if (err)
 		return err;
 
@@ -2802,7 +2799,7 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
 #endif
 
 	if (needs_invalidation) {
-		for_each_tlb_inval(q, i) {
+		for_each_vm_tlb_inval(vm, i) {
 			struct xe_dep_scheduler *dep_scheduler =
 				q->tlb_inval[i].dep_scheduler;
 			struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
index b938e77b4ad9..8ab158bfb766 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
@@ -162,6 +162,7 @@ static void primelockdep(struct xe_tlb_inval *tlb_inval)
  * @job_wq_name: Name of its job workqueue
  *
  * Initialize the software state required for TLB invalidation.
+ * Must be called before the CPU bind queue is created.
  *
  * Return: 0 on success, negative error code on failure.
  */
@@ -196,6 +197,9 @@ int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *x
 	if (IS_ERR(tlb_inval->timeout_wq))
 		return PTR_ERR(tlb_inval->timeout_wq);
 
+	/* The CPU bind queue takes those existing at its creation */
+	xe_assert(xe, !xe->cpu_bind);
+
 	xe_assert(xe, xe->tlb_inval.count < ARRAY_SIZE(xe->tlb_inval.list));
 	tlb_inval->id = xe->tlb_inval.count;
 	xe->tlb_inval.list[xe->tlb_inval.count++] = tlb_inval;
@@ -241,6 +245,17 @@ u32 xe_tlb_inval_gt_mask(struct xe_device *xe)
 	return tlb_inval_mask;
 }
 
+/**
+ * xe_tlb_inval_all_mask() - Mask of every TLB invalidation
+ * @xe: The xe device
+ *
+ * Return: Mask of the ids of every TLB invalidation of @xe.
+ */
+u32 xe_tlb_inval_all_mask(struct xe_device *xe)
+{
+	return GENMASK(xe->tlb_inval.count - 1, 0);
+}
+
 /**
  * xe_tlb_inval_reset() - TLB invalidation reset
  * @tlb_inval: TLB invalidation client
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
index f7e37bf882c4..56f647bb5fee 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.h
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
@@ -17,6 +17,7 @@ struct xe_vm;
 
 int xe_gt_tlb_inval_init_early(struct xe_gt *gt);
 u32 xe_tlb_inval_gt_mask(struct xe_device *xe);
+u32 xe_tlb_inval_all_mask(struct xe_device *xe);
 
 int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
 			     struct workqueue_struct *timeout_wq,
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index 7477b2e8fdcc..471c49f6f793 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -3637,10 +3637,8 @@ static struct dma_fence *ops_execute(struct xe_vm *vm,
 	if (!vm_ops_setup(vm, vops))
 		return ERR_PTR(-ENODATA);
 
-	if (!(vops->flags & XE_VMA_OPS_FLAG_SKIP_TLB_WAIT)) {
-		for_each_tlb_inval(vops->q, i)
-			++n_fence;
-	}
+	if (!(vops->flags & XE_VMA_OPS_FLAG_SKIP_TLB_WAIT))
+		n_fence += hweight32(vm->tlb_inval_mask);
 
 	fences = kzalloc_objs(*fences, n_fence);
 	if (!fences) {
@@ -3669,7 +3667,7 @@ static struct dma_fence *ops_execute(struct xe_vm *vm,
 
 	if (!(vops->flags & XE_VMA_OPS_FLAG_SKIP_TLB_WAIT)) {
 		xe_cpu_bind_job_lock(xe->cpu_bind, vops->q);
-		for_each_tlb_inval(vops->q, i)
+		for_each_vm_tlb_inval(vm, i)
 			fences[current_fence++] =
 				xe_exec_queue_tlb_inval_last_fence_get(vops->q,
 								       vm, i);
-- 
2.43.0

