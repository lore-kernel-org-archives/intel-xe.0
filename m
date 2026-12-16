Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293CD606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 21:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N9WnVFcj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5DD510EF38;
	Wed, 16 Dec 2026 21:58:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8D3310EF34
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 21:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797458326; x=1828994326;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
 b=N9WnVFcjw+HL7CqXQ0XCwGCX8XoG33pINoV/ERWIV3sA3GVxyk/IzMcC
 RvWk/a+NF+zr8WDsYT2qSqxVR1D4zmA4aPa/VBPVBe4aXZ5hx4t4Lo65g
 X5qT02NRqc7mrFJw+sJcnhOBV+aNQsYGRBA3ZPABY/P/rGoOQXir/BmDX
 DUsfqRU8T34TnLGAIhumpc3HU3wpafzFQJEhvHNWu45LYbWFn39gAwIBR
 dgqgRWN98uoZql0ZZcrSyO1HANfOPfgwl30RG8Z0cdsIguZNQxuYgsCDF
 C8F3RVhMumhbFna051jxkeXZlv3ypShgCD9gCBvHeh5EaJANrGYv5se3I A==;
X-CSE-ConnectionGUID: bWQQDSoISgagRl11k2X2yQ==
X-CSE-MsgGUID: HgwJ2bBKSAudY2y/5c9A+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569633"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569633"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:58:40 -0800
X-CSE-ConnectionGUID: x0S5ETvLQrCsoivM41p2+g==
X-CSE-MsgGUID: aiNOP4eFS/ms2OyBjCgW6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17236945"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:58:40 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 1/3] drm/xe: Only set up media interrupts on the primary GT
 when media exists
Date: Wed, 16 Dec 2026 21:58:38 +0000
Message-ID: <20261216215837.89235-6-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216215837.89235-5-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Media can be disabled with configfs which causes the media version
to show 0. This media version is checked when setting up the interrupts
for platforms that integrate the media into the primary GT.

Split the HECI/GSCFI (which sit on the primary GT) out and add an
explicit non-zero media GMDID check here.

Fixes: 3e29c149b3d8 ("drm/xe: Replace xe_gt_irq_postinstall with xe_irq_enable_hwe")
Signed-off-by: Stuart Summers <stuart.summers@intel.com>
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_irq.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index 187140965e93..5d7c98e2cf7a 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -211,7 +211,11 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 			xe_mmio_write32(mmio, CCS2_CCS3_INTR_MASK, val);
 	}
 
-	if (xe_gt_is_media_type(gt) || MEDIA_VER(xe) < 13) {
+	/*
+	 * Media engines are on the primary GT before Xe_LPM+.  MEDIA_VER is 0
+	 * when there is no media at all, including when it is disabled.
+	 */
+	if (xe_gt_is_media_type(gt) || (MEDIA_VER(xe) && MEDIA_VER(xe) < 13)) {
 		u32 vcs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_DECODE);
 		u32 vecs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_ENHANCE);
 		u32 other_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_OTHER);
@@ -247,16 +251,7 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 		if (other_fuse_mask) {
 			gsc_mask = common_mask | GSC_ER_COMPLETE;
 			heci_mask = GSC_IRQ_INTF(1);
-		} else if (xe->info.has_heci_gscfi) {
-			gsc_mask = GSC_IRQ_INTF(1);
-		}
-
-		if (gsc_mask) {
-			xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
-			xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
 		}
-		if (heci_mask)
-			xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
 
 		if (xe_pxp_is_supported(xe)) {
 			u32 kcr_mask = KCR_PXP_STATE_TERMINATED_INTERRUPT |
@@ -267,6 +262,17 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 			xe_mmio_write32(mmio, CRYPTO_RSVD_INTR_MASK, ~(kcr_mask << 16));
 		}
 	}
+
+	/* HECI GSCFI is on the primary GT, even on platforms without media */
+	if (!gsc_mask && xe_gt_is_main_type(gt) && xe->info.has_heci_gscfi)
+		gsc_mask = GSC_IRQ_INTF(1);
+
+	if (gsc_mask) {
+		xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
+		xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
+	}
+	if (heci_mask)
+		xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
 }
 
 static u32
-- 
2.43.0

