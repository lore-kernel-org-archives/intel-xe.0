Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75745606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F6qk3mOY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F352112FED;
	Fri,  4 Dec 2026 14:47:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10584112FEB
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395655; x=1827931655;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Gr+S9EKahxhrnDEeF7Ye/TRDr9yxBE8To4U4BBtjzVI=;
 b=F6qk3mOYjjUb3FggIhYRYWYfiENHa5zX9q+RQlCCtde6t2twEusLAZH0
 pBsruz3drMv7FoeAvRTv8+bj3yX/hX5gFounydo2iwM9qAxrfVhjubPre
 SrB3YEjpxJtFiFoKmkZ0Ogx0qe4yQblurhDQl4JLip6ZSRUX0EPeXDvAz
 EM+dCAQaA6FiEuo1y0hpstITiuygKzZdJMZ+0YvAajJv3mOQtSzteeWZy
 Hfq4JP1ATxeBJ1gnyoB7uneeKRCi+mw2i5SKuAJfXdNQiHasxtfihlNaI
 UiSMBUseEXouFxkE/Jy3YIia79d33LkFvUY9E6WUvo4/ub3jhfNeh7IK8 Q==;
X-CSE-ConnectionGUID: nfhFQDasQ1iDesD0/AovMg==
X-CSE-MsgGUID: 36OMesXBQZyeRHlSJUlpcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235295"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235295"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:34 -0800
X-CSE-ConnectionGUID: iVcDoYUFTiamfzl1VqS90A==
X-CSE-MsgGUID: TlgvdX0HS8apAcP2WSMurw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095746"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:33 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 08/11] drm/xe/vf: Initialize GuC logging buffers during GuC setup
Date: Fri,  4 Dec 2026 20:17:21 +0530
Message-ID: <20261204144712.3520695-21-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Initialize VF GuC log and debug capture resources as part of GuC
initialization, so their buffers are ready before the VF GuC load path
registers them.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
---
 drivers/gpu/drm/xe/xe_guc.c           |  73 ++++++++++---
 drivers/gpu/drm/xe/xe_guc_ct.c        |   3 +
 drivers/gpu/drm/xe/xe_guc_debugfs.c   |  35 +++++++
 drivers/gpu/drm/xe/xe_guc_log.c       | 143 +++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_log.h       |   5 +-
 drivers/gpu/drm/xe/xe_guc_log_types.h |   6 ++
 6 files changed, 248 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index b0d8cc35de62..7af24e557f2b 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -260,10 +260,31 @@ static void guc_print_params(struct xe_guc *guc)
 		xe_gt_dbg(gt, "GuC param[%2d] = 0x%08x\n", i, params[i]);
 }
 
+static void guc_init_params_vf(struct xe_guc *guc)
+{
+	bool debug_capt_en = xe_guc_debug_capture_support(&guc->ads);
+	bool guc_log_en = xe_guc_log_vf_supported(&guc->log);
+	u32 *params = guc->params;
+
+	params[GUC_CTL_LOG_PARAMS] = guc_log_en ? guc_ctl_log_params_flags(guc) : 0;
+	params[GUC_CTL_DEBUG] = guc_log_en ? guc_ctl_debug_flags(guc) : 0;
+	params[GUC_CTL_ADS] = debug_capt_en ? guc_ctl_ads_flags(guc) : 0;
+	params[GUC_CTL_FEATURE] = 0;
+	params[GUC_CTL_WA] = 0;
+	params[GUC_CTL_DEVID] = guc_ctl_devid(guc);
+
+	guc_print_params(guc);
+}
+
 static void guc_init_params(struct xe_guc *guc)
 {
 	u32 *params = guc->params;
 
+	if (IS_SRIOV_VF(guc_to_xe(guc))) {
+		guc_init_params_vf(guc);
+		return;
+	}
+
 	params[GUC_CTL_LOG_PARAMS] = guc_ctl_log_params_flags(guc);
 	params[GUC_CTL_FEATURE] = 0;
 	params[GUC_CTL_DEBUG] = guc_ctl_debug_flags(guc);
@@ -796,6 +817,44 @@ int xe_guc_init_noalloc(struct xe_guc *guc)
 	return ret;
 }
 
+static int guc_init_vf(struct xe_guc *guc)
+{
+	struct xe_device *xe = guc_to_xe(guc);
+	struct xe_gt *gt = guc_to_gt(guc);
+	int ret;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(xe));
+
+	ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
+	if (ret)
+		goto out;
+
+	xe_sriov_vf_debug_log_init_early(xe);
+
+	ret = xe_guc_log_init(&guc->log);
+	if (ret)
+		goto out;
+
+	ret = xe_guc_capture_init(guc);
+	if (ret)
+		goto out;
+
+	ret = xe_guc_ads_init(&guc->ads);
+	if (ret)
+		goto out;
+
+	ret = xe_guc_ct_init(&guc->ct);
+	if (ret)
+		goto out;
+
+	guc_init_params(guc);
+
+	return 0;
+out:
+	xe_log_err(gt, GUC, ret, "Initialization error\n");
+	return ret;
+}
+
 int xe_guc_init(struct xe_guc *guc)
 {
 	struct xe_device *xe = guc_to_xe(guc);
@@ -826,18 +885,8 @@ int xe_guc_init(struct xe_guc *guc)
 		xe_gt_notice(gt, "indirect ring state requires WA in GuC submit ver 1.26+\n");
 	}
 
-	if (IS_SRIOV_VF(xe)) {
-		ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
-		if (ret)
-			goto out;
-
-		xe_sriov_vf_debug_log_init_early(xe);
-
-		ret = xe_guc_ct_init(&guc->ct);
-		if (ret)
-			goto out;
-		return 0;
-	}
+	if (IS_SRIOV_VF(xe))
+		return guc_init_vf(guc);
 
 	ret = xe_guc_log_init(&guc->log);
 	if (ret)
diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
index 121955ac4abf..3cc1851b96ad 100644
--- a/drivers/gpu/drm/xe/xe_guc_ct.c
+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
@@ -1863,6 +1863,9 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
 	case XE_GUC_ACTION_NOTIFY_FLUSH_LOG_BUFFER_TO_FILE:
 		/* FIXME: Handle this */
 		break;
+	case XE_GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY:
+		ret = xe_guc_log_vf_handler(&guc->log, payload, adj_len);
+		break;
 	case XE_GUC_ACTION_NOTIFY_MEMORY_CAT_ERROR:
 		ret = xe_guc_exec_queue_memory_cat_error_handler(guc, payload,
 								 adj_len);
diff --git a/drivers/gpu/drm/xe/xe_guc_debugfs.c b/drivers/gpu/drm/xe/xe_guc_debugfs.c
index 2f23119686d4..bc5f10a34236 100644
--- a/drivers/gpu/drm/xe/xe_guc_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_guc_debugfs.c
@@ -5,6 +5,8 @@
 
 #include "xe_guc_debugfs.h"
 
+#include <linux/zstd.h>
+
 #include <drm/drm_debugfs.h>
 #include <drm/drm_managed.h>
 
@@ -104,6 +106,35 @@ static int guc_pc(struct xe_guc *guc, struct drm_printer *p)
 	return 0;
 }
 
+static int guc_log_vf(struct xe_guc *guc, struct drm_printer *p)
+{
+	struct seq_file *m = p->arg;
+	size_t size;
+	char *buf;
+
+	size = xe_guc_log_vf_size(&guc->log);
+	if (!size) {
+		drm_printf(p, "GuC log capture from VF is not supported / disabled by PF!!!\n");
+		return 0;
+	}
+
+	if (IS_ENABLED(CONFIG_DRM_XE_COMPRESS_DUMP))
+		size = max(size, zstd_compress_bound(size));
+
+	if (seq_get_buf(m, &buf) <= size) {
+		seq_commit(m, -1);
+		return 0;
+	}
+
+	xe_guc_log_vf_print(&guc->log, p);
+
+	return 0;
+}
+
+static const struct drm_info_list vf_only_debugfs_list[] = {
+	{ "guc_log", .show = guc_debugfs_show, .data = guc_log_vf },
+};
+
 /*
  * only for GuC debugfs files which can be safely used on the VF as well:
  * - without access to the GuC privileged registers
@@ -144,5 +175,9 @@ void xe_guc_debugfs_register(struct xe_guc *guc, struct dentry *parent)
 			drm_debugfs_create_files(slpc_debugfs_list,
 						 ARRAY_SIZE(slpc_debugfs_list),
 						 parent, minor);
+	} else {
+		drm_debugfs_create_files(vf_only_debugfs_list,
+					 ARRAY_SIZE(vf_only_debugfs_list),
+					 parent, minor);
 	}
 }
diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index 0ed905c739dd..e2cf275b7fd7 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -13,6 +13,7 @@
 #include <linux/utsname.h>
 #include <drm/drm_managed.h>
 
+#include "abi/guc_actions_abi.h"
 #include "abi/guc_lfd_abi.h"
 #include "regs/xe_guc_regs.h"
 #include "xe_bo.h"
@@ -21,6 +22,7 @@
 #include "xe_gt_printk.h"
 #include "xe_gt_types.h"
 #include "xe_guc.h"
+#include "xe_guc_ct.h"
 #include "xe_map.h"
 #include "xe_mmio.h"
 #include "xe_module.h"
@@ -45,6 +47,8 @@
 #define GUC_LOG_BUFFER_STATE_HEADER_LENGTH	4096
 #define GUC_LOG_BUFFER_INIT_CONFIG		3
 
+#define GUC_LOG_VF_READY_TIMEOUT               (5 * HZ)
+
 struct guc_log_buffer_entry_list {
 	u32 offset;
 	u32 rd_ptr;
@@ -223,8 +227,13 @@ struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log,
 
 	snapshot->ktime = ktime_get_boottime_ns();
 	snapshot->level = log->level;
-	snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
-	snapshot->ver_want = guc->fw.versions.wanted;
+	if (!IS_SRIOV_VF(xe)) {
+		snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
+		snapshot->ver_want = guc->fw.versions.wanted;
+	} else {
+		snapshot->ver_found = gt->sriov.vf.guc_version;
+		snapshot->ver_want = gt->sriov.vf.wanted_guc_version;
+	}
 	snapshot->path = guc->fw.path;
 
 	return snapshot;
@@ -825,8 +834,9 @@ bool xe_guc_log_vf_supported(struct xe_guc_log *log)
 	return gt->sriov.vf.debug_log.guc_log_enabled;
 }
 
-static size_t guc_log_size(struct xe_gt *gt)
+static size_t guc_log_size(struct xe_guc_log *log)
 {
+	struct xe_gt *gt = log_to_gt(log);
 	u32 size = GUC_LOG_SIZE;
 	int err;
 
@@ -857,12 +867,22 @@ int xe_guc_log_init(struct xe_guc_log *log)
 	struct xe_device *xe = log_to_xe(log);
 	struct xe_gt *gt = log_to_gt(log);
 	struct xe_tile *tile = gt_to_tile(gt);
-	size_t size = guc_log_size(gt);
+	size_t size = guc_log_size(log);
 	struct xe_bo *bo;
+	int err;
 
 	if (!size)
 		return 0;
 
+	if (IS_SRIOV_VF(xe)) {
+		err = drmm_mutex_init(&xe->drm, &log->vf_log_capture_lock);
+		if (err) {
+			gt->sriov.vf.debug_log.guc_log_enabled = false;
+			return err;
+		}
+		init_completion(&log->vf_log_ready);
+	}
+
 	bo = xe_managed_bo_create_pin_map(xe, tile, size,
 					  XE_BO_FLAG_SYSTEM |
 					  XE_BO_FLAG_GGTT |
@@ -935,3 +955,118 @@ int xe_guc_log_init_vf(struct xe_guc_log *log)
 
 	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
 }
+
+/**
+ * xe_guc_log_vf_size - Get the size of the VF log buffer.
+ * @log: The log object.
+ *
+ * Return: The size of the VF log buffer.
+ */
+size_t xe_guc_log_vf_size(struct xe_guc_log *log)
+{
+	return xe_guc_log_vf_supported(log) ? xe_bo_size(log->bo) : 0;
+}
+
+/**
+ * xe_guc_log_vf_handler - Handle GuC notifications for VF log messages
+ * @log: The log object.
+ * @msg: The message received from the GuC.
+ * @len: The length of the message.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len)
+{
+	complete(&log->vf_log_ready);
+	return 0;
+}
+
+static int xe_guc_log_vf_request_snapshot_mmio_locked(struct xe_guc_log *log)
+{
+	struct xe_guc *guc = log_to_guc(log);
+	struct xe_gt *gt = log_to_gt(log);
+	int ret;
+	u32 request[GUC_HXG_REQUEST_MSG_MIN_LEN] = {
+		FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
+			FIELD_PREP(GUC_HXG_MSG_0_TYPE,  GUC_HXG_TYPE_REQUEST) |
+			FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
+				   XE_GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO),
+	};
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+	xe_gt_notice(gt, "Requesting Guc log using MMIO mode\n");
+
+	ret = xe_guc_mmio_send(guc, request, ARRAY_SIZE(request));
+
+	return ret > 0 ? -EPROTO : ret;
+}
+
+static int xe_guc_log_vf_request_snapshot_ct_locked(struct xe_guc_log *log)
+{
+	struct xe_guc *guc = log_to_guc(log);
+	struct xe_gt *gt = log_to_gt(log);
+	int ret;
+	u32 action[] = {
+		XE_GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS,
+	};
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+	xe_gt_notice(gt, "Requesting Guc log using CTB mode\n");
+
+	reinit_completion(&log->vf_log_ready);
+	ret = xe_guc_ct_send(&guc->ct, action, ARRAY_SIZE(action), 0, 0);
+	if (ret < 0) {
+		xe_gt_err(gt, "Failed to request GuC log snapshot from GuC: %d\n", ret);
+		return ret;
+	} else if (!wait_for_completion_timeout(&log->vf_log_ready,
+						GUC_LOG_VF_READY_TIMEOUT)) {
+		xe_gt_err(gt, "Timedout waiting for Guc log capture!\n");
+		return -ETIMEDOUT;
+	}
+	return 0;
+}
+
+/**
+ * xe_guc_log_vf_request_snapshot - Request GuC log from the VF.
+ * @log: The log object.
+ *
+ * If CTB mode is enabled, it will use the CTB method; otherwise,
+ * it will use MMIO.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log)
+{
+	struct xe_guc *guc = log_to_guc(log);
+	bool ct_mode = xe_guc_ct_enabled(&guc->ct);
+
+	xe_gt_assert(guc_to_gt(guc), IS_SRIOV_VF(guc_to_xe(guc)));
+
+	if (!xe_guc_log_vf_supported(log))
+		return 0;
+
+	guard(mutex)(&log->vf_log_capture_lock);
+
+	if (ct_mode)
+		return xe_guc_log_vf_request_snapshot_ct_locked(log);
+	else
+		return xe_guc_log_vf_request_snapshot_mmio_locked(log);
+}
+
+/**
+ * xe_guc_log_vf_print - Request and print the VF log using the appropriate method (MMIO or CTB)
+ * @log: The log object.
+ * @p: The DRM printer to use for output.
+ */
+void xe_guc_log_vf_print(struct xe_guc_log *log, struct drm_printer *p)
+{
+	int err;
+
+	err = xe_guc_log_vf_request_snapshot(log);
+	if (err < 0) {
+		drm_printf(p, "Error in capturing Guc log!!\n");
+		return;
+	}
+
+	xe_guc_log_print(log, p);
+}
diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
index 225e2e274cf4..c98d7f3ca653 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.h
+++ b/drivers/gpu/drm/xe/xe_guc_log.h
@@ -83,5 +83,8 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
 
 bool xe_guc_log_vf_supported(struct xe_guc_log *log);
 int xe_guc_log_init_vf(struct xe_guc_log *log);
-
+int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log);
+size_t xe_guc_log_vf_size(struct xe_guc_log *log);
+int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len);
+void xe_guc_log_vf_print(struct xe_guc_log *log, struct drm_printer *p);
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc_log_types.h b/drivers/gpu/drm/xe/xe_guc_log_types.h
index a38e9619c95d..cce96b35a7e0 100644
--- a/drivers/gpu/drm/xe/xe_guc_log_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_log_types.h
@@ -6,6 +6,8 @@
 #ifndef _XE_GUC_LOG_TYPES_H_
 #define _XE_GUC_LOG_TYPES_H_
 
+#include <linux/completion.h>
+#include <linux/mutex.h>
 #include <linux/types.h>
 #include "abi/guc_log_abi.h"
 
@@ -72,6 +74,10 @@ struct xe_guc_log {
 		u32 overflow;
 		u32 flush;
 	} stats[GUC_LOG_BUFFER_TYPE_MAX];
+	/** @vf_log_capture_lock: serializes VF log requests. */
+	struct mutex vf_log_capture_lock;
+	/** @vf_log_ready: signalled when GuC notifies the VF that log is ready */
+	struct completion vf_log_ready;
 };
 
 #endif
-- 
2.53.0

