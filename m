Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B17606A32F
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 20:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z7VEidpc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB66F10FDF6;
	Tue,  8 Dec 2026 20:16:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9F8410FE18
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 20:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796760999; x=1828296999;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Vd7+zzRtcqb7geu0G+nc1v3XXvSn5TG8ap1/QeJeJJI=;
 b=Z7VEidpcOybUumT+iT/aLMuUqJLRqnBjXhAV75X+jEwMX+5THgwRRegy
 mVCQXMjcvl5F/C/LtQQdKpsm4GcZgkfY1Q+tbCzSiNRTN0hNQjTDpl9aj
 nX69pBnFst6JCCraMeONU8D14kWM4Ny0ZJ0hJGxj+d67pYHm0pqLcsURZ
 /1LMlG2HxCoEOz913bea5pYkA06vCfUsRUtz2bVyBJ30ISPMcs26ztD5r
 pYtOfPrwAbh/yha/NoaBN2qOaCc8iZMsw3zNabTpjfdeVDo6uyvK2KqkD
 ZSgG/+sD9uSayhLMLoOdFPm9/dXcRg8DazkSApnSNM1Ojn0inAS+4oDIK A==;
X-CSE-ConnectionGUID: GgXvER2dTOCOka3yhRpi/g==
X-CSE-MsgGUID: A5wFsfh6T2G4kuNdNl+okw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5739112"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5739112"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 12:16:39 -0800
X-CSE-ConnectionGUID: o1E1gtsNTbiAijKckxPffQ==
X-CSE-MsgGUID: tpHIQefJQDmpb/L15LTOHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14968409"
Received: from pallavi-cyp07.fm.intel.com ([10.36.54.237])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 12:16:38 -0800
From: Pallavi Mishra <pallavi.mishra@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: gustavo.sousa@intel.com
Subject: [PATCH v5 1/1] drm/xe: Read GMD_ID only once
Date: Tue,  8 Dec 2026 12:16:19 -0800
Message-ID: <20261208201619.168159-2-pallavi.mishra@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208201619.168159-1-pallavi.mishra@intel.com>
References: <20261208201619.168159-1-pallavi.mishra@intel.com>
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

GMD_ID is already read while probing IP versions. Keep that value and
copy it into gt->info.gmdid when the GT is created, instead of reading
the register again during GT initialization and from
xe_guc_using_main_gamctrl_queues().

Signed-off-by: Pallavi Mishra <pallavi.mishra@intel.com>
---
 drivers/gpu/drm/xe/xe_gt.c  |  6 ------
 drivers/gpu/drm/xe/xe_guc.c |  6 +++---
 drivers/gpu/drm/xe/xe_pci.c | 35 +++++++++++++++++++++++++----------
 3 files changed, 28 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
index d52a4a330661..a4c2e7b6a7bd 100644
--- a/drivers/gpu/drm/xe/xe_gt.c
+++ b/drivers/gpu/drm/xe/xe_gt.c
@@ -595,12 +595,6 @@ static int gt_init_with_gt_forcewake(struct xe_gt *gt)
 	if (err)
 		return err;
 
-	/*
-	 * Stash hardware-reported version.  Since this register does not exist
-	 * on pre-MTL platforms, reading it there will (correctly) return 0.
-	 */
-	gt->info.gmdid = xe_mmio_read32(&gt->mmio, GMD_ID);
-
 	if (GRAPHICS_VER(gt_to_xe(gt)) >= 20 && xe_gt_is_main_type(gt))
 		gt->info.has_wmtp_disabled = !!(xe_mmio_read32(&gt->mmio, XEHP_FUSE4) &
 			CFEG_WMTP_DISABLE);
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 220103877413..885d83710c18 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -1946,11 +1946,11 @@ bool xe_guc_using_main_gamctrl_queues(struct xe_guc *guc)
 	/*
 	 * For Xe3p media gt (35), the GuC and the CS subunits may be still Xe3
 	 * that lacks the Main GAMCTRL support. Reserved bits from the GMD_ID
-	 * inform the IP version of the subunits.
+	 * inform the IP version of the subunits. Decode them from the value
+	 * stored at probe.
 	 */
 	if (xe_gt_is_media_type(gt) && MEDIA_VER(gt_to_xe(gt)) == 35) {
-		u32 val = xe_mmio_read32(&gt->mmio, GMD_ID);
-		u32 subip = REG_FIELD_GET(GMD_ID_SUBIP_FLAG_MASK, val);
+		u32 subip = REG_FIELD_GET(GMD_ID_SUBIP_FLAG_MASK, gt->info.gmdid);
 
 		if (!subip)
 			return true;
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 2af9258f74b1..8341b3233ff8 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -633,7 +633,8 @@ enum xe_gmdid_type {
 	GMDID_MEDIA
 };
 
-static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u32 *revid)
+static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type,
+		      u32 *ver, u32 *revid, u32 *raw)
 {
 	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
 	struct xe_reg gmdid_reg = GMD_ID;
@@ -655,7 +656,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
 
 		/* Don't try to read media ver if media GT is not allowed */
 		if (type == GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
-			*ver = *revid = 0;
+			*ver = *revid = *raw = 0;
 			return 0;
 		}
 
@@ -695,6 +696,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
 		val = xe_mmio_read32(mmio, gmdid_reg);
 	}
 
+	*raw = val;
 	*ver = REG_FIELD_GET(GMD_ID_ARCH_MASK, val) * 100 + REG_FIELD_GET(GMD_ID_RELEASE_MASK, val);
 	*revid = REG_FIELD_GET(GMD_ID_REVID, val);
 
@@ -729,7 +731,9 @@ static int handle_gmdid(struct xe_device *xe,
 			const struct xe_ip **graphics_ip,
 			const struct xe_ip **media_ip,
 			u32 *graphics_revid,
-			u32 *media_revid)
+			u32 *media_revid,
+			u32 *graphics_gmdid,
+			u32 *media_gmdid)
 {
 	u32 ver;
 	int ret;
@@ -737,7 +741,7 @@ static int handle_gmdid(struct xe_device *xe,
 	*graphics_ip = NULL;
 	*media_ip = NULL;
 
-	ret = read_gmdid(xe, GMDID_GRAPHICS, &ver, graphics_revid);
+	ret = read_gmdid(xe, GMDID_GRAPHICS, &ver, graphics_revid, graphics_gmdid);
 	if (ret)
 		return ret;
 
@@ -748,7 +752,7 @@ static int handle_gmdid(struct xe_device *xe,
 			   ver / 100, ver % 100);
 	}
 
-	ret = read_gmdid(xe, GMDID_MEDIA, &ver, media_revid);
+	ret = read_gmdid(xe, GMDID_MEDIA, &ver, media_revid, media_gmdid);
 	if (ret)
 		return ret;
 
@@ -773,6 +777,8 @@ struct xe_probed_info {
 	struct xe_step_info step;
 	const struct xe_ip *graphics_ip;
 	const struct xe_ip *media_ip;
+	u32 graphics_gmdid;
+	u32 media_gmdid;
 };
 
 /*
@@ -910,7 +916,8 @@ static void xe_probe_tile_count(struct xe_device *xe,
 
 static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
 				      const struct xe_graphics_desc *graphics_desc,
-				      const struct xe_media_desc *media_desc)
+				      const struct xe_media_desc *media_desc,
+				      u32 gmdid)
 {
 	struct xe_device *xe = tile_to_xe(tile);
 	struct xe_gt *gt;
@@ -957,11 +964,14 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
 	if (MEDIA_VER(xe) < 13 && media_desc)
 		gt->info.engine_mask |= media_desc->hw_engine_mask;
 
+	gt->info.gmdid = gmdid;
+
 	return gt;
 }
 
 static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
-				    const struct xe_media_desc *media_desc)
+				    const struct xe_media_desc *media_desc,
+				    u32 gmdid)
 {
 	struct xe_device *xe = tile_to_xe(tile);
 	struct xe_gt *gt;
@@ -986,6 +996,7 @@ static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
 	gt->info.has_sem64 = media_desc->has_sem64 &&
 		!(MEDIA_VERx100(xe) == 3500 && xe->info.step.media < STEP_B0);
 	gt->info.engine_mask = media_desc->hw_engine_mask;
+	gt->info.gmdid = gmdid;
 
 	return gt;
 }
@@ -1013,7 +1024,9 @@ static int xe_probe_ips(struct xe_device *xe,
 		xe_assert(xe, !desc->pre_gmdid_media_ip);
 
 		err = handle_gmdid(xe, &probed_info->graphics_ip, &probed_info->media_ip,
-				   &graphics_revid, &media_revid);
+				   &graphics_revid, &media_revid,
+				   &probed_info->graphics_gmdid,
+				   &probed_info->media_gmdid);
 		if (err)
 			return err;
 
@@ -1120,7 +1133,8 @@ static int xe_info_init(struct xe_device *xe,
 		if (err)
 			return err;
 
-		tile->primary_gt = alloc_primary_gt(tile, graphics_desc, media_desc);
+		tile->primary_gt = alloc_primary_gt(tile, graphics_desc, media_desc,
+						    probed_info->graphics_gmdid);
 		if (IS_ERR(tile->primary_gt))
 			return PTR_ERR(tile->primary_gt);
 
@@ -1136,7 +1150,8 @@ static int xe_info_init(struct xe_device *xe,
 			return -ENODEV;
 		}
 
-		tile->media_gt = alloc_media_gt(tile, media_desc);
+		tile->media_gt = alloc_media_gt(tile, media_desc,
+						probed_info->media_gmdid);
 		if (IS_ERR(tile->media_gt))
 			return PTR_ERR(tile->media_gt);
 
-- 
2.43.0

