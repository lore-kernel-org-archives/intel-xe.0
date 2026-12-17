Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AA4606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 09:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gcZsP9q5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2112410E9A8;
	Thu, 17 Dec 2026 09:07:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2BF710E9A8
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 09:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797498450; x=1829034450;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=PtXWQ1GjJVtSGgvt0rpOxbylbApuMrDv/pzVSqo5dSk=;
 b=gcZsP9q5i8bHnA4QSHvDtmEpq7cCXlOpznwnZSoozFlNDZFZGcICsyem
 s67uojTYLkvd90RIaLHw7/SHKp95YpIqrnJZUv+sqfJnggPXpq5iNP7Gz
 ZtAN/rOR0wnkmDRrIFYoRJBEdu4bd51gOXeVan8HiqCHE6195hBXF9WbX
 DqYEZlAlewTZy3qYgdrWi8GeLrgsk8c12sL02pXLukhSKf9XtWly6vSV8
 yQjrFnAbo8yGZjH05Pi7GY3j5rsGTzItT9XGzXx3HE6cHYLWQ38ER5XeP
 2x1lE8p9xmdLx1FJ1HEQABEOdUZsdGctbAJVSOlTrAxW2oJ4m2WPrRiIY Q==;
X-CSE-ConnectionGUID: cRo12fzkTG2VhslyBeARfA==
X-CSE-MsgGUID: XwB1bA6sQbaQD/Rf4lwsxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6509142"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6509142"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 01:07:27 -0800
X-CSE-ConnectionGUID: ScqM+mabSQS/SFpOIK+CUQ==
X-CSE-MsgGUID: mv96jD3AQaSXKj6vmU+nMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17540448"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 01:07:25 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: intel-xe@lists.freedesktop.org
Subject: [PATCH] CI_ONLY: wedge support
Date: Thu, 17 Dec 2026 14:37:04 +0530
Message-ID: <20261217090713.1931359-1-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=yes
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NAK

Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
---
 .../drm/i915/display/intel_display_driver.c   |   9 +
 .../drm/i915/display/intel_display_driver.h   |   1 +
 drivers/gpu/drm/xe/display/xe_display.c       | 111 +++++++++----
 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c      |   2 +-
 drivers/gpu/drm/xe/xe_bo.c                    |  82 ++++++++-
 drivers/gpu/drm/xe/xe_bo.h                    |   2 +-
 drivers/gpu/drm/xe/xe_bo_types.h              |   4 +
 drivers/gpu/drm/xe/xe_device.c                |  45 ++++-
 drivers/gpu/drm/xe/xe_device.h                |  43 +++++
 drivers/gpu/drm/xe/xe_device_types.h          |  20 +++
 drivers/gpu/drm/xe/xe_force_wake.c            |  11 ++
 drivers/gpu/drm/xe/xe_ggtt.c                  |  30 +++-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c           |  15 +-
 drivers/gpu/drm/xe/xe_guc_ct.c                |  17 +-
 drivers/gpu/drm/xe/xe_guc_submit.c            |  40 ++++-
 drivers/gpu/drm/xe/xe_guc_tlb_inval.c         |  30 ++--
 drivers/gpu/drm/xe/xe_heci_gsc.c              |  11 +-
 drivers/gpu/drm/xe/xe_heci_gsc.h              |   1 +
 drivers/gpu/drm/xe/xe_irq.c                   |  27 ++-
 drivers/gpu/drm/xe/xe_irq.h                   |   2 +-
 drivers/gpu/drm/xe/xe_pagefault.c             |  31 ++++
 drivers/gpu/drm/xe/xe_pci.c                   |  77 +++++++--
 drivers/gpu/drm/xe/xe_pci_error.c             |  44 +++--
 drivers/gpu/drm/xe/xe_pm.c                    |  24 ++-
 drivers/gpu/drm/xe/xe_svm.c                   |  37 ++++-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |   5 +
 drivers/gpu/drm/xe/xe_vm.c                    |  17 +-
 drivers/gpu/drm/xe/xe_wait_user_fence.c       |  11 +-
 drivers/gpu/drm/xe/xe_wedge.c                 | 155 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_wedge.h                 |  14 +-
 drivers/gpu/drm/xe/xe_wedge_types.h           |  35 +++-
 31 files changed, 784 insertions(+), 169 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
index c13471a5a10e7..ee6f716efd5bd 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.c
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
@@ -845,6 +845,15 @@ __intel_display_driver_resume(struct intel_display *display,
 	return ret;
 }
 
+/* Unregistering a suspended display abandons the saved configuration. */
+void intel_display_driver_discard_suspend_state(struct intel_display *display)
+{
+	struct drm_atomic_commit *state = fetch_and_zero(&display->restore.modeset_state);
+
+	if (state)
+		drm_atomic_commit_put(state);
+}
+
 void intel_display_driver_pm_resume(struct intel_display *display)
 {
 	struct drm_atomic_commit *state = display->restore.modeset_state;
diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.h b/drivers/gpu/drm/i915/display/intel_display_driver.h
index 6f04a92902fab..a7d24446a7dd5 100644
--- a/drivers/gpu/drm/i915/display/intel_display_driver.h
+++ b/drivers/gpu/drm/i915/display/intel_display_driver.h
@@ -31,6 +31,7 @@ int intel_display_driver_pm_suspend(struct intel_display *display);
 void intel_display_driver_pm_suspend_late(struct intel_display *display, bool s2idle);
 void intel_display_driver_pm_resume_early(struct intel_display *display);
 void intel_display_driver_pm_resume(struct intel_display *display);
+void intel_display_driver_discard_suspend_state(struct intel_display *display);
 
 void intel_display_driver_mmio_suspend_late(struct intel_display *display);
 void intel_display_driver_mmio_resume_early(struct intel_display *display);
diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
index 9469173bc8dab..f61855bd8c6b1 100644
--- a/drivers/gpu/drm/xe/display/xe_display.c
+++ b/drivers/gpu/drm/xe/display/xe_display.c
@@ -8,6 +8,7 @@
 
 #include <linux/acpi.h>
 
+#include <drm/drm_atomic_helper.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_managed.h>
 #include <drm/intel/display_member.h>
@@ -36,6 +37,7 @@
 #include "xe_module.h"
 #include "xe_panic.h"
 #include "xe_stolen.h"
+#include "xe_wedge.h"
 
 /* Ensure drm and display members are placed properly. */
 INTEL_DISPLAY_MEMBER_STATIC_ASSERT(struct xe_device, drm, display);
@@ -139,41 +141,71 @@ void xe_display_register(struct xe_device *xe)
 {
 	struct intel_display *display = xe->display;
 
-	if (!xe->info.probe_display)
+	if (!xe->info.probe_display || xe->display_state != XE_DISPLAY_UNREGISTERED)
+		return;
+
+	/* Probe owns display power until it enables the isolation worker. */
+	if (xe_wedged_permanent(xe)) {
+		drm_atomic_helper_shutdown(&xe->drm);
 		return;
+	}
 
 	intel_display_driver_register(display);
 	intel_display_driver_runtime_pm_enable(display);
+	xe->display_state = XE_DISPLAY_ACTIVE;
+}
+
+static void display_power_resume_early(struct xe_device *xe)
+{
+	if (!xe->display_pm_suspended_late)
+		return;
+
+	intel_display_driver_mmio_resume_early(xe->display);
+	intel_display_driver_pm_resume_early(xe->display);
+	xe->display_pm_suspended_late = false;
 }
 
 void xe_display_unregister(struct xe_device *xe)
 {
 	struct intel_display *display = xe->display;
 
-	if (!xe->info.probe_display)
+	if (xe->display_state == XE_DISPLAY_UNREGISTERED)
 		return;
 
-	intel_display_driver_runtime_pm_disable(display);
+	if (xe->display_state == XE_DISPLAY_SUSPENDED ||
+	    xe->display_state == XE_DISPLAY_D3COLD) {
+		/* Both paths hold POWER_DOMAIN_INIT after early resume. */
+		display_power_resume_early(xe);
+		if (xe->display_state == XE_DISPLAY_SUSPENDED)
+			intel_display_driver_discard_suspend_state(display);
+	} else if (xe->display_state == XE_DISPLAY_ACTIVE) {
+		intel_display_driver_runtime_pm_disable(display);
+	}
+
 	intel_display_driver_unregister(display);
+
+	xe->display_state = XE_DISPLAY_UNREGISTERED;
 }
 
 void xe_display_shutdown(struct xe_device *xe)
 {
 	struct intel_display *display = xe->display;
 
-	if (!xe->info.probe_display)
+	if (xe->display_state != XE_DISPLAY_ACTIVE)
 		return;
 
 	intel_display_driver_shutdown(display);
 
 	intel_opregion_suspend(display, PCI_D3cold);
+
+	xe->display_state = XE_DISPLAY_SHUTDOWN;
 }
 
 void xe_display_shutdown_late(struct xe_device *xe)
 {
 	struct intel_display *display = xe->display;
 
-	if (!xe->info.probe_display)
+	if (xe->display_state != XE_DISPLAY_SHUTDOWN)
 		return;
 
 	intel_display_driver_shutdown_late(display);
@@ -254,42 +286,48 @@ void xe_display_pm_suspend(struct xe_device *xe)
 	struct intel_display *display = xe->display;
 	bool s2idle = suspend_to_idle();
 
-	if (!xe->info.probe_display)
+	if (xe->display_state != XE_DISPLAY_ACTIVE)
 		return;
 
 	intel_display_driver_pm_suspend(display);
 
 	intel_opregion_suspend(display, s2idle ? PCI_D1 : PCI_D3cold);
+
+	xe->display_state = XE_DISPLAY_SUSPENDED;
 }
 
-void xe_display_pm_suspend_late(struct xe_device *xe)
+static void display_power_suspend_late(struct xe_device *xe)
 {
-	struct intel_display *display = xe->display;
-	bool s2idle = suspend_to_idle();
-
-	if (!xe->info.probe_display)
+	if (xe->display_pm_suspended_late)
 		return;
 
-	intel_display_driver_pm_suspend_late(display, s2idle);
-	intel_display_driver_mmio_suspend_late(display);
+	intel_display_driver_pm_suspend_late(xe->display, suspend_to_idle());
+	intel_display_driver_mmio_suspend_late(xe->display);
+	xe->display_pm_suspended_late = true;
+}
+
+void xe_display_pm_suspend_late(struct xe_device *xe)
+{
+	if (xe->display_state == XE_DISPLAY_SUSPENDED)
+		display_power_suspend_late(xe);
 }
 
 void xe_display_pm_resume_early(struct xe_device *xe)
 {
-	struct intel_display *display = xe->display;
+	struct xe_device_io io;
 
-	if (!xe->info.probe_display)
+	if (!xe->info.probe_display || xe_device_io_get(xe, &io))
 		return;
 
-	intel_display_driver_mmio_resume_early(display);
-	intel_display_driver_pm_resume_early(display);
+	display_power_resume_early(xe);
+	xe_device_io_put(&io);
 }
 
 void xe_display_pm_resume(struct xe_device *xe)
 {
 	struct intel_display *display = xe->display;
 
-	if (!xe->info.probe_display)
+	if (xe->display_state != XE_DISPLAY_SUSPENDED)
 		return;
 
 	intel_dmc_resume(display);
@@ -300,6 +338,8 @@ void xe_display_pm_resume(struct xe_device *xe)
 	intel_display_driver_init_hw(display);
 
 	intel_display_driver_pm_resume(display);
+
+	xe->display_state = XE_DISPLAY_ACTIVE;
 }
 
 static void xe_display_enable_d3cold(struct xe_device *xe)
@@ -314,6 +354,7 @@ static void xe_display_enable_d3cold(struct xe_device *xe)
 	 * properly.
 	 */
 	intel_display_driver_runtime_pm_disable(display);
+	xe->display_state = XE_DISPLAY_D3COLD;
 
 	intel_display_flush_cleanup_work(display);
 
@@ -347,6 +388,7 @@ static void xe_display_disable_d3cold(struct xe_device *xe)
 	intel_opregion_resume(display);
 
 	intel_display_driver_runtime_pm_enable(display);
+	xe->display_state = XE_DISPLAY_ACTIVE;
 }
 
 /* before irq suspend */
@@ -354,7 +396,7 @@ void xe_display_pm_runtime_suspend(struct xe_device *xe)
 {
 	struct intel_display *display = xe->display;
 
-	if (!xe->info.probe_display)
+	if (xe->display_state != XE_DISPLAY_ACTIVE)
 		return;
 
 	if (xe->d3cold.allowed) {
@@ -370,18 +412,18 @@ void xe_display_pm_runtime_suspend_late(struct xe_device *xe)
 {
 	struct intel_display *display = xe->display;
 
-	if (!xe->info.probe_display)
-		return;
-
-	if (xe->d3cold.allowed) {
-		xe_display_pm_suspend_late(xe);
+	if (xe->display_state == XE_DISPLAY_D3COLD) {
+		/* Runtime D3cold skips the system suspend path. */
+		display_power_suspend_late(xe);
 		/* Ensure the wakelock release work gets flushed */
 		intel_dmc_wl_flush_release_work(display);
 		return;
 	}
 
-	intel_display_driver_pm_runtime_suspend_late(display);
-	intel_display_driver_mmio_suspend_late(display);
+	if (xe->display_state == XE_DISPLAY_ACTIVE && !xe->d3cold.allowed) {
+		intel_display_driver_pm_runtime_suspend_late(display);
+		intel_display_driver_mmio_suspend_late(display);
+	}
 }
 
 /* before irq resume */
@@ -389,10 +431,7 @@ void xe_display_pm_runtime_resume_early(struct xe_device *xe)
 {
 	struct intel_display *display = xe->display;
 
-	if (!xe->info.probe_display)
-		return;
-
-	if (xe->d3cold.allowed)
+	if (xe->display_state != XE_DISPLAY_ACTIVE || xe->d3cold.allowed)
 		return;
 
 	intel_display_driver_mmio_resume_early(display);
@@ -402,17 +441,17 @@ void xe_display_pm_runtime_resume_early(struct xe_device *xe)
 /* after irq resume */
 void xe_display_pm_runtime_resume(struct xe_device *xe)
 {
-	struct intel_display *display = xe->display;
+	struct xe_device_io io;
 
-	if (!xe->info.probe_display)
+	if (!xe->info.probe_display || xe_device_io_get(xe, &io))
 		return;
 
-	if (xe->d3cold.allowed) {
+	if (xe->display_state == XE_DISPLAY_D3COLD)
 		xe_display_disable_d3cold(xe);
-		return;
-	}
+	else if (xe->display_state == XE_DISPLAY_ACTIVE && !xe->d3cold.allowed)
+		intel_display_driver_pm_runtime_resume(xe->display);
 
-	intel_display_driver_pm_runtime_resume(display);
+	xe_device_io_put(&io);
 }
 
 
diff --git a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
index 090b7dd88888b..1733f06c132e5 100644
--- a/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c
@@ -48,7 +48,7 @@ static struct xe_ggtt *ggtt_test_create(struct kunit *test, u64 full_size,
 
 static void ggtt_test_remove_node(void *data)
 {
-	ggtt_node_remove(data);
+	__ggtt_node_remove(data, false);
 }
 
 /*
diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe1..3fb96474f93a8 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -6,6 +6,7 @@
 #include "xe_bo.h"
 
 #include <linux/dma-buf.h>
+#include <linux/fs.h>
 #include <linux/nodemask.h>
 #include <linux/nospec.h>
 
@@ -2030,6 +2031,7 @@ static int xe_ttm_access_memory(struct ttm_buffer_object *ttm_bo,
 {
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
+	struct xe_device_io io;
 	struct iosys_map vmap;
 	struct xe_res_cursor cursor;
 	struct xe_vram_region *vram;
@@ -2042,6 +2044,10 @@ static int xe_ttm_access_memory(struct ttm_buffer_object *ttm_bo,
 	if (!mem_type_is_vram(ttm_bo->resource->mem_type))
 		return -EIO;
 
+	err = xe_device_io_get(xe, &io);
+	if (err)
+		return err == -ECANCELED && xe_wedged_permanent(xe) ? -EIO : err;
+
 	if (!xe_bo_is_visible_vram(bo) || len >= SZ_16K) {
 		struct xe_migrate *migrate =
 			mem_type_to_migrate(xe, ttm_bo->resource->mem_type);
@@ -2074,6 +2080,7 @@ static int xe_ttm_access_memory(struct ttm_buffer_object *ttm_bo,
 	} while (bytes_left);
 
 out:
+	xe_device_io_put(&io);
 	return err ?: len;
 }
 
@@ -2128,6 +2135,9 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
 		list_del(&bo->vram_userfault_link);
 	mutex_unlock(&xe->mem_access.vram_userfault.lock);
 
+	if (bo->wedged_dummy_page)
+		__free_page(bo->wedged_dummy_page);
+
 	kfree(bo);
 }
 
@@ -2201,6 +2211,10 @@ static int xe_bo_fault_migrate(struct xe_bo *bo, struct ttm_operation_ctx *ctx,
 	struct ttm_buffer_object *tbo = &bo->ttm;
 	int err = 0;
 
+	/* The fault may have slept on the BO reservation. */
+	if (xe_wedged(xe_bo_device(bo)))
+		return -EAGAIN;
+
 	if (ttm_manager_type(tbo->bdev, tbo->resource->mem_type)->use_tt) {
 		err = xe_bo_wait_usage_kernel(bo, ctx);
 		if (!err)
@@ -2216,8 +2230,13 @@ static int xe_bo_fault_migrate(struct xe_bo *bo, struct ttm_operation_ctx *ctx,
 /* Call into TTM to populate PTEs, and register bo for PTE removal on runtime suspend. */
 static vm_fault_t __xe_bo_cpu_fault(struct vm_fault *vmf, struct xe_device *xe, struct xe_bo *bo)
 {
+	struct xe_device_io io;
 	vm_fault_t ret;
 
+	/* Retry through the dummy path if reset started during the wait. */
+	if (xe_wedged(xe) || xe_device_io_get(xe, &io))
+		return VM_FAULT_NOPAGE;
+
 	trace_xe_bo_cpu_fault(bo);
 
 	ret = ttm_bo_vm_fault_reserved(vmf, vmf->vma->vm_page_prot,
@@ -2237,6 +2256,7 @@ static vm_fault_t __xe_bo_cpu_fault(struct vm_fault *vmf, struct xe_device *xe,
 		mutex_unlock(&xe->mem_access.vram_userfault.lock);
 	}
 
+	xe_device_io_put(&io);
 	return ret;
 }
 
@@ -2323,6 +2343,26 @@ static vm_fault_t xe_bo_cpu_fault_fastpath(struct vm_fault *vmf, struct xe_devic
 	return ret;
 }
 
+static vm_fault_t xe_bo_vm_dummy_page(struct vm_fault *vmf, struct xe_bo *bo)
+{
+	struct page *page = READ_ONCE(bo->wedged_dummy_page);
+
+	if (!page) {
+		struct page *new = alloc_page(GFP_KERNEL | __GFP_ZERO);
+
+		if (new && cmpxchg(&bo->wedged_dummy_page, NULL, new))
+			__free_page(new);
+
+		/* Another fault may have installed the page even if allocation failed. */
+		page = READ_ONCE(bo->wedged_dummy_page);
+		if (!page)
+			return VM_FAULT_OOM;
+	}
+
+	/* All offsets of this BO alias the same page until the PTEs are zapped. */
+	return vmf_insert_pfn(vmf->vma, vmf->address, page_to_pfn(page));
+}
+
 static vm_fault_t xe_bo_cpu_fault(struct vm_fault *vmf)
 {
 	struct ttm_buffer_object *tbo = vmf->vma->vm_private_data;
@@ -2337,8 +2377,21 @@ static vm_fault_t xe_bo_cpu_fault(struct vm_fault *vmf)
 	int err = 0;
 	int idx;
 
-	if (xe_wedged(xe) || !drm_dev_enter(&xe->drm, &idx))
-		return ttm_bo_vm_dummy_page(vmf, vmf->vma->vm_page_prot);
+	if (xe_wedged(xe)) {
+		struct address_space *mapping = ddev->anon_inode->i_mapping;
+
+		/* Serialize temporary dummy PTEs with xe_pci_reset_done(). */
+		filemap_invalidate_lock_shared(mapping);
+		if (xe_wedged(xe)) {
+			ret = xe_bo_vm_dummy_page(vmf, bo);
+			filemap_invalidate_unlock_shared(mapping);
+			return ret;
+		}
+		filemap_invalidate_unlock_shared(mapping);
+	}
+
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return xe_bo_vm_dummy_page(vmf, bo);
 
 	ret = xe_bo_cpu_fault_fastpath(vmf, xe, bo, needs_rpm);
 	if (ret != VM_FAULT_RETRY)
@@ -2444,8 +2497,15 @@ static int xe_bo_vm_access(struct vm_area_struct *vma, unsigned long addr,
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
-	scoped_guard(xe_pm_runtime, xe)
+	/* TTM may sleep on the BO reservation before xe_ttm_access_memory(). */
+	if (xe_device_io_blocked(xe)) {
+		ret = xe_wedged_permanent(xe) ? -EIO : -ECANCELED;
+	} else if (xe_pm_runtime_resume_and_get(xe)) {
 		ret = ttm_bo_vm_access(vma, addr, buf, len, write);
+		xe_pm_runtime_put(xe);
+	} else {
+		ret = -EIO;
+	}
 
 	drm_dev_exit(idx);
 	return ret;
@@ -2639,6 +2699,7 @@ struct xe_bo *xe_bo_init_locked(struct xe_device *xe, struct xe_bo *bo,
 			return bo;
 	}
 
+	bo->wedged_dummy_page = NULL;
 	bo->ccs_cleared = false;
 	bo->tile = tile;
 	bo->flags = flags;
@@ -4339,14 +4400,17 @@ int xe_bo_dumb_create(struct drm_file *file_priv,
 	return err;
 }
 
-void xe_bo_runtime_pm_release_mmap_offset(struct xe_bo *bo)
+void xe_bo_revoke_vram_mmaps(struct xe_device *xe)
 {
-	struct ttm_buffer_object *tbo = &bo->ttm;
-	struct ttm_device *bdev = tbo->bdev;
-
-	drm_vma_node_unmap(&tbo->base.vma_node, bdev->dev_mapping);
+	struct xe_bo *bo, *next;
 
-	list_del_init(&bo->vram_userfault_link);
+	/* BO moves and destruction remove entries under the same lock. */
+	guard(mutex)(&xe->mem_access.vram_userfault.lock);
+	list_for_each_entry_safe(bo, next, &xe->mem_access.vram_userfault.list,
+				 vram_userfault_link) {
+		drm_vma_node_unmap(&bo->ttm.base.vma_node, bo->ttm.bdev->dev_mapping);
+		list_del_init(&bo->vram_userfault_link);
+	}
 }
 
 #if IS_ENABLED(CONFIG_DEBUG_FS)
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 6a1ae07d29042..f7b8d123ece2f 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -453,7 +453,7 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
 			struct drm_file *file);
 int xe_gem_mmap_offset_ioctl(struct drm_device *dev, void *data,
 			     struct drm_file *file);
-void xe_bo_runtime_pm_release_mmap_offset(struct xe_bo *bo);
+void xe_bo_revoke_vram_mmaps(struct xe_device *xe);
 
 int xe_bo_dumb_create(struct drm_file *file_priv,
 		      struct drm_device *dev,
diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_types.h
index beae25d3ad4be..7dac2662baa86 100644
--- a/drivers/gpu/drm/xe/xe_bo_types.h
+++ b/drivers/gpu/drm/xe/xe_bo_types.h
@@ -21,6 +21,7 @@ struct xe_device;
 struct xe_mem_pool_node;
 struct xe_vm;
 struct xe_exec_queue;
+struct page;
 
 #define XE_BO_MAX_PLACEMENTS	3
 
@@ -126,6 +127,9 @@ struct xe_bo {
 	/** @vram_userfault_link: Link into @mem_access.vram_userfault.list */
 	struct list_head vram_userfault_link;
 
+	/** @wedged_dummy_page: Zeroed page used for faults after device wedge */
+	struct page *wedged_dummy_page;
+
 	/**
 	 * @min_align: minimum alignment needed for this BO if different
 	 * from default
diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index d1a6ed2d1500c..5974a7266275a 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -238,13 +238,18 @@ static const struct drm_ioctl_desc xe_ioctls[] = {
 			  DRM_RENDER_ALLOW),
 };
 
+void xe_device_io_drain(struct xe_device *xe)
+{
+	synchronize_srcu(&xe->io_srcu);
+}
+
 static long xe_drm_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct drm_file *file_priv = file->private_data;
 	struct xe_device *xe = to_xe_device(file_priv->minor->dev);
 	long ret;
 
-	if (xe_wedged(xe))
+	if (xe_wedged(xe) || xe_device_io_blocked(xe))
 		return -ECANCELED;
 
 	ACQUIRE(xe_pm_runtime_ioctl, pm)(xe);
@@ -262,7 +267,7 @@ static long xe_drm_compat_ioctl(struct file *file, unsigned int cmd, unsigned lo
 	struct xe_device *xe = to_xe_device(file_priv->minor->dev);
 	long ret;
 
-	if (xe_wedged(xe))
+	if (xe_wedged(xe) || xe_device_io_blocked(xe))
 		return -ECANCELED;
 
 	ACQUIRE(xe_pm_runtime_ioctl, pm)(xe);
@@ -463,6 +468,11 @@ static void xe_device_parse_modparam(struct xe_device *xe)
 		xe->info.num_pf_work = XE_PAGEFAULT_WORK_MAX;
 }
 
+static void xe_device_io_fini(struct drm_device *drm, void *arg)
+{
+	cleanup_srcu_struct(&to_xe_device(drm)->io_srcu);
+}
+
 /**
  * xe_device_init_early() - Initialize a new &xe_device instance
  * @xe: the &xe_device to initialize
@@ -473,6 +483,15 @@ int xe_device_init_early(struct xe_device *xe)
 {
 	int err;
 
+	/* Keep the I/O domain alive through workqueue and TTM teardown. */
+	err = init_srcu_struct(&xe->io_srcu);
+	if (err)
+		return err;
+
+	err = drmm_add_action_or_reset(&xe->drm, xe_device_io_fini, NULL);
+	if (err)
+		return err;
+
 	err = ttm_device_init(&xe->ttm, &xe_ttm_funcs, xe->drm.dev,
 			      xe->drm.anon_inode->i_mapping,
 			      xe->drm.vma_offset_manager,
@@ -1139,6 +1158,7 @@ int xe_device_probe(struct xe_device *xe)
 	xe_vsec_remove(xe);
 err_unregister_drm:
 	drm_dev_unplug(&xe->drm);
+	wake_up_all(&xe->ufence_wq);
 	xe_device_force_wake_stop(xe);
 
 	return err;
@@ -1152,6 +1172,7 @@ void xe_device_remove(struct xe_device *xe)
 	xe_vsec_remove(xe);
 
 	drm_dev_unplug(&xe->drm);
+	wake_up_all(&xe->ufence_wq);
 	xe_device_force_wake_stop(xe);
 
 	xe_bo_pci_dev_remove_all(xe);
@@ -1164,6 +1185,9 @@ void xe_device_shutdown(struct xe_device *xe)
 
 	drm_dbg(&xe->drm, "Shutting down device\n");
 
+	if (!xe_survivability_mode_is_boot_enabled(xe))
+		xe_wedge_stop(xe);
+
 	xe_hwmon_unregister(xe);
 
 	xe_display_shutdown(xe);
@@ -1495,6 +1519,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
  */
 int xe_device_resume(struct xe_device *xe, bool flr)
 {
+	unsigned long resumed_gt_mask = 0;
 	struct xe_tile *tile;
 	struct xe_gt *gt;
 	u8 id;
@@ -1547,18 +1572,32 @@ int xe_device_resume(struct xe_device *xe, bool flr)
 
 	xe_sysctrl_pm_resume(xe);
 
-	xe_irq_resume(xe);
+	/* GT and display resume both require interrupts. */
+	err = xe_irq_resume(xe);
+	if (err)
+		return err;
 
 	for_each_gt(gt, xe, id) {
 		err = xe_gt_resume(gt);
 		if (err)
 			break;
+		resumed_gt_mask |= BIT(id);
 	}
 
 	if (flr) {
 		if (err)
 			return err;
 	} else {
+		/*
+		 * Release deferred recovery before late BO restore can wait
+		 * on a migration fence. Only reset GuCs on GTs that
+		 * completed resume.
+		 */
+		xe_wedge_resume(xe, err ? XE_WEDGE_PM_PCI_ONLY : XE_WEDGE_PM_ACTIVE,
+				resumed_gt_mask);
+		if (xe_wedged_permanent(xe))
+			return err ?: -ECANCELED;
+
 		/*
 		 * Try to bring up display before bailing from GT resume failure,
 		 * so we don't leave the user clueless with a blank screen.
diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_device.h
index 6b1e48369bdd5..f9b967c4bbc3f 100644
--- a/drivers/gpu/drm/xe/xe_device.h
+++ b/drivers/gpu/drm/xe/xe_device.h
@@ -6,11 +6,13 @@
 #ifndef _XE_DEVICE_H_
 #define _XE_DEVICE_H_
 
+#include <drm/drm_drv.h>
 #include <drm/drm_util.h>
 
 #include "xe_device_types.h"
 #include "xe_gt_types.h"
 #include "xe_sriov.h"
+#include "xe_wedge.h"
 
 struct xe_vm;
 
@@ -205,6 +207,47 @@ static inline void xe_device_clear_in_reset(struct xe_device *xe)
 	atomic_set(&xe->in_reset, 0);
 }
 
+struct xe_device_io {
+	struct srcu_struct *srcu;
+	int drm_idx;
+	int xe_idx;
+};
+
+static inline void xe_device_io_put(struct xe_device_io *io)
+{
+	srcu_read_unlock(io->srcu, io->xe_idx);
+	drm_dev_exit(io->drm_idx);
+}
+
+/**
+ * xe_device_io_get - Enter a device access critical section
+ * @xe: Xe device
+ * @io: Reader state to pass to xe_device_io_put() on success
+ *
+ * DRM protects against unplug. AER and permanent wedge isolation only
+ * wait for this device's I/O readers. Check the state after entering both.
+ * Keep userspace copies and waits for external fences outside this scope.
+ *
+ * Return: 0 on success, -ENODEV after unplug, or -ECANCELED when
+ * device I/O is blocked.
+ */
+static inline int xe_device_io_get(struct xe_device *xe, struct xe_device_io *io)
+{
+	if (!drm_dev_enter(&xe->drm, &io->drm_idx))
+		return -ENODEV;
+
+	io->srcu = &xe->io_srcu;
+	io->xe_idx = srcu_read_lock(io->srcu);
+	if (xe_device_io_blocked(xe)) {
+		xe_device_io_put(io);
+		return -ECANCELED;
+	}
+
+	return 0;
+}
+
+void xe_device_io_drain(struct xe_device *xe);
+
 u32 xe_device_ccs_bytes(struct xe_device *xe, u64 size);
 
 void xe_device_snapshot_print(struct xe_device *xe, struct drm_printer *p);
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index b1674a9e6c8c2..e67f7473de4aa 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -6,7 +6,9 @@
 #ifndef _XE_DEVICE_TYPES_H_
 #define _XE_DEVICE_TYPES_H_
 
+#include <linux/mutex.h>
 #include <linux/pci.h>
+#include <linux/srcu.h>
 #include <linux/workqueue.h>
 
 #include <drm/drm_device.h>
@@ -99,6 +101,16 @@ struct xe_device {
 #if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
 	/** @display: display device data, must be placed after drm device member */
 	struct intel_display *display;
+	/** @display_state: Registration and power state of the display. */
+	enum {
+		XE_DISPLAY_UNREGISTERED,
+		XE_DISPLAY_ACTIVE,
+		XE_DISPLAY_SUSPENDED,
+		XE_DISPLAY_D3COLD,
+		XE_DISPLAY_SHUTDOWN,
+	} display_state;
+	/** @display_pm_suspended_late: Display power domains need early resume. */
+	bool display_pm_suspended_late;
 #endif
 
 	/** @devcoredump: device coredump */
@@ -278,6 +290,9 @@ struct xe_device {
 		/** @irq.lock: lock for processing irq's on this device */
 		spinlock_t lock;
 
+		/** @irq.state_lock: Protects suspend and resume IRQ state updates */
+		struct mutex state_lock;
+
 		/** @irq.enabled: interrupts enabled on this device */
 		atomic_t enabled;
 
@@ -376,6 +391,9 @@ struct xe_device {
 		} late;
 	} pinned;
 
+	/** @io_srcu: I/O readers drained by AER and permanent wedge isolation. */
+	struct srcu_struct io_srcu;
+
 	/** @ufence_wq: user fence wait queue */
 	wait_queue_head_t ufence_wq;
 
@@ -492,6 +510,8 @@ struct xe_device {
 
 	/** @pm_notifier: Our PM notifier to perform actions in response to various PM events. */
 	struct notifier_block pm_notifier;
+	/** @pm_notifier_active: PM notifier prepare work was performed */
+	bool pm_notifier_active;
 	/** @pm_block: Completion to block validating tasks on suspend / hibernate prepare */
 	struct completion pm_block;
 	/** @rebind_resume_list: List of wq items to kick on resume. */
diff --git a/drivers/gpu/drm/xe/xe_force_wake.c b/drivers/gpu/drm/xe/xe_force_wake.c
index 893d73ba834de..b4655e57fc85e 100644
--- a/drivers/gpu/drm/xe/xe_force_wake.c
+++ b/drivers/gpu/drm/xe/xe_force_wake.c
@@ -7,6 +7,7 @@
 
 #include <drm/drm_util.h>
 #include <linux/device.h>
+#include <linux/pci.h>
 #include <linux/pm_runtime.h>
 #include <linux/workqueue.h>
 
@@ -262,11 +263,21 @@ static unsigned int xe_force_wake_sleep_locked(struct xe_force_wake *fw,
 					       unsigned int mask)
 {
 	struct xe_gt *gt = fw->gt;
+	struct device *dev = gt_to_xe(gt)->drm.dev;
 	struct xe_force_wake_domain *domain;
 	unsigned int tmp, ack_fail = 0;
 
 	lockdep_assert_held(&fw->lock);
 
+	/*
+	 * A frozen PCI channel cannot acknowledge sleep requests. Drop
+	 * the unreferenced domains without touching the registers.
+	 */
+	if (dev_is_pci(dev) && pci_channel_offline(to_pci_dev(dev))) {
+		fw->awake_domains &= ~mask;
+		return 0;
+	}
+
 	for_each_fw_domain_masked(domain, mask, fw, tmp)
 		domain_sleep(gt, domain);
 
diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index 065247ed358b6..60114c0588ecc 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -21,6 +21,7 @@
 #include "regs/xe_regs.h"
 #include "xe_assert.h"
 #include "xe_bo.h"
+#include "xe_device.h"
 #include "xe_gt.h"
 #include "xe_gt_printk.h"
 #include "xe_gt_types.h"
@@ -881,13 +882,13 @@ static void ggtt_node_fini(struct xe_ggtt_node *node)
 	kfree(node);
 }
 
-static void ggtt_node_remove(struct xe_ggtt_node *node)
+static void __ggtt_node_remove(struct xe_ggtt_node *node, bool clear_hw)
 {
 	struct xe_ggtt *ggtt = node->ggtt;
 	bool bound;
 
 	mutex_lock(&ggtt->lock);
-	bound = ggtt->flags & XE_GGTT_FLAGS_ONLINE;
+	bound = clear_hw && (ggtt->flags & XE_GGTT_FLAGS_ONLINE);
 	if (bound) {
 		xe_ggtt_clear(ggtt, xe_ggtt_node_addr(node), xe_ggtt_node_size(node));
 		/* Return a released VF range's low-4MB PTEs to the PF dummy page */
@@ -907,14 +908,31 @@ static void ggtt_node_remove(struct xe_ggtt_node *node)
 	ggtt_node_fini(node);
 }
 
+static void ggtt_node_remove(struct xe_ggtt_node *node, bool resume)
+{
+	struct xe_device *xe = tile_to_xe(node->ggtt->tile);
+	struct xe_device_io io;
+
+	if (xe_device_io_get(xe, &io)) {
+		__ggtt_node_remove(node, false);
+		return;
+	}
+
+	if (resume) {
+		scoped_guard(xe_pm_runtime, xe)
+			__ggtt_node_remove(node, true);
+	} else {
+		__ggtt_node_remove(node, true);
+	}
+	xe_device_io_put(&io);
+}
+
 static void ggtt_node_remove_work_func(struct work_struct *work)
 {
 	struct xe_ggtt_node *node = container_of(work, typeof(*node),
 						 delayed_removal_work);
-	struct xe_device *xe = tile_to_xe(node->ggtt->tile);
 
-	guard(xe_pm_runtime)(xe);
-	ggtt_node_remove(node);
+	ggtt_node_remove(node, true);
 }
 
 /**
@@ -936,7 +954,7 @@ void xe_ggtt_node_remove(struct xe_ggtt_node *node, bool invalidate)
 	node->invalidate_on_remove = invalidate;
 
 	if (xe_pm_runtime_get_if_active(xe)) {
-		ggtt_node_remove(node);
+		ggtt_node_remove(node, false);
 		xe_pm_runtime_put(xe);
 	} else {
 		queue_work(ggtt->wq, &node->delayed_removal_work);
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index f28af714e7849..3e923e139fa96 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -1412,8 +1412,10 @@ static int vf_post_migration_fixups(struct xe_gt *gt)
 	return 0;
 }
 
-static void vf_post_migration_rearm(struct xe_gt *gt)
+static int vf_post_migration_rearm(struct xe_gt *gt)
 {
+	int err;
+
 	VF_MIGRATION_INJECT_WAIT(gt, RESTART_JOBS);
 
 	/*
@@ -1421,10 +1423,14 @@ static void vf_post_migration_rearm(struct xe_gt *gt)
 	 * must be working at this point, since the recovery did started,
 	 * but the rest was not enabled using the procedure from spec.
 	 */
-	xe_irq_resume(gt_to_xe(gt));
+	err = xe_irq_resume(gt_to_xe(gt));
+	if (err)
+		return err;
 
 	xe_guc_ct_restart(&gt->uc.guc.ct);
 	xe_guc_submit_unpause_prepare_vf(&gt->uc.guc);
+
+	return 0;
 }
 
 static void vf_post_migration_kickstart(struct xe_gt *gt)
@@ -1514,7 +1520,10 @@ static void vf_post_migration_recovery(struct xe_gt *gt)
 		goto fail;
 
 	vf_post_migration_mark_fixups_done(gt);
-	vf_post_migration_rearm(gt);
+
+	err = vf_post_migration_rearm(gt);
+	if (err)
+		goto fail;
 
 	err = vf_post_migration_resfix_done(gt, marker);
 	if (err) {
diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
index 121955ac4abf9..c8ad5fb96bdc1 100644
--- a/drivers/gpu/drm/xe/xe_guc_ct.c
+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
@@ -1162,8 +1162,8 @@ static int __guc_ct_send_locked(struct xe_guc_ct *ct, const u32 *action,
 	xe_gt_assert(gt, g2h_len || !num_g2h);
 	lockdep_assert_held(&ct->lock);
 
-	if (xe_wedged_permanent(ct_to_xe(ct))) {
-		ret = -ENOTRECOVERABLE;
+	if (xe_device_io_blocked(ct_to_xe(ct))) {
+		ret = xe_wedged_permanent(ct_to_xe(ct)) ? -ENOTRECOVERABLE : -ECANCELED;
 		goto out;
 	}
 
@@ -1283,7 +1283,7 @@ static bool guc_ct_send_wait_for_retry(struct xe_guc_ct *ct, u32 len,
 
 		ret = dequeue_one_g2h(ct);
 		if (ret < 0) {
-			if (ret != -ECANCELED)
+			if (ret != -ECANCELED && ret != -ENOTRECOVERABLE)
 				xe_gt_err(ct_to_gt(ct), "CTB receive failed (%pe)\n",
 					  ERR_PTR(ret));
 			return false;
@@ -1320,6 +1320,10 @@ static int guc_ct_send_locked(struct xe_guc_ct *ct, const u32 *action, u32 len,
 	return ret;
 
 broken:
+	/* A stopped device cannot return credits. */
+	if (xe_device_io_blocked(ct_to_xe(ct)))
+		return xe_wedged_permanent(ct_to_xe(ct)) ? -ENOTRECOVERABLE : -ECANCELED;
+
 	xe_log_err(gt, GUC, -EDEADLK, "CT: No forward progress on H2G\n");
 	CT_DEAD(ct, &ct->ctbs.h2g, DEADLOCK);
 
@@ -1457,6 +1461,9 @@ void xe_guc_ct_send_flush(struct xe_guc_ct *ct)
 
 	lockdep_assert_held(&ct->lock);
 
+	if (xe_device_io_blocked(xe) || !xe_guc_ct_enabled(ct))
+		return;
+
 	xe_device_wmb(xe);
 	desc_write(xe, h2g, tail, h2g->info.tail);
 	xe_guc_notify(ct_to_guc(ct));
@@ -1940,8 +1947,8 @@ static int g2h_read(struct xe_guc_ct *ct, u32 *msg, bool fast_path)
 	lockdep_assert_held(&ct->fast_lock);
 
 	/* Keep in sync with g2h_err_is_fatal() */
-	if (xe_wedged_permanent(xe))
-		return -ENOTRECOVERABLE;
+	if (xe_device_io_blocked(xe))
+		return xe_wedged_permanent(xe) ? -ENOTRECOVERABLE : -ECANCELED;
 
 	if (ct->state == XE_GUC_CT_STATE_DISABLED)
 		return -ENODEV;
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index a92d990261917..6f5c1c0ee8714 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1317,14 +1317,22 @@ guc_exec_queue_run_job(struct drm_sched_job *drm_job)
 	trace_xe_sched_job_run(job);
 
 	if (is_pt_job(job)) {
+		struct xe_device *xe = guc_to_xe(guc);
+		struct xe_device_io io;
+		int err;
+
 		xe_gt_assert(guc_to_gt(guc), !exec_queue_registered(q));
 
-		run_pt_job(guc_to_xe(guc), job,
-			   killed_or_banned_or_wedged_or_error);
-		put_pt_job(guc_to_xe(guc), job);
+		/* The caller may have stopped waiting for this bind. */
+		err = xe_device_io_get(xe, &io);
+		if (!err) {
+			run_pt_job(xe, job, killed_or_banned_or_wedged_or_error);
+			xe_device_io_put(&io);
+		}
+		put_pt_job(xe, job);
 		dma_fence_put(job->fence);	/* Drop ref from xe_sched_job_arm */
 
-		return NULL;
+		return err ? ERR_PTR(err) : NULL;
 	} else if (!killed_or_banned_or_wedged_or_error) {
 		if (xe_exec_queue_is_multi_queue_secondary(q)) {
 			struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
@@ -1439,6 +1447,16 @@ void xe_guc_submit_wedge(struct xe_guc *guc)
 	if (!guc->submission_state.initialized)
 		return;
 
+	/*
+	 * System suspend stopped submission. Do not reset a GuC that
+	 * failed to resume or whose restart was skipped.
+	 */
+	if (xe_wedged_permanent(xe) && xe->wedged.pm_state != XE_WEDGE_PM_ACTIVE &&
+	    !(xe->wedged.resumed_gt_mask & BIT(guc_to_gt(guc)->info.id))) {
+		xe_guc_submit_pause_abort(guc);
+		return;
+	}
+
 	if (xe_wedge_mode_is_no_reset(xe)) {
 		mutex_lock(&guc->submission_state.lock);
 		xa_for_each(&guc->submission_state.exec_queue_lookup, index, q)
@@ -1765,7 +1783,7 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 			       xe_sched_job_seqno(job), xe_sched_job_lrc_seqno(job),
 			       q->guc->id, q->flags);
 
-	if (!wedged) {
+	if (!wedged && !xe_wedged_permanent(xe)) {
 		if (timeout_needs_gt_reset(q, job, skip_timeout_check)) {
 			if (!xe_sched_invalidate_job(job, 2)) {
 				clear_exec_queue_banned(q);
@@ -2224,6 +2242,12 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
 	q->entity = &ge->entity;
 
 	mutex_lock(&guc->submission_state.lock);
+	if (xe_device_io_blocked(guc_to_xe(guc))) {
+		mutex_unlock(&guc->submission_state.lock);
+		err = -ECANCELED;
+		goto err_entity;
+	}
+
 	if (xe_guc_read_stopped(guc) || vf_recovery(guc))
 		xe_sched_stop(sched);
 	publish_guc_id(guc, q);
@@ -2251,6 +2275,9 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
 
 	return 0;
 
+err_entity:
+	q->entity = NULL;
+	xe_sched_entity_fini(&ge->entity);
 err_sched:
 	xe_sched_fini(&ge->sched);
 err_release_id:
@@ -3363,8 +3390,9 @@ void xe_guc_submit_pause_abort(struct xe_guc *guc)
 		if (q->guc->id != index)
 			continue;
 
-		xe_sched_submission_start(sched);
+		/* A restarted scheduler must never submit a paused job. */
 		guc_exec_queue_kill(q);
+		xe_sched_submission_start(sched);
 	}
 	mutex_unlock(&guc->submission_state.lock);
 }
diff --git a/drivers/gpu/drm/xe/xe_guc_tlb_inval.c b/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
index 7460e6b531936..6f9aa358acf3c 100644
--- a/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
@@ -44,7 +44,7 @@ static int send_tlb_inval(struct xe_guc *guc, const u32 *action, int len)
 	 * with all TLBs invalid before the CT is enabled again, so there is
 	 * nothing left to invalidate. Report it as cancelled, like a stopped CT.
 	 */
-	if (ret == -ENODEV)
+	if (ret == -ENODEV || ret == -ENOTRECOVERABLE)
 		return -ECANCELED;
 
 	return ret;
@@ -90,20 +90,30 @@ static int send_tlb_inval_ggtt(struct xe_tlb_inval *tlb_inval, u32 seqno)
 		return send_tlb_inval(guc, action, ARRAY_SIZE(action));
 	} else if (xe_device_uc_enabled(xe) && !xe_wedged(xe)) {
 		struct xe_mmio *mmio = &gt->mmio;
+		struct xe_device_io io;
 
 		if (IS_SRIOV_VF(xe))
 			return -ECANCELED;
 
-		CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_GT);
-		if (xe->info.platform == XE_PVC || GRAPHICS_VER(xe) >= 20) {
-			xe_mmio_write32(mmio, PVC_GUC_TLB_INV_DESC1,
-					PVC_GUC_TLB_INV_DESC1_INVALIDATE);
-			xe_mmio_write32(mmio, PVC_GUC_TLB_INV_DESC0,
-					PVC_GUC_TLB_INV_DESC0_VALID);
-		} else {
-			xe_mmio_write32(mmio, GUC_TLB_INV_CR,
-					GUC_TLB_INV_CR_INVALIDATE);
+		if (xe_device_io_get(xe, &io))
+			return -ECANCELED;
+
+		xe_with_force_wake(fw_ref, gt_to_fw(gt), XE_FW_GT) {
+			if (!fw_ref.domains)
+				break;
+
+			if (xe->info.platform == XE_PVC || GRAPHICS_VER(xe) >= 20) {
+				xe_mmio_write32(mmio, PVC_GUC_TLB_INV_DESC1,
+						PVC_GUC_TLB_INV_DESC1_INVALIDATE);
+				xe_mmio_write32(mmio, PVC_GUC_TLB_INV_DESC0,
+						PVC_GUC_TLB_INV_DESC0_VALID);
+			} else {
+				xe_mmio_write32(mmio, GUC_TLB_INV_CR,
+						GUC_TLB_INV_CR_INVALIDATE);
+			}
 		}
+
+		xe_device_io_put(&io);
 	}
 
 	return -ECANCELED;
diff --git a/drivers/gpu/drm/xe/xe_heci_gsc.c b/drivers/gpu/drm/xe/xe_heci_gsc.c
index 5af8903e10af2..aac16e55232a0 100644
--- a/drivers/gpu/drm/xe/xe_heci_gsc.c
+++ b/drivers/gpu/drm/xe/xe_heci_gsc.c
@@ -87,10 +87,8 @@ static void heci_gsc_release_dev(struct device *dev)
 	kfree(adev);
 }
 
-static void xe_heci_gsc_fini(void *arg)
+void xe_heci_gsc_remove_device(struct xe_heci_gsc *heci_gsc)
 {
-	struct xe_heci_gsc *heci_gsc = arg;
-
 	if (heci_gsc->adev) {
 		struct auxiliary_device *aux_dev = &heci_gsc->adev->aux_dev;
 
@@ -98,6 +96,13 @@ static void xe_heci_gsc_fini(void *arg)
 		auxiliary_device_uninit(aux_dev);
 		heci_gsc->adev = NULL;
 	}
+}
+
+static void xe_heci_gsc_fini(void *arg)
+{
+	struct xe_heci_gsc *heci_gsc = arg;
+
+	xe_heci_gsc_remove_device(heci_gsc);
 
 	if (heci_gsc->irq >= 0)
 		irq_free_desc(heci_gsc->irq);
diff --git a/drivers/gpu/drm/xe/xe_heci_gsc.h b/drivers/gpu/drm/xe/xe_heci_gsc.h
index a76f4122b7788..dd6c3aaeadef8 100644
--- a/drivers/gpu/drm/xe/xe_heci_gsc.h
+++ b/drivers/gpu/drm/xe/xe_heci_gsc.h
@@ -34,6 +34,7 @@ struct xe_heci_gsc {
 };
 
 int xe_heci_gsc_init(struct xe_device *xe);
+void xe_heci_gsc_remove_device(struct xe_heci_gsc *heci_gsc);
 void xe_heci_gsc_irq_handler(struct xe_device *xe, u32 iir);
 void xe_heci_csc_irq_handler(struct xe_device *xe, u32 iir);
 
diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index 187140965e93f..4363e48ee9382 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -26,6 +26,7 @@
 #include "xe_sriov.h"
 #include "xe_sysctrl.h"
 #include "xe_tile.h"
+#include "xe_wedge.h"
 
 /*
  * Interrupt registers for a unit are always consecutive and ordered
@@ -804,8 +805,14 @@ static void irq_uninstall(void *arg)
 
 int xe_irq_init(struct xe_device *xe)
 {
+	int err;
+
 	spin_lock_init(&xe->irq.lock);
 
+	err = drmm_mutex_init(&xe->drm, &xe->irq.state_lock);
+	if (err)
+		return err;
+
 	return xe_irq_msix_init(xe);
 }
 
@@ -850,7 +857,11 @@ static void xe_irq_msi_synchronize_irq(struct xe_device *xe)
 
 void xe_irq_suspend(struct xe_device *xe)
 {
-	atomic_set(&xe->irq.enabled, 0); /* no new irqs */
+	guard(mutex)(&xe->irq.state_lock);
+
+	/* System suspend may already have disabled IRQs before isolation. */
+	if (!atomic_xchg(&xe->irq.enabled, 0))
+		return;
 
 	/* flush irqs */
 	if (xe_device_has_msix(xe))
@@ -860,15 +871,19 @@ void xe_irq_suspend(struct xe_device *xe)
 	xe_irq_reset(xe); /* turn irqs off */
 }
 
-void xe_irq_resume(struct xe_device *xe)
+int xe_irq_resume(struct xe_device *xe)
 {
 	struct xe_gt *gt;
 	int id;
 
+	guard(mutex)(&xe->irq.state_lock);
+
+	if (xe_wedged_permanent(xe))
+		return -ECANCELED;
+
 	/*
-	 * lock not needed:
-	 * 1. no irq will arrive before the postinstall
-	 * 2. display is not yet resumed
+	 * irq.lock is not needed because no IRQ can arrive before
+	 * postinstall and the display has not been resumed yet.
 	 */
 	atomic_set(&xe->irq.enabled, 1);
 	xe_irq_reset(xe);
@@ -876,6 +891,8 @@ void xe_irq_resume(struct xe_device *xe)
 
 	for_each_gt(gt, xe, id)
 		xe_irq_enable_hwe(gt);
+
+	return 0;
 }
 
 /* MSI-X related definitions and functions below. */
diff --git a/drivers/gpu/drm/xe/xe_irq.h b/drivers/gpu/drm/xe/xe_irq.h
index a28bd577ba52a..fdcfc7cfb3adc 100644
--- a/drivers/gpu/drm/xe/xe_irq.h
+++ b/drivers/gpu/drm/xe/xe_irq.h
@@ -17,7 +17,7 @@ struct xe_gt;
 int xe_irq_init(struct xe_device *xe);
 int xe_irq_install(struct xe_device *xe);
 void xe_irq_suspend(struct xe_device *xe);
-void xe_irq_resume(struct xe_device *xe);
+int xe_irq_resume(struct xe_device *xe);
 void xe_irq_enable_hwe(struct xe_gt *gt);
 int xe_irq_msix_request_irq(struct xe_device *xe, irq_handler_t handler, void *irq_buf,
 			    const char *name, bool dynamic_msix, u16 *msix);
diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index fdc20ddfac27f..d9052c8f457aa 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -517,6 +517,10 @@ static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
 
 	guard(spinlock_irq)(&pf_queue->lock);
 
+	/* AER and permanent wedge retire this queue. FLR keeps it live. */
+	if (xe_device_io_blocked(xe) || drm_dev_is_unplugged(&xe->drm))
+		return false;
+
 	for (*pf = NULL; !*pf;) {
 		if (xe_pagefault_queue_empty(pf_queue))
 			return false;
@@ -665,6 +669,23 @@ static void xe_pagefault_save_to_vm(struct xe_device *xe, struct xe_pagefault *p
 	xe_vm_put(vm);
 }
 
+static void xe_pagefault_drop_chain(struct xe_pagefault_work *pf_work,
+				    struct xe_pagefault *pf)
+{
+	struct xe_pagefault_queue *pf_queue = &pf_work->xe->usm.pf_queue;
+
+	guard(spinlock_irq)(&pf_queue->lock);
+
+	xe_pagefault_cache_invalidate(pf_queue, pf_work);
+	while (pf) {
+		struct xe_pagefault *next = pf->consumer.next;
+
+		pf->consumer.next = NULL;
+		pf->consumer.alloc_state = XE_PAGEFAULT_ALLOC_STATE_FREE;
+		pf = next;
+	}
+}
+
 static void xe_pagefault_queue_work(struct work_struct *w)
 {
 	struct xe_pagefault_work *pf_work =
@@ -677,6 +698,9 @@ static void xe_pagefault_queue_work(struct work_struct *w)
 	u64 cache_start = XE_PAGEFAULT_CACHE_START_INVALID, cache_end = 0;
 	u32 cache_asid = 0;
 
+	if (xe_device_io_blocked(xe) || drm_dev_is_unplugged(&xe->drm))
+		return;
+
 	/*
 	 * A live VM holds a PM reference, but a torn-down VM does not.
 	 * Guard the entire worker loop to safely drain stale faults and
@@ -702,6 +726,10 @@ static void xe_pagefault_queue_work(struct work_struct *w)
 		}
 
 		err = xe_pagefault_service(pf);
+		if (xe_device_io_blocked(xe) || drm_dev_is_unplugged(&xe->drm)) {
+			xe_pagefault_drop_chain(pf_work, pf);
+			break;
+		}
 
 		if (err) {
 			if (!(pf->consumer.access_type & XE_PAGEFAULT_ACCESS_PREFETCH)) {
@@ -951,6 +979,9 @@ int xe_pagefault_handler(struct xe_device *xe, struct xe_pagefault *pf)
 
 	guard(spinlock_irqsave)(&pf_queue->lock);
 
+	if (xe_device_io_blocked(xe))
+		return 0;
+
 	empty = xe_pagefault_queue_empty(pf_queue);
 	lpf = xe_pagefault_queue_add(pf_queue, pf);
 	if (!lpf)
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 2af9258f74b16..6d02c23e0a264 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -1162,6 +1162,9 @@ static void xe_pci_remove(struct pci_dev *pdev)
 {
 	struct xe_device *xe = pdev_to_xe_device(pdev);
 
+	if (!xe_survivability_mode_is_boot_enabled(xe))
+		xe_wedge_stop(xe);
+
 	if (IS_SRIOV_PF(xe))
 		xe_pci_sriov_configure(pdev, 0);
 
@@ -1294,15 +1297,15 @@ static int __xe_pci_probe(struct pci_dev *pdev, const struct xe_device_desc *des
 
 	err = xe_probe_info(xe, &probed_info);
 	if (err)
-		return err;
+		goto err_stop_wedge;
 
 	err = xe_info_init(xe, &probed_info);
 	if (err)
-		return err;
+		goto err_stop_wedge;
 
 	err = xe_display_probe(xe);
 	if (err)
-		return err;
+		goto err_stop_wedge;
 
 	drm_dbg(&xe->drm, "%s %s %04x:%04x dgfx:%d gfx:%s (%d.%02d) media:%s (%d.%02d) display:%s dma_m_s:%d tc:%d gscfi:%d cscfi:%d",
 		desc->platform_name,
@@ -1330,18 +1333,23 @@ static int __xe_pci_probe(struct pci_dev *pdev, const struct xe_device_desc *des
 
 	err = xe_pm_probe(xe);
 	if (err)
-		return err;
+		goto err_stop_wedge;
 
 	err = xe_device_probe(xe);
 	if (err)
-		return err;
+		goto err_stop_wedge;
 
 	err = xe_pm_init(xe);
 	if (err)
 		goto err_driver_cleanup;
 
+	xe_wedge_start(xe);
 	return 0;
 
+err_stop_wedge:
+	xe_wedge_stop(xe);
+	return err;
+
 err_driver_cleanup:
 	xe_pci_remove(pdev);
 	return err;
@@ -1379,22 +1387,33 @@ static int __xe_pci_suspend(struct device *dev, bool hibernate)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
 	struct xe_device *xe = pdev_to_xe_device(pdev);
+	struct xe_device_io io;
 	int err;
 
 	if (xe_survivability_mode_is_boot_enabled(xe))
 		return -EBUSY;
 
-	err = xe_pm_suspend(xe, hibernate);
-	if (err)
+	err = xe_device_io_get(xe, &io);
+	if (!err) {
+		err = xe_pm_suspend(xe, hibernate);
+		xe_device_io_put(&io);
+		if (err)
+			return err;
+	} else if (err != -ECANCELED || !xe_wedged_permanent(xe)) {
 		return err;
+	}
 
 	/*
-	 * Enabling D3Cold is needed for S2Idle/S0ix.
-	 * It is save to allow here since xe_pm_suspend has evicted
-	 * the local memory and the direct complete optimization is disabled.
+	 * A permanent wedge stops submission and revokes VRAM mappings.
+	 * GPU eviction is no longer possible. Treat VRAM as lost across
+	 * D3cold and finish isolation before cutting power.
 	 */
+	xe_wedge_suspend(xe);
+
 	d3cold_toggle(pdev, D3COLD_ENABLE);
 
+	/* Resume enables bus mastering only after entering the device I/O gate. */
+	pci_clear_master(pdev);
 	pci_save_state(pdev);
 	pci_disable_device(pdev);
 	pci_set_power_state(pdev, PCI_D3cold);
@@ -1415,6 +1434,8 @@ static int xe_pci_freeze(struct device *dev)
 static int xe_pci_resume(struct device *dev)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
+	struct xe_device *xe = pdev_to_xe_device(pdev);
+	struct xe_device_io io;
 	int err;
 
 	/* Give back the D3Cold decision to the runtime P M*/
@@ -1422,21 +1443,43 @@ static int xe_pci_resume(struct device *dev)
 
 	err = pci_set_power_state(pdev, PCI_D0);
 	if (err)
-		return err;
+		goto err_pci;
 
 	pci_restore_state(pdev);
 
 	err = pci_enable_device(pdev);
 	if (err)
-		return err;
+		goto err_pci;
 
-	pci_set_master(pdev);
+	err = xe_device_io_get(xe, &io);
+	if (!err) {
+		if (!xe_wedged_permanent(xe)) {
+			pci_set_master(pdev);
+			err = xe_pm_resume(xe);
+		}
+		xe_device_io_put(&io);
+	} else {
+		pci_clear_master(pdev);
+		if (err == -ECANCELED && xe_wedged_permanent(xe))
+			err = 0;
+	}
 
-	err = xe_pm_resume(pdev_to_xe_device(pdev));
-	if (err)
-		return err;
+	/* Release isolation if we skipped GT restart or failed before it. */
+	xe_wedge_resume(xe, XE_WEDGE_PM_PCI_ONLY, 0);
+	if (xe_wedged_permanent(xe)) {
+		xe_wedge_wait(xe);
+		pci_clear_master(pdev);
+	}
 
-	return 0;
+	return err;
+
+err_pci:
+	/* A deferred wedge must detach the suspended MEI child before we return. */
+	xe_wedge_resume(xe, XE_WEDGE_PM_SUSPENDED, 0);
+	if (xe_wedged_permanent(xe))
+		xe_wedge_wait(xe);
+
+	return err;
 }
 
 static void xe_pci_runtime_disable_pme(struct device *dev, bool pme_enabled)
diff --git a/drivers/gpu/drm/xe/xe_pci_error.c b/drivers/gpu/drm/xe/xe_pci_error.c
index 9b54ae2d392f1..86d5da6e8d894 100644
--- a/drivers/gpu/drm/xe/xe_pci_error.c
+++ b/drivers/gpu/drm/xe/xe_pci_error.c
@@ -3,11 +3,15 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include <linux/fs.h>
+#include <linux/mm.h>
 #include <linux/pci.h>
 
 #include <generated/xe_device_wa_oob.h>
 
+#include "xe_bo.h"
 #include "xe_device.h"
+#include "xe_force_wake.h"
 #include "xe_gt.h"
 #include "xe_hw_error.h"
 #include "xe_log.h"
@@ -67,39 +71,42 @@
  * - Display
  */
 
-static void prepare_device_for_reset(struct pci_dev *pdev)
+static pci_ers_result_t prepare_device_for_reset(struct pci_dev *pdev)
 {
 	struct xe_device *xe = pdev_to_xe_device(pdev);
 	struct xe_gt *gt;
 	u8 id;
 
-	/* Wedge the device to prevent userspace access but do not send the uevent. */
+	/* Claim the retiring device before closing down its GTs. */
+	if (atomic_cmpxchg(&xe->wedged.state, XE_WEDGE_ACTIVE, XE_WEDGE_AER))
+		return PCI_ERS_RESULT_DISCONNECT;
+
 	xe_wedge_get(xe);
 
 	xe_device_set_in_reset(xe);
+	wake_up_all(&xe->ufence_wq);
 
 	for_each_gt(gt, xe, id) {
 		xe_gt_wedge_declare(gt);
 		flush_work(&gt->wedge.worker);
 	}
 
+	xe_device_io_drain(xe);
+	for_each_initialized_gt(gt, xe, id)
+		xe_force_wake_stop(gt_to_fw(gt));
+	xe_bo_revoke_vram_mmaps(xe);
 	pci_disable_device(pdev);
+
+	return PCI_ERS_RESULT_NEED_RESET;
 }
 
 static pci_ers_result_t ras_action_to_pci_result(struct pci_dev *pdev, u8 action)
 {
-	struct xe_device *xe = xe_any_to_xe(pdev);
-
 	switch (action) {
 	case XE_RAS_RECOVERY_ACTION_RECOVERED:
 		return PCI_ERS_RESULT_RECOVERED;
 	case XE_RAS_RECOVERY_ACTION_RESET:
-		/* We should not be doing such ugly hacks, reuse FLR callbacks and drop this. */
-		if (atomic_xchg(&xe->wedged.perm, 1))
-			return PCI_ERS_RESULT_DISCONNECT;
-
-		prepare_device_for_reset(pdev);
-		return PCI_ERS_RESULT_NEED_RESET;
+		return prepare_device_for_reset(pdev);
 	case XE_RAS_RECOVERY_ACTION_DISCONNECT:
 		return PCI_ERS_RESULT_DISCONNECT;
 	default:
@@ -159,12 +166,7 @@ static pci_ers_result_t xe_pci_error_detected(struct pci_dev *pdev, pci_channel_
 	case pci_channel_io_normal:
 		return PCI_ERS_RESULT_CAN_RECOVER;
 	case pci_channel_io_frozen:
-		/* We should not be doing such ugly hacks, reuse FLR callbacks and drop this. */
-		if (atomic_xchg(&xe->wedged.perm, 1))
-			return PCI_ERS_RESULT_DISCONNECT;
-
-		prepare_device_for_reset(pdev);
-		return PCI_ERS_RESULT_NEED_RESET;
+		return prepare_device_for_reset(pdev);
 	default:
 		xe_info(xe, "PCI error: unknown state %d\n", state);
 		return PCI_ERS_RESULT_DISCONNECT;
@@ -282,6 +284,7 @@ static void xe_pci_reset_prepare(struct pci_dev *pdev)
 static void xe_pci_reset_done(struct pci_dev *pdev)
 {
 	struct xe_device *xe = pdev_to_xe_device(pdev);
+	struct address_space *mapping;
 	int err;
 
 	err = xe_survivability_mode_is_boot_enabled(xe);
@@ -311,8 +314,15 @@ static void xe_pci_reset_done(struct pci_dev *pdev)
 		goto out;
 	}
 
-	/* Unwedge to allow userspace access */
+	/*
+	 * Faults during FLR can install dummy PTEs after the suspend unmap.
+	 * Exclude those faults until the temporary wedge is lifted.
+	 */
+	mapping = xe->drm.anon_inode->i_mapping;
+	filemap_invalidate_lock(mapping);
+	unmap_mapping_range(mapping, 0, 0, 1);
 	xe_wedge_put(xe);
+	filemap_invalidate_unlock(mapping);
 	xe_info(xe, "PCI reset: done\n");
 
 	return;
diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index 19a46f3907fa5..007c6593503ce 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -385,13 +385,16 @@ static int xe_pm_notifier_callback(struct notifier_block *nb,
 	case PM_SUSPEND_PREPARE:
 	{
 		struct xe_validation_ctx ctx;
+		struct xe_device_io io;
 
 		reinit_completion(&xe->pm_block);
-		if (!xe_pm_needs_bo_evict(xe, action == PM_HIBERNATION_PREPARE))
+		if (!xe_pm_needs_bo_evict(xe, action == PM_HIBERNATION_PREPARE) ||
+		    xe_device_io_get(xe, &io))
 			break;
 
 		xe_pm_block_begin_signalling();
 		xe_pm_runtime_get(xe);
+		xe->pm_notifier_active = true;
 		(void)xe_validation_ctx_init(&ctx, &xe->val, NULL,
 					     (struct xe_val_flags) {.exclusive = true});
 		err = xe_bo_evict_all_user(xe);
@@ -408,14 +411,16 @@ static int xe_pm_notifier_callback(struct notifier_block *nb,
 		 * allocations.
 		 */
 		xe_pm_block_end_signalling();
+		xe_device_io_put(&io);
 		break;
 	}
 	case PM_POST_HIBERNATION:
 	case PM_POST_SUSPEND:
 		complete_all(&xe->pm_block);
 		xe_pm_wake_rebind_workers(xe);
-		if (!xe_pm_needs_bo_evict(xe, action == PM_POST_HIBERNATION))
+		if (!xe->pm_notifier_active)
 			break;
+		xe->pm_notifier_active = false;
 
 		xe_bo_notifier_unprepare_all_pinned(xe);
 		xe_pm_runtime_put(xe);
@@ -531,7 +536,6 @@ bool xe_pm_runtime_suspended(struct xe_device *xe)
  */
 int xe_pm_runtime_suspend(struct xe_device *xe)
 {
-	struct xe_bo *bo, *on;
 	struct xe_gt *gt;
 	u8 id;
 	int err = 0;
@@ -569,15 +573,7 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
 
 	xe_hwmon_suspend(xe, true);
 
-	/*
-	 * Applying lock for entire list op as xe_ttm_bo_destroy and xe_bo_move_notify
-	 * also checks and deletes bo entry from user fault list.
-	 */
-	mutex_lock(&xe->mem_access.vram_userfault.lock);
-	list_for_each_entry_safe(bo, on,
-				 &xe->mem_access.vram_userfault.list, vram_userfault_link)
-		xe_bo_runtime_pm_release_mmap_offset(bo);
-	mutex_unlock(&xe->mem_access.vram_userfault.lock);
+	xe_bo_revoke_vram_mmaps(xe);
 
 	xe_display_pm_runtime_suspend(xe);
 
@@ -668,7 +664,9 @@ int xe_pm_runtime_resume(struct xe_device *xe)
 
 	xe_display_pm_runtime_resume_early(xe);
 
-	xe_irq_resume(xe);
+	err = xe_irq_resume(xe);
+	if (err)
+		goto out;
 
 	for_each_gt(gt, xe, id) {
 		err = xe->d3cold.allowed ? xe_gt_resume(gt) : xe_gt_runtime_resume(gt);
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57b..33dd3fe0fa3ac 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -12,6 +12,7 @@
 #include <drm/ttm/ttm_bo.h>
 
 #include "xe_bo.h"
+#include "xe_device.h"
 #include "xe_exec_queue_types.h"
 #include "xe_gt_stats.h"
 #include "xe_log.h"
@@ -460,7 +461,8 @@ static void xe_svm_garbage_collector_work_func(struct work_struct *w)
 					svm.garbage_collector.work);
 
 	guard(rwsem_read)(&vm->lock);
-	xe_svm_garbage_collector(vm);
+	if (!xe_device_io_blocked(vm->xe))
+		xe_svm_garbage_collector(vm);
 }
 
 #if IS_ENABLED(CONFIG_DRM_XE_PAGEMAP)
@@ -595,12 +597,13 @@ static int xe_svm_copy(struct page **pages,
 {
 	struct xe_vram_region *vr = NULL;
 	struct xe_gt *gt = NULL;
-	struct xe_device *xe;
+	struct xe_device *xe = NULL;
 	struct dma_fence *fence = NULL;
 	unsigned long i;
 #define XE_VRAM_ADDR_INVALID	~0x0ull
 	u64 vram_addr = XE_VRAM_ADDR_INVALID;
 	int err = 0, pos = 0;
+	struct xe_device_io io;
 	bool sram = dir == XE_SVM_COPY_TO_SRAM;
 	ktime_t start = xe_gt_stats_ktime_get();
 
@@ -629,8 +632,13 @@ static int xe_svm_copy(struct page **pages,
 
 		if (!vr && spage) {
 			vr = xe_page_to_vr(spage);
-			gt = xe_migrate_exec_queue(vr->migrate)->gt;
 			xe = vr->xe;
+
+			err = xe_device_io_get(xe, &io);
+			if (err)
+				goto err_out;
+
+			gt = xe_migrate_exec_queue(vr->migrate)->gt;
 		}
 		XE_WARN_ON(spage && xe_page_to_vr(spage) != vr);
 
@@ -743,12 +751,25 @@ static int xe_svm_copy(struct page **pages,
 	}
 
 err_out:
-	/* Wait for all copies to complete */
+	/* Only the GT statistics need to remain live across the wait. */
+	if (gt) {
+		drm_dev_get(&xe->drm);
+		xe_device_io_put(&io);
+	}
+
+	/* DRM unmaps the DMA addresses as soon as this callback returns. */
 	if (fence) {
+		int status;
+
 		dma_fence_wait(fence, false);
+		status = dma_fence_get_status(fence);
+		if (!err && status < 0)
+			err = status;
 		dma_fence_put(fence);
 	}
-	if (pre_migrate_fence)
+
+	/* A peer can still supply a dependency for its destination BO. */
+	if (!err && pre_migrate_fence)
 		dma_fence_wait(pre_migrate_fence, false);
 
 	/*
@@ -756,8 +777,10 @@ static int xe_svm_copy(struct page **pages,
 	 * compute always uses the primary GT so accumulate stats on the likely
 	 * GT of the fault.
 	 */
-	if (gt)
+	if (gt) {
 		xe_svm_copy_us_stats_incr(gt, dir, npages, start);
+		drm_dev_put(&xe->drm);
+	}
 
 	return err;
 #undef XE_MIGRATE_CHUNK_SIZE
@@ -1125,6 +1148,8 @@ static int xe_drm_pagemap_populate_mm(struct drm_pagemap *dpagemap,
 	struct xe_bo *bo;
 	int err = 0, idx;
 
+	if (xe_device_io_blocked(xe))
+		return -ECANCELED;
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index fb552c60be9bb..6b2921fbc13dd 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -30,6 +30,7 @@
 #include "xe_ttm_stolen_mgr.h"
 #include "xe_ttm_vram_mgr.h"
 #include "xe_vram_types.h"
+#include "xe_wedge.h"
 
 static inline struct gpu_buddy_block *
 xe_ttm_vram_mgr_first_block(struct list_head *list)
@@ -107,6 +108,7 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
 			       const struct ttm_place *place,
 			       struct ttm_resource **res)
 {
+	struct xe_device *xe = ttm_to_xe_device(tbo->bdev);
 	struct xe_ttm_vram_mgr *mgr = to_xe_ttm_vram_mgr(man);
 	struct xe_ttm_vram_mgr_resource *vres;
 	struct gpu_buddy *mm = &mgr->mm;
@@ -114,6 +116,9 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_manager *man,
 	unsigned long lpfn;
 	int err;
 
+	if (xe_wedged_permanent(xe))
+		return -ENODEV;
+
 	lpfn = place->lpfn;
 	if (!lpfn || lpfn > man->size >> PAGE_SHIFT)
 		lpfn = man->size >> PAGE_SHIFT;
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca5567..aa82ec90737ee 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -587,7 +587,7 @@ static void preempt_rebind_work_func(struct work_struct *w)
 
 	down_write(&vm->lock);
 
-	if (xe_vm_is_closed_or_banned(vm)) {
+	if (xe_vm_is_closed_or_banned(vm) || xe_device_io_blocked(vm->xe)) {
 		up_write(&vm->lock);
 		trace_xe_vm_rebind_worker_exit(vm);
 		return;
@@ -623,6 +623,9 @@ static void preempt_rebind_work_func(struct work_struct *w)
 		}
 	}
 
+	if (xe_device_io_blocked(vm->xe))
+		goto out_unlock;
+
 	err = alloc_preempt_fences(vm, &preempt_fences, &fence_count);
 	if (err)
 		goto out_unlock;
@@ -1956,10 +1959,7 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
 static void xe_vm_close(struct xe_vm *vm)
 {
 	struct xe_device *xe = vm->xe;
-	bool bound;
-	int idx;
-
-	bound = drm_dev_enter(&xe->drm, &idx);
+	struct xe_device_io io;
 
 	down_write(&vm->lock);
 	xe_vm_lock(vm, false);
@@ -1979,13 +1979,15 @@ static void xe_vm_close(struct xe_vm *vm)
 				      DMA_RESV_USAGE_BOOKKEEP,
 				      false, MAX_SCHEDULE_TIMEOUT);
 
-		if (bound) {
+		if (!xe_device_io_get(xe, &io)) {
 			for_each_tile(tile, xe, id)
 				if (vm->pt_root[id])
 					xe_pt_clear(xe, vm->pt_root[id]);
 
 			for_each_gt(gt, xe, id)
 				xe_tlb_inval_vm(&gt->tlb_inval, vm);
+
+			xe_device_io_put(&io);
 		}
 	}
 
@@ -1994,9 +1996,6 @@ static void xe_vm_close(struct xe_vm *vm)
 
 	xe_vm_unlock(vm);
 	up_write(&vm->lock);
-
-	if (bound)
-		drm_dev_exit(idx);
 }
 
 void xe_vm_close_and_put(struct xe_vm *vm)
diff --git a/drivers/gpu/drm/xe/xe_wait_user_fence.c b/drivers/gpu/drm/xe/xe_wait_user_fence.c
index e241f3ec35475..5b429a49694f7 100644
--- a/drivers/gpu/drm/xe/xe_wait_user_fence.c
+++ b/drivers/gpu/drm/xe/xe_wait_user_fence.c
@@ -14,12 +14,17 @@
 #include "xe_macros.h"
 #include "xe_exec_queue.h"
 
-static int do_compare(u64 addr, u64 value, u64 mask, u16 op)
+static int do_compare(struct xe_device *xe, u64 addr, u64 value, u64 mask, u16 op)
 {
 	u64 rvalue;
 	int err;
 	bool passed;
 
+	if (drm_dev_is_unplugged(&xe->drm))
+		return -ENODEV;
+	if (xe_device_io_blocked(xe))
+		return -ECANCELED;
+
 	err = copy_from_user(&rvalue, u64_to_user_ptr(addr), sizeof(rvalue));
 	if (err)
 		return -EFAULT;
@@ -136,7 +141,7 @@ int xe_wait_user_fence_ioctl(struct drm_device *dev, void *data,
 
 	add_wait_queue(&xe->ufence_wq, &w_wait);
 	for (;;) {
-		err = do_compare(addr, args->value, args->mask, args->op);
+		err = do_compare(xe, addr, args->value, args->mask, args->op);
 		if (err <= 0)
 			break;
 
@@ -155,7 +160,7 @@ int xe_wait_user_fence_ioctl(struct drm_device *dev, void *data,
 
 		if (!timeout) {
 			LNL_FLUSH_WORKQUEUE(xe->ordered_wq);
-			err = do_compare(addr, args->value, args->mask,
+			err = do_compare(xe, addr, args->value, args->mask,
 					 args->op);
 			if (err <= 0) {
 				drm_dbg(&xe->drm, "LNL_FLUSH_WORKQUEUE resolved ufence timeout\n");
diff --git a/drivers/gpu/drm/xe/xe_wedge.c b/drivers/gpu/drm/xe/xe_wedge.c
index 7d58ca3b2f4b4..4d0c486f02b08 100644
--- a/drivers/gpu/drm/xe/xe_wedge.c
+++ b/drivers/gpu/drm/xe/xe_wedge.c
@@ -6,12 +6,17 @@
 #include <drm/drm_drv.h>
 #include <drm/drm_managed.h>
 
+#include "display/xe_display.h"
 #include "xe_assert.h"
+#include "xe_bo.h"
 #include "xe_defaults.h"
 #include "xe_device.h"
+#include "xe_force_wake.h"
 #include "xe_gt.h"
 #include "xe_gt_printk.h"
 #include "xe_guc_ads.h"
+#include "xe_heci_gsc.h"
+#include "xe_irq.h"
 #include "xe_log.h"
 #include "xe_module.h"
 #include "xe_pm.h"
@@ -112,9 +117,45 @@ void xe_wedge_put(struct xe_device *xe)
 	xe_pm_runtime_put(xe);
 }
 
+static void wedge_declare_gts(struct xe_device *xe)
+{
+	struct xe_gt *gt;
+	u8 id;
+
+	for_each_initialized_gt(gt, xe, id)
+		xe_gt_wedge_declare(gt);
+}
+
 static void wedge_work(struct work_struct *work)
 {
 	struct xe_device *xe = container_of(work, struct xe_device, wedged.work);
+	struct xe_gt *gt;
+	u8 id;
+
+	if (xe->wedged.deferred_gt)
+		wedge_declare_gts(xe);
+
+	/* Run GT recovery before draining readers that may be waiting on it. */
+	for_each_initialized_gt(gt, xe, id)
+		flush_work(&gt->wedge.worker);
+
+	xe_device_io_drain(xe);
+
+	if (xe->wedged.pm_state != XE_WEDGE_PM_SUSPENDED) {
+		/* A failed GT restart can still leave display and IRQs live. */
+		xe_display_shutdown(xe);
+		xe_display_unregister(xe);
+
+		/* MEI needs the GSC interrupt to stop cleanly. */
+		xe_heci_gsc_remove_device(&xe->heci_gsc);
+
+		xe_irq_suspend(xe);
+		for_each_initialized_gt(gt, xe, id)
+			xe_force_wake_stop(gt_to_fw(gt));
+		pci_clear_master(to_pci_dev(xe->drm.dev));
+	}
+
+	xe_bo_revoke_vram_mmaps(xe);
 
 	/* Notify userspace of wedged device */
 	drm_dev_wedged_event(&xe->drm, xe->wedged.method, NULL);
@@ -146,18 +187,21 @@ static void wedge_work(struct work_struct *work)
  */
 void xe_wedge_declare(struct xe_device *xe, unsigned long method)
 {
-	struct xe_gt *gt;
-	u8 id;
-
 	if (xe->wedged.mode == XE_WEDGED_MODE_NEVER) {
 		xe_dbg(xe, "Wedged mode is forcibly disabled\n");
 		return;
 	}
 
-	if (atomic_xchg(&xe->wedged.perm, 1))
-		return;
+	scoped_guard(spinlock_irqsave, &xe->wedged.lock) {
+		if (xe->wedged.stopping ||
+		    atomic_cmpxchg(&xe->wedged.state, XE_WEDGE_ACTIVE, XE_WEDGE_PERMANENT))
+			return;
+
+		xe->wedged.deferred_gt = xe->wedged.pm_state != XE_WEDGE_PM_ACTIVE;
+	}
 
 	xe_wedge_get(xe);
+	wake_up_all(&xe->ufence_wq);
 	xe->needs_flr_on_fini = true;
 
 	xe_log_err_fatal(xe, WEDGED, -EIO, "Device declared wedged!\n");
@@ -168,8 +212,8 @@ void xe_wedge_declare(struct xe_device *xe, unsigned long method)
 		xe_err_once(xe, "Please file a _new_ bug report at %s\n",
 			    XE_BUG_URL);
 
-	for_each_initialized_gt(gt, xe, id)
-		xe_gt_wedge_declare(gt);
+	if (!xe->wedged.deferred_gt)
+		wedge_declare_gts(xe);
 
 	/*
 	 * XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET is intended for debugging
@@ -181,7 +225,98 @@ void xe_wedge_declare(struct xe_device *xe, unsigned long method)
 	else
 		xe->wedged.method = method;
 
-	schedule_work(&xe->wedged.work);
+	scoped_guard(spinlock_irqsave, &xe->wedged.lock) {
+		if (xe->wedged.ready)
+			schedule_work(&xe->wedged.work);
+		complete_all(&xe->wedged.prepared);
+	}
+}
+
+static void wedge_start_locked(struct xe_device *xe)
+{
+	lockdep_assert_held(&xe->wedged.lock);
+
+	if (xe->wedged.ready)
+		return;
+
+	xe->wedged.ready = true;
+	if (completion_done(&xe->wedged.prepared))
+		schedule_work(&xe->wedged.work);
+}
+
+void xe_wedge_start(struct xe_device *xe)
+{
+	guard(spinlock_irqsave)(&xe->wedged.lock);
+
+	wedge_start_locked(xe);
+}
+
+/* No device I/O reader may be held while waiting for isolation. */
+void xe_wedge_wait(struct xe_device *xe)
+{
+	wait_for_completion(&xe->wedged.prepared);
+	flush_work(&xe->wedged.work);
+}
+
+/*
+ * Commit to powering PCI down under the same lock that admits the first
+ * declaration. A declaration that won the race must finish isolation first.
+ */
+void xe_wedge_suspend(struct xe_device *xe)
+{
+	scoped_guard(spinlock_irqsave, &xe->wedged.lock) {
+		if (!xe_wedged_permanent(xe)) {
+			xe->wedged.ready = false;
+			xe->wedged.pm_state = XE_WEDGE_PM_SUSPENDED;
+			xe->wedged.resumed_gt_mask = 0;
+			return;
+		}
+	}
+
+	xe_wedge_wait(xe);
+}
+
+/*
+ * The first caller releases isolation after GT restart or on an early
+ * exit from resume. A later error must not downgrade a running GT to
+ * software-only cleanup.
+ */
+void xe_wedge_resume(struct xe_device *xe, enum xe_wedge_pm_state state,
+		     unsigned long resumed_gt_mask)
+{
+	guard(spinlock_irqsave)(&xe->wedged.lock);
+
+	if (xe->wedged.ready)
+		return;
+
+	xe->wedged.pm_state = state;
+	xe->wedged.resumed_gt_mask = resumed_gt_mask;
+	wedge_start_locked(xe);
+}
+
+void xe_wedge_stop(struct xe_device *xe)
+{
+	struct xe_gt *gt;
+	bool ready;
+	u8 id;
+
+	scoped_guard(spinlock_irqsave, &xe->wedged.lock) {
+		xe->wedged.stopping = true;
+		if (xe->wedged.pm_state != XE_WEDGE_PM_ACTIVE)
+			wedge_start_locked(xe);
+		ready = xe->wedged.ready;
+	}
+
+	if (!xe_wedged_permanent(xe))
+		return;
+
+	xe_wedge_wait(xe);
+	if (ready)
+		return;
+
+	/* Probe failed before the isolation worker was enabled. */
+	for_each_initialized_gt(gt, xe, id)
+		flush_work(&gt->wedge.worker);
 }
 
 static const char *wedge_mode_to_string(enum xe_wedged_mode mode)
@@ -297,7 +432,7 @@ static void xe_wedge_fini(struct drm_device *drm, void *arg)
 
 	disable_work_sync(&xe->wedged.work);
 
-	if (xe_wedged_permanent(xe))
+	if (xe_device_io_blocked(xe))
 		xe_wedge_put(xe);
 
 	xe_assert(xe, !xe_wedged(xe));
@@ -311,6 +446,8 @@ static void xe_wedge_fini(struct drm_device *drm, void *arg)
  */
 int xe_wedge_init(struct xe_device *xe)
 {
+	spin_lock_init(&xe->wedged.lock);
+	init_completion(&xe->wedged.prepared);
 	INIT_WORK(&xe->wedged.work, wedge_work);
 
 	xe->wedged.mode = wedge_validate_mode(xe, xe_modparam.wedged_mode) ?
diff --git a/drivers/gpu/drm/xe/xe_wedge.h b/drivers/gpu/drm/xe/xe_wedge.h
index edb5174c5a75e..b566b9280ebdc 100644
--- a/drivers/gpu/drm/xe/xe_wedge.h
+++ b/drivers/gpu/drm/xe/xe_wedge.h
@@ -23,7 +23,13 @@ static inline bool xe_wedged(struct xe_device *xe)
  */
 static inline bool xe_wedged_permanent(struct xe_device *xe)
 {
-	return atomic_read(&xe->wedged.perm);
+	return atomic_read(&xe->wedged.state) == XE_WEDGE_PERMANENT;
+}
+
+/* The old AER instance cannot resume I/O. FLR reuses the instance. */
+static inline bool xe_device_io_blocked(struct xe_device *xe)
+{
+	return atomic_read(&xe->wedged.state) != XE_WEDGE_ACTIVE;
 }
 
 static inline bool xe_wedge_mode_is_no_reset(struct xe_device *xe)
@@ -33,6 +39,12 @@ static inline bool xe_wedge_mode_is_no_reset(struct xe_device *xe)
 
 void xe_wedge_declare(struct xe_device *xe, unsigned long method);
 int xe_wedge_init(struct xe_device *xe);
+void xe_wedge_start(struct xe_device *xe);
+void xe_wedge_stop(struct xe_device *xe);
+void xe_wedge_wait(struct xe_device *xe);
+void xe_wedge_suspend(struct xe_device *xe);
+void xe_wedge_resume(struct xe_device *xe, enum xe_wedge_pm_state state,
+		     unsigned long resumed_gt_mask);
 int xe_wedge_set_mode(struct xe_device *xe, enum xe_wedged_mode mode);
 void xe_wedge_get(struct xe_device *xe);
 void xe_wedge_put(struct xe_device *xe);
diff --git a/drivers/gpu/drm/xe/xe_wedge_types.h b/drivers/gpu/drm/xe/xe_wedge_types.h
index 0ca9f30dbda0e..217dec7d3196e 100644
--- a/drivers/gpu/drm/xe/xe_wedge_types.h
+++ b/drivers/gpu/drm/xe/xe_wedge_types.h
@@ -6,6 +6,8 @@
 #ifndef _XE_WEDGE_TYPES_H_
 #define _XE_WEDGE_TYPES_H_
 
+#include <linux/completion.h>
+#include <linux/spinlock_types.h>
 #include <linux/types.h>
 #include <linux/workqueue_types.h>
 
@@ -25,6 +27,18 @@ enum xe_wedged_mode {
 	XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET = 2,
 };
 
+enum xe_wedge_state {
+	XE_WEDGE_ACTIVE,
+	XE_WEDGE_AER,
+	XE_WEDGE_PERMANENT,
+};
+
+enum xe_wedge_pm_state {
+	XE_WEDGE_PM_ACTIVE,
+	XE_WEDGE_PM_SUSPENDED,
+	XE_WEDGE_PM_PCI_ONLY,
+};
+
 /**
  * struct xe_wedge - Struct to control Wedged States and mode
  */
@@ -35,17 +49,28 @@ struct xe_wedge {
 	 * to the device during autonomous recovery, like PCIe FLR and bus reset.
 	 */
 	atomic_t ref;
-	/**
-	 * @perm: Permanently wedged device, not recoverable. Only to be set when
-	 * notifying userspace of wedged device through drm wedged uevent.
-	 */
-	atomic_t perm;
+	/** @state: Owner of the wedge reference held until device release. */
+	atomic_t state;
 	/** @mode: Mode controlled by kernel parameter and debugfs */
 	enum xe_wedged_mode mode;
 	/** @method: Recovery method to be sent in the drm device wedged uevent */
 	unsigned long method;
 	/** @inconsistent_reset: Inconsistent reset policy state between GTs */
 	bool inconsistent_reset;
+	/** @lock: Serializes declaration admission, activation and teardown. */
+	spinlock_t lock;
+	/** @ready: Isolation work can be queued after probe or system sleep. */
+	bool ready;
+	/** @prepared: The first declaration has published its recovery method. */
+	struct completion prepared;
+	/** @stopping: Teardown has closed admission. */
+	bool stopping;
+	/** @pm_state: Hardware accessible to isolation after system sleep. */
+	enum xe_wedge_pm_state pm_state;
+	/** @resumed_gt_mask: GTs restored before a system resume failure. */
+	unsigned long resumed_gt_mask;
+	/** @deferred_gt: The first declaration left GT recovery to the worker. */
+	bool deferred_gt;
 	/** @work: Worker to defer non-atomic calls */
 	struct work_struct work;
 };
-- 
2.43.0

