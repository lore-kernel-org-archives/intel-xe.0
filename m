Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C13606A335
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mYrrhKko
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 794DB10F554;
	Tue, 29 Dec 2026 11:28:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB0BF10EFA9
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543687; x=1830079687;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=w1zLuBpVDppfTsD+TZH4U/L6cstPGiatCvwD3ZBly6Y=;
 b=mYrrhKkogHjcEVLuH66Yq+ckJGzanGqovMw/bPtIw5dEwMzs8U64eGAJ
 7bd+HrPnBIh2L32KLQWZwnEekYy/+8Wn5pxIdc7yzKAEsGhvmK19SCEyP
 9h9F7I2OteBdEoRrTrSQceoACVob/MmU0xmRzABR57ae6QmeYUPCbR6h0
 MI1NmfUF66Ckweu149tNLzqJoqyRCzlR9k6jKNvyKaQXtYhrx+M1xpl75
 JV0uXfNv27Ho++V7nTyFWxlk24+zcFr75TuWCpvky08Me/X+eelIZNsZY
 3yffB61HEeRohj6Np5de5bozjIuan/sSqoSQjlE9ZMd7Y2QsK3UWBItvk Q==;
X-CSE-ConnectionGUID: eSzwjR90SiOWmepD3tFe9A==
X-CSE-MsgGUID: lj5N0KduSZS9DGVK4xTzUg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476584"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476584"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:28:04 -0800
X-CSE-ConnectionGUID: CeF/sQHyQrGaAV4MKVWubw==
X-CSE-MsgGUID: 4sl5ElB/RrmR7pBGVtiwWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392420"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:28:03 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC v3 04/11] drm/xe/vf: Query and register VF GuC log buffer
Date: Tue, 29 Dec 2026 16:57:50 +0530
Message-ID: <20261229112745.3342836-17-satyanarayana.k.v.p@intel.com>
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

Query size of VF Guc log buffer to be allocated from GuC during VF
initialization and allocate buffer for the same. A zero size
indicates that the PF did not enable the feature and so skip
allocation. Register the BO with GuC if allocated.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
V2 -> V3:
- Made the debug print as xe_gt_dbg (Daniele).
- Squash "Enable VF debug logging only on supported GUC versions" into
this commit (Daniele).
- Updated xe_guc_log_vf_enabled() function (Sashiko).
- Registered guc log buffer after VF migration (Sashiko).

V1 -> V2:
- Merge Query and register of VF GuC log into one commit, separating
debug capture log registration.
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 79 +++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  4 ++
 drivers/gpu/drm/xe/xe_guc.c         | 25 +++++++--
 drivers/gpu/drm/xe/xe_guc_log.c     | 67 +++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_log.h     |  4 ++
 drivers/gpu/drm/xe/xe_uc.c          |  5 ++
 6 files changed, 179 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index f28af714e784..8a202845441e 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -19,6 +19,7 @@
 #include "regs/xe_gt_regs.h"
 
 #include "xe_assert.h"
+#include "xe_bo.h"
 #include "xe_device.h"
 #include "xe_ggtt.h"
 #include "xe_gt.h"
@@ -27,6 +28,7 @@
 #include "xe_gt_sriov_vf_types.h"
 #include "xe_guc.h"
 #include "xe_guc_ct.h"
+#include "xe_guc_log.h"
 #include "xe_guc_hxg_helpers.h"
 #include "xe_guc_relay.h"
 #include "xe_guc_submit.h"
@@ -1412,6 +1414,29 @@ static int vf_post_migration_fixups(struct xe_gt *gt)
 	return 0;
 }
 
+static int vf_post_migration_debug_logs(struct xe_gt *gt)
+{
+	struct xe_guc_log *log = &gt->uc.guc.log;
+	int err;
+
+	if (!log->bo)
+		return 0;
+
+	/*
+	 * We do not need to worry about xe_guc_log_size(log) == 0 or
+	 * xe_guc_log_size(log) != xe_bo_size(log->bo), as this is a mismatch
+	 * of GuC configuration and GuC fails with INCOMPATIBLE_VF_IMAGE_CONFIG
+	 * error during migration.
+	 * So, we can just proceed with BO registration at this step.
+	 */
+
+	err = xe_guc_log_vf_register(log);
+	if (err)
+		xe_gt_err(gt, "Failed to register VF GuC log buffer\n");
+
+	return err;
+}
+
 static void vf_post_migration_rearm(struct xe_gt *gt)
 {
 	VF_MIGRATION_INJECT_WAIT(gt, RESTART_JOBS);
@@ -1527,6 +1552,7 @@ static void vf_post_migration_recovery(struct xe_gt *gt)
 	}
 
 	vf_post_migration_kickstart(gt);
+	vf_post_migration_debug_logs(gt);
 
 	xe_gt_sriov_notice(gt, "migration recovery ended\n");
 	return;
@@ -1694,3 +1720,56 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt)
 
 	return atomic_read(&gt->sriov.vf.migration.fixups_complete_count);
 }
+
+/**
+ * xe_gt_sriov_vf_debug_log_supported - Check if debug logging is supported for VF
+ * @gt: the &xe_gt instance to check
+ *
+ * VF debug log support is available starting from GuC compatible version 1.48.0.
+ *
+ * Return: true if debug logging is supported, false otherwise.
+ */
+bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt)
+{
+	struct xe_uc_fw_version guc_version;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+
+	xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
+	return MAKE_GUC_VER_STRUCT(guc_version) >= MAKE_GUC_VER(1, 48, 0);
+}
+
+/**
+ * xe_gt_sriov_vf_guc_log_buff_size() - Get the size of the GuC log buffer.
+ * @gt: the &xe_gt
+ * @size: the &size of the GuC log buffer
+ *
+ * With size is zero means either it is not supported or not enabled by PF.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size)
+{
+	int key = GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY;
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
+ * xe_gt_sriov_vf_register_guc_log_buff() - Register GuC log buffer for VF
+ * @gt: the &xe_gt
+ * @addr: the address of the GuC log buffer
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr)
+{
+	return xe_guc_self_cfg64(&gt->uc.guc,
+				 GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY,
+				 addr);
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
index 89226420884a..f055f6d3d953 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
@@ -44,4 +44,8 @@ int xe_gt_sriov_vf_print_version(struct xe_gt *gt, struct drm_printer *p);
 int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
 int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
 
+bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
+int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
+int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 0c90b5b8a985..83a3c761eaff 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -797,6 +797,26 @@ int xe_guc_init_noalloc(struct xe_guc *guc)
 	return ret;
 }
 
+static int xe_guc_init_vf(struct xe_guc *guc)
+{
+	struct xe_device *xe = guc_to_xe(guc);
+	int ret;
+
+	xe_gt_assert(guc_to_gt(guc), IS_SRIOV_VF(xe));
+
+	ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
+	if (ret)
+		goto out;
+
+	ret = xe_guc_ct_init(&guc->ct);
+	if (ret)
+		goto out;
+
+	ret = xe_guc_log_init(&guc->log);
+out:
+	return ret;
+}
+
 int xe_guc_init(struct xe_guc *guc)
 {
 	struct xe_device *xe = guc_to_xe(guc);
@@ -828,13 +848,10 @@ int xe_guc_init(struct xe_guc *guc)
 	}
 
 	if (IS_SRIOV_VF(xe)) {
-		ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
+		ret = xe_guc_init_vf(guc);
 		if (ret)
 			goto out;
 
-		ret = xe_guc_ct_init(&guc->ct);
-		if (ret)
-			goto out;
 		return 0;
 	}
 
diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index 2e384befcc62..8bff2db9380e 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -21,6 +21,7 @@
 #include "xe_devcoredump.h"
 #include "xe_force_wake.h"
 #include "xe_gt_printk.h"
+#include "xe_gt_sriov_printk.h"
 #include "xe_gt_types.h"
 #include "xe_guc.h"
 #include "xe_map.h"
@@ -828,14 +829,59 @@ void xe_guc_log_print_lfd(struct xe_guc_log *log, struct drm_printer *p)
 	xe_guc_log_snapshot_free(snapshot);
 }
 
+/**
+ * xe_guc_log_vf_enabled() - Check if VF GuC log is enabled
+ * @log: &log
+ *
+ * Returns: true if VF GuC log is enabled, false otherwise.
+ */
+bool xe_guc_log_vf_enabled(struct xe_guc_log *log)
+{
+	struct xe_gt *gt = log_to_gt(log);
+
+	return IS_SRIOV_VF(gt_to_xe(gt)) && log->bo;
+}
+
+size_t xe_guc_log_size(struct xe_guc_log *log)
+{
+	struct xe_gt *gt = log_to_gt(log);
+	u32 size = GUC_LOG_SIZE;
+	char size_str[10];
+	int err;
+
+	if (!IS_SRIOV_VF(gt_to_xe(gt)))
+		return size;
+
+	err = xe_gt_sriov_vf_guc_log_buff_size(gt, &size);
+	if (err) {
+		xe_gt_err(gt, "Failed to query Guc log size!\n");
+		size = 0;
+		goto out;
+	}
+
+	if (!size) {
+		xe_gt_dbg(gt, "VF GuC log not enabled by PF\n");
+		goto out;
+	}
+
+	string_get_size(size, 1, STRING_UNITS_2, size_str, sizeof(size_str));
+	xe_gt_sriov_info(gt, "VF Guc log size is %s\n", size_str);
+out:
+	return PAGE_ALIGN(size);
+}
+
 int xe_guc_log_init(struct xe_guc_log *log)
 {
 	struct xe_device *xe = log_to_xe(log);
 	struct xe_gt *gt = log_to_gt(log);
 	struct xe_tile *tile = gt_to_tile(gt);
+	size_t size = xe_guc_log_size(log);
 	struct xe_bo *bo;
 
-	bo = xe_managed_bo_create_pin_map(xe, tile, GUC_LOG_SIZE,
+	if (!size)
+		return 0;
+
+	bo = xe_managed_bo_create_pin_map(xe, tile, size,
 					  XE_BO_FLAG_SYSTEM |
 					  XE_BO_FLAG_GGTT |
 					  XE_BO_FLAG_GGTT_INVALIDATE |
@@ -888,6 +934,25 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log, enum guc_log_type typ
 	return overflow;
 }
 
+/**
+ * xe_guc_log_vf_register() - Register GuC log buffer of the VF.
+ * @log: The log object.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_guc_log_vf_register(struct xe_guc_log *log)
+{
+	struct xe_gt *gt = log_to_gt(log);
+	struct xe_bo *bo = log->bo;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+
+	if (!xe_guc_log_vf_enabled(log))
+		return 0;
+
+	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
+}
+
 #if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
 #include "tests/xe_guc_log_kunit.c"
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
index bb6415271e5f..8d3d924b3429 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.h
+++ b/drivers/gpu/drm/xe/xe_guc_log.h
@@ -81,4 +81,8 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
 				   enum guc_log_type type,
 				   unsigned int full_cnt);
 
+bool xe_guc_log_vf_enabled(struct xe_guc_log *log);
+int xe_guc_log_vf_register(struct xe_guc_log *log);
+size_t xe_guc_log_size(struct xe_guc_log *log);
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
index ff13f6e6ccb6..9c2c5e5b5252 100644
--- a/drivers/gpu/drm/xe/xe_uc.c
+++ b/drivers/gpu/drm/xe/xe_uc.c
@@ -15,6 +15,7 @@
 #include "xe_gt_sriov_vf.h"
 #include "xe_guc.h"
 #include "xe_guc_ct.h"
+#include "xe_guc_log.h"
 #include "xe_guc_pc.h"
 #include "xe_guc_rc.h"
 #include "xe_guc_engine_activity.h"
@@ -298,6 +299,10 @@ static int vf_uc_load_hw(struct xe_uc *uc)
 	if (err)
 		return err;
 
+	err = xe_guc_log_vf_register(&uc->guc.log);
+	if (err)
+		return err;
+
 	return 0;
 }
 
-- 
2.53.0

