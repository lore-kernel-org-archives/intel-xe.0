Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327D0606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 18:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IFM8O1RR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB8F710EE83;
	Fri, 11 Dec 2026 18:40:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 254E910EE87
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 18:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797014411; x=1828550411;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=/jNukPfPfBESSV46r12dMNWgHhixWX0ROrj22dv+0yU=;
 b=IFM8O1RR7tcid/wnDDEeiCEW6mzTGD4gO64uIdG7wYUSzSI5x2hPZhV+
 INVYK9xop8cfMbRYLxP7QJ1a8CY73NiUfT905CwfJ0RaeUBqRupKkc5So
 M8SjJM1Mgma8adqZBI44JRNFnI6XsvqBSspXyKrPE5OJKZnsruuLn06ww
 ISp4g5bSJJy1m8HqEKYifJeke9pVhYvkCC2Jqo0B9FjrM7TnWGh8Mv6H/
 dnoqM63QVPYNgV4xUuOvEMRvSDrL1ZU2biW72O7OmNXKlgu1/K9HpdGAu
 GnazDkv6QsEUHsigYNvicefAWL1muBA94BaIlhedJ6+QqN/8w23MfHcAx Q==;
X-CSE-ConnectionGUID: tW3h8vWkRHmD7zqU5E2Quw==
X-CSE-MsgGUID: B2ShyjvSTeKCsL+Tdej2rQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="105838"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="105838"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
X-CSE-ConnectionGUID: t0hh9vgkSlWUHug3D3VP2w==
X-CSE-MsgGUID: +6i8wV7rSO+sAEXWQA7Eng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15831183"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Date: Fri, 11 Dec 2026 10:39:57 -0800
Subject: [PATCH v2 1/5] drm/xe: Track # of media engines per SCMI in IP
 descriptor
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-engines_per_scmi-v2-1-ded0c1b7b363@intel.com>
References: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
In-Reply-To: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7740;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=/jNukPfPfBESSV46r12dMNWgHhixWX0ROrj22dv+0yU=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrHEOEG1pRIZKjXGC/ujlGlA1kqbS2RsawUdiCV
 Htk2MjST+KJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaxxDhAAKCRBNeSQFyHKQ
 BNu5D/9gWjkZtxfMMEIDyyOUvOryKcFzcc5aeWCN5Yeayw9YALl2apOQCG85ZLbqdhInkhFVPn4
 sZbw3cxCNrs7vW1UTNYlfzQYv3KMBwBwK61ukkLl/dchEfQ1lYpLfrTjZe/7mQKu0u2YGL2J3VE
 ZJW5mlMCLu0tp0T75ApptsG8LYOp47mvOuesvfJVd/b4qwDKWUHcEUuSh/8bFqdBPmXV+cBbRZ2
 plYgyfqip/YOXiCbE9QQ17Cj/9ho0XVFrc2UNufK7gKLSenlm2UUCF/OrFp9zHl5c0cwEdtYOnb
 fbrjaG8IFKoHkFHavTcY4s7SONGbipCOKfq02cY8stsMXghhEMHmwqSJZqSOc2+sTrrZucCpG92
 hKKyz9ps8N9PsGL0z9/sYLlWilfJN3bTDMPM3beE92VJBv4+u9ZY4Asnu0oUJJ3+zUYVFRpsEbw
 whAZyM1c+SO7d4AuULVDRDw1nDujbupwxrBUe7uBrIKUTDm5mG8L3Zo6t5pzSXeg/RBzBNvB+3g
 EMph1KRGOQj8KvMR0qfK7eJsOUHakUeB2Z7Rr8DiARio1Pt6qotjt/ay7se/+8J5opoMDb8GBPG
 /Xz12cSqGeiCbQgCgffglZ85fxXmqJTopsoeWOSNH7YD3TRB2FxyIVjIwWDU8KMJT6wJx43Jemm
 bBMtQ6kerCV2kfw==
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

Intel media IP is composed of building blocks called SCMIs ("scalable
media IP"), where each SCMI groups some number of VD & VE engines
together with some other common media facilities (OA, SFC, power
management, etc.).  There are several places in the driver where we've
been trying to do version-by-version checks to determine how media
engines are grouped into SCMIs.  This code can be simplified if we just
track the maximum number of engines of each type that make up a SCMI in
the media IP descriptor.  Note that these numbers represent the physical
layout of the engines in the design and don't necessarily reflect how
many engines are actually present after fusing is considered (for
example, "physical_vd_per_scmi" might be "2" for some IP version, but in
practice there might still only be a single usable engine per SCMI after
fusing is taken into account).

To prevent mistakes/oversights, also add a simple kunit check to ensure
that physical_{vd,ve}_per_scmi are only 0 if the IP has no engines of
that type.

Note:  The term "SCMI" first came into use with Xe2, so technically this
doesn't quite apply to the older Xe1 platforms that the driver can be
force-probed on.  However the general idea of grouping media engines
into higher-level units that contain additional shared logic (OA, SFC,
steering, etc.) was still applicable on those platforms, even if the
exact term "SCMI" wasn't used and things weren't as clearly described in
the specs.  On those older platforms (which only ever had a maximum of
two VD engines total), there were effectively two engines per unit, but
the second engine of each unit was always fused off; this is reflected
by the physical engine numbering always being VD0 + VD2 (with no VD1) on
those older platforms.

v2:
 - Add missing GSC engine on new Xe3 media descriptor. (CI, Sashiko)

Bspec: 48028, 63844, 72572, 73947, 74202, 77977, 74476
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_pci_test.c | 11 +++++++++++
 drivers/gpu/drm/xe/xe_gt_types.h       | 10 ++++++++++
 drivers/gpu/drm/xe/xe_pci.c            | 30 ++++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_pci_types.h      |  7 +++++++
 4 files changed, 54 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_pci_test.c b/drivers/gpu/drm/xe/tests/xe_pci_test.c
index acf5a55551305..0f9385bb5c027 100644
--- a/drivers/gpu/drm/xe/tests/xe_pci_test.c
+++ b/drivers/gpu/drm/xe/tests/xe_pci_test.c
@@ -42,6 +42,17 @@ static void check_media_ip(struct kunit *test)
 	const struct xe_ip *param = test->param_value;
 	const struct xe_media_desc *media = param->desc;
 	u64 mask = media->hw_engine_mask;
+	u8 scmi_vd = media->physical_vd_per_scmi;
+	u8 scmi_ve = media->physical_ve_per_scmi;
+
+	/*
+	 * # of engines per SCMI can only be 0 if there are no engines of
+	 * that type in the engine mask.
+	 */
+	if (mask & XE_HW_ENGINE_VCS_MASK)
+		KUNIT_ASSERT_NE(test, scmi_vd, 0);
+	if (mask & XE_HW_ENGINE_VECS_MASK)
+		KUNIT_ASSERT_NE(test, scmi_ve, 0);
 
 	/* VCS, VECS and GSCCS engines are allowed on the media IP */
 	mask &= ~(XE_HW_ENGINE_VCS_MASK |
diff --git a/drivers/gpu/drm/xe/xe_gt_types.h b/drivers/gpu/drm/xe/xe_gt_types.h
index cc7d6adb6aec7..d7b91955d7f4d 100644
--- a/drivers/gpu/drm/xe/xe_gt_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_types.h
@@ -160,6 +160,16 @@ struct xe_gt {
 		u16 multi_queue_engine_class_mask;
 		/** @info.id: Unique ID of this GT within the PCI Device */
 		u8 id;
+		/**
+		 * @info.physical_vd_per_scmi: Maximum number of VD engines that
+		 * can exist in a single SCMI.
+		 */
+		u8 physical_vd_per_scmi:4;
+		/**
+		 * @info.physical_ve_per_scmi: Maximum number of VE engines that
+		 * can exist in a single SCMI.
+		 */
+		u8 physical_ve_per_scmi:4;
 		/** @info.has_indirect_ring_state: GT has indirect ring state support */
 		u8 has_indirect_ring_state:1;
 		/**
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 2af9258f74b16..cd3d0986e7ff4 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -152,6 +152,8 @@ static const struct xe_media_desc media_xem = {
 	.hw_engine_mask =
 		GENMASK(XE_HW_ENGINE_VCS7, XE_HW_ENGINE_VCS0) |
 		GENMASK(XE_HW_ENGINE_VECS3, XE_HW_ENGINE_VECS0),
+	.physical_vd_per_scmi = 2,
+	.physical_ve_per_scmi = 1,
 };
 
 static const struct xe_media_desc media_xelpmp = {
@@ -159,6 +161,17 @@ static const struct xe_media_desc media_xelpmp = {
 		GENMASK(XE_HW_ENGINE_VCS7, XE_HW_ENGINE_VCS0) |
 		GENMASK(XE_HW_ENGINE_VECS3, XE_HW_ENGINE_VECS0) |
 		BIT(XE_HW_ENGINE_GSCCS0),
+	.physical_vd_per_scmi = 2,
+	.physical_ve_per_scmi = 1,
+};
+
+static const struct xe_media_desc media_xe3 = {
+	.hw_engine_mask =
+		GENMASK(XE_HW_ENGINE_VCS7, XE_HW_ENGINE_VCS0) |
+		GENMASK(XE_HW_ENGINE_VECS3, XE_HW_ENGINE_VECS0) |
+		BIT(XE_HW_ENGINE_GSCCS0),
+	.physical_vd_per_scmi = 2,
+	.physical_ve_per_scmi = 2,
 };
 
 static const struct xe_media_desc media_xe3p_lpm = {
@@ -167,6 +180,8 @@ static const struct xe_media_desc media_xe3p_lpm = {
 		GENMASK(XE_HW_ENGINE_VECS3, XE_HW_ENGINE_VECS0) |
 		BIT(XE_HW_ENGINE_GSCCS0),
 	.has_sem64 = 1,
+	.physical_vd_per_scmi = 2,
+	.physical_ve_per_scmi = 2,
 };
 
 static const struct xe_media_desc media_xe3p_hpm = {
@@ -175,7 +190,9 @@ static const struct xe_media_desc media_xe3p_hpm = {
 	.hw_engine_mask =
 		GENMASK(XE_HW_ENGINE_VCS7, XE_HW_ENGINE_VCS0) |
 		GENMASK(XE_HW_ENGINE_VECS3, XE_HW_ENGINE_VECS0) |
-		BIT(XE_HW_ENGINE_GSCCS0)
+		BIT(XE_HW_ENGINE_GSCCS0),
+	.physical_vd_per_scmi = 2,
+	.physical_ve_per_scmi = 2,
 };
 
 /* Pre-GMDID Graphics IPs */
@@ -210,8 +227,8 @@ static const struct xe_ip media_ips[] = {
 	{ 1300, "Xe_LPM+", &media_xelpmp },
 	{ 1301, "Xe2_HPM", &media_xelpmp },
 	{ 2000, "Xe2_LPM", &media_xelpmp },
-	{ 3000, "Xe3_LPM", &media_xelpmp },
-	{ 3002, "Xe3_LPM", &media_xelpmp },
+	{ 3000, "Xe3_LPM", &media_xe3 },
+	{ 3002, "Xe3_LPM", &media_xe3 },
 	{ 3500, "Xe3p_LPM", &media_xe3p_lpm },
 	{ 3503, "Xe3p_HPM", &media_xe3p_hpm },
 };
@@ -954,8 +971,11 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
 	 * Before media version 13, the media IP was part of the primary GT
 	 * so we need to add the media engines to the primary GT's engine list.
 	 */
-	if (MEDIA_VER(xe) < 13 && media_desc)
+	if (MEDIA_VER(xe) < 13 && media_desc) {
 		gt->info.engine_mask |= media_desc->hw_engine_mask;
+		gt->info.physical_vd_per_scmi = media_desc->physical_vd_per_scmi;
+		gt->info.physical_ve_per_scmi = media_desc->physical_ve_per_scmi;
+	}
 
 	return gt;
 }
@@ -986,6 +1006,8 @@ static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
 	gt->info.has_sem64 = media_desc->has_sem64 &&
 		!(MEDIA_VERx100(xe) == 3500 && xe->info.step.media < STEP_B0);
 	gt->info.engine_mask = media_desc->hw_engine_mask;
+	gt->info.physical_vd_per_scmi = media_desc->physical_vd_per_scmi;
+	gt->info.physical_ve_per_scmi = media_desc->physical_ve_per_scmi;
 
 	return gt;
 }
diff --git a/drivers/gpu/drm/xe/xe_pci_types.h b/drivers/gpu/drm/xe/xe_pci_types.h
index c00f0638906b2..9b62b96e910b4 100644
--- a/drivers/gpu/drm/xe/xe_pci_types.h
+++ b/drivers/gpu/drm/xe/xe_pci_types.h
@@ -93,6 +93,13 @@ struct xe_graphics_desc {
 struct xe_media_desc {
 	u64 hw_engine_mask;	/* hardware engines provided by media IP */
 
+	/*
+	 * Number of engines physically grouped into a SCMI (media slice)
+	 * before fusing is considered.
+	 */
+	u8 physical_vd_per_scmi:4;
+	u8 physical_ve_per_scmi:4;
+
 	u8 has_indirect_ring_state:1;
 	u8 has_uncorrectable_error_reporting:1;
 	u8 has_sem64:1;

-- 
2.43.0

