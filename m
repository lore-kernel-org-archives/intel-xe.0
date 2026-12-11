Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369FA606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 00:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bSyCV+kB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0299D10E5C2;
	Fri, 11 Dec 2026 00:11:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EEE710E30F
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 00:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796947854; x=1828483854;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=FYquJ1+yJo8aev7aT0j1TTBXeESZc+qspftGTHrdlvY=;
 b=bSyCV+kBeYgVmKW8bxIeqQ8MhI4+22ehnq8Lm7ocB1TnhAZFzfYcXscp
 wpG+rHQTAVGWZolfkX7vU6OLUOkgFK08IoJt26yqxGx1gj8cUS8ixGoqJ
 cox1eoqlNmc95jpd+uIyR+VgzODEVk6GbPkHutD9Z8ncOOHE+e+OHFBnE
 DDPakOcN7YywNXZjmR6hsMg+qC+hgnxYWQ7fBX2TG7zOSi7lp4QET0oWv
 L5u0OyOon8RSNowKyeAC3j4GJz02tm+tLI60duUF7OWx6+aDxDPB6d/hE
 zXIgV3hKRLQdGOfNWzzZhrVRqXC3lCJuq3ob8FudrbH/3KT/Ae4BXMNXE Q==;
X-CSE-ConnectionGUID: WKt7fOLtRReY7vO0meFTsw==
X-CSE-MsgGUID: JpvPogo1T/ygH8mL9HpT9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5867144"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5867144"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 16:10:43 -0800
X-CSE-ConnectionGUID: PGqXnwhbTBO14LaTHtGQ6g==
X-CSE-MsgGUID: cIw/zY7tQemy0v2mZ7eQgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15829070"
Received: from dut6290acmr.fm.intel.com ([10.36.24.111])
 by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 16:10:42 -0800
From: Brian Nguyen <brian3.nguyen@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com,
	Brian Nguyen <brian3.nguyen@intel.com>
Subject: [PATCH v2 4/6] drm/xe: Add per-VM TLB invalidation mask
Date: Thu, 10 Dec 2026 16:10:46 -0800
Message-ID: <20261211001041.2772922-12-brian3.nguyen@intel.com>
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

Give each VM a mask of the TLB invalidation ids that cache its page
tables, and use it in place of walking the GTs when invalidating the
VM. This removes the assumption that a VM's invalidations always map to
the GTs' TLB invalidations.

VM bind queues now allocate their dependency schedulers from the VM's
mask, and range invalidations skip any TLB invalidation not in it.

Every VM is assigned the mask of all the GTs' TLB invalidations, so the
set of invalidations sent is unchanged.

Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
---
 drivers/gpu/drm/xe/xe_exec_queue.c      |  5 ++-
 drivers/gpu/drm/xe/xe_svm.c             |  2 +-
 drivers/gpu/drm/xe/xe_tlb_inval.c       | 50 +++++++++++++------------
 drivers/gpu/drm/xe/xe_tlb_inval.h       |  1 +
 drivers/gpu/drm/xe/xe_tlb_inval_types.h |  6 +--
 drivers/gpu/drm/xe/xe_vm.c              |  9 +++--
 drivers/gpu/drm/xe/xe_vm.h              |  5 +++
 drivers/gpu/drm/xe/xe_vm_madvise.c      |  2 +-
 drivers/gpu/drm/xe/xe_vm_types.h        |  5 +++
 9 files changed, 52 insertions(+), 33 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
index a3906d4ba8e2..76db9e9655ab 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue.c
+++ b/drivers/gpu/drm/xe/xe_exec_queue.c
@@ -236,7 +236,7 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
 	else
 		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_NORMAL;
 
-	if (q->flags & (EXEC_QUEUE_FLAG_MIGRATE | EXEC_QUEUE_FLAG_VM)) {
+	if (q->flags & EXEC_QUEUE_FLAG_MIGRATE) {
 		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_gt_mask(xe));
 		if (err) {
 			__xe_exec_queue_free(q);
@@ -644,6 +644,9 @@ struct xe_exec_queue *xe_exec_queue_create_bind(struct xe_device *xe,
 		int err = drm_syncobj_create(&q->ufence_syncobj,
 					     DRM_SYNCOBJ_CREATE_SIGNALED,
 					     NULL);
+		/* VM bind queues take their VM's TLB invalidations */
+		if (!err && (flags & EXEC_QUEUE_FLAG_VM))
+			err = alloc_dep_schedulers(xe, q, user_vm->tlb_inval_mask);
 		if (err) {
 			xe_exec_queue_put(q);
 			return ERR_PTR(err);
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57..d4a5dacece69 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -289,7 +289,7 @@ static void xe_svm_invalidate(struct drm_gpusvm *gpusvm,
 	xe_device_wmb(xe);
 
 	err = xe_tlb_inval_range_tilemask_submit(xe, vm->usm.asid, adj_start, adj_end,
-						 tile_mask, &batch);
+						 tile_mask, vm->tlb_inval_mask, &batch);
 	if (!WARN_ON_ONCE(err))
 		xe_tlb_inval_batch_wait(&batch);
 
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
index 6b6a368fd4c4..b938e77b4ad9 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
@@ -622,6 +622,20 @@ void xe_tlb_inval_batch_wait(struct xe_tlb_inval_batch *batch)
 	batch->num_fences = 0;
 }
 
+/* Corresponding tiles to what tlb_inval caches */
+static u8 tlb_inval_tile_mask(struct xe_device *xe, struct xe_tlb_inval *tlb_inval)
+{
+	struct xe_tile *tile;
+	u8 id;
+
+	for_each_tile(tile, xe, id)
+		if ((tile->primary_gt && tlb_inval == &tile->primary_gt->tlb_inval) ||
+		    (tile->media_gt && tlb_inval == &tile->media_gt->tlb_inval))
+			return BIT(id);
+
+	return GENMASK(xe->info.tile_count - 1, 0);
+}
+
 /**
  * xe_tlb_inval_range_tilemask_submit() - Submit TLB invalidations for an
  * address range on a tile mask
@@ -629,10 +643,12 @@ void xe_tlb_inval_batch_wait(struct xe_tlb_inval_batch *batch)
  * @asid: Address space ID
  * @start: start address
  * @end: end address
- * @tile_mask: mask for which gt's issue tlb invalidation
+ * @tile_mask: Tiles whose page tables changed
+ * @tlb_inval_mask: Mask of the TLB invalidations caching the page tables
  * @batch: Batch of tlb invalidate fences
  *
- * Issue a range based TLB invalidation for gt's in tilemask
+ * Issue a range based TLB invalidation for each of @tlb_inval_mask
+ * caching a tile of @tile_mask.
  * If the function returns an error, there is no need to call
  * xe_tlb_inval_batch_wait() on @batch.
  *
@@ -640,40 +656,28 @@ void xe_tlb_inval_batch_wait(struct xe_tlb_inval_batch *batch)
  */
 int xe_tlb_inval_range_tilemask_submit(struct xe_device *xe, u32 asid,
 				       u64 start, u64 end, u8 tile_mask,
+				       u32 tlb_inval_mask,
 				       struct xe_tlb_inval_batch *batch)
 {
 	struct xe_tlb_inval_fence *fence = &batch->fence[0];
-	struct xe_tile *tile;
 	u32 fence_id = 0;
-	u8 id;
+	unsigned int i;
 	int err = 0;
 
 	batch->num_fences = 0;
 	if (!tile_mask)
 		return 0;
 
-	for_each_tile(tile, xe, id) {
-		if (!(tile_mask & BIT(id)))
+	for (i = 0; i < XE_MAX_TLB_INVAL; i++) {
+		struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
+
+		if (!(tlb_inval_mask & BIT(i)) ||
+		    !(tlb_inval_tile_mask(xe, tlb_inval) & tile_mask))
 			continue;
 
-		xe_tlb_inval_fence_init(&tile->primary_gt->tlb_inval,
-					&fence[fence_id], true);
+		xe_tlb_inval_fence_init(tlb_inval, &fence[fence_id], true);
 
-		err = xe_tlb_inval_range(&tile->primary_gt->tlb_inval,
-					 &fence[fence_id], start, end,
-					 asid, NULL);
-		if (err)
-			goto wait;
-		++fence_id;
-
-		if (!tile->media_gt)
-			continue;
-
-		xe_tlb_inval_fence_init(&tile->media_gt->tlb_inval,
-					&fence[fence_id], true);
-
-		err = xe_tlb_inval_range(&tile->media_gt->tlb_inval,
-					 &fence[fence_id], start, end,
+		err = xe_tlb_inval_range(tlb_inval, &fence[fence_id], start, end,
 					 asid, NULL);
 		if (err)
 			goto wait;
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
index d8f2bf85bf83..f7e37bf882c4 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.h
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
@@ -53,6 +53,7 @@ bool xe_tlb_inval_idle(struct xe_tlb_inval *tlb_inval);
 
 int xe_tlb_inval_range_tilemask_submit(struct xe_device *xe, u32 asid,
 				       u64 start, u64 end, u8 tile_mask,
+				       u32 tlb_inval_mask,
 				       struct xe_tlb_inval_batch *batch);
 
 void xe_tlb_inval_batch_wait(struct xe_tlb_inval_batch *batch);
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval_types.h b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
index eec95f1a8f29..61abcdbeda06 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval_types.h
+++ b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
@@ -174,11 +174,11 @@ struct xe_tlb_inval_fence {
 /**
  * struct xe_tlb_inval_batch - Batch of TLB invalidation fences
  *
- * Holds one fence per GT covered by a TLB invalidation request.
+ * Holds one fence per selected client covered by a TLB invalidation request.
  */
 struct xe_tlb_inval_batch {
-	/** @fence: per-GT TLB invalidation fences */
-	struct xe_tlb_inval_fence fence[XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE];
+	/** @fence: per selected client TLB invalidation fences */
+	struct xe_tlb_inval_fence fence[XE_MAX_TLB_INVAL];
 	/** @num_fences: number of valid entries in @fence */
 	unsigned int num_fences;
 };
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca556..7477b2e8fdcc 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -1757,6 +1757,7 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
 
 	vm->size = 1ull << xe->info.va_bits;
 	vm->flags = flags;
+	vm->tlb_inval_mask = xe_tlb_inval_gt_mask(xe);
 
 	if (xef)
 		vm->xef = xe_file_get(xef);
@@ -1971,7 +1972,7 @@ static void xe_vm_close(struct xe_vm *vm)
 
 	if (!((vm->flags & XE_VM_FLAG_MIGRATION))) {
 		struct xe_tile *tile;
-		struct xe_gt *gt;
+		unsigned int i;
 		u8 id;
 
 		/* Wait for pending binds */
@@ -1984,8 +1985,8 @@ static void xe_vm_close(struct xe_vm *vm)
 				if (vm->pt_root[id])
 					xe_pt_clear(xe, vm->pt_root[id]);
 
-			for_each_gt(gt, xe, id)
-				xe_tlb_inval_vm(&gt->tlb_inval, vm);
+			for_each_vm_tlb_inval(vm, i)
+				xe_tlb_inval_vm(xe->tlb_inval.list[i], vm);
 		}
 	}
 
@@ -4638,7 +4639,7 @@ int xe_vm_invalidate_vma_submit(struct xe_vma *vma, struct xe_tlb_inval_batch *b
 
 	ret = xe_tlb_inval_range_tilemask_submit(xe, xe_vma_vm(vma)->usm.asid,
 						 xe_vma_start(vma), xe_vma_end(vma),
-						 tile_mask, batch);
+						 tile_mask, vm->tlb_inval_mask, batch);
 
 	/* WRITE_ONCE pairs with READ_ONCE in xe_vm_has_valid_gpu_mapping() */
 	WRITE_ONCE(vma->tile_invalidated, vma->tile_mask);
diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
index ed590bad892c..06552efafba1 100644
--- a/drivers/gpu/drm/xe/xe_vm.h
+++ b/drivers/gpu/drm/xe/xe_vm.h
@@ -21,6 +21,11 @@
  */
 #define MAX_FAULTS_SAVED_PER_VM	50
 
+/* Iterate over the ids of the TLB invalidations of @vm__ */
+#define for_each_vm_tlb_inval(vm__, id__) \
+	for ((id__) = 0; (id__) < XE_MAX_TLB_INVAL; (id__)++) \
+		for_each_if((vm__)->tlb_inval_mask & BIT(id__))
+
 struct drm_device;
 struct drm_printer;
 struct drm_file;
diff --git a/drivers/gpu/drm/xe/xe_vm_madvise.c b/drivers/gpu/drm/xe/xe_vm_madvise.c
index 4bb544ee168b..1b4ff210359e 100644
--- a/drivers/gpu/drm/xe/xe_vm_madvise.c
+++ b/drivers/gpu/drm/xe/xe_vm_madvise.c
@@ -327,7 +327,7 @@ static int xe_vm_invalidate_madvise_range(struct xe_vm *vm, u64 start, u64 end)
 	xe_device_wmb(vm->xe);
 
 	err = xe_tlb_inval_range_tilemask_submit(vm->xe, vm->usm.asid, start, end,
-						 tile_mask, &batch);
+						 tile_mask, vm->tlb_inval_mask, &batch);
 	if (!err)
 		xe_tlb_inval_batch_wait(&batch);
 
diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
index 9e11c1142c3c..d225215b8d7a 100644
--- a/drivers/gpu/drm/xe/xe_vm_types.h
+++ b/drivers/gpu/drm/xe/xe_vm_types.h
@@ -437,6 +437,11 @@ struct xe_vm {
 	u64 tlb_flush_seqno;
 	/** @batch_invalidate_tlb: Always invalidate TLB before batch start */
 	bool batch_invalidate_tlb;
+	/**
+	 * @tlb_inval_mask: Mask of the TLB invalidations caching the page
+	 * tables, fixed at creation
+	 */
+	u32 tlb_inval_mask;
 	/** @xef: Xe file handle for tracking this VM's drm client */
 	struct xe_file *xef;
 };
-- 
2.43.0

