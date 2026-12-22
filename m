Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41983606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 09:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UZjE7tPJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F068210E353;
	Tue, 22 Dec 2026 09:14:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8BF310E353
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 09:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797930883; x=1829466883;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=4L7Gvfk3nb8Mzgas6nLBJZZx24c+PPi9l6IRmBqnSgk=;
 b=UZjE7tPJY4L3DWv4vSL8gBl0ghdEL60C1g+ejuHAvKQq8ZL26wh5vF2+
 TQBPNyWd88q0qB/nn0cePYvg6olyXubX92uUAi68qhn5GRjsmYomUKHb7
 vIR1Jk7Duqga6SruyUPHIq4p1BYzPAweozr9AkkjZX8Nk6JZHiUvrD1tv
 U28IfQVF+tRc2ZOnCYvZNEU7FGS0ToCK3up4dm5cWo4tIrkORPP6wpDlL
 Cmv+xJ3Nk4WGf9nUj+kq95AFYmQOsZQmAPDC8wDlkWTqd83VKneVyYUs5
 2RA9123hwTUVtrbXBmsxA1ucgdJiUHDUXodL0d66LH7wUQQ6WqDl1HqG9 w==;
X-CSE-ConnectionGUID: tc3EJNrkQdSDLWDZip2jmg==
X-CSE-MsgGUID: x4H/pr47STep4roqD/p0FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7049560"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7049560"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:14:43 -0800
X-CSE-ConnectionGUID: hswbPobmS2qLOgPImDqDwA==
X-CSE-MsgGUID: UIOSMkWtT06eDW/kD67+ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19320067"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa007.fm.intel.com with ESMTP; 22 Dec 2026 01:14:41 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v4] drm/xe/vram: Use drm_info for VRAM information
Date: Tue, 22 Dec 2026 14:44:38 +0530
Message-ID: <20261222091437.2659379-2-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v4:
- Remove VRAM prefix tag from drm_info. (Riana)
- Add VRAM[%u].
---
 drivers/gpu/drm/xe/xe_vram.c | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 946970236208..042359bb7914 100644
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
+		 "VRAM[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
+		 vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
+	drm_info(drm, "VRAM[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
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

