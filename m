Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446ED606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iGwoeKxy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 072D71125A0;
	Wed, 16 Dec 2026 13:35:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E95D10E19E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428099; x=1828964099;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jXy95j5wlwwMS/LRdx49chz0OVVQNAFNK2CtTj8K8hc=;
 b=iGwoeKxybr6uMQX80rLtnSNXX0dYaOuri+gSU8eC5vxvInqVpzfmXdP4
 zAdSlkHETEI88WwHVag4yImdSvzL55Ly3rmuGAFcRFL1fsie5RAD776a8
 X/5/tnSI8CAG513lj/Y9snFMxemyFPuFhMf4VkuaBT2OLuIMci1KYrY4O
 CMuO4ghrWLucxFoaJGg72AThr6oPsx6qBUpZ+t6kNgcZCW138ZYdSkdAY
 DVrg2vpKHtddoVTUh6XyW+ddQQwcyB7CH13lWsJDy0VsNS8V785COlhjI
 m6/y0S+8AGBsCISCIYDFVWGyxA3Zt6SGjBhrplc6mrcs8i/54NPi96KyJ Q==;
X-CSE-ConnectionGUID: vGQnzKgnT+C43+MDAXAQBA==
X-CSE-MsgGUID: dN5LuGTgRJarcQWbj48XUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418763"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418763"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:59 -0800
X-CSE-ConnectionGUID: 7yhJmm7jSEqvUNkXXhYNsQ==
X-CSE-MsgGUID: Wfe03dNiSZmfJ19c5wlnpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069394"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:57 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 12/15] drm/xe/vf: Query and register debug state capture buffer
Date: Wed, 16 Dec 2026 19:04:39 +0530
Message-ID: <20261216133426.526063-29-satyanarayana.k.v.p@intel.com>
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

Query size of VF debug error capture buffer to be allocated from GuC
during VF initialization and allocate buffer for the same. A zero size
indicates that the PF did not enable the feature and so skip allocation.
Register the BO with GuC if allocated.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

---
V1 -> V2:
- Merge Query and register of VF debug error capture into one commit,
separating guc log registration (Daniel).
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c       | 37 +++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h       |  3 ++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h |  7 +++
 drivers/gpu/drm/xe/xe_guc_capture.c       | 66 +++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_capture.h       |  1 +
 drivers/gpu/drm/xe/xe_uc.c                |  5 +-
 6 files changed, 118 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index bed947bc8464..bfb5e6d99614 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -1747,3 +1747,40 @@ int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr)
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
index e7d7681669a6..57dd543f8d19 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
@@ -89,6 +89,13 @@ struct xe_gt_sriov_vf_migration {
 struct xe_gt_sriov_vf_debug_log {
 	/** @guc_log_enabled: whether GuC log is enabled or not. */
 	bool guc_log_enabled;
+	/** @capture: GuC capture configuration. */
+	struct {
+		/** @capture.enabled: whether GuC capture is enabled or not. */
+		bool enabled;
+		/** @capture.bo: buffer object for GuC capture. */
+		struct xe_bo *bo;
+	} capture;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
index 49a15f86eca8..57ebd1129818 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.c
+++ b/drivers/gpu/drm/xe/xe_guc_capture.c
@@ -15,11 +15,13 @@
 #include "regs/xe_gt_regs.h"
 
 #include "xe_bo_types.h"
+#include "xe_bo.h"
 #include "xe_device.h"
 #include "xe_exec_queue_types.h"
 #include "xe_gt.h"
 #include "xe_gt_mcr.h"
 #include "xe_gt_printk.h"
+#include "xe_gt_sriov_printk.h"
 #include "xe_guc.h"
 #include "xe_guc_capture.h"
 #include "xe_guc_capture_types.h"
@@ -2174,3 +2176,67 @@ int xe_guc_capture_init(struct xe_guc *guc)
 
 	return 0;
 }
+
+/**
+ * xe_guc_capture_vf_init - VF-specific initialization for GuC register
+ * capture
+ * @guc: The GuC object
+ *
+ * Query the error state capture buffer size for VF and allocate if
+ * supported.
+ *
+ * Returns: 0 if success and negative number if failed.
+ */
+int xe_guc_capture_vf_init(struct xe_guc *guc)
+{
+	struct xe_device *xe = guc_to_xe(guc);
+	struct xe_gt *gt = guc_to_gt(guc);
+	struct xe_tile *tile = gt_to_tile(gt);
+	struct xe_bo *bo;
+	u32 size;
+	int err;
+
+	if (!xe_gt_sriov_vf_debug_log_supported(gt))
+		goto out_unsupported;
+
+	err = xe_gt_sriov_vf_guc_debug_state_capture_buff_size(gt, &size);
+	if (err)
+		goto out_err;
+
+	if (!size)
+		goto out_unsupported;
+
+	err = xe_guc_capture_init(guc);
+	if (err)
+		goto out_err;
+
+	xe_gt_sriov_info(gt, "Allocating GuC debug capture buffer of size %u\n", size);
+	bo = xe_managed_bo_create_pin_map(xe, tile, size,
+					  XE_BO_FLAG_SYSTEM |
+					  XE_BO_FLAG_GGTT |
+					  XE_BO_FLAG_GGTT_INVALIDATE |
+					  XE_BO_FLAG_PINNED_NORESTORE |
+					  xe_guc_bo_wa_flags(gt));
+	if (IS_ERR(bo)) {
+		err = PTR_ERR(bo);
+		goto out_err;
+	}
+
+	err = xe_gt_sriov_vf_register_debug_state_capt_buff(gt, xe_bo_ggtt_addr(bo));
+	if (err)
+		goto out_err;
+
+	gt->sriov.vf.debug_log.capture.bo = bo;
+	gt->sriov.vf.debug_log.capture.enabled = true;
+
+	guc_capture_create_prealloc_nodes(guc);
+	return 0;
+
+out_unsupported:
+	xe_gt_notice(gt, "Error state captured not enabled by admin\n");
+	return 0;
+
+out_err:
+	xe_gt_err(gt, "Failed to initialize guc capture for VF\n");
+	return err;
+}
diff --git a/drivers/gpu/drm/xe/xe_guc_capture.h b/drivers/gpu/drm/xe/xe_guc_capture.h
index fcd4f1298536..cf33d40ddcfa 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.h
+++ b/drivers/gpu/drm/xe/xe_guc_capture.h
@@ -59,5 +59,6 @@ void xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q);
 void xe_guc_capture_steered_list_init(struct xe_guc *guc);
 void xe_guc_capture_put_matched_nodes(struct xe_guc *guc);
 int xe_guc_capture_init(struct xe_guc *guc);
+int xe_guc_capture_vf_init(struct xe_guc *guc);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
index 78500aa7a5f8..7e79cea1ef4e 100644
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
@@ -303,7 +304,9 @@ static int vf_uc_load_hw(struct xe_uc *uc)
 	if (err)
 		return err;
 
-	return 0;
+	err = xe_guc_capture_vf_init(&uc->guc);
+
+	return err;
 }
 
 /*
-- 
2.53.0

