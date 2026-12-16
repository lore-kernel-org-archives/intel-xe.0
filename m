Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E69606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NBEo1icO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2004B1128C7;
	Wed, 16 Dec 2026 13:35:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2311E1125A0
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428089; x=1828964089;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=KVR05BbtA2P1lNz8j5cXSRzHYdt/rbftkV/SwijQDkQ=;
 b=NBEo1icO66i0jVU+6gCyonnqjjQZSp7wxtfJYObydrdmw+swbEN2WZlb
 /RdrN8q5bZUeIGvUa4bawiQ1yLVWHVD10qvccP0kCxqFtpB4g9yZGxuZU
 OigNHh7TiB5AEsQjvjiMAbt0zyehMBNKWm2H3jHAGEWcneA7tw3Hea0TL
 +j/3M2LDLGBt/M37oE++Q/VQzpPnPtVd3kBpyxeHzhQdiABFi2GZGbMYX
 6H5s/3Wc/AM+EhiE92Td2QvLpCS1uxEiiZha1eJMxZ9ODDHW9OOx8IQSr
 rKyGZt0NtsnTEaYXKks3G3Jwr1gsb2tXqSMwG92Nr5g2zKM21mnwsfRZQ Q==;
X-CSE-ConnectionGUID: jMf+IQdCTXO1AS1ZqL+qhA==
X-CSE-MsgGUID: Ua/CXt8sSf6g5DXSNyqIXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418743"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418743"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:49 -0800
X-CSE-ConnectionGUID: u9Lemic3QGiyUKZgr2NL8A==
X-CSE-MsgGUID: 2H8IMye5SRq9XThrSFkQgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069361"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:47 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 07/15] drm/xe/vf: Query and register VF GuC log buffer
Date: Wed, 16 Dec 2026 19:04:34 +0530
Message-ID: <20261216133426.526063-24-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
V1 -> V2:
- Merge Query and register of VF GuC log into one commit, separating
debug capture log registration.
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c       | 35 ++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h       |  2 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h | 10 ++++
 drivers/gpu/drm/xe/xe_guc.c               |  4 ++
 drivers/gpu/drm/xe/xe_guc_log.c           | 69 ++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_log.h           |  2 +
 drivers/gpu/drm/xe/xe_uc.c                |  5 ++
 7 files changed, 126 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index 1f816e33ac14..bed947bc8464 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -1712,3 +1712,38 @@ bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt)
 	xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
 	return MAKE_GUC_VER_STRUCT(guc_version) >= MAKE_GUC_VER(1, 48, 0);
 }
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
index 1f4518858678..f055f6d3d953 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
@@ -45,5 +45,7 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
 int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
 
 bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
+int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
+int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
index 466f0abd9c28..e7d7681669a6 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
@@ -83,6 +83,14 @@ struct xe_gt_sriov_vf_migration {
 	bool ggtt_need_fixes;
 };
 
+/**
+ * struct xe_gt_sriov_vf_debug_log - VF debug log configuration.
+ */
+struct xe_gt_sriov_vf_debug_log {
+	/** @guc_log_enabled: whether GuC log is enabled or not. */
+	bool guc_log_enabled;
+};
+
 /**
  * struct xe_gt_sriov_vf - GT level VF virtualization data.
  */
@@ -97,6 +105,8 @@ struct xe_gt_sriov_vf {
 	struct xe_gt_sriov_vf_runtime runtime;
 	/** @migration: migration data for the VF. */
 	struct xe_gt_sriov_vf_migration migration;
+	/** @debug_log: debug log configuration for the VF. */
+	struct xe_gt_sriov_vf_debug_log debug_log;
 };
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 43076e9c5f89..ab5cbc8f8298 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -839,6 +839,10 @@ int xe_guc_init(struct xe_guc *guc)
 		if (!xe_gt_sriov_vf_debug_log_supported(gt))
 			xe_gt_warn(gt, "VF debug logging is only supported >= 1.48.0 compatibility version\n");
 
+		ret = xe_guc_log_init(&guc->log);
+		if (ret)
+			goto out;
+
 		return 0;
 	}
 
diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index 80d80393b05d..44898ad139a4 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -19,6 +19,7 @@
 #include "xe_devcoredump.h"
 #include "xe_force_wake.h"
 #include "xe_gt_printk.h"
+#include "xe_gt_sriov_printk.h"
 #include "xe_gt_types.h"
 #include "xe_guc.h"
 #include "xe_map.h"
@@ -812,14 +813,61 @@ void xe_guc_log_print_lfd(struct xe_guc_log *log, struct drm_printer *p)
 	xe_guc_log_snapshot_free(snapshot);
 }
 
+/**
+ * xe_guc_log_vf_supported() - Check if VF GuC log is supported
+ * @log: &log
+ *
+ * Returns: true if VF GuC log is enabled, false otherwise.
+ */
+bool xe_guc_log_vf_supported(struct xe_guc_log *log)
+{
+	struct xe_gt *gt = log_to_gt(log);
+
+	if (!IS_SRIOV_VF(gt_to_xe(gt)))
+		return false;
+
+	return gt->sriov.vf.debug_log.guc_log_enabled;
+}
+
+static size_t guc_log_size(struct xe_gt *gt)
+{
+	u32 size = GUC_LOG_SIZE;
+	int err;
+
+	if (!IS_SRIOV_VF(gt_to_xe(gt)))
+		return size;
+
+	gt->sriov.vf.debug_log.guc_log_enabled = false;
+	err = xe_gt_sriov_vf_guc_log_buff_size(gt, &size);
+	if (err) {
+		xe_gt_err(gt, "Failed to query Guc log size!\n");
+		size = 0;
+		goto out;
+	}
+
+	if (!size) {
+		xe_gt_warn(gt, "VF GuC log not enabled by PF\n");
+		goto out;
+	}
+
+	gt->sriov.vf.debug_log.guc_log_enabled = true;
+	xe_gt_sriov_info(gt, "VF Guc log size is %u\n", size);
+out:
+	return size;
+}
+
 int xe_guc_log_init(struct xe_guc_log *log)
 {
 	struct xe_device *xe = log_to_xe(log);
 	struct xe_gt *gt = log_to_gt(log);
 	struct xe_tile *tile = gt_to_tile(gt);
+	size_t size = guc_log_size(gt);
 	struct xe_bo *bo;
 
-	bo = xe_managed_bo_create_pin_map(xe, tile, GUC_LOG_SIZE,
+	if (!size)
+		return 0;
+
+	bo = xe_managed_bo_create_pin_map(xe, tile, size,
 					  XE_BO_FLAG_SYSTEM |
 					  XE_BO_FLAG_GGTT |
 					  XE_BO_FLAG_GGTT_INVALIDATE |
@@ -871,3 +919,22 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log, enum guc_log_type typ
 
 	return overflow;
 }
+
+/**
+ * xe_guc_log_init_vf() - Initialize the GuC log for a VF.
+ * @log: The log object.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_guc_log_init_vf(struct xe_guc_log *log)
+{
+	struct xe_gt *gt = log_to_gt(log);
+	struct xe_bo *bo = log->bo;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+
+	if (!xe_guc_log_vf_supported(log))
+		return 0;
+
+	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
+}
diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
index bb6415271e5f..48114580c18f 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.h
+++ b/drivers/gpu/drm/xe/xe_guc_log.h
@@ -81,4 +81,6 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
 				   enum guc_log_type type,
 				   unsigned int full_cnt);
 
+bool xe_guc_log_vf_supported(struct xe_guc_log *log);
+int xe_guc_log_init_vf(struct xe_guc_log *log);
 #endif
diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
index ff13f6e6ccb6..78500aa7a5f8 100644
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
 
+	err = xe_guc_log_init_vf(&uc->guc.log);
+	if (err)
+		return err;
+
 	return 0;
 }
 
-- 
2.53.0

