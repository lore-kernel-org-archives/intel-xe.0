Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018DB606A325
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 18:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IncvMuFp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B685810EE8F;
	Fri, 11 Dec 2026 18:40:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FE6910EE89
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 18:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797014416; x=1828550416;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=kgUDqqGN9WjcUH31aQqLOS+tvQVpf1zuGfy4Iqbc4ZU=;
 b=IncvMuFp+R0yVGbJrn/et/FXbd0KIc66H6ZD2yVvw1cmPEcWK1cQFBE5
 9+uSTIHkLJkMwVKR9FZsILfl73HoFJpjfWMuUza6NEhwBg7CE0BZPpw/n
 ab4omdjuh4Gp9Mn+UW8jmVNNrxrAqJlDScgHO+SRnDFdKBB0e2Vwpb/bx
 FTZOL7fWXTuMvEzq0Qp+hC8lY/XFu7ObpfrrxMuDyn1Y/heNENWnG9/Pk
 mMJFifUjzMmL//gfAFZA03IC7xqQnmEK6dW7vO3GbENf38AklY69jpV8d
 X1p0XjJfd1jCHAO8k/4hsGiM66akt2i83oE8gwzmreNCEjpUUiGv5D4FA w==;
X-CSE-ConnectionGUID: GycRBjeRSwqcjInerktkuA==
X-CSE-MsgGUID: c8R3648ESLmmVTmhezcPxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="105840"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="105840"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
X-CSE-ConnectionGUID: laKrAmupQt6RY2oN6jZ6fA==
X-CSE-MsgGUID: y/bvrRZ3QyGXajWlSPQw0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15831190"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Date: Fri, 11 Dec 2026 10:39:59 -0800
Subject: [PATCH v2 3/5] drm/xe/gt_idle: Don't hardcode SCMI engines
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-engines_per_scmi-v2-3-ded0c1b7b363@intel.com>
References: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
In-Reply-To: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3862;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=kgUDqqGN9WjcUH31aQqLOS+tvQVpf1zuGfy4Iqbc4ZU=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrHEOFCbSgG5bxTWnK2s6WxOZOnDYpcTOuRi/Rr
 2RpGzegDkqJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaxxDhQAKCRBNeSQFyHKQ
 BMGXD/0dxUPghYrVC75X3H7zEFPT0DWFQLKrFEgomrzOYh50Ft636mBmdseYomJFLEAJWPtu6wu
 havBN5kAsqaJWPMEhvVUMUhdz7K8Dw4WeFKBsaprHO/lR67XOTvOoDPM4jpthw1ml9tHBjqiAKT
 dXZ7loQDW8wnzdwJsKuLkeP0HxLX36xwjyTaZpzCJIBZdhq1RsJJLZ7GKpP8JV2DAxlve0yKNZm
 /eYXVSNL8DN5E/zD3qi2NKgLeMoSGdeeD1bvTI+CdThqLV4WQml7WZ6rLMoWlKyN52JNuiCb9Zn
 CitSV1+0JDhoG7zIcD5DfHOG1oaKV3fjdAhbRF5kWADXTEtrI9gZ0DmhA1cAgm/7iRZxx2lxasN
 bIcTZ/nYdHwIR7YDLAmTEbtFDoJfGfHmq4X4Ut6Xm5dDoVHjCkXrAGEUW2C+mlfqviH1OmBygl1
 pcZmwWxvDiFc+ZDONzdR5TudiNQQcdH63UbkcyJdXvkCOX+nkimMnjljcxK9E6gfTtYIq8xhhgs
 njz0t/qubRihT5qqUHSyrUgMQgqhyqR98ayP9fWYoCoBqGNy7eQCDqiF+CDqqIs2iyy39x9xaVH
 93k1jClO0Grkaap5sHVSG08ZoQj44khmG0f0xULDpfBuYTp5k3+l8J0yJ08xHL4KKiDXbkx0EM/
 gotzoNyTgSCuWww==
X-Developer-Key: i=matthew.d.roper@intel.com; a=openpgp;
 fpr=C267C309447FEB4F3F216DAC4D792405C8729004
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The media powergate printout used by debugfs has been using hardcoded
tables to map SCMIs (aka media slices) to specific engines for different
IP generations.  Not only is this difficult to maintain effectively, the
tables being used were also incorrect (although it wound up not making a
difference because the misplaced engines were always fused off on
existing platforms).

Instead of using hardcoded tables, determine which engines are
associated with each SCMI programmatically from the
'physical_{vd,ve}_per_scmi' traits of the IP descriptor.

Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_idle.c | 60 ++++++++++-------------------------------
 1 file changed, 14 insertions(+), 46 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_idle.c b/drivers/gpu/drm/xe/xe_gt_idle.c
index 2eefd62f8d59..2af9dfb0031e 100644
--- a/drivers/gpu/drm/xe/xe_gt_idle.c
+++ b/drivers/gpu/drm/xe/xe_gt_idle.c
@@ -205,39 +205,14 @@ int xe_gt_idle_pg_print(struct xe_gt *gt, struct drm_printer *p)
 	struct xe_device *xe = gt_to_xe(gt);
 	enum xe_gt_idle_state state;
 	u32 pg_enabled, pg_status = 0;
-	u32 vcs_mask, vecs_mask;
+	unsigned long vcs_mask, vecs_mask, scmi_mask = 0;
 	int n;
-	/*
-	 * Media Slices
-	 *
-	 * Prior to MEDIA_VER 35		Post MEDIA_VER 35
-	 *
-	 * Slice 0: VCS0, VCS1, VECS0, VECS2	Slice 0: VCS0, VCS1, VECS0, VECS1
-	 * Slice 1: VCS2, VCS3, VECS1, VECS3	Slice 1: VCS2, VCS3, VECS2, VECS3
-	 */
-	struct media_slice {
-		u64 engines;
-		u32 status_bit;
-	};
 
-	static const struct media_slice media_slices_pre_35[] = {
-		{(BIT(XE_HW_ENGINE_VCS0) | BIT(XE_HW_ENGINE_VCS1) |
-		  BIT(XE_HW_ENGINE_VECS0) | BIT(XE_HW_ENGINE_VECS2)),
-		 MEDIA_SLICE0_AWAKE_STATUS},
-
-		{(BIT(XE_HW_ENGINE_VCS2) | BIT(XE_HW_ENGINE_VCS3) |
-		   BIT(XE_HW_ENGINE_VECS1) | BIT(XE_HW_ENGINE_VECS3)),
-		 MEDIA_SLICE1_AWAKE_STATUS},
-	};
-
-	static const struct media_slice media_slices_post_35[] = {
-		{(BIT(XE_HW_ENGINE_VCS0) | BIT(XE_HW_ENGINE_VCS1) |
-		  BIT(XE_HW_ENGINE_VECS0) | BIT(XE_HW_ENGINE_VECS1)),
-		 MEDIA_SLICE0_AWAKE_STATUS},
-
-		{(BIT(XE_HW_ENGINE_VCS2) | BIT(XE_HW_ENGINE_VCS3) |
-		   BIT(XE_HW_ENGINE_VECS2) | BIT(XE_HW_ENGINE_VECS3)),
-		 MEDIA_SLICE1_AWAKE_STATUS},
+	static const u8 scmi_to_status_bit[] = {
+		MEDIA_SLICE0_AWAKE_STATUS,
+		MEDIA_SLICE1_AWAKE_STATUS,
+		MEDIA_SLICE2_AWAKE_STATUS,
+		MEDIA_SLICE3_AWAKE_STATUS,
 	};
 
 	if (xe->info.platform == XE_PVC) {
@@ -272,24 +247,17 @@ int xe_gt_idle_pg_print(struct xe_gt *gt, struct drm_printer *p)
 
 	/* Print media CPG status only if media is present */
 	if (vcs_mask || vecs_mask) {
-		const struct media_slice *media_slices;
-		int num_media_slices;
-
-		if (MEDIA_VERx100(gt_to_xe(gt)) < 3500) {
-			media_slices = media_slices_pre_35;
-			num_media_slices = ARRAY_SIZE(media_slices_pre_35);
-		} else {
-			media_slices = media_slices_post_35;
-			num_media_slices = ARRAY_SIZE(media_slices_post_35);
-		}
-
 		drm_printf(p, "Media Power Gating Enabled: %s\n",
 			   str_yes_no(pg_enabled & MEDIA_POWERGATE_ENABLE));
 
-		for (n = 0; n < num_media_slices; n++)
-			if (gt->info.engine_mask & media_slices[n].engines)
-				drm_printf(p, "Media Slice%d Power Gate Status: %s\n", n,
-					   str_up_down(pg_status & media_slices[n].status_bit));
+		for_each_set_bit(n, &vcs_mask, XE_NUM_HW_ENGINES)
+			set_bit(n / gt->info.physical_vd_per_scmi, &scmi_mask);
+		for_each_set_bit(n, &vecs_mask, XE_NUM_HW_ENGINES)
+			set_bit(n / gt->info.physical_ve_per_scmi, &scmi_mask);
+
+		for_each_set_bit(n, &scmi_mask, ARRAY_SIZE(scmi_to_status_bit))
+			drm_printf(p, "Media Slice%d Power Gate Status: %s\n", n,
+				   str_up_down(pg_status & scmi_to_status_bit[n]));
 	}
 
 	if (MEDIA_VERx100(xe) >= 1100 && MEDIA_VERx100(xe) < 1255)

-- 
2.43.0

