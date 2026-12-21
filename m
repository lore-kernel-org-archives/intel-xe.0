Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14190606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cy7/ASSB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0D8210F5B4;
	Mon, 21 Dec 2026 11:57:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 545D710F593
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797854254; x=1829390254;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=dR3zAcX0moQjUeWOgkgLaD2P0NMHSDHIc3O7lSvasiY=;
 b=Cy7/ASSBiQsVNfFVxciBQlFxFpIWjCfn+/cGO5Gn6LZmKxKizaFzBudn
 PqrTOMYPI1lWCzNTYb1oP8uKh4oWaqB/TfziaO0u+nFcy+gVOarUJHO/Q
 ziCgv/OQhbkgSm5z8CdVKPlTv2ViYkjSU7pZx7MJ/oSRUhhhXFaVLexT2
 5x6olht30hDfvFF+mj6Zv0pONoPh1mKKcdUd0a8FHTwkJAW676DwG3LAW
 cwshNxwpjO4QtFEKmBBGEZ4nKOPOW/q0iMFks2WfmGNiX3a0SRCxwirNa
 ktBBFMll3WWsyeZc24VW8eFwGwXsGrBn1YsbGWrFdf6mV5gOLd4U4pJad A==;
X-CSE-ConnectionGUID: W+DyfGh8TTe1+aJHGBgc7g==
X-CSE-MsgGUID: ycKyXW5wS5uF5a8rWh7d8w==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6859938"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6859938"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 03:57:33 -0800
X-CSE-ConnectionGUID: wdUWLUIZR4em8Lh0Am5Deg==
X-CSE-MsgGUID: d6nuyHocSQOdcOyl5o/BrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20418360"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa011.fm.intel.com with ESMTP; 21 Dec 2026 03:57:30 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2] drm/xe/vram: Use drm_info for VRAM information
Date: Mon, 21 Dec 2026 17:27:27 +0530
Message-ID: <20261221115726.2627066-2-mallesh.koujalagi@intel.com>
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

VRAM size and range messages describe the device configuration,
not errors. Use drm_info() to avoid reporting them with a SIGID.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Badal Nilawar <badal.nilawar@intel.com>
Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe_log API")
Reviewed-by: Aravind Iddamsetty  <aravind.iddamsetty@linux.intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_vram.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 946970236208..6645570bb942 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -229,15 +229,17 @@ struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
 
 static void print_vram_region_info(struct xe_device *xe, struct xe_vram_region *vram)
 {
+	struct drm_device *drm = &xe->drm;
+
 	if (vram->io_size < vram->usable_size)
-		xe_log_info(xe, VRAM, "Small BAR device\n");
-
-	xe_log_info(xe, VRAM,
-		    "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
-		    vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
-	xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
-		    vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
-		    &vram->io_start, vram->io_start + (u64)vram->io_size);
+		drm_info(drm, "Small BAR device\n");
+
+	drm_info(drm,
+		 "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
+		 vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
+	drm_info(drm, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
+		 vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
+		 &vram->io_start, vram->io_start + (u64)vram->io_size);
 }
 
 static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
@@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
 	err = determine_lmem_bar_size(xe, &lmem_bar);
 	if (err)
 		return err;
-	xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
-		    &lmem_bar.io_start, (u64)lmem_bar.io_size);
+	drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
+		 &lmem_bar.io_start, (u64)lmem_bar.io_size);
 
 	remain_io_size = lmem_bar.io_size;
 
@@ -347,9 +349,8 @@ int xe_vram_probe(struct xe_device *xe)
 			return err;
 
 		if (total_size > lmem_bar.io_size) {
-			xe_log_info(xe, VRAM,
-				    "Total size %#llx is larger than resource %#llx\n",
-				    total_size, (u64)lmem_bar.io_size);
+			drm_info(&xe->drm, "Total size %#llx is larger than resource %#llx\n",
+				 total_size, (u64)lmem_bar.io_size);
 		}
 
 		remain_io_size -= min_t(u64, tile->mem.vram->actual_physical_size, remain_io_size);
-- 
2.48.1

