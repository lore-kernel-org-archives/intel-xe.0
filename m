Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FE4606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=evjY5Ofu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C649112FE7;
	Fri,  4 Dec 2026 14:47:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AD3A112FE5
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395648; x=1827931648;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=V3cdI7kDOoVRD7h/mkt6N5ENgIOsozsslYsxktDVuTU=;
 b=evjY5OfuVPwgoskvAXWqS44eAigoinPOsfUPNOIETRcFy69I0I2OcIzg
 6b0xV3qrBGAuoj5C2zrvelcHYV+1J9cqMx30TVHjcXD4o9NngRVWEgTXe
 50JrHg8Qdze8+ynpRoGtejK+SKhiQR4+hfVJWf6iHOiFdtA8R132kVglN
 06cqmQRq/i2aP4JmnKqn5pzTNKtfaeKTAc5AiQkbv60d8c6C2DUt1FiZd
 dTi7s9dDoZCs+1GddzguhrCvH+Rv8Fsajx0AQG+9GQ+tMnfPeonNSFnp8
 x45WfqVbOb8/l8QVtT9EKWdHrZfmc9Imj22RB74bIaafp1MzbbUUIEe6A w==;
X-CSE-ConnectionGUID: qrETZYdtRaOVCtP+koCeWA==
X-CSE-MsgGUID: huiZUjrSQmasibfPUV7KEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235275"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235275"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:27 -0800
X-CSE-ConnectionGUID: qAJjQnsdTfiCVdd3MSXLBA==
X-CSE-MsgGUID: RKvLALn9TyWf8dfcJMnZ/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095730"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:27 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 04/11] drm/xe/pf: Enable VF debug logging only on supported GUC
 versions
Date: Fri,  4 Dec 2026 20:17:17 +0530
Message-ID: <20261204144712.3520695-17-satyanarayana.k.v.p@intel.com>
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

VF debug logging is supported starting with GuC 70.84.0. Gate the
feature on the GuC firmware version and keep it disabled on older
or unsupported versions.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c         | 15 +++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h | 15 +++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h   | 11 +++++++++++
 3 files changed, 41 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
index 7868056841b3..d3564f567be7 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
@@ -17,6 +17,7 @@
 #include "xe_gt_sriov_pf_policy.h"
 #include "xe_gt_sriov_pf_service.h"
 #include "xe_gt_sriov_printk.h"
+#include "xe_guc.h"
 #include "xe_guc_submit.h"
 #include "xe_mmio.h"
 #include "xe_pm.h"
@@ -64,6 +65,17 @@ static void pf_fini_workers(struct xe_gt *gt)
 	}
 }
 
+static void pf_check_vf_debug_support(struct xe_gt *gt)
+{
+	struct xe_guc *guc = &gt->uc.guc;
+
+	if (IS_SRIOV_PF(gt_to_xe(gt)) &&
+	    !GUC_FIRMWARE_VER_AT_LEAST(guc, 70, 84, 0)) {
+		xe_gt_notice(gt, "VF Log needs GuC version >= 70.84.0\n");
+		gt->sriov.pf.vf_debug_log.disabled = true;
+	}
+}
+
 /**
  * xe_gt_sriov_pf_init_early - Prepare SR-IOV PF data structures on PF.
  * @gt: the &xe_gt to initialize
@@ -105,6 +117,9 @@ static int pf_init_late(struct xe_gt *gt)
 	struct xe_device *xe = gt_to_xe(gt);
 
 	xe_gt_assert(gt, IS_SRIOV_PF(xe));
+
+	pf_check_vf_debug_support(gt);
+
 	return devm_add_action_or_reset(xe->drm.dev, pf_fini_action, gt);
 }
 
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
index 6af219d93c3b..4bd80ca94a73 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
@@ -32,4 +32,19 @@ static inline struct mutex *xe_gt_sriov_pf_master_mutex(struct xe_gt *gt)
 	return xe_sriov_pf_master_mutex(gt_to_xe(gt));
 }
 
+/**
+ * xe_gt_sriov_pf_debug_log_supported - Report whether SR-IOV VF debug logging
+ * is supported or not.
+ * @gt: the PF &xe_gt
+ *
+ * Return: True if SR-IOV VF debug logging is supported, false otherwise.
+ */
+static inline bool xe_gt_sriov_pf_debug_log_supported(struct xe_gt *gt)
+{
+	struct xe_device *xe = gt_to_xe(gt);
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	return !gt->sriov.pf.vf_debug_log.disabled;
+}
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
index 6296483c44ec..8d32da458f04 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
@@ -43,6 +43,15 @@ struct xe_gt_sriov_pf_workers {
 	struct work_struct restart;
 };
 
+/** @vf_debug_log: VF debug log capture support */
+struct xe_gt_sriov_pf_debug_log_vf {
+	/**
+	 * @vf_debug_log.disabled: flag indicating if debug logging support
+	 * was turned off due to missing prerequisites.
+	 */
+	bool disabled;
+};
+
 /**
  * struct xe_gt_sriov_pf - GT level PF virtualization data.
  * @workers: workers data.
@@ -51,6 +60,7 @@ struct xe_gt_sriov_pf_workers {
  * @policy: policy data.
  * @spare: PF-only provisioning configuration.
  * @vfs: metadata for all VFs.
+ * @vf_debug_log: VF debug log capture support.
  */
 struct xe_gt_sriov_pf {
 	struct xe_gt_sriov_pf_workers workers;
@@ -59,6 +69,7 @@ struct xe_gt_sriov_pf {
 	struct xe_gt_sriov_pf_policy policy;
 	struct xe_gt_sriov_spare_config spare;
 	struct xe_gt_sriov_metadata *vfs;
+	struct xe_gt_sriov_pf_debug_log_vf vf_debug_log;
 };
 
 #endif
-- 
2.53.0

