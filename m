Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F12606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 26 Dec 2026 09:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UV3eGR2v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99EA510E05C;
	Sat, 26 Dec 2026 09:33:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2666810E05C
 for <intel-xe@lists.freedesktop.org>; Sat, 26 Dec 2026 09:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798277593; x=1829813593;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=K+4HOgfMeVOqE5TCBYps73q5YmY6DZ2hhzpcuHhhTQA=;
 b=UV3eGR2vK85hFg0qTBys/2hMUVOiLR0zCT47CRX9+uKRRnHfrUUlW1Bh
 5l4IVpgNv4uEbxq1rdA5nqr0WAQOs0VQFMjLttXWaYQ4fyKMZsKsdG6G5
 vmetyFo7UCrmTwtNeuq3STfuQMpAuqljY5AsfdkRO7KehZAxElDJsiLQu
 5iaGSZBgkKSW14weiFMSHQkgoCidwQm/V/Nd5E14PbmBTe3c5ICiuNq4M
 fXdzkBjrVNSCMnG72iX/7ESWdWAfgY1+Sy/05jaybWfvigy8aEQ5/vI92
 gMUTvYCf64DtwqLVz8fYgobXq4Bm6ViXY34P3e94AkZfLpuIJIJGG/igx Q==;
X-CSE-ConnectionGUID: LEAbmIpoS7KtuTlXZmXPrw==
X-CSE-MsgGUID: HpkpyqOeQ52TmH618pfpKA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="287455"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="287455"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 26 Dec 2026 01:33:12 -0800
X-CSE-ConnectionGUID: L311/DaeR4GapFgZAeKyGA==
X-CSE-MsgGUID: ECypLQM3SeW0dYbyp23ONg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; d="scan'208";a="21507018"
Received: from mpatelcz-desk2.igk.intel.com ([172.28.180.182])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 26 Dec 2026 01:33:11 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: intel-xe@lists.freedesktop.org
Subject: [PATCH] CI_ONLY: Protect SVM and userptr invalidation during device
 removal
Date: Sat, 26 Dec 2026 10:33:04 +0100
Message-ID: <20261226093304.1016270-1-arvind.yadav@intel.com>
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

CI ONLY.

An MMU notifier can run after the device is unplugged and the VRAM
mapping is removed. Clearing the GPU page table entries through this
mapping can cause a kernel page fault in xe_pt_zap_ptes_entry().

During normal device removal, fault-mode jobs can still be running
after drm_dev_unplug(). Keep invalidating their mappings while VRAM
is accessible. After a PCI slot reset, the old GPU contexts are gone,
so skip hardware invalidation.

Use drm_dev_enter() to protect the normal path. For late notifiers,
use the existing usm.lock to serialize page table updates with VRAM
teardown and check the slot reset state. Release the lock before TLB
invalidation since the ASID lookup can acquire it again.

Keep the fence waits and DMA unmapping in both cases.

 xe 0000:03:00.0: [drm] Tile0: WARN_ON_ONCE(!mmio->tile->xe->mmio.regs)
 WARNING: xe/xe_mmio.c:150 at mmio_available+0x7f/0xc0 [xe], CPU#4: xe_device_isola/4675
 RIP: 0010:mmio_available+0x93/0xc0 [xe]
 Call Trace:
  <TASK>
  xe_mmio_write32+0x3b/0x2e0 [xe]
  ? xe_pt_zap_ptes+0xfb/0x1d0 [xe]
  ? dma_resv_iter_first_unlocked+0x1b3/0x290
  xe_device_wmb+0x33/0x40 [xe]
  xe_vm_invalidate_vma_submit+0xf5/0x840 [xe]
  ? dma_resv_iter_first_unlocked+0x1b3/0x290
  ? dma_resv_wait_timeout+0x40/0x100
  xe_vma_userptr_do_inval+0x154/0x4c0 [xe]
  ? find_held_lock+0x31/0x90
  ? dma_resv_iter_first_unlocked+0x1a9/0x290
  ? lock_release+0xd0/0x2c0
  xe_vma_userptr_invalidate_start+0x484/0x790 [xe]
  ? lock_release+0xd0/0x2c0
  __mmu_notifier_invalidate_range_start+0x2f7/0x3e0
  unmap_vmas+0x1bf/0x1d0
  unmap_region+0x91/0x100
  ? downgrade_write+0x32/0x210
  ? lock_is_held_type+0xa3/0x130
  vms_complete_munmap_vmas+0x205/0x2c0
  do_vmi_align_munmap+0x25b/0x290
  do_vmi_munmap+0xd3/0x1a0
  __vm_munmap+0xc3/0x1c0
  __x64_sys_munmap+0x1b/0x30
  x64_sys_call+0x1a08/0x27e0
  do_syscall_64+0xec/0x680
  ? do_vmi_munmap+0xd3/0x1a0
  ? __vm_munmap+0xdb/0x1c0
  ? lock_release+0xd0/0x2c0
  ? restore_fpregs_from_fpstate+0x3d/0xc0
  ? switch_fpu_return+0x10f/0x160
  ? trace_hardirqs_on_prepare+0xcb/0xf0
  ? do_syscall_64+0x226/0x680
  ? trace_hardirqs_on_prepare+0xcb/0xf0
  ? do_syscall_64+0x226/0x680
  ? trace_hardirqs_on_prepare+0xcb/0xf0
  ? do_syscall_64+0x226/0x680
  ? __x64_sys_ioctl+0xa5/0x100
  ? trace_hardirqs_on_prepare+0xcb/0xf0
  ? trace_hardirqs_off_finish+0xc7/0xe0
  ? do_syscall_64+0x58/0x680
  entry_SYSCALL_64_after_hwframe+0x76/0x7e
  </TASK>

Fixes: ab498828fad7 ("drm/xe: Add SVM range invalidation and page fault")
Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_device_types.h |  5 ++-
 drivers/gpu/drm/xe/xe_pci_error.c    |  4 +++
 drivers/gpu/drm/xe/xe_svm.c          | 25 ++++++++++-----
 drivers/gpu/drm/xe/xe_vm.c           | 47 +++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_vm.h           |  3 ++
 drivers/gpu/drm/xe/xe_vram.c         |  2 ++
 6 files changed, 77 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 774bca3e6889..afab003e9d79 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -338,7 +338,7 @@ struct xe_device {
 		u32 next_asid;
 		/** @usm.current_pf_work: current page fault work item */
 		u32 current_pf_work;
-		/** @usm.lock: protects UM state */
+		/** @usm.lock: Protects ASID lookups and late notifier access to VRAM. */
 		struct rw_semaphore lock;
 		/** @usm.pagefault_wq: page fault work queue, unbound, high priority */
 		struct workqueue_struct *pagefault_wq;
@@ -569,6 +569,9 @@ struct xe_device {
 	/** @flr_prepared: Prepared for function-reset */
 	bool flr_prepared;
 
+	/** @slot_reset: A PCI slot reset discarded this device's GPU contexts. */
+	bool slot_reset;
+
 	/** @needs_flr_on_fini: requests function-reset on fini */
 	bool needs_flr_on_fini;
 
diff --git a/drivers/gpu/drm/xe/xe_pci_error.c b/drivers/gpu/drm/xe/xe_pci_error.c
index 9b54ae2d392f..3f4af17f94a9 100644
--- a/drivers/gpu/drm/xe/xe_pci_error.c
+++ b/drivers/gpu/drm/xe/xe_pci_error.c
@@ -196,6 +196,10 @@ static pci_ers_result_t xe_pci_error_slot_reset(struct pci_dev *pdev)
 
 	xe_info(xe, "PCI error: slot reset\n");
 
+	/* Late MMU notifiers check this under usm.lock. */
+	scoped_guard(rwsem_write, &xe->usm.lock)
+		WRITE_ONCE(xe->slot_reset, true);
+
 	pci_restore_state(pdev);
 
 	err = pci_enable_device(pdev);
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index 7416cacc9207..b2a0721294a1 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -255,7 +255,9 @@ static void xe_svm_invalidate(struct drm_gpusvm *gpusvm,
 	ktime_t start = xe_gt_stats_ktime_get();
 	u64 adj_start = mmu_range->start, adj_end = mmu_range->end;
 	u8 tile_mask = 0, id;
+	bool bound;
 	long err;
+	int idx;
 
 	xe_svm_assert_in_notifier(vm);
 
@@ -290,20 +292,29 @@ static void xe_svm_invalidate(struct drm_gpusvm *gpusvm,
 				    false, MAX_SCHEDULE_TIMEOUT);
 	XE_WARN_ON(err <= 0);
 
+	bound = drm_dev_enter(&xe->drm, &idx);
+	if (!xe_vm_notifier_begin(xe, bound))
+		goto out;
+
 	r = first;
 	drm_gpusvm_for_each_range(r, notifier, adj_start, adj_end)
 		tile_mask |= xe_svm_range_notifier_event_begin(vm, r, mmu_range,
 							       &adj_start,
 							       &adj_end);
-	if (!tile_mask)
-		goto range_notifier_event_end;
+	if (tile_mask)
+		xe_device_wmb(xe);
 
-	xe_device_wmb(xe);
+	xe_vm_notifier_end(xe, bound);
 
-	err = xe_tlb_inval_range_tilemask_submit(xe, vm->usm.asid, adj_start, adj_end,
-						 tile_mask, &batch);
-	if (!WARN_ON_ONCE(err))
-		xe_tlb_inval_batch_wait(&batch);
+	if (tile_mask) {
+		err = xe_tlb_inval_range_tilemask_submit(xe, vm->usm.asid, adj_start,
+							 adj_end, tile_mask, &batch);
+		if (!WARN_ON_ONCE(err))
+			xe_tlb_inval_batch_wait(&batch);
+	}
+out:
+	if (bound)
+		drm_dev_exit(idx);
 
 range_notifier_event_end:
 	r = first;
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index f76bc457f138..982efc4fc149 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -47,6 +47,7 @@
 #include "xe_trace_bo.h"
 #include "xe_userptr.h"
 #include "xe_vm_madvise.h"
+#include "xe_vram_types.h"
 #include "xe_wa.h"
 
 static struct drm_gem_object *xe_vm_obj(struct xe_vm *vm)
@@ -4633,6 +4634,32 @@ void xe_vm_unlock(struct xe_vm *vm)
 	dma_resv_unlock(xe_vm_resv(vm));
 }
 
+/*
+ * Fault-mode jobs can still run after drm_dev_unplug(). Protect late
+ * PTE writes until vram_fini() clears the tile mappings together.
+ * Pair each successful begin with end before submitting a TLB invalidation.
+ */
+bool xe_vm_notifier_begin(struct xe_device *xe, bool bound)
+{
+	if (bound)
+		return !READ_ONCE(xe->slot_reset);
+
+	down_read(&xe->usm.lock);
+	if (!xe->slot_reset &&
+	    (!IS_DGFX(xe) || xe_device_get_root_tile(xe)->mem.vram->mapping))
+		return true;
+	up_read(&xe->usm.lock);
+
+	return false;
+}
+
+void xe_vm_notifier_end(struct xe_device *xe, bool bound)
+{
+	/* The ASID lookup during TLB submission can take usm.lock again. */
+	if (!bound)
+		up_read(&xe->usm.lock);
+}
+
 /**
  * xe_vm_invalidate_vma_submit - Submit a job to invalidate GPU mappings for
  * VMA.
@@ -4651,9 +4678,12 @@ int xe_vm_invalidate_vma_submit(struct xe_vma *vma, struct xe_tlb_inval_batch *b
 {
 	struct xe_device *xe = xe_vma_vm(vma)->xe;
 	struct xe_vm *vm = xe_vma_vm(vma);
+	bool userptr = xe_vma_is_userptr(vma);
 	struct xe_tile *tile;
+	bool bound = false;
 	u8 tile_mask = 0;
 	int ret = 0;
+	int idx;
 	u8 id;
 
 	xe_assert(xe, !xe_vma_is_null(vma));
@@ -4669,7 +4699,7 @@ int xe_vm_invalidate_vma_submit(struct xe_vma *vma, struct xe_tlb_inval_batch *b
 	 * update is safe
 	 */
 	if (IS_ENABLED(CONFIG_PROVE_LOCKING)) {
-		if (xe_vma_is_userptr(vma)) {
+		if (userptr) {
 			lockdep_assert(lockdep_is_held_type(&vm->svm.gpusvm.notifier_lock, 0) ||
 				       (lockdep_is_held_type(&vm->svm.gpusvm.notifier_lock, 1) &&
 					lockdep_is_held(&xe_vm_resv(vm)->lock.base)));
@@ -4685,16 +4715,31 @@ int xe_vm_invalidate_vma_submit(struct xe_vma *vma, struct xe_tlb_inval_batch *b
 		}
 	}
 
+	if (userptr) {
+		bound = drm_dev_enter(&xe->drm, &idx);
+		if (!xe_vm_notifier_begin(xe, bound)) {
+			batch->num_fences = 0;
+			goto out;
+		}
+	}
+
 	for_each_tile(tile, xe, id)
 		if (xe_pt_zap_ptes(tile, vma))
 			tile_mask |= BIT(id);
 
 	xe_device_wmb(xe);
 
+	if (userptr)
+		xe_vm_notifier_end(xe, bound);
+
 	ret = xe_tlb_inval_range_tilemask_submit(xe, xe_vma_vm(vma)->usm.asid,
 						 xe_vma_start(vma), xe_vma_end(vma),
 						 tile_mask, batch);
 
+out:
+	if (bound)
+		drm_dev_exit(idx);
+
 	/* WRITE_ONCE pairs with READ_ONCE in xe_vm_has_valid_gpu_mapping() */
 	WRITE_ONCE(vma->tile_invalidated, vma->tile_mask);
 	return ret;
diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
index 45b5eb2db2ba..d78591db6546 100644
--- a/drivers/gpu/drm/xe/xe_vm.h
+++ b/drivers/gpu/drm/xe/xe_vm.h
@@ -255,6 +255,9 @@ struct dma_fence *xe_vm_range_rebind(struct xe_vm *vm,
 struct dma_fence *xe_vm_range_unbind(struct xe_vm *vm,
 				     struct xe_svm_range *range);
 
+bool xe_vm_notifier_begin(struct xe_device *xe, bool bound);
+void xe_vm_notifier_end(struct xe_device *xe, bool bound);
+
 int xe_vm_invalidate_vma(struct xe_vma *vma);
 
 int xe_vm_invalidate_vma_submit(struct xe_vma *vma, struct xe_tlb_inval_batch *batch);
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 946970236208..6b8495e27879 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -200,6 +200,8 @@ static void vram_fini(void *arg)
 
 	xe_assert(xe, !xe->mem.vram->mapping);
 
+	/* Finish late notifier writes before devres unmaps VRAM. */
+	guard(rwsem_write)(&xe->usm.lock);
 	for_each_tile(tile, xe, id) {
 		tile->mem.vram->mapping = NULL;
 		if (tile->mem.kernel_vram)
-- 
2.43.0

