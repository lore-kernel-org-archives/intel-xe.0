Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D4EE606A336
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:00:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JJr8s2cl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1955810FBC0;
	Tue, 22 Dec 2026 17:59:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0879C10F00E
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962386; x=1829498386;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=dBX1xgpjBYaTYbCDZKY9iOuituzdbdsJ2JpLI20H5Qw=;
 b=JJr8s2cll3mH47r9kYhfBo3JwEZjxtiMCe+5S7/BKCSw/9qStvm1v/mk
 LaPOSuj3T9lpoRfackm+Ud5cazRKMhjZ9KyC0nkPBZEHqLB+MeZcZ6dKC
 IwVgmn+rLXH+nDybvvMxtqA7tL+e1J9u56f223xaECz/+IAi+b5wkIFDU
 5P3gd3atHJ0EN4e5SfETuhg5v+B02+kPkN0FmmJVCL5Ypkt6EuDsoSH2o
 L/PLWTvpc7BgvwaEHiUKRuTM9kq2LbGkPSm58XFv2rRTGFEdFyiq/GfOQ
 DtgrJNggDsQdrxtigl6f8N5Q3a2rCbQWQ80FaNOMzHMCUql2ftoBs7mv4 Q==;
X-CSE-ConnectionGUID: hYbm4dMXSUag0WxvXSRMqA==
X-CSE-MsgGUID: oBxehucbTE6YAx22dzcH/A==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7083280"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7083280"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:46 -0800
X-CSE-ConnectionGUID: 27qI2v9XQHC+cIY8mhvoCA==
X-CSE-MsgGUID: iDsJ5kBMQM29i3m7PJf1XA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="10671559"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:44 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 02/13] drm/xe/vf: Make VF/PF ABI version check public
Date: Tue, 22 Dec 2026 18:59:19 +0100
Message-ID: <20261222175933.888879-3-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175933.888879-1-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The VF/PF ABI version check will also be needed outside of
xe_gt_sriov_vf.c. Since the negotiated VF/PF ABI version is stored at
the device level, convert the check to take xe_device, rename it to
xe_sriov_vf_is_negotiated(), move it to xe_sriov_vf.c and make it
public.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
v2: Convert function to device-level (Sashiko)
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 12 +-----------
 drivers/gpu/drm/xe/xe_sriov_vf.c    | 18 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_vf.h    |  1 +
 3 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index f28af714e784..8b0b4829f2c7 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -1013,16 +1013,6 @@ void xe_gt_sriov_vf_migrated_event_handler(struct xe_gt *gt)
 	vf_start_migration_recovery(gt);
 }
 
-static bool vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
-{
-	struct xe_device *xe = gt_to_xe(gt);
-
-	xe_gt_assert(gt, IS_SRIOV_VF(xe));
-
-	return major == xe->sriov.vf.pf_version.major &&
-	       minor <= xe->sriov.vf.pf_version.minor;
-}
-
 static int vf_prepare_runtime_info(struct xe_gt *gt, unsigned int num_regs)
 {
 	struct vf_runtime_reg *regs = gt->sriov.vf.runtime.regs;
@@ -1067,7 +1057,7 @@ static int vf_query_runtime_info(struct xe_gt *gt)
 	xe_gt_assert(gt, limit);
 
 	/* this is part of the 1.0 PF/VF ABI */
-	if (!vf_is_negotiated(gt, 1, 0))
+	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 0))
 		return -ENOPKG;
 
 	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
diff --git a/drivers/gpu/drm/xe/xe_sriov_vf.c b/drivers/gpu/drm/xe/xe_sriov_vf.c
index 29894bd081c0..732378c35fb9 100644
--- a/drivers/gpu/drm/xe/xe_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_sriov_vf.c
@@ -175,6 +175,24 @@
  *      |                                               |
  */
 
+/**
+ * xe_sriov_vf_is_negotiated() - Check if the VF/PF ABI version is supported.
+ * @xe: the &xe_device
+ * @major: the major version of the VF/PF ABI
+ * @minor: the minor version of the VF/PF ABI
+ *
+ * This function is for VF use only.
+ *
+ * Return: true if the negotiated VF/PF ABI version supports @major.@minor.
+ */
+bool xe_sriov_vf_is_negotiated(struct xe_device *xe, u16 major, u16 minor)
+{
+	xe_assert(xe, IS_SRIOV_VF(xe));
+
+	return major == xe->sriov.vf.pf_version.major &&
+	       minor <= xe->sriov.vf.pf_version.minor;
+}
+
 /**
  * xe_sriov_vf_migration_supported - Report whether SR-IOV VF migration is
  * supported or not.
diff --git a/drivers/gpu/drm/xe/xe_sriov_vf.h b/drivers/gpu/drm/xe/xe_sriov_vf.h
index e967d4166a43..94bd0e80c654 100644
--- a/drivers/gpu/drm/xe/xe_sriov_vf.h
+++ b/drivers/gpu/drm/xe/xe_sriov_vf.h
@@ -13,6 +13,7 @@ struct xe_device;
 
 void xe_sriov_vf_init_early(struct xe_device *xe);
 int xe_sriov_vf_init_late(struct xe_device *xe);
+bool xe_sriov_vf_is_negotiated(struct xe_device *xe, u16 major, u16 minor);
 bool xe_sriov_vf_migration_supported(struct xe_device *xe);
 void xe_sriov_vf_migration_disable(struct xe_device *xe, const char *fmt, ...);
 void xe_sriov_vf_debugfs_register(struct xe_device *xe, struct dentry *root);
-- 
2.43.0

