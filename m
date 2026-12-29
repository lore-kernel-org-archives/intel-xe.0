Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2DD606A330
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djM8yxxY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFD3410ED9D;
	Tue, 29 Dec 2026 11:28:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92C2E10EFA9
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543693; x=1830079693;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=9+YphcefQAo5adaWFfE4V9FKaN2ACxujIpQz4yaptzs=;
 b=djM8yxxYGCqdIfsVfB3YsisWaTci00Tb8D9yBNafGlFK/1zKN5KmzLdu
 0t3dy2HH2pSOcfjkYmOOXc6dcQaOoeXgPw+7vhD2wFaUozYQHoNqdRzpG
 MEO5fvcDpsnfd/ZY51vD+XEyubOAqiHQjBpzt53lOmQFF9zzTOTiF6vi9
 OwOYh6fvxMpURIINK6I2obA28F15E3T8VZXIga46TEeiT0Jy0oRw0iVM8
 VOrIAplm2MlrHj+hAX61DCdiewhU8cQjFLMdLviyOeggoGLQ94HGz8wys
 ryF69BFdGeuP2FCltvlfK2+/ey/pY+NjIEle9nDCnLYmfOTqJucVkXjEV g==;
X-CSE-ConnectionGUID: ust39EtmSdyG4c+sbmDElw==
X-CSE-MsgGUID: qEFvkRYfSsKGCawdDli2AA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476592"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476592"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:28:11 -0800
X-CSE-ConnectionGUID: /bCCftrLRgaMFYj/Ff9dYA==
X-CSE-MsgGUID: 6Y/53TxeQq6J0uNCp6tLlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392434"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:28:10 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC v3 08/11] drm/xe/vf: Query and register debug state capture
 buffer
Date: Tue, 29 Dec 2026 16:57:54 +0530
Message-ID: <20261229112745.3342836-21-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Query size of VF debug error capture buffer to be allocated from GuC
during VF initialization and allocate buffer for the same. A zero size
indicates that the PF did not enable the feature and so skip allocation.
Register the BO with GuC if allocated.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
V2 -> V3:
- Fixed review comments (Daniele, Sashiko).

V1 -> V2:
- Merge Query and register of VF debug error capture into one commit,
separating guc log registration (Daniel).
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c       |  70 ++++++++++--
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h       |   3 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h |  15 +++
 drivers/gpu/drm/xe/xe_guc.c               |   4 +
 drivers/gpu/drm/xe/xe_guc_capture.c       | 125 +++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_capture.h       |   2 +
 drivers/gpu/drm/xe/xe_uc.c                |   3 +-
 7 files changed, 210 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index 8a202845441e..c8934197ab56 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -27,6 +27,7 @@
 #include "xe_gt_sriov_vf.h"
 #include "xe_gt_sriov_vf_types.h"
 #include "xe_guc.h"
+#include "xe_guc_capture.h"
 #include "xe_guc_ct.h"
 #include "xe_guc_log.h"
 #include "xe_guc_hxg_helpers.h"
@@ -1417,23 +1418,32 @@ static int vf_post_migration_fixups(struct xe_gt *gt)
 static int vf_post_migration_debug_logs(struct xe_gt *gt)
 {
 	struct xe_guc_log *log = &gt->uc.guc.log;
-	int err;
-
-	if (!log->bo)
-		return 0;
+	struct xe_guc *guc = &gt->uc.guc;
+	int err = 0;
 
 	/*
 	 * We do not need to worry about xe_guc_log_size(log) == 0 or
-	 * xe_guc_log_size(log) != xe_bo_size(log->bo), as this is a mismatch
+	 * xe_guc_log_size(log) != xe_bo_size(log->bo) as this is a mismatch
 	 * of GuC configuration and GuC fails with INCOMPATIBLE_VF_IMAGE_CONFIG
-	 * error during migration.
-	 * So, we can just proceed with BO registration at this step.
+	 * error during migration. So, we can just proceed with BO registration
+	 * at this step.
 	 */
 
-	err = xe_guc_log_vf_register(log);
-	if (err)
-		xe_gt_err(gt, "Failed to register VF GuC log buffer\n");
+	if (xe_guc_log_vf_enabled(log)) {
+		err = xe_guc_log_vf_register(log);
+		if (err) {
+			xe_gt_sriov_err(gt, "Failed to register VF GuC log buffer\n");
+			goto out_err;
+		}
+	}
 
+	if (xe_guc_capture_vf_enabled(guc)) {
+		err = xe_guc_capture_vf_register_error_state(guc);
+		if (err)
+			xe_gt_sriov_err(gt, "Failed to register VF error state capture buffer\n");
+	}
+
+out_err:
 	return err;
 }
 
@@ -1773,3 +1783,43 @@ int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr)
 				 GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY,
 				 addr);
 }
+
+/**
+ * xe_gt_sriov_vf_guc_debug_state_capture_buff_size() - Get the size of the
+ * GuC debug state capture buffer.
+ * @gt: the &xe_gt
+ * @size: the &size of the GuC debug state capture buffer
+ *
+ * With size is zero means either it is not supported or not enabled by PF.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt, u32 *size)
+{
+	int key = GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY;
+
+	if (!xe_gt_sriov_vf_debug_log_supported(gt)) {
+		*size = 0;
+		return 0;
+	}
+
+	return guc_action_query_single_klv32(&gt->uc.guc, key, size);
+}
+
+/**
+ * xe_gt_sriov_vf_register_debug_state_capt_buff() - Register the GuC debug
+ * state capture buffer for VF
+ * @gt: the &xe_gt
+ * @addr: the address of the GuC debug state capture buffer
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_gt_sriov_vf_register_debug_state_capt_buff(struct xe_gt *gt, u64 addr)
+{
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+	xe_gt_assert(gt, IS_ALIGNED(addr, SZ_64));
+
+	return xe_guc_self_cfg64(&gt->uc.guc,
+				 GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_KEY,
+				 addr);
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
index f055f6d3d953..e77dc0fbad65 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
@@ -48,4 +48,7 @@ bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
 int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
 int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
 
+int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt,
+						     u32 *size);
+int xe_gt_sriov_vf_register_debug_state_capt_buff(struct xe_gt *gt, u64 addr);
 #endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
index 466f0abd9c28..ee16d4bbfde1 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
@@ -11,6 +11,8 @@
 #include <linux/workqueue.h>
 #include "xe_uc_fw_types.h"
 
+struct xe_bo;
+
 /**
  * struct xe_gt_sriov_vf_selfconfig - VF configuration data.
  */
@@ -83,6 +85,17 @@ struct xe_gt_sriov_vf_migration {
 	bool ggtt_need_fixes;
 };
 
+/**
+ * struct xe_gt_sriov_vf_debug_log - VF debug log data.
+ */
+struct xe_gt_sriov_vf_debug_log {
+	/** @capture: GuC capture configuration. */
+	struct {
+		/** @capture.bo: buffer object for GuC capture. */
+		struct xe_bo *bo;
+	} capture;
+};
+
 /**
  * struct xe_gt_sriov_vf - GT level VF virtualization data.
  */
@@ -97,6 +110,8 @@ struct xe_gt_sriov_vf {
 	struct xe_gt_sriov_vf_runtime runtime;
 	/** @migration: migration data for the VF. */
 	struct xe_gt_sriov_vf_migration migration;
+	/** @debug: debug configuration for VF */
+	struct xe_gt_sriov_vf_debug_log debug;
 };
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 83a3c761eaff..155e942fa986 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -813,6 +813,10 @@ static int xe_guc_init_vf(struct xe_guc *guc)
 		goto out;
 
 	ret = xe_guc_log_init(&guc->log);
+	if (ret)
+		goto out;
+
+	ret = xe_guc_capture_init(guc);
 out:
 	return ret;
 }
diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
index 08871f0fe451..66ecd665eeb1 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.c
+++ b/drivers/gpu/drm/xe/xe_guc_capture.c
@@ -14,12 +14,14 @@
 #include "regs/xe_engine_regs.h"
 #include "regs/xe_gt_regs.h"
 
+#include "xe_bo.h"
 #include "xe_bo_types.h"
 #include "xe_device.h"
 #include "xe_exec_queue_types.h"
 #include "xe_gt.h"
 #include "xe_gt_mcr.h"
 #include "xe_gt_printk.h"
+#include "xe_gt_sriov_printk.h"
 #include "xe_guc.h"
 #include "xe_guc_capture.h"
 #include "xe_guc_capture_types.h"
@@ -2147,6 +2149,86 @@ void xe_guc_capture_steered_list_init(struct xe_guc *guc)
 	guc_capture_create_prealloc_nodes(guc);
 }
 
+static size_t xe_guc_capture_buff_size(struct xe_guc *guc)
+{
+	struct xe_gt *gt = guc_to_gt(guc);
+	char size_str[10];
+	u32 size;
+	int err;
+
+	if (!IS_SRIOV_VF(gt_to_xe(gt)))
+		return 0;
+
+	err = xe_gt_sriov_vf_guc_debug_state_capture_buff_size(gt, &size);
+	if (err) {
+		xe_gt_err(gt, "Failed to query error state capture buffer size!\n");
+		size = 0;
+		goto out;
+	}
+
+	if (!size) {
+		xe_gt_dbg(gt, "VF error state capture not enabled by PF\n");
+		goto out;
+	}
+
+	string_get_size(size, 1, STRING_UNITS_2, size_str, sizeof(size_str));
+	xe_gt_sriov_info(gt, "VF error state capture size is %s\n", size_str);
+out:
+	return PAGE_ALIGN(size);
+}
+
+static void vf_guc_fini_capture(void *arg)
+{
+	struct xe_guc *guc = arg;
+	struct xe_gt *gt = guc_to_gt(guc);
+
+	gt->sriov.vf.debug.capture.bo = NULL;
+}
+
+static int guc_capture_vf_init(struct xe_guc *guc, size_t size)
+{
+	struct xe_device *xe = guc_to_xe(guc);
+	struct xe_gt *gt = guc_to_gt(guc);
+	struct xe_tile *tile = gt_to_tile(gt);
+	struct xe_bo *bo;
+	int err;
+
+	if (!IS_SRIOV_VF(xe))
+		return 0;
+
+	if (gt->sriov.vf.debug.capture.bo)
+		return 0;
+
+	if (!size)
+		return -EINVAL;
+
+	bo = xe_managed_bo_create_pin_map(xe, tile, size,
+					  XE_BO_FLAG_VRAM_IF_DGFX(tile) |
+					  XE_BO_FLAG_GGTT |
+					  XE_BO_FLAG_GGTT_INVALIDATE |
+					  XE_BO_FLAG_PINNED_NORESTORE |
+					  xe_guc_bo_wa_flags(gt));
+	if (IS_ERR(bo)) {
+		err = PTR_ERR(bo);
+		goto out_err;
+	}
+
+	xe_map_memset(xe, &bo->vmap, 0, 0, xe_bo_size(bo));
+	gt->sriov.vf.debug.capture.bo = bo;
+
+	err = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_capture, guc);
+	if (err)
+		goto out_err;
+
+	guc_capture_create_prealloc_nodes(guc);
+
+	return 0;
+
+out_err:
+	xe_gt_sriov_err(gt, "Failed to initialize guc capture for VF %d\n", err);
+	return err;
+}
+
 /*
  * xe_guc_capture_init - Init for GuC register capture
  * @guc: The GuC object
@@ -2158,6 +2240,15 @@ void xe_guc_capture_steered_list_init(struct xe_guc *guc)
  */
 int xe_guc_capture_init(struct xe_guc *guc)
 {
+	size_t size = 0;
+
+	if (IS_SRIOV_VF(guc_to_xe(guc))) {
+		size = xe_guc_capture_buff_size(guc);
+
+		if (!size)
+			return 0;
+	}
+
 	guc->capture = drmm_kzalloc(guc_to_drm(guc), sizeof(*guc->capture), GFP_KERNEL);
 	if (!guc->capture)
 		return -ENOMEM;
@@ -2167,5 +2258,37 @@ int xe_guc_capture_init(struct xe_guc *guc)
 	INIT_LIST_HEAD(&guc->capture->outlist);
 	INIT_LIST_HEAD(&guc->capture->cachelist);
 
-	return 0;
+	return guc_capture_vf_init(guc, size);
+}
+
+/**
+ * xe_guc_capture_vf_enabled - Check if VF error state capture is enabled
+ * @guc: The GuC object
+ *
+ * Returns: true if VF error state capture is enabled, false otherwise.
+ */
+bool xe_guc_capture_vf_enabled(struct xe_guc *guc)
+{
+	return IS_SRIOV_VF(guc_to_xe(guc)) &&
+		guc_to_gt(guc)->sriov.vf.debug.capture.bo;
+}
+
+/**
+ * xe_guc_capture_vf_register_error_state - Register GuC error state capture
+ * buffer of the VF.
+ * @guc: The GuC object
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_guc_capture_vf_register_error_state(struct xe_guc *guc)
+{
+	struct xe_gt *gt = guc_to_gt(guc);
+	struct xe_bo *bo = gt->sriov.vf.debug.capture.bo;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+
+	if (!xe_guc_capture_vf_enabled(guc))
+		return 0;
+
+	return xe_gt_sriov_vf_register_debug_state_capt_buff(gt, xe_bo_ggtt_addr(bo));
 }
diff --git a/drivers/gpu/drm/xe/xe_guc_capture.h b/drivers/gpu/drm/xe/xe_guc_capture.h
index fcd4f1298536..12f6cd66cf91 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.h
+++ b/drivers/gpu/drm/xe/xe_guc_capture.h
@@ -59,5 +59,7 @@ void xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q);
 void xe_guc_capture_steered_list_init(struct xe_guc *guc);
 void xe_guc_capture_put_matched_nodes(struct xe_guc *guc);
 int xe_guc_capture_init(struct xe_guc *guc);
+bool xe_guc_capture_vf_enabled(struct xe_guc *guc);
+int xe_guc_capture_vf_register_error_state(struct xe_guc *guc);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
index 9c2c5e5b5252..870010037660 100644
--- a/drivers/gpu/drm/xe/xe_uc.c
+++ b/drivers/gpu/drm/xe/xe_uc.c
@@ -14,6 +14,7 @@
 #include "xe_gt_printk.h"
 #include "xe_gt_sriov_vf.h"
 #include "xe_guc.h"
+#include "xe_guc_capture.h"
 #include "xe_guc_ct.h"
 #include "xe_guc_log.h"
 #include "xe_guc_pc.h"
@@ -303,7 +304,7 @@ static int vf_uc_load_hw(struct xe_uc *uc)
 	if (err)
 		return err;
 
-	return 0;
+	return xe_guc_capture_vf_register_error_state(&uc->guc);
 }
 
 /*
-- 
2.53.0

