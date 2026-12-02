Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24C1606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HjSRUS+F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FD3011227F;
	Wed,  2 Dec 2026 14:55:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 726CB112278;
 Wed,  2 Dec 2026 14:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223327; x=1827759327;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=O+Kf3PVJOy6CIGrx6ANXUuZmzsDZ+nMAE5wSK5CLx+w=;
 b=HjSRUS+F74lScSVLY7HfwBx7M4HG1Z4Q4hI22Cfg4r+x+Ks+qyZ8E7De
 Cn8WbMFLiBOXtb9gzfUyQbuPxrE1sD7HmbdWIQKsvFMaWRA00FHtsrBgD
 q80WdEUkzcJpKF1nq09A3FBRvujEXGaxRthAOso3rEyoEqme0sQF8T8kP
 rtTkW2+n//WdKPeQV5TjzfecR/ArpeEEcA0bbrQV8pK6vLhl/gnn1GNvi
 aI70vy3tfQdmph71EYzuzuXG6+hoTozAvYwj5ftkxxHIPMSvDiuucr0H4
 jrk8PbiLmb9M9MbXWAAISnaqKTwoUZQPl0MiIy7xHb6H/9PML0BWHfV1m w==;
X-CSE-ConnectionGUID: HMpYb1LHT3umlmrZRGlmNw==
X-CSE-MsgGUID: DLMupOmTRlyxgtTFCNmmYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5157025"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5157025"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:55:26 -0800
X-CSE-ConnectionGUID: MbVaoxMSRQ+i019l1F7Nfg==
X-CSE-MsgGUID: 5q5J7e/QTUKanwUJkDH2KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13635489"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 06:55:26 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 4/5] drm/i915/color: Don't skip 3D LUT programming on a stale
 READY bit
Date: Wed,  2 Dec 2026 20:02:24 +0530
Message-ID: <20261202143225.3049308-5-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
References: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MMIO path skips loading the 3D LUT values and writing LUT_3D_CTL
while LUT_3D_READY is set, so as not to modify the LUT while a load is
pending. Hardware clears READY once it loads the LUT at the next double
buffer update point. Vblank evasion keeps a commit's writes within one
frame and the commit waits for them to latch, so READY should already
be clear by the next commit.

But the load only happens with the LUT enabled. If the LUT is disabled
before the update point, READY stays set and the check then keeps the
LUT from ever being enabled again.

Log an error but program the LUT anyway, as the DSB path does. With the
LUT disabled no load can be in flight, so the new values and READY are
picked up at the next update point. With a load still pending, the
worst case is one frame with partially updated LUT values.

Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
index 9b78875209f6..c5cb415594ca 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -4115,11 +4115,9 @@ static void glk_load_lut_3d(struct intel_dsb *dsb,
 	enum pipe pipe = crtc->pipe;
 	int r, g, b;
 
-	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
-		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not loading LUTs\n",
+	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
+		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, loading LUTs anyway\n",
 			crtc->base.base.id, crtc->base.name);
-		return;
-	}
 
 	/*
 	 * The hardware walks the table with blue as the fastest axis, the
@@ -4145,11 +4143,9 @@ static void glk_lut_3d_commit(struct intel_dsb *dsb, struct intel_crtc *crtc, bo
 	enum pipe pipe = crtc->pipe;
 	u32 val = 0;
 
-	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
-		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not committing change\n",
+	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
+		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, committing change anyway\n",
 			crtc->base.base.id, crtc->base.name);
-		return;
-	}
 
 	if (enable)
 		val = LUT_3D_ENABLE | LUT_3D_READY | LUT_3D_BIND_PLANE_1;
-- 
2.50.1

