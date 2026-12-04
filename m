Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FCC606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNCdQTE5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 337B2112FE2;
	Fri,  4 Dec 2026 14:47:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9831112FE2
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395650; x=1827931650;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=kYRAsV0YSMTwIUKmgy+QE3aOsF+9GA1iK7ScHZjChDA=;
 b=PNCdQTE5mBcoZCJ2kIrSoRVMxGjv3I+t21A1BkalcwdIjb5msBXkNHyr
 +M0Y+J0UiY6HlQw7m42uh4b1bQA5S7Cpa8mOmGkCpWTKqKvc1LbidnjgN
 ApK8HTBM7XiNVIERI+psYZAewhZWgjpMR1EDF6MSSMxgViWQit0W0QYtj
 f35JlFBwpnqq/tvC/Io3i9inazzitTN6cUoyHLtcTalqWAsIQ7UG1yn4i
 EcSmnDXqfKHwtk1q/YuNk+6DoZB5YdddflNkTFWAn1hp1L9DGv8+YpEG2
 hItUNRk6J+DrIy49SKgJ90Ut/yY/us34ki5prcD8zOmGMaFBrrdgLeHO8 A==;
X-CSE-ConnectionGUID: vMG7F13jRB6COeCv+k/gjw==
X-CSE-MsgGUID: UAQ2kT09SPeX7Yn/W81UAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235278"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235278"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:29 -0800
X-CSE-ConnectionGUID: DPuZvrtBS8G4nm510TQeTg==
X-CSE-MsgGUID: 84dJTXCnRHyv/KPhSSJU/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095735"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:28 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 05/11] drm/xe/pf: Enable VF Guc log and debug state capture
Date: Fri,  4 Dec 2026 20:17:18 +0530
Message-ID: <20261204144712.3520695-18-satyanarayana.k.v.p@intel.com>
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

Starting with GuC 70.84.0, the PF can enable a VF's access to its GuC log
and debug state capture independently.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 30 ++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h |  4 +++
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 22 ++++++++++++++++
 3 files changed, 56 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index ee8054cca183..2235e0ea5ce8 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -192,6 +192,36 @@ static int pf_push_vf_cfg_dbs(struct xe_gt *gt, unsigned int vfid, u32 begin, u3
 	return pf_push_vf_cfg_klvs(gt, vfid, 2, klvs, ARRAY_SIZE(klvs));
 }
 
+static int pf_push_vf_cfg_guc_log(struct xe_gt *gt, unsigned int vfid, u32 enable)
+{
+	u32 klvs[] = {
+		PREP_GUC_KLV_TAG(SELF_CFG_GUC_LOG_ENABLE),
+		enable,
+	};
+
+	return pf_push_vf_cfg_klvs(gt, vfid, 1, klvs, ARRAY_SIZE(klvs));
+}
+
+static int pf_push_vf_cfg_debug_state_capture(struct xe_gt *gt, unsigned int vfid, u32 enable)
+{
+	u32 klvs[] = {
+		PREP_GUC_KLV_TAG(SELF_CFG_DEBUG_STATE_CAPTURE_ENABLE),
+		enable,
+	};
+
+	return pf_push_vf_cfg_klvs(gt, vfid, 1, klvs, ARRAY_SIZE(klvs));
+}
+
+int xe_gt_sriov_pf_cfg_vf_guc_log(struct xe_gt *gt, unsigned int vfid, bool enable)
+{
+	return pf_push_vf_cfg_guc_log(gt, vfid, enable);
+}
+
+int xe_gt_sriov_pf_cfg_vf_debug_state_capture(struct xe_gt *gt, unsigned int vfid, bool enable)
+{
+	return pf_push_vf_cfg_debug_state_capture(gt, vfid, enable);
+}
+
 static int pf_push_vf_grp_cfg_u32(struct xe_gt *gt, unsigned int vfid,
 				  u16 key, const u32 *values, u32 count)
 {
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
index 0d45dc9672e7..97a84aab3c88 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
@@ -118,4 +118,8 @@ int xe_gt_sriov_pf_config_print_lmem(struct xe_gt *gt, struct drm_printer *p);
 
 int xe_gt_sriov_pf_config_print_available_ggtt(struct xe_gt *gt, struct drm_printer *p);
 
+int xe_gt_sriov_pf_cfg_vf_guc_log(struct xe_gt *gt, unsigned int vfid, bool enable);
+int xe_gt_sriov_pf_cfg_vf_debug_state_capture(struct xe_gt *gt, unsigned int vfid,
+					      bool enable);
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 598fd77c230f..04f30cd00a6f 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -6,6 +6,7 @@
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_gt_sriov_pf_config.h"
+#include "xe_gt_sriov_pf_helpers.h"
 #include "xe_gt_sriov_pf_policy.h"
 #include "xe_lmtt.h"
 #include "xe_sriov.h"
@@ -33,6 +34,25 @@ static bool pf_auto_provisioning_mode(struct xe_device *xe)
 	return xe->sriov.pf.provision.mode == XE_SRIOV_PROVISIONING_MODE_AUTO;
 }
 
+static int pf_config_guc_debug_logs(struct xe_gt *gt, unsigned int num_vfs, bool enable)
+{
+	unsigned int n;
+	int result = 0;
+	int err;
+
+	if (!xe_gt_sriov_pf_debug_log_supported(gt))
+		return 0;
+
+	for (n = 1; n <= num_vfs; n++) {
+		err = xe_gt_sriov_pf_cfg_vf_guc_log(gt, n, enable);
+		result = result ?: err;
+		err = xe_gt_sriov_pf_cfg_vf_debug_state_capture(gt, n, enable);
+		result = result ?: err;
+	}
+
+	return result;
+}
+
 static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 {
 	struct xe_gt *gt;
@@ -43,6 +63,8 @@ static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
 	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
 
 	for_each_gt(gt, xe, id) {
+		err = pf_config_guc_debug_logs(gt, num_vfs, true);
+		result = result ?: err;
 		err = xe_gt_sriov_pf_config_set_fair_sched_locked(gt, num_vfs);
 		result = result ?: err;
 		err = xe_gt_sriov_pf_config_set_fair_locked(gt, VFID(1), num_vfs);
-- 
2.53.0

