Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C71606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kTxCGWNI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB0EC10E51C;
	Thu,  3 Dec 2026 21:21:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4F3C10E51C;
 Thu,  3 Dec 2026 21:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796332875; x=1827868875;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=lmDYcY07SW8N6WIP1rseh3xg2FP/KPVlY2uBEwhGl3I=;
 b=kTxCGWNIlPx8eQ85XAOXNrGJRzo3fNHPYul/ZhJ6yCy5p30oRsMOAtmU
 qzhEhjlGPR4nG/b1QqPTB91Vg144cVzXKpZQ0+zwua247Rc+nwck/HNv/
 9Wn7CTltuAegDC5jdrtgeOt2a2Z9dffYEFav4bamJSnfaFmmmDACHCQxD
 InVAFsloPtwJzkaLTHdYsmd0bFqnz7uGUwcNV4kOqDlTbnjr2w5jTDdzM
 3GBZFRARBl/irvsBG0R53V6yy+rMGOeLT00+2cFvAOAwieGApszn6/UX6
 mO+kz83wHZ/O5DIKCUTT+w21uTNIDGIHFP/f0MYDZTuinoAcQaU9Q78HZ Q==;
X-CSE-ConnectionGUID: 8S8SalrYQBC+tQOQLmvClw==
X-CSE-MsgGUID: uZvI4VwpSVCr2zbaMCOHYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5228937"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5228937"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:21:13 -0800
X-CSE-ConnectionGUID: Th/Mdc3sSyO8r7dubGnL7Q==
X-CSE-MsgGUID: KmZk18KrRjOkLSB+RkLmMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13913926"
Received: from abityuts-desk1.ger.corp.intel.com (HELO
 vgovind2-mobl4.intel.com) ([10.245.244.58])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:21:08 -0800
From: Vinod Govindapillai <vinod.govindapillai@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: vinod.govindapillai@intel.com, rodrigo.vivi@intel.com,
 jouni.hogander@intel.com
Subject: [PATCH v2] drm/xe/pm: update the platforms supported for PM PME
Date: Thu,  3 Dec 2026 23:20:55 +0200
Message-ID: <20261203212055.413342-1-vinod.govindapillai@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo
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

PM PME is supported from NVL-S onwards as per the power management
capabilities regiter's platform support information. At the same
time DGFX versions are excluded from the list. So update the flag
which tracks PM PME support based on this.

v2: use info.has_pm_pme (Rodrigo)

Bspec: 52979, 68970
Fixes: 41dae8ac5a3e ("drm/xe/pm: introduce PM PME support")
Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>
---
 drivers/gpu/drm/xe/xe_device_types.h | 2 ++
 drivers/gpu/drm/xe/xe_pci.c          | 3 +++
 drivers/gpu/drm/xe/xe_pci_types.h    | 1 +
 drivers/gpu/drm/xe/xe_pm.c           | 4 +---
 4 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index e4e2fba44c8e..17bd965cceb8 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -203,6 +203,8 @@ struct xe_device {
 		u8 has_mert:1;
 		/** @info.has_page_reclaim_hw_assist: Device supports page reclamation feature */
 		u8 has_page_reclaim_hw_assist:1;
+		/** @info.has_pm_pme: Device supports PM PME */
+		u8 has_pm_pme:1;
 		/** @info.has_pre_prod_wa: Pre-production workarounds still present in driver */
 		u8 has_pre_prod_wa:1;
 		/** @info.has_pxp: Device has PXP support */
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index a741eed070f3..5cba2a7f9843 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -471,6 +471,7 @@ static const struct xe_device_desc nvls_desc = {
 	.dma_mask_size = 46,
 	.has_display = true,
 	.has_flat_ccs = 1,
+	.has_pm_pme = true,
 	.has_pre_prod_wa = 1,
 	.has_sriov = true,
 	.has_pxp = true,
@@ -516,6 +517,7 @@ static const struct xe_device_desc nvlp_desc = {
 	.has_display = true,
 	.has_flat_ccs = 1,
 	.has_page_reclaim_hw_assist = true,
+	.has_pm_pme = true,
 	.has_pre_prod_wa = true,
 	.has_pxp = true,
 	.has_sriov = true,
@@ -830,6 +832,7 @@ static int xe_info_init_early(struct xe_device *xe,
 	xe->info.has_llc = desc->has_llc;
 	xe->info.has_mert = desc->has_mert;
 	xe->info.has_page_reclaim_hw_assist = desc->has_page_reclaim_hw_assist;
+	xe->info.has_pm_pme = desc->has_pm_pme;
 	xe->info.has_pre_prod_wa = desc->has_pre_prod_wa;
 	xe->info.has_pt_mirror = desc->has_pt_mirror;
 	xe->info.has_pxp = desc->has_pxp;
diff --git a/drivers/gpu/drm/xe/xe_pci_types.h b/drivers/gpu/drm/xe/xe_pci_types.h
index 177b963bfc5a..1fafd77dc1ba 100644
--- a/drivers/gpu/drm/xe/xe_pci_types.h
+++ b/drivers/gpu/drm/xe/xe_pci_types.h
@@ -56,6 +56,7 @@ struct xe_device_desc {
 	u8 has_mbx_thermal_info:1;
 	u8 has_mert:1;
 	u8 has_page_reclaim_hw_assist:1;
+	u8 has_pm_pme:1;
 	u8 has_pre_prod_wa:1;
 	u8 has_pt_mirror:1;
 	u8 has_pxp:1;
diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index f73f68bd449b..4854cc3f966f 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -78,8 +78,6 @@
  * management (RPS).
  */
 
-#define HAS_PM_PME_SUPPORT(xe) (GRAPHICS_VERx100(xe) >= 3500)
-
 #ifdef CONFIG_LOCKDEP
 static struct lockdep_map xe_pm_runtime_d3cold_map = {
 	.name = "xe_rpm_d3cold_map"
@@ -316,7 +314,7 @@ static bool xe_pm_pci_pme_capable(struct xe_device *xe)
 {
 	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
 
-	return HAS_PM_PME_SUPPORT(xe) ?
+	return xe->info.has_pm_pme ?
 		pci_pme_capable(pdev, PCI_D3hot) : false;
 }
 
-- 
2.43.0

