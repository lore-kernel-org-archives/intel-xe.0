Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF4A606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 06:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CYhGHqjK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F16B10E012;
	Mon, 21 Dec 2026 06:14:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22BD110E012
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 06:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797833659; x=1829369659;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=qbSQT2nDOxFszYzdqjx52DYdBckpj+Kkmq00Rp5RerI=;
 b=CYhGHqjK42MbWwojlMz+svcl2R1hntAvbS5SA6cz2DydbtzaSt9R27rb
 6yD5+rRDNF0V0Y50blft81R9CZHL+kzlBa0UurlUKhEihTHIt2aMl6ItI
 uPOvHMX7jKft2UZlCoWq38olJyic1eaLY6VFehwFP5S2ULYFNgPCQOON1
 KOCoy0T8BQl9dEgojLGMMDMicEpbSHqJZgwdN1Q/btrJOZC02fW+p0dhl
 8SfUU0dvq4W3nZtZNNfAru6Y8AyVLnl8iW854EQnI20pvB5FU5Dm25ZTH
 uFCGnpzjD91Z1KH3IKALAByy/O3NsuOh7WzUvTrVdoSfrMRm+3VvJc8N9 g==;
X-CSE-ConnectionGUID: I7ALhJDBRT6jG0xckg2Gfg==
X-CSE-MsgGUID: 0jou1yvKT7GCfkq6tDavbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6915212"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6915212"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 22:14:18 -0800
X-CSE-ConnectionGUID: 7mpc3/lDSuCOQZl2I7AXMg==
X-CSE-MsgGUID: b3eXZgXgQDOGN0Q14ow2Yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; d="scan'208";a="18722615"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa002.jf.intel.com with ESMTP; 20 Dec 2026 22:14:15 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Subject: [PATCH v1] drm/xe/vram: Use drm_info for VRAM information
Date: Mon, 21 Dec 2026 11:44:12 +0530
Message-ID: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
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
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_vram.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 946970236208..dfaec2d15a50 100644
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
 
-- 
2.48.1

