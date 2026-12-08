Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE794606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YeNJg37a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 875F210F36E;
	Tue,  8 Dec 2026 06:45:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 714FE10F424
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 06:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796712298; x=1828248298;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ZpaBddexIXf8+KnRELDXHaFTgdvrRMsNVI6VnHSU95g=;
 b=YeNJg37auECrqt4eG60xd1PZhHlJkVTnHsSbiuFdXXZJTOwIfC999shZ
 2oy0ePHY/pFGBgzpdCFwEFThGoF7TvYXAD1Ks1OixalWXuI6EdBaJ7WCD
 RgYo/aTIYjabZCIVDsqZXxkm/y634i2kiMGQ7U5+amSjRv66FaxuJ/mU4
 Z8ECEE/iRjiO6rEW8XxnCgVY+k/MZle8St6+Y24wyvw4wJIAtL2y9T2eE
 8m8DVIHoehX6KAwMkmd5j+7TxzGw85EReP+QvC7Pds63waBi75xwfQ29f
 rf+EzkLCaogGJUjkke99I0UN3hy45kMCs3VMDHzwl6wMTCLzrdAGpjWr/ A==;
X-CSE-ConnectionGUID: SJcR3eXsTmi4+/DOqqxjyw==
X-CSE-MsgGUID: nPts7IoITGu+0XNy1Bhh2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5525887"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5525887"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:44:58 -0800
X-CSE-ConnectionGUID: GadsScIeRC6u9azPktTv2A==
X-CSE-MsgGUID: Ma/lTrsPRXyv0GzyxTArZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15202655"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa007.fm.intel.com with ESMTP; 07 Dec 2026 22:44:55 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, ayaz.siddiqui@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v1] drm/xe: Allow overriding Ocode firmware file
Date: Tue,  8 Dec 2026 12:14:53 +0530
Message-ID: <20261208064452.2433083-2-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Badal Nilawar <badal.nilawar@intel.com>

Add an ocode_firmware_path module parameter to select an alternate
Ocode firmware file.

Keep the existing default firmware path when no override is provided
and report failures when the requested override cannot be loaded.

This allows testing custom Ocode firmware without replacing the
default image.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_late_bind_fw.c | 21 +++++++++++++++++----
 drivers/gpu/drm/xe/xe_module.c       |  5 +++++
 drivers/gpu/drm/xe/xe_module.h       |  1 +
 3 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
index ad39383a7e41..bad26b703210 100644
--- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
+++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
@@ -15,6 +15,7 @@
 #include "xe_configfs.h"
 #include "xe_device.h"
 #include "xe_late_bind_fw.h"
+#include "xe_module.h"
 #include "xe_pcode.h"
 #include "xe_pcode_api.h"
 #include "xe_pm.h"
@@ -336,6 +337,7 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
 	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
 	struct xe_late_bind_fw *lb_fw;
 	const struct firmware *fw;
+	const char *ocode_path = xe_modparam.ocode_firmware_path;
 	u32 num_fans;
 	u16 sdk_ver = 0;
 	int ret;
@@ -369,8 +371,15 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
 			return 0;
 		}
 
-		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
-			 "xe/cri_ocode_%u.bin", sdk_ver);
+		if (ocode_path && *ocode_path) {
+			ret = strscpy(lb_fw->blob_path, ocode_path,
+				      sizeof(lb_fw->blob_path));
+			if (ret < 0)
+				return -ENAMETOOLONG;
+		} else {
+			snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
+				 "xe/cri_ocode_%u.bin", sdk_ver);
+		}
 	} else {
 		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
 			 "xe/%s_8086_%04x_%04x_%04x.bin",
@@ -381,8 +390,12 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
 	drm_dbg(&xe->drm, "Request late binding firmware %s\n", lb_fw->blob_path);
 	ret = firmware_request_nowarn(&fw, lb_fw->blob_path, xe->drm.dev);
 	if (ret) {
-		drm_dbg(&xe->drm, "%s late binding fw not available for current device",
-			fw_id_to_name[lb_fw->id]);
+		if (lb_fw->type == INTEL_LB_TYPE_OCODE && ocode_path && *ocode_path)
+			drm_err(&xe->drm, "Failed to load Ocode firmware override %s: %pe\n",
+				lb_fw->blob_path, ERR_PTR(ret));
+		else
+			drm_dbg(&xe->drm, "%s late binding fw not available for current device",
+				fw_id_to_name[lb_fw->id]);
 		return 0;
 	}
 
diff --git a/drivers/gpu/drm/xe/xe_module.c b/drivers/gpu/drm/xe/xe_module.c
index 897724cb5cfb..3ee5c9b52275 100644
--- a/drivers/gpu/drm/xe/xe_module.c
+++ b/drivers/gpu/drm/xe/xe_module.c
@@ -64,6 +64,11 @@ module_param_named_unsafe(gsc_firmware_path, xe_modparam.gsc_firmware_path, char
 MODULE_PARM_DESC(gsc_firmware_path,
 		 "GSC firmware path to use instead of the default one - empty string disables");
 
+module_param_named_unsafe(ocode_firmware_path,
+			  xe_modparam.ocode_firmware_path, charp, 0400);
+MODULE_PARM_DESC(ocode_firmware_path,
+		 "Ocode firmware file relative to the firmware search path to use instead of the default one");
+
 module_param_named_unsafe(force_probe, xe_modparam.force_probe, charp, 0400);
 MODULE_PARM_DESC(force_probe,
 		 "Force probe options for specified devices. See CONFIG_DRM_XE_FORCE_PROBE for details "
diff --git a/drivers/gpu/drm/xe/xe_module.h b/drivers/gpu/drm/xe/xe_module.h
index 6272d9e41207..51762472440f 100644
--- a/drivers/gpu/drm/xe/xe_module.h
+++ b/drivers/gpu/drm/xe/xe_module.h
@@ -18,6 +18,7 @@ struct xe_modparam {
 	char *guc_firmware_path;
 	char *huc_firmware_path;
 	char *gsc_firmware_path;
+	char *ocode_firmware_path;
 	char *force_probe;
 #ifdef CONFIG_PCI_IOV
 	unsigned int max_vfs;
-- 
2.48.1

