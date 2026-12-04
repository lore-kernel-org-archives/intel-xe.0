Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9C1606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GHuW5Be0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 352DC112FF2;
	Fri,  4 Dec 2026 14:47:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74BE0112FE3
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395653; x=1827931653;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3pZCkYa1+/7VF+Rydx28ET5LiC4rH+1CSX4sEJi/Yqc=;
 b=GHuW5Be0F+OC46WMr9nzHSLKy8zbEm7Lm/8dC8Iw2uf/p5KB0NxRqHmd
 PGICzdM73rl9AbPASb7utC/c9Ho0/JmowBQPZixUfjV6DBnAQ9MKHU26m
 5BkTR8Q+CZ/O6oAKjxkua2YhPC3d6ZmPFw94c0kiwGQh6Yjv8kk5YD073
 2YQPZZMhqKllwv0tldPEjTA8/1UYqnma0nHUQoW84t+stadqQ/u0oI4zd
 vwR1VeGX/NOHjh5cGWBOBlRxozwrs9B4J27AIHYjRsA9P/qGzG/eKFHJC
 zsIobxYN0TpA78h493NCbsm2AvQfIgN9Ag2GHAHuSibvXDEhVBSaFAN1N A==;
X-CSE-ConnectionGUID: f94PTYOlTNyeL5629VxjFw==
X-CSE-MsgGUID: Zf7Ey8+KQuG1SGDHLz0Mmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235292"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235292"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:32 -0800
X-CSE-ConnectionGUID: bC9GfxdpSbKsicZg7OQI4Q==
X-CSE-MsgGUID: yAX+bZeqQUKOFm7QuBynCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095743"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:32 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 07/11] drm/xe/vf: Register VF GuC log and debug state capture
 buffers
Date: Fri,  4 Dec 2026 20:17:20 +0530
Message-ID: <20261204144712.3520695-20-satyanarayana.k.v.p@intel.com>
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

Register the VF GuC log and debug state capture buffers with Guc so that
GuC can copy logs when required.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  3 +++
 drivers/gpu/drm/xe/xe_guc_ads.c     | 20 ++++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_ads.h     |  1 +
 drivers/gpu/drm/xe/xe_guc_log.c     | 20 ++++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_log.h     |  1 +
 drivers/gpu/drm/xe/xe_uc.c          | 10 ++++++++++
 7 files changed, 84 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index 8bb01d7e41f9..8beee87b15b8 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -1666,3 +1666,32 @@ int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt, u32 *size
 
 	return guc_action_query_single_klv32(&gt->uc.guc, key, size);
 }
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
+	return xe_guc_self_cfg64(&gt->uc.guc,
+				 GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_KEY,
+				 addr);
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
index f4447319ac7e..438001713681 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
@@ -46,5 +46,8 @@ int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
 int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
 int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt,
 						     u32 *size);
+int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
+int xe_gt_sriov_vf_register_debug_state_capt_buff(struct xe_gt *gt,
+						  u64 addr);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc_ads.c b/drivers/gpu/drm/xe/xe_guc_ads.c
index a4854d5a7080..144eb83f2b98 100644
--- a/drivers/gpu/drm/xe/xe_guc_ads.c
+++ b/drivers/gpu/drm/xe/xe_guc_ads.c
@@ -1194,3 +1194,23 @@ int xe_guc_ads_scheduler_policy_toggle_reset(struct xe_guc_ads *ads,
 
 	return guc_ads_action_update_policies(ads, xe_guc_buf_flush(buf));
 }
+
+/**
+ * xe_guc_ads_capture_init_vf() - Initialize the GuC debug state capture buffer for a VF.
+ * @ads: Additional data structures object
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_guc_ads_capture_init_vf(struct xe_guc_ads *ads)
+{
+	struct xe_device *xe = ads_to_xe(ads);
+	struct xe_gt *gt = ads_to_gt(ads);
+	struct xe_bo *bo = ads->bo;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(xe));
+
+	if (!xe_guc_debug_capture_support(ads))
+		return 0;
+
+	return xe_gt_sriov_vf_register_debug_state_capt_buff(gt, xe_bo_ggtt_addr(bo));
+}
diff --git a/drivers/gpu/drm/xe/xe_guc_ads.h b/drivers/gpu/drm/xe/xe_guc_ads.h
index 9918fd615702..ea5f6912b351 100644
--- a/drivers/gpu/drm/xe/xe_guc_ads.h
+++ b/drivers/gpu/drm/xe/xe_guc_ads.h
@@ -18,5 +18,6 @@ void xe_guc_ads_populate_post_load(struct xe_guc_ads *ads);
 int xe_guc_ads_scheduler_policy_toggle_reset(struct xe_guc_ads *ads,
 					     bool enable_engine_reset);
 bool xe_guc_debug_capture_support(struct xe_guc_ads *ads);
+int xe_guc_ads_capture_init_vf(struct xe_guc_ads *ads);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index 7625e07026a7..0ed905c739dd 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -915,3 +915,23 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log, enum guc_log_type typ
 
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
+	struct xe_device *xe = log_to_xe(log);
+	struct xe_gt *gt = log_to_gt(log);
+	struct xe_bo *bo = log->bo;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(xe));
+
+	if (!xe_guc_log_vf_supported(log))
+		return 0;
+
+	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
+}
diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
index e0e63b0fc659..225e2e274cf4 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.h
+++ b/drivers/gpu/drm/xe/xe_guc_log.h
@@ -82,5 +82,6 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
 				   unsigned int full_cnt);
 
 bool xe_guc_log_vf_supported(struct xe_guc_log *log);
+int xe_guc_log_init_vf(struct xe_guc_log *log);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
index ff13f6e6ccb6..d2e863d457b7 100644
--- a/drivers/gpu/drm/xe/xe_uc.c
+++ b/drivers/gpu/drm/xe/xe_uc.c
@@ -14,7 +14,9 @@
 #include "xe_gt_printk.h"
 #include "xe_gt_sriov_vf.h"
 #include "xe_guc.h"
+#include "xe_guc_ads.h"
 #include "xe_guc_ct.h"
+#include "xe_guc_log.h"
 #include "xe_guc_pc.h"
 #include "xe_guc_rc.h"
 #include "xe_guc_engine_activity.h"
@@ -298,6 +300,14 @@ static int vf_uc_load_hw(struct xe_uc *uc)
 	if (err)
 		return err;
 
+	err = xe_guc_log_init_vf(&uc->guc.log);
+	if (err)
+		return err;
+
+	err = xe_guc_ads_capture_init_vf(&uc->guc.ads);
+	if (err)
+		return err;
+
 	return 0;
 }
 
-- 
2.53.0

