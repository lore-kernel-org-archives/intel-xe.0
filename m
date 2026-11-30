Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8F0606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 15:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PahIp4lH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F203810E8FE;
	Mon, 30 Nov 2026 15:03:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17FEA10E8FE
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 15:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796051024; x=1827587024;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/2mQPQw0xVxC0Cc7azalXRvpg/QDTpbKa+5vQ/Io2Ug=;
 b=PahIp4lHU51KGld8e4dEGHmNg1IMFMF4ac0DRGXMfy6JIajHMhGRwOld
 XHPUNJLMHHb1o93xH9wogbhBpDq2p4PxpksE3Av47JX9kxLid0ZQih74d
 6PEqbIubQlKFFJKGHvwRmY5hoK4vGNvDdesLPlr7VkUBDssbAxUgRLW6g
 Nl8dAtQqlTI2gZ1OA44OCS9sABYcnfbd0EbV7bu8rbwrbgXH5UK5pIt7N
 KgM2TQBwTU7DKdVhNRtb/lQvFn/kpQBQT1PHwZHOCS9eIqu7AnK+RqwrU
 bOGk/Wcu63gVvYUFb3rIpW6+3tKFjOkoRk2JhRj/9cRYEHK6h6/2Cu4hh Q==;
X-CSE-ConnectionGUID: vFLEUCd9RGK3EsfzRmLX2g==
X-CSE-MsgGUID: Ty1ZxuojTjS4aLf5twf7ww==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4765922"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4765922"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:44 -0800
X-CSE-ConnectionGUID: 2KvOIft9RXeJMgIyk9pL6g==
X-CSE-MsgGUID: UKAIUrHUQTOYjfU6qagasQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12827861"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:43 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, satyanarayana.k.v.p@intel.com,
 tomasz.lis@intel.com, raag.jadav@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 3/5] drm/xe/pf: Recover VF state after PF FLR
Date: Mon, 30 Nov 2026 16:03:13 +0100
Message-ID: <20261130150315.1954064-4-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130150315.1954064-1-lukasz.laguna@intel.com>
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After PF FLR, VF-related state set up by the PF is lost, including VF
GGTT ownership and LMTT. This also applies to VFs that are provisioned
but not enabled.

Recover VF GGTT ownership and LMTT from the existing VF provisioning
during device re-initialization, once LMEM is accessible and before
the GTs resume. This puts them in place before GT resume queues the
workers that push VF configurations to GuC.

A failure to recover VF state only affects the VFs, so don't fail
the PF FLR because of it.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_device.c             |  5 ++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 77 ++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h |  1 +
 drivers/gpu/drm/xe/xe_sriov_pf.c           | 25 +++++++
 drivers/gpu/drm/xe/xe_sriov_pf.h           |  2 +
 5 files changed, 110 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 36693df65594..a9e1b8782551 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -71,6 +71,7 @@
 #include "xe_soc_remapper.h"
 #include "xe_survivability_mode.h"
 #include "xe_sriov.h"
+#include "xe_sriov_pf.h"
 #include "xe_sriov_vf_ccs.h"
 #include "xe_svm.h"
 #include "xe_sysctrl.h"
@@ -1497,6 +1498,10 @@ int xe_device_resume(struct xe_device *xe, bool flr)
 		if (err)
 			return err;
 
+		/* Failed VF recovery only affects VFs, don't fail the PF FLR */
+		if (IS_SRIOV_PF(xe))
+			xe_sriov_pf_recover_vfs(xe);
+
 		for_each_gt(gt, xe, id) {
 			err = xe_gt_reinit(gt);
 			if (err)
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index c848dd9e0a0d..f4ab16a380be 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -31,6 +31,7 @@
 #include "xe_lmtt.h"
 #include "xe_migrate.h"
 #include "xe_sriov.h"
+#include "xe_sriov_pf_helpers.h"
 #include "xe_ttm_vram_mgr.h"
 #include "xe_vram_types.h"
 
@@ -3422,6 +3423,82 @@ int xe_gt_sriov_pf_config_init(struct xe_gt *gt)
 	return devm_add_action_or_reset(xe->drm.dev, fini_config, gt);
 }
 
+static void pf_reassign_ggtt(struct xe_tile *tile)
+{
+	struct xe_device *xe = tile_to_xe(tile);
+	unsigned int total_vfs = xe_sriov_pf_get_totalvfs(xe);
+	unsigned int n;
+
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	for (n = 1; n <= total_vfs; n++) {
+		struct xe_gt *gt = tile->primary_gt;
+		struct xe_gt_sriov_config *config;
+
+		config = pf_pick_vf_config(gt, n);
+		pf_sanitize_ggtt(config->ggtt_region, n);
+	}
+}
+
+static int pf_rebuild_lmtt(struct xe_tile *tile)
+{
+	struct xe_lmtt *lmtt = &tile->sriov.pf.lmtt;
+	struct xe_device *xe = tile_to_xe(tile);
+	unsigned int total_vfs = xe_sriov_pf_get_totalvfs(xe);
+	unsigned int n;
+	int err;
+
+	xe_assert(xe, xe_device_has_lmtt(xe));
+	xe_assert(xe, IS_SRIOV_PF(xe));
+
+	err = xe_lmtt_reinit_pages(lmtt);
+	if (err)
+		return err;
+
+	for (n = 1; n <= total_vfs; n++) {
+		err = pf_populate_lmtt_pages(tile, n);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
+/**
+ * xe_gt_sriov_pf_config_recover() - Recover VF GGTT and LMTT after PF FLR.
+ * @gt: the &xe_gt (can't be media)
+ *
+ * VF GGTT ownership and LMTT are lost on PF FLR. Restore them from the
+ * existing VF provisioning, before VF configurations are pushed to GuC.
+ *
+ * This function can only be called on PF.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_config_recover(struct xe_gt *gt)
+{
+	struct xe_tile *tile = gt_to_tile(gt);
+	struct xe_device *xe = gt_to_xe(gt);
+
+	xe_gt_assert(gt, xe_gt_is_main_type(gt));
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	pf_reassign_ggtt(tile);
+
+	if (xe_device_has_lmtt(xe)) {
+		int err;
+
+		err = pf_rebuild_lmtt(tile);
+		if (unlikely(err)) {
+			xe_tile_sriov_err(tile, "Failed to rebuild LMTT (%pe)\n", ERR_PTR(err));
+			return err;
+		}
+	}
+
+	return 0;
+}
+
 /**
  * xe_gt_sriov_pf_config_restart - Restart SR-IOV configurations after a GT reset.
  * @gt: the &xe_gt
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
index 0d45dc9672e7..658a5dcfa65f 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
@@ -109,6 +109,7 @@ int xe_gt_sriov_pf_config_ggtt_restore(struct xe_gt *gt, unsigned int vfid,
 bool xe_gt_sriov_pf_config_is_empty(struct xe_gt *gt, unsigned int vfid);
 
 int xe_gt_sriov_pf_config_init(struct xe_gt *gt);
+int xe_gt_sriov_pf_config_recover(struct xe_gt *gt);
 void xe_gt_sriov_pf_config_restart(struct xe_gt *gt);
 
 int xe_gt_sriov_pf_config_print_ggtt(struct xe_gt *gt, struct drm_printer *p);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf.c b/drivers/gpu/drm/xe/xe_sriov_pf.c
index ce0db26203ec..a6c70fe4ae03 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf.c
@@ -11,6 +11,7 @@
 #include "xe_configfs.h"
 #include "xe_device.h"
 #include "xe_gt_sriov_pf.h"
+#include "xe_gt_sriov_pf_config.h"
 #include "xe_module.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf.h"
@@ -170,6 +171,30 @@ int xe_sriov_pf_wait_ready(struct xe_device *xe)
 	return 0;
 }
 
+/**
+ * xe_sriov_pf_recover_vfs() - Recover provisioned VFs after PF FLR.
+ * @xe: the PF &xe_device
+ *
+ * Call once LMEM is accessible and before the GTs resume.
+ *
+ * Return: 0 on success or the first error reported by a tile.
+ */
+int xe_sriov_pf_recover_vfs(struct xe_device *xe)
+{
+	struct xe_tile *tile;
+	int ret = 0;
+	u8 id;
+
+	for_each_tile(tile, xe, id) {
+		int err;
+
+		err = xe_gt_sriov_pf_config_recover(tile->primary_gt);
+		ret = ret ?: err;
+	}
+
+	return ret;
+}
+
 /**
  * xe_sriov_pf_arm_guard() - Arm the guard for exclusive/lockdown mode.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf.h b/drivers/gpu/drm/xe/xe_sriov_pf.h
index b4d050ad5b7c..0c6a404878c2 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf.h
@@ -17,6 +17,7 @@ bool xe_sriov_pf_readiness(struct xe_device *xe);
 int xe_sriov_pf_init_early(struct xe_device *xe);
 int xe_sriov_pf_init_late(struct xe_device *xe);
 int xe_sriov_pf_wait_ready(struct xe_device *xe);
+int xe_sriov_pf_recover_vfs(struct xe_device *xe);
 int xe_sriov_pf_lockdown(struct xe_device *xe);
 void xe_sriov_pf_end_lockdown(struct xe_device *xe);
 void xe_sriov_pf_print_vfs_summary(struct xe_device *xe, struct drm_printer *p);
@@ -24,6 +25,7 @@ void xe_sriov_pf_print_vfs_summary(struct xe_device *xe, struct drm_printer *p);
 static inline bool xe_sriov_pf_readiness(struct xe_device *xe) { return false; }
 static inline int xe_sriov_pf_init_early(struct xe_device *xe) { return 0; }
 static inline int xe_sriov_pf_init_late(struct xe_device *xe) { return 0; }
+static inline int xe_sriov_pf_recover_vfs(struct xe_device *xe) { return 0; }
 static inline int xe_sriov_pf_lockdown(struct xe_device *xe) { return 0; }
 static inline void xe_sriov_pf_end_lockdown(struct xe_device *xe) { }
 #endif
-- 
2.43.0

