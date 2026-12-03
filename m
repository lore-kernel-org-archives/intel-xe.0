Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED9A606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 17:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dgEnMiHA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 870A2112AA7;
	Thu,  3 Dec 2026 17:45:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C853112AF3
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 17:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796319909; x=1827855909;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=CQJDRaogcGv/NZMoXJAQTS9apfY5cwYY8YoZbtk1l50=;
 b=dgEnMiHAySbk63vd5T+WY6D/pH38iTKnaPewydHN+WT5WzaS5DXB/3AF
 039TEKf8buxXWWCW68KNxKb1iO1QGeyvXuS8sytCT04D0my+HtE2epz3D
 yVlfmzTKT1sh54RMIzo3gi2QL7qHbNfO6ReECGvbYDrBcPADx1dG4h4ui
 pj3bWd92dWQKi/xbwLCRhhHsMiqpSdUxJX2VP++a2Kk5LCE4NCxLxn0n3
 geUEBc8oexRsg48UsgzllIcQCbox1oI+qxo9YE5+jl47i79XorF/t/dCM
 LIcsp6wk+fu34LQaUc5Vin6z7kGFlgqp7qwW+8HHH33JDgLleSloeS4RM g==;
X-CSE-ConnectionGUID: 6GShZmg/Sh6hAdcWwyoS5g==
X-CSE-MsgGUID: gmf70uChT0KBs42uA/wAwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5306584"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5306584"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:45:08 -0800
X-CSE-ConnectionGUID: GTQiqa+1SR++3tndURY8Fw==
X-CSE-MsgGUID: YkxxVTpFSq2eURJD4SedIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13662533"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:45:06 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH 2/2] drm/xe/ras: Use RAS config command for USP AER downgrade
 in passthrough
Date: Thu,  3 Dec 2026 23:14:52 +0530
Message-ID: <20261203174452.1398280-6-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203174452.1398280-4-soham.purkait@intel.com>
References: <20261203174452.1398280-4-soham.purkait@intel.com>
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

When the device is used in passthrough, the USP is not accessible, so
the Uncorrectable Internal Error cannot be downgraded to non-fatal by
programming the AER registers directly.

Detect the passthrough case and request the downgrade from the system
controller, as already done for the non-native AER case.

Signed-off-by: Soham Purkait <soham.purkait@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 50 +++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index a4bdd6f8125f..974c780a67bf 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -6,6 +6,10 @@
 #include <linux/aer.h>
 #include <linux/bitfield.h>
 
+#if IS_ENABLED(CONFIG_X86)
+#include <asm/hypervisor.h>
+#endif
+
 #include <generated/xe_device_wa_oob.h>
 
 #include "xe_assert.h"
@@ -539,35 +543,55 @@ static int ras_config(struct xe_device *xe, enum xe_ras_config config,
 	}
 
 	if (response.size)
-		xe_dbg(xe, "[RAS]: %s config %u, data (%u bytes): %*ph\n",
-		       action_to_str(response.action), response.config, response.size,
-		       (int)min(response.size, sizeof(response.data)), response.data);
+		xe_debug(xe, "[RAS]: %s config %u, data (%u bytes): %*ph\n",
+			 action_to_str(response.action), response.config, response.size,
+			 (int)min(response.size, sizeof(response.data)), response.data);
 
 	return 0;
 }
 
+static bool xe_run_as_guest(void)
+{
+#if IS_ENABLED(CONFIG_X86)
+	return !hypervisor_is_type(X86_HYPER_NATIVE);
+#else
+	return false;
+#endif
+}
+
+static void ras_usp_aer_config_mailbox(struct xe_device *xe)
+{
+	enum xe_ras_config config = XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL;
+	int ret;
+
+	ret = ras_config(xe, config, XE_RAS_CONFIG_ACTION_SET);
+	if (ret)
+		return;
+
+	/* Read the configuration */
+	ras_config(xe, config, XE_RAS_CONFIG_ACTION_GET);
+}
+
 static void ras_usp_aer_init(struct xe_device *xe)
 {
 	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
-	enum xe_ras_config config;
 	struct pci_dev *usp;
 	u16 aer_cap;
 	u32 status;
-	int ret;
+
+	if (xe_run_as_guest()) {
+		xe_info(xe, "[RAS]: running as guest, using sysctrl mailbox\n");
+		ras_usp_aer_config_mailbox(xe);
+		return;
+	}
 
 	usp = xe_pci_get_usp_dev(pdev);
 	if (!usp)
 		return;
 
 	if (!pcie_aer_is_native(usp)) {
-		config = XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL;
-
-		ret = ras_config(xe, config, XE_RAS_CONFIG_ACTION_SET);
-		if (ret)
-			return;
-
-		/* Read the configuration */
-		ras_config(xe, config, XE_RAS_CONFIG_ACTION_GET);
+		xe_info(xe, "[RAS]: USP AER is non-native, using sysctrl mailbox\n");
+		ras_usp_aer_config_mailbox(xe);
 		return;
 	}
 
-- 
2.43.0

