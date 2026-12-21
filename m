Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A898606A339
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M6s0Mx0N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F23510F683;
	Mon, 21 Dec 2026 14:04:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5567F10F680
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797861857; x=1829397857;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=iBhZVXl9anmiuYzx2mjVhWS0lO93MF9am3x2XtI7q8s=;
 b=M6s0Mx0NBdFb4BqfEARilUI1rMR77OsS/yYkU1vC15r4tuKi1fe+BQm1
 XQIsmluV7PVLsosHM5z+xXZ0emFUrtJrClszpuj2g0+Hufd7fD3YNkxq9
 ealzyIhZbA6TXlnzyh17iTqn6osy21mZi3GaPGNSolOPrANW+Twh859wW
 aVz0SdSQY1C8a1QFVc9BI/4xjir+nf6+xTnu82LeHf2qyuE5+XHG10CyR
 6PPNPUPn6qNSbKYokLo+4LfEUOBkGXpjktAQce93AXB5pAuAVZC/P/mh/
 bbL2UIpeuLAGjBlYARcus6798aF+8wOszV0WCFP21HofJr0cz3Iil5Pt4 Q==;
X-CSE-ConnectionGUID: yMQP1INhR9aeKMf8narywQ==
X-CSE-MsgGUID: RaIqL99eSbuPrlKGj7Nr8A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7013642"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7013642"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:04:16 -0800
X-CSE-ConnectionGUID: z/fjYoASSraOuMv0ze7Wqw==
X-CSE-MsgGUID: he47FWsLQzmbDJ4MtUzn1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18825806"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa005.fm.intel.com with ESMTP; 21 Dec 2026 06:04:13 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 aravind.iddamsetty@linux.intel.com, lukas@wunner.de,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v1] drm/xe/ras: Restore USP AER settings on driver unbind
Date: Mon, 21 Dec 2026 19:34:09 +0530
Message-ID: <20261221140408.2628349-2-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ras_usp_aer_init() unmasks Uncorrectable Internal Errors and changes
their severity to non-fatal on the upstream switch port (USP), but
nothing restores them when the driver is unbound.

If an error occurs after unbind, the PCI core cannot recover the GPU
without a bound driver. This can leave the PCIe slot in a failed state
and cause the next driver bind to hang.

Add ras_usp_aer_fini() to mask the error and restore its severity to
fatal, and call it from ras_fini().

Fixes: 7d8c45885481 ("drm/xe/xe_ras: Initialize Uncorrectable AER Registers")
Cc: Lukas Wunner <lukas@wunner.de>
Cc: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index b759fb11de6d..84567b9a3b29 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/pm_runtime.h>
 
 #include <generated/xe_device_wa_oob.h>
 
@@ -567,6 +568,37 @@ static void ras_usp_aer_init(struct xe_device *xe)
 	dev_dbg(&usp->dev, "Uncorrectable Internal Errors downgraded and unmasked\n");
 }
 
+static void ras_usp_aer_fini(struct xe_device *xe)
+{
+	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
+	struct pci_dev *usp;
+	u16 aer_cap;
+
+	usp = xe_pci_get_usp_dev(pdev);
+	if (!usp)
+		return;
+
+	/* Resume the USP if it was runtime suspended during cleanup */
+	if (pm_runtime_resume_and_get(&usp->dev) < 0) {
+		dev_warn(&usp->dev, "Failed to resume, AER settings not restored\n");
+		return;
+	}
+
+	aer_cap = pci_find_ext_capability(usp, PCI_EXT_CAP_ID_ERR);
+	if (!aer_cap)
+		goto out_put;
+
+	/* Mask first to avoid a fatal, unmasked error while restoring severity */
+	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_MASK, 0, PCI_ERR_UNC_INTN);
+	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_SEVER, 0, PCI_ERR_UNC_INTN);
+
+	pci_save_state(usp);
+	dev_dbg(&usp->dev, "Uncorrectable Internal Errors restored to fatal and masked\n");
+
+out_put:
+	pm_runtime_put(&usp->dev);
+}
+
 static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component)
 {
 	struct xe_ras_error_class counter = {0};
@@ -1512,6 +1544,9 @@ static void ras_fini(void *arg)
 {
 	struct xe_device *xe = arg;
 
+	if (IS_ENABLED(CONFIG_PCIEAER))
+		ras_usp_aer_fini(xe);
+
 	xa_destroy(&xe->ras.state.offlined_pages);
 }
 
-- 
2.48.1

