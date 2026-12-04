Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67626606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QRg2JyrH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DFAF112FF1;
	Fri,  4 Dec 2026 14:47:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D04AD112FE4
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395645; x=1827931645;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=LGw07kRUriB+hvo/0P+VOIhD3rL6XuLmFWasL2NSMTQ=;
 b=QRg2JyrH1SmiottMFxIJhrxC4taYWHUMTDF0duVJ3hupvUo5NaP67VKV
 p3FteFZx6/3qBsnALt7OO0DURF3j5QwUn3c36wlYzjtvAcn0G5IkxmT+U
 2HaqEJ0VtDKIZZW3neBMmtG+byjQ6o2hSRqI1NP/U4dZThfbNIkuCeAct
 WY/8P3N0c5Prn6nOvv3yZhp9oQyle9Qh3VWdyZSCrwHBRnURWr10j+XLz
 LbTMhFrVshKPOMvADfW5OXbEq98c2fEhXwjFrDM7+Cyr1zh+P1BOd4k4C
 aJ/Oxn7u3hxOcBv8pafOlcrwZ6KXWq7XH9DXyWIaYfKj5rYcvhgQwXsF+ A==;
X-CSE-ConnectionGUID: G9CbB9oeTsyBcUhTH7cB+Q==
X-CSE-MsgGUID: tZu4+Ny4Sl6FQkZFaYbmTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235271"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235271"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:24 -0800
X-CSE-ConnectionGUID: 7q5yi19wRV66srQ1IOEt2w==
X-CSE-MsgGUID: xtgu3fJUSYqKVrJViT/tdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095722"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:24 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 02/11] drm/xe/vf: Enable VF debug logging only on supported GUC
 versions
Date: Fri,  4 Dec 2026 20:17:15 +0530
Message-ID: <20261204144712.3520695-15-satyanarayana.k.v.p@intel.com>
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

VF debug logging is supported starting with GuC 70.84.0 (compatibility
version 1.47.0). Gate the feature on the GuC firmware version and keep it
disabled on older or unsupported versions.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
---
 drivers/gpu/drm/xe/xe_guc.c            |  3 +++
 drivers/gpu/drm/xe/xe_sriov_vf.c       | 31 ++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_vf.h       |  2 ++
 drivers/gpu/drm/xe/xe_sriov_vf_types.h |  9 ++++++++
 4 files changed, 45 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index fe3381602a82..b0d8cc35de62 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -47,6 +47,7 @@
 #include "xe_sleep.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf_migration.h"
+#include "xe_sriov_vf.h"
 #include "xe_tile.h"
 #include "xe_uc.h"
 #include "xe_uc_fw.h"
@@ -830,6 +831,8 @@ int xe_guc_init(struct xe_guc *guc)
 		if (ret)
 			goto out;
 
+		xe_sriov_vf_debug_log_init_early(xe);
+
 		ret = xe_guc_ct_init(&guc->ct);
 		if (ret)
 			goto out;
diff --git a/drivers/gpu/drm/xe/xe_sriov_vf.c b/drivers/gpu/drm/xe/xe_sriov_vf.c
index 29894bd081c0..f2e519327f76 100644
--- a/drivers/gpu/drm/xe/xe_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_sriov_vf.c
@@ -216,6 +216,37 @@ static void vf_migration_init_early(struct xe_device *xe)
 
 }
 
+/**
+ * xe_sriov_vf_debug_log_supported - Report whether SR-IOV VF debug logging
+ * is supported or not.
+ * @xe: the &xe_device to check
+ *
+ * Returns: true if VF debug logging is supported, false otherwise.
+ */
+bool xe_sriov_vf_debug_log_supported(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_VF(xe));
+	return !xe->sriov.vf.debug.disabled;
+}
+
+/**
+ * xe_sriov_vf_debug_log_init_early - Detects VF debug logging support
+ * @xe: the &xe_device instance.
+ */
+void xe_sriov_vf_debug_log_init_early(struct xe_device *xe)
+{
+	struct xe_gt *gt = xe_root_mmio_gt(xe);
+	struct xe_uc_fw_version guc_version;
+
+	xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
+	if (MAKE_GUC_VER_STRUCT(guc_version) < MAKE_GUC_VER(1, 47, 0)) {
+		xe_sriov_notice(xe, "requires GuC ABI >= 1.47.0, but only %u.%u.%u found",
+				guc_version.major, guc_version.minor, guc_version.patch);
+		xe->sriov.vf.debug.disabled = true;
+		return;
+	}
+}
+
 /**
  * xe_sriov_vf_init_early - Initialize SR-IOV VF specific data.
  * @xe: the &xe_device to initialize
diff --git a/drivers/gpu/drm/xe/xe_sriov_vf.h b/drivers/gpu/drm/xe/xe_sriov_vf.h
index e967d4166a43..284929d942ad 100644
--- a/drivers/gpu/drm/xe/xe_sriov_vf.h
+++ b/drivers/gpu/drm/xe/xe_sriov_vf.h
@@ -12,9 +12,11 @@ struct dentry;
 struct xe_device;
 
 void xe_sriov_vf_init_early(struct xe_device *xe);
+void xe_sriov_vf_debug_log_init_early(struct xe_device *xe);
 int xe_sriov_vf_init_late(struct xe_device *xe);
 bool xe_sriov_vf_migration_supported(struct xe_device *xe);
 void xe_sriov_vf_migration_disable(struct xe_device *xe, const char *fmt, ...);
 void xe_sriov_vf_debugfs_register(struct xe_device *xe, struct dentry *root);
+bool xe_sriov_vf_debug_log_supported(struct xe_device *xe);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_sriov_vf_types.h b/drivers/gpu/drm/xe/xe_sriov_vf_types.h
index d5f72d667817..da802abd3000 100644
--- a/drivers/gpu/drm/xe/xe_sriov_vf_types.h
+++ b/drivers/gpu/drm/xe/xe_sriov_vf_types.h
@@ -40,6 +40,15 @@ struct xe_device_vf {
 		bool disabled;
 	} migration;
 
+	/** @debug: VF debug log capture support */
+	struct {
+		/**
+		 * @debug.disabled : flag indicating if debug logging support
+		 * was turned off due to missing prerequisites
+		 */
+		bool disabled;
+	} debug;
+
 	/** @ccs: VF CCS state data */
 	struct xe_sriov_vf_ccs ccs;
 };
-- 
2.53.0

