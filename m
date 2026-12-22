Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D530606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 00:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkQeU6+w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 357BF10E3D5;
	Tue, 22 Dec 2026 00:51:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA4B610E3D5
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 00:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797900678; x=1829436678;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Q8khqcn3rgnOIRvrKtKq+wKerrCxBchUpLW7wlfLZWg=;
 b=JkQeU6+w5OtvxnBJNxplRGouumVI7iXAqmIlAzaxOGNUCSQT5boOWB7D
 UL+/AOCceEVhK/iiHD33l7bqbOo4qyxEgPolXr+Xa6v5VfIA6zvaX9/Wc
 SH0CeHI9x3jG+FNKQgYiBFrqrMV8dnWXmhjCUn8g0oe0m6CEayHZxgDVf
 uT2aslMoj8mOEwcJieKcsxkK6Cncv2r1MkRy4GoNtmmyyrXyCY7cdR40q
 HLozz69NxLmuKifzam2SR9tobmGasiz1TBm1n5bEIhjRjhFPxgOF3+BMH
 E9W26lWuKD8a9/CeeEU4OcMXh/S7qjMm6878/XCPLSfv2Sc01cw+oOgD3 Q==;
X-CSE-ConnectionGUID: quLbIvUqQJOFOcOV8Xx1hg==
X-CSE-MsgGUID: jiSGale/RYGmwVbAJgfP4w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6923879"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6923879"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:51:18 -0800
X-CSE-ConnectionGUID: VTMb5ZGERnK7kO7QbnZG5g==
X-CSE-MsgGUID: JF27DJ78SpmqpXeue8GaFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19124964"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa001.jf.intel.com with ESMTP; 21 Dec 2026 16:51:14 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v3] drm/xe/vram: Use drm_info for VRAM information
Date: Tue, 22 Dec 2026 06:21:11 +0530
Message-ID: <20261222005110.2630921-2-mallesh.koujalagi@intel.com>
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
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
v2:
- Add fix tag. (Riana)

v3:
- Use "VRAM:" prefix in format string. (Sashiko)
---
 drivers/gpu/drm/xe/xe_vram.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 946970236208..986bad58c5ae 100644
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
+		drm_info(drm, "VRAM: Small BAR device\n");
+
+	drm_info(drm,
+		 "VRAM: [%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
+		 vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
+	drm_info(drm, "VRAM: [%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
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
+			drm_info(&xe->drm, "VRAM: Total size %#llx is larger than resource %#llx\n",
+				 total_size, (u64)lmem_bar.io_size);
 		}
 
 		remain_io_size -= min_t(u64, tile->mem.vram->actual_physical_size, remain_io_size);
-- 
2.48.1

