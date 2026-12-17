Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2C8606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 02:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NWLyFpvI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F16E10E48D;
	Thu, 17 Dec 2026 02:03:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15E8710E20C
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 02:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797472986; x=1829008986;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=T8rfnMc/2wGG+sx0zpEkXLjzD3Ivb9EtPBz1P1jtisg=;
 b=NWLyFpvIs11q5ZNNg3La5qdz7nENRMnlK0aMrvLs+MdOR3Ccw5A55fHa
 lxX5m7bwg5WrMaNOTWa27ViFHEHZfRPIxyqxKWfma2sYvcKdemtwtAIin
 JO2u/3ihOxBrHF3sSC1e5YGdVGS4lSzAlHbNydFduKK2XpWwS2VU7EyvF
 BeeEkEXfkvqwohRyF+I8rp7RsysI4u4IanYAS2NX0RC5oOEsXYDm+Il3s
 Oxd5IkvmrT5xUPrg8lY9qChVy4Y7g9JMYNaKeX2Y1FHwIVnBlO0wF3Dlu
 vxTU7AZsnz+uahVWGxjBg9iNLUY/5dyu3oiimiCRqPppSk+oXsASHpz7w A==;
X-CSE-ConnectionGUID: ebFjYRuVTxSOmco8X8ij1A==
X-CSE-MsgGUID: QhngFHGjSAmCOmQ08peazw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6458114"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6458114"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 18:03:06 -0800
X-CSE-ConnectionGUID: B5L1yvOORYewGTEnyl8DgQ==
X-CSE-MsgGUID: 5SYVk3HnRJS3KnFaJWtC3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17490361"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by fmviesa004.fm.intel.com with ESMTP; 16 Dec 2026 18:03:06 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [PATCH] drm/xe: Only disable multi-queue in GuC if the hardware
 supports it
Date: Wed, 16 Dec 2026 18:02:54 -0800
Message-ID: <20261217020257.3915094-2-shuicheng.lin@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

When multi-queue is disabled via configfs, the multi-queue disable
feature KLV is sent to every primary GT. Only GuC builds for multi-queue
capable hardware know this KLV. Other builds without the "ignore
unsupported KLV" behaviour (e.g. NVL-S) reject it and the load fails:

  xe 0000:00:02.0: [drm] Tile0: GT0: Using GuC firmware from xe/nvl_guc_70.bin version 70.83.0
  xe 0000:00:02.0: [drm] *ERROR* SIGID=104 (-EINVAL) Tile0: GT0: GUC: Load failed, GUC_STATUS=0x80007534, time = 10ms, freq = 3100MHz (req 3100MHz)
  xe 0000:00:02.0: [drm] *ERROR* Tile0: GT0: load failed: status: Reset = 0, BootROM = 0x1A, UKernel = 0x75, MIA = 0x00, Auth = 0x02
  xe 0000:00:02.0: [drm] *ERROR* Tile0: GT0: illegal workaround KLV data
  xe 0000:00:02.0: [drm] *ERROR* SIGID=101 FATAL (-EINVAL) PROBE: driver loading failed for device 'd740'

Commit 9b15a94a0d44 ("drm/xe/guc: Don't send the multi-queue disable KLV
to the media GT") only skipped the media GT, but the primary GT on NVL-S
has the same problem.

The KLV must only be sent if the hardware supports multi-queue, but that
information is lost because disabling multi-queue clears
multi_queue_engine_class_mask. Keep the mask as the hardware capability
and track the disabled state in a separate flag, which
xe_gt_supports_multi_queue() and xe_gt_has_multi_queue() check. Only tell
the GuC, via the KLV or GUC_CTL_DISABLE_MULTI_QUEUE, if multi-queue is
supported but disabled. This also covers the media GT, so drop the main
GT check.

Fixes: 73c5a253068e ("drm/xe/configfs: Add enable_multi_queue attribute")
Suggested-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---

Notes:
    For drm-xe-fixes, xe_gt_disable_multi_queue() doesn't exist yet: add it as
    in this patch and replace the "multi_queue_engine_class_mask = 0" in
    alloc_primary_gt() with it, otherwise the mask is still cleared and the
    GuC is never told to disable multi-queue.

 drivers/gpu/drm/xe/xe_debugfs.c  |  3 ++-
 drivers/gpu/drm/xe/xe_gt.h       | 14 +++++++++-----
 drivers/gpu/drm/xe/xe_gt_types.h | 10 ++++++++--
 drivers/gpu/drm/xe/xe_guc.c      |  4 +++-
 drivers/gpu/drm/xe/xe_guc_ads.c  |  8 ++++----
 drivers/gpu/drm/xe/xe_pci.c      |  3 ++-
 6 files changed, 28 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 52c50496fa35..3d9a85337195 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -241,7 +241,8 @@ static int info(struct seq_file *m, void *data)
 		drm_printf(&p, "gt%d engines", id);
 		print_engine_mask(&p, gt, gt->info.engine_mask);
 		drm_printf(&p, "gt%d multi_queue_engine_classes", id);
-		print_engine_class_mask(&p, gt->info.multi_queue_engine_class_mask);
+		print_engine_class_mask(&p, xe_gt_has_multi_queue(gt) ?
+					gt->info.multi_queue_engine_class_mask : 0);
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_gt.h b/drivers/gpu/drm/xe/xe_gt.h
index d4784e49420f..bb045e8699a2 100644
--- a/drivers/gpu/drm/xe/xe_gt.h
+++ b/drivers/gpu/drm/xe/xe_gt.h
@@ -155,12 +155,14 @@ static inline bool xe_gt_recovery_pending(struct xe_gt *gt)
  * @gt: the GT object
  * @class: hwe class type
  *
- * Return: true if the hw engine class supports multi queue, else false
+ * Return: true if the hw engine class supports multi queue and multi queue
+ * is not disabled, else false
  */
 static inline bool xe_gt_supports_multi_queue(const struct xe_gt *gt,
 					      enum xe_engine_class class)
 {
-	return gt->info.multi_queue_engine_class_mask & BIT(class);
+	return !gt->info.multi_queue_disabled &&
+	       (gt->info.multi_queue_engine_class_mask & BIT(class));
 }
 
 /**
@@ -169,11 +171,13 @@ static inline bool xe_gt_supports_multi_queue(const struct xe_gt *gt,
  *
  * @gt: the GT object (may be NULL)
  *
- * Return: true if any engine class on @gt supports multi queue, else false
+ * Return: true if any engine class on @gt supports multi queue and multi
+ * queue is not disabled, else false
  */
 static inline bool xe_gt_has_multi_queue(const struct xe_gt *gt)
 {
-	return gt && gt->info.multi_queue_engine_class_mask;
+	return gt && !gt->info.multi_queue_disabled &&
+	       gt->info.multi_queue_engine_class_mask;
 }
 
 /**
@@ -183,7 +187,7 @@ static inline bool xe_gt_has_multi_queue(const struct xe_gt *gt)
  */
 static inline void xe_gt_disable_multi_queue(struct xe_gt *gt)
 {
-	gt->info.multi_queue_engine_class_mask = 0;
+	gt->info.multi_queue_disabled = 1;
 }
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_gt_types.h b/drivers/gpu/drm/xe/xe_gt_types.h
index cc7d6adb6aec..13c7408af9a9 100644
--- a/drivers/gpu/drm/xe/xe_gt_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_types.h
@@ -154,8 +154,9 @@ struct xe_gt {
 		/** @info.gmdid: raw GMD_ID value from hardware */
 		u32 gmdid;
 		/**
-		 * @info.multi_queue_engine_class_mask: Bitmask of engine classes with
-		 * multi queue support enabled.
+		 * @info.multi_queue_engine_class_mask: Bitmask of engine classes
+		 * whose hardware supports multi queue. Not cleared if multi queue
+		 * is disabled, see @info.multi_queue_disabled.
 		 */
 		u16 multi_queue_engine_class_mask;
 		/** @info.id: Unique ID of this GT within the PCI Device */
@@ -178,6 +179,11 @@ struct xe_gt {
 		u8 has_xe2_blt_instructions:1;
 		/** @info.has_wmtp_disabled: hardware fuse indicates WMTP is disabled */
 		u8 has_wmtp_disabled:1;
+		/**
+		 * @info.multi_queue_disabled: multi queue is disabled on this GT,
+		 * e.g. via configfs, even if the hardware supports it.
+		 */
+		u8 multi_queue_disabled:1;
 		/**
 		 * @info.num_geometry_xecore_fuse_regs: Number of 32b-bit fuse
 		 * registers the geometry XeCore mask spans.
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 0e7c78092339..5a1db1d6f795 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -93,6 +93,7 @@ static u32 guc_ctl_debug_flags(struct xe_guc *guc)
 static u32 guc_ctl_feature_flags(struct xe_guc *guc)
 {
 	struct xe_device *xe = guc_to_xe(guc);
+	struct xe_gt *gt = guc_to_gt(guc);
 	u32 flags = GUC_CTL_ENABLE_LITE_RESTORE;
 
 	if (!xe->info.skip_guc_pc)
@@ -111,7 +112,8 @@ static u32 guc_ctl_feature_flags(struct xe_guc *guc)
 	 * On GuC firmware 70.66 and above, the GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE
 	 * Feature KLV is used instead.
 	 */
-	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(xe->drm.dev)) &&
+	if (gt->info.multi_queue_engine_class_mask &&
+	    gt->info.multi_queue_disabled &&
 	    !GUC_FIRMWARE_VER_AT_LEAST(guc, 70, 66))
 		flags |= GUC_CTL_DISABLE_MULTI_QUEUE;
 
diff --git a/drivers/gpu/drm/xe/xe_guc_ads.c b/drivers/gpu/drm/xe/xe_guc_ads.c
index d4b2b54f2027..697431168e06 100644
--- a/drivers/gpu/drm/xe/xe_guc_ads.c
+++ b/drivers/gpu/drm/xe/xe_guc_ads.c
@@ -16,7 +16,6 @@
 #include "regs/xe_gt_regs.h"
 #include "regs/xe_guc_regs.h"
 #include "xe_bo.h"
-#include "xe_configfs.h"
 #include "xe_gt.h"
 #include "xe_gt_ccs_mode.h"
 #include "xe_gt_mcr.h"
@@ -403,10 +402,11 @@ static void guc_waklv_init(struct xe_guc_ads *ads)
 	/*
 	 * On GuC firmware 70.66 and above, use the Feature KLV (shared with the
 	 * WA KLV buffer); older firmware uses GUC_CTL_DISABLE_MULTI_QUEUE in
-	 * the init params instead. Only the primary GT supports multi-queue.
+	 * the init params instead. Only GuC builds for multi-queue capable
+	 * hardware know this KLV, and some others fail to load if it is sent.
 	 */
-	if (xe_gt_is_main_type(gt) &&
-	    !xe_configfs_get_enable_multi_queue(to_pci_dev(gt_to_xe(gt)->drm.dev)) &&
+	if (gt->info.multi_queue_engine_class_mask &&
+	    gt->info.multi_queue_disabled &&
 	    GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 66)) {
 		u32 data = 1;
 
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 74295da1537d..f5dbbf14677b 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -932,7 +932,8 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
 	gt->info.has_sem64 = graphics_desc->has_sem64 &&
 		!(GRAPHICS_VERx100(xe) == 3510 && xe->info.step.graphics < STEP_B0);
 	gt->info.multi_queue_engine_class_mask = graphics_desc->multi_queue_engine_class_mask;
-	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(xe->drm.dev))) {
+	if (gt->info.multi_queue_engine_class_mask &&
+	    !xe_configfs_get_enable_multi_queue(to_pci_dev(xe->drm.dev))) {
 		xe_gt_info(gt, "Multi-queue disabled via configfs\n");
 		xe_gt_disable_multi_queue(gt);
 	}

base-commit: 484e9abf6add74fcf8612cddc91862e18189ecdb
-- 
2.43.0

