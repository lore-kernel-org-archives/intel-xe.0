Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5E4606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 18:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OmWjtjVl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD68610EE82;
	Fri, 11 Dec 2026 18:40:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A36D10EE82
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 18:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797014411; x=1828550411;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=SLUIXmuK1teVYFlT5QUm7pNLSF58EXU+u76wvCDrVQU=;
 b=OmWjtjVlf5RzJQPFcXfoFzZdHfW6oFqAaDA15Pmm2oU9FHpUd3ixvH2c
 PaY1KhHrbYGbs/+z4dbAmFa4CChAGKiWmZn8qHPT87338JnnSWkIYdjhQ
 gtJ6HSpSVZZFBZqAwZ9ZpHmWl0PzCYHpMbuRALQB3MX2xS8QcBG/kNRVE
 1rD5NgXReJPbIMwI4j82P26cbqvayrUlFifRWoxAi35cSNNPWaTpXzc1w
 slL14Un+P3ZYfHP+8DU4OGHvsoztHs0hF+3zOV0YTbXx8X52zCE9sCf8j
 pOxehTOvH/rez0vBII45hGQioFeitPg9DdKvgWQRBANfxZCP2Vv9trB9Z g==;
X-CSE-ConnectionGUID: KP5VqIdmSfO8ND8iL/3rmQ==
X-CSE-MsgGUID: Q4JRgE7FQHSrKeOBqJa1bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="105839"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="105839"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
X-CSE-ConnectionGUID: pPQMxshCRCOieA6r/oUYuA==
X-CSE-MsgGUID: V5OswTwhRSejf+fAFWuoag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15831186"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Date: Fri, 11 Dec 2026 10:39:58 -0800
Subject: [PATCH v2 2/5] drm/xe/oa: Assign OAM unit according to SCMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-engines_per_scmi-v2-2-ded0c1b7b363@intel.com>
References: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
In-Reply-To: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>, 
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>, 
 Shekhar Chauhan <shekhar.chauhan@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5533;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=SLUIXmuK1teVYFlT5QUm7pNLSF58EXU+u76wvCDrVQU=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrHEOEHpW9r+NUbMXlWCwsAjVu8ljZHO3gx8f40
 5GhpmWDJECJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaxxDhAAKCRBNeSQFyHKQ
 BMv5EAC25t22Qael9M8jIMnklbjESSRKB6V+rVu/xviDXz0u7BgRSoakNMB3YEd7kIhSPsCWAQn
 5/RbDhJVNSVwaza8zysl9YC2Y/H5/9iA18xZGx/obVd4ntMf26C1sUwD4OSOXi1q05Z6vYE0rVh
 0jALcedw5UeiTrNtNdZOxAlaYKSvKc3BjkKE7/IJTfn3U0wR7oAAxUeoibBbx3wZvTEsX5mW70q
 /FiZGvyqHA/JVDWEzFn80qklzv2TMecgralRJZlKa1aVvb+lkyPxBctAeW0yWlGQEdLdCZWkRWb
 2iipeGBzSyI4NRgn0t0KmeQb12coGcx2ZohpQWOUr5P39XqMHJNnIE+eWmy2AZjGBbmdg/KU1v5
 ZHzbW2B6A+csopyuEbQAflcajvhY+ZhNjfld4spO4qzGo3cFSK+6wRVpIKZW9hTN1gVf8zS8Nmn
 pHeORF+Ja3LzGGdjUbPmSgi4aM4TOyt4EGEB5TKLkDorNZX0UmDk43CwXCNY5wQaL77qti3hPgh
 HKsgT9OoGqONtkeXZktNEvKTPOG1EZ5BJHNVd2dFTGIENZECBisT6cH/ZPuTFc+lntctg169mt2
 eHIIbT2iPAe2AbtfOXuBou23JAvw6ZBDXfp5JJM7A+HrGOBiL+ZnxqQMGFtgKUSMhojO4Vua0Lj
 +s8cLGtxQEzuLcg==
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

Each SCMI has a dedicated OAM unit.  Rather than using complicated (and
incorrect) IP version matching to figure out how to associate an engine
with its corresponding OAM unit, just determine the SCMI number by
dividing the engine instance by the IP's physical_{vd,ve}_per_scmi
value.

Note that some of the existing logic (e.g., assuming igpu platforms only
have a single SCMI and always assigning SCMI0) was incorrect and just
happened to work because the igpu platforms available today happen to
only have a single SCMI.  That will likely change in the future, so this
change will avoid breakage on future igpu platforms with multiple SCMIs.

Further note that even when programmatically calculating OAM units, we
need to artificially cap the OAM unit allocation to the number of OAM
register blocks that are currently defined in the driver.  Based on
register interfaces, hardware could theoretically support up to 8 VD
engines and 4 VE engines (although no current platform truly exposes
this many), and if 'physical_vd_per_scmi' was 1 on a platform that had a
full 8 VD engines, then that would imply that there could be as many as
8 SCMIs as well.  Today we only have register blocks defined for OAM's
SCMI0 & SCMI1, so artificially cap the unit allocation accordingly.  Add
an assertion to ensure that we'll notice if future platforms wind up
needing higher SCMI numbers, but haven't supplied register block details
for the additional SCMIs.

Bspec: 60991
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Cc: Shekhar Chauhan <shekhar.chauhan@intel.com>
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_oa.c | 58 +++++++++++++++++++++++++++++++++++-----------
 1 file changed, 44 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
index 2b88f3fa210d..6d93a81abacd 100644
--- a/drivers/gpu/drm/xe/xe_oa.c
+++ b/drivers/gpu/drm/xe/xe_oa.c
@@ -53,6 +53,8 @@ enum xe_oam_unit_type {
 	XE_OAM_UNIT_SAG,
 	XE_OAM_UNIT_SCMI_0,
 	XE_OAM_UNIT_SCMI_1,
+
+	XE_OAM_NUM_UNITS,
 };
 
 enum xe_oa_submit_deps {
@@ -2809,6 +2811,10 @@ int xe_oa_register(struct xe_device *xe)
 
 static u32 num_oa_units_per_gt(struct xe_gt *gt)
 {
+	struct xe_hw_engine *hwe;
+	unsigned long scmi_mask = 0;
+	int max_unit, id;
+
 	if (xe_gt_is_main_type(gt) || GRAPHICS_VER(gt_to_xe(gt)) < 20)
 		/*
 		 * Mert OA unit belongs to the SoC, not a gt, so should be accessed using
@@ -2816,10 +2822,37 @@ static u32 num_oa_units_per_gt(struct xe_gt *gt)
 		 * accessing via xe_root_mmio_gt()->mmio.
 		 */
 		return xe_device_has_mert(gt_to_xe(gt)) ? 2 : 1;
-	else if (!IS_DGFX(gt_to_xe(gt)))
-		return XE_OAM_UNIT_SCMI_0 + 1; /* SAG + SCMI_0 */
-	else
-		return XE_OAM_UNIT_SCMI_1 + 1; /* SAG + SCMI_0 + SCMI_1 */
+
+	for_each_hw_engine(hwe, gt, id) {
+		if (hwe->class == XE_ENGINE_CLASS_VIDEO_DECODE)
+			set_bit(hwe->instance / gt->info.physical_vd_per_scmi, &scmi_mask);
+		else if (hwe->class == XE_ENGINE_CLASS_VIDEO_ENHANCE)
+			set_bit(hwe->instance / gt->info.physical_ve_per_scmi, &scmi_mask);
+	}
+
+	/*
+	 * The value returned here is used for array allocation, so even if
+	 * lower index SCMIs are fused-off and not used, they still need to be
+	 * included in the allocation size.  Allocate based on the maximum SCMI
+	 * number, plus one extra entry for the SAG unit.
+	 */
+	max_unit = fls(scmi_mask) + 1;
+
+	/*
+	 * Based on register offsets, hardware theoretically supports up to 8 VD
+	 * and 4 VE engines (although no current platforms truly has that many
+	 * engines yet).  That means there could also theoretically be up to 8
+	 * SCMIs if an IP had one VD per SCMI.  However existing platforms
+	 * haven't needed to go past SCMI1 yet, so the register ranges for
+	 * higher SCMI OAM units haven't been defined yet.  If a future platform
+	 * starts using more SCMIs, we'll need to make sure the register groups
+	 * for the additional units are defined in the driver before we start
+	 * returning a higher value here.
+	 */
+	if (xe_gt_WARN_ON(gt, max_unit > XE_OAM_NUM_UNITS))
+		max_unit = XE_OAM_NUM_UNITS;
+
+	return max_unit;
 }
 
 static u32 __hwe_oam_unit(struct xe_hw_engine *hwe)
@@ -2831,6 +2864,13 @@ static u32 __hwe_oam_unit(struct xe_hw_engine *hwe)
 
 	if (GRAPHICS_VER(gt_to_xe(hwe->gt)) < 20)
 		return 0;
+	else if (hwe->class == XE_ENGINE_CLASS_VIDEO_DECODE)
+		return XE_OAM_UNIT_SCMI_0 +
+			hwe->instance / hwe->gt->info.physical_vd_per_scmi;
+	else if (hwe->class == XE_ENGINE_CLASS_VIDEO_ENHANCE)
+		return XE_OAM_UNIT_SCMI_0 +
+			hwe->instance / hwe->gt->info.physical_ve_per_scmi;
+
 	/*
 	 * XE_OAM_UNIT_SAG has only GSCCS attached to it, but only on some platforms. Also
 	 * GSCCS cannot be used to submit batches to program the OAM unit. Therefore we don't
@@ -2838,16 +2878,6 @@ static u32 __hwe_oam_unit(struct xe_hw_engine *hwe)
 	 * unit without attached engines. Fused off engines can also result in oa_unit's with
 	 * num_engines == 0. OA streams can be opened on all OA units.
 	 */
-	else if (hwe->engine_id == XE_HW_ENGINE_GSCCS0)
-		return XE_OA_UNIT_INVALID;
-	else if (!IS_DGFX(gt_to_xe(hwe->gt)))
-		return XE_OAM_UNIT_SCMI_0;
-	else if (hwe->class == XE_ENGINE_CLASS_VIDEO_ENHANCE &&
-		 MEDIA_VERx100(gt_to_xe(hwe->gt)) < 3500)
-		return (hwe->instance & 0x1) + 1;
-	else
-		return (hwe->instance / 2 & 0x1) + 1;
-
 	return XE_OA_UNIT_INVALID;
 }
 

-- 
2.43.0

