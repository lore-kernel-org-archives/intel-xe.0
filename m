Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6682C606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 06:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SXYUHz63
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24849112803;
	Thu, 10 Dec 2026 06:42:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7C8C1127FD;
 Thu, 10 Dec 2026 06:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796884952; x=1828420952;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=zL/NRBYK5ZdNXrmaOV5GKkWdOSzY2/cabafhOBF4IXE=;
 b=SXYUHz63Qt8IGAzJU9dpw2QFS/ZsAe0AzzWU2ZLIJyAmOdRBAvZB3he3
 dG0hAb7vFpOXMna27xJNOPxLrwxWtAYX6khyd0DdVPXqCSg48bbLQ/JZG
 2Au9bKzF8IQeUOVL3swBL8op2xLuBt5pqe2mD9Yzv3Xo6TvChQZmLmGij
 0K+OHtw1wPq/MDMNo/FeQe9vI6tbXv+N41ihqWfxxjp+u3E6eOswbRLvu
 rH1brxEiVXOcORYZhigrQqt/Y8dckyOXbom6UHdQd+a7E1hVGLB7TcG/v
 BQakluIx39qy+V0DAL6tWNaIkk2TgLJF/XJH/ngZY1wUNQc+unLlYo3NM g==;
X-CSE-ConnectionGUID: uA/ZxBawSMy9qVCI4202hQ==
X-CSE-MsgGUID: X0pPpSBuSga6BITnAILdDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5950014"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5950014"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 22:42:28 -0800
X-CSE-ConnectionGUID: a0wIdBjFTHCtgZExiaXRiA==
X-CSE-MsgGUID: 4ym2INGKRB+kl5ZkwgjmUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15619869"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa007.fm.intel.com with ESMTP; 09 Dec 2026 22:42:27 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v8 17/17] drm/i915/display: Use pipelock & disable Port Sync
 PTL
Date: Thu, 10 Dec 2026 12:11:58 +0530
Message-Id: <20261210064158.3725998-18-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210064158.3725998-1-suraj.kandpal@intel.com>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The pipelock fields of TRANS_DDI_FUNC_CTL2 are there since Xe3, so PTL
can sync the tiles of a tiled display with pipelock, the same way as
NVL. Enable it on PTL as well, which replaces port sync there.
PTL uses the C10/C20 PHYs, so also keep SSC off for pipelock tiles in
the CX0 PLL code.
Now that Pipelock is present on PTL we can go ahead and disable
Port Sync on PTL.

Bspec: 69965, 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
v3 -> v4:
- Skip the pipelock check for MST encoders (Sashiko)

v2 -> v3:
- Squash using pipelock and disabling port sync on PTL into one commit (Ankit)

v1 -> v2:
- Check for a DP connector before the pipelock check (Sashiko)
- Narrow HAS_PORT_SYNC() instead of the version check (Jani)

 drivers/gpu/drm/i915/display/intel_cx0_phy.c        | 6 ++++++
 drivers/gpu/drm/i915/display/intel_display_device.h | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_cx0_phy.c b/drivers/gpu/drm/i915/display/intel_cx0_phy.c
index d13bb3b2750a..c47b264928b9 100644
--- a/drivers/gpu/drm/i915/display/intel_cx0_phy.c
+++ b/drivers/gpu/drm/i915/display/intel_cx0_phy.c
@@ -25,6 +25,7 @@
 #include "intel_hdmi.h"
 #include "intel_lt_phy.h"
 #include "intel_panel.h"
+#include "intel_pipelock.h"
 #include "intel_psr.h"
 #include "intel_snps_hdmi_pll.h"
 #include "intel_tc.h"
@@ -1992,6 +1993,11 @@ static void intel_cx0pll_update_ssc(struct intel_encoder *encoder,
 	if (is_dp) {
 		if (intel_panel_use_ssc(display)) {
 			struct intel_dp *intel_dp = enc_to_intel_dp(encoder);
+
+			if (!intel_encoder_is_mst(encoder) && intel_dp->attached_connector &&
+			    intel_pipelock_connector_possible(intel_dp->attached_connector))
+				return;
+
 			pll_state->ssc_enabled =
 				(intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5);
 		}
diff --git a/drivers/gpu/drm/i915/display/intel_display_device.h b/drivers/gpu/drm/i915/display/intel_display_device.h
index 769a634f5a7e..34aee9a77910 100644
--- a/drivers/gpu/drm/i915/display/intel_display_device.h
+++ b/drivers/gpu/drm/i915/display/intel_display_device.h
@@ -193,10 +193,10 @@ struct intel_display_platforms {
 #define HAS_OVERLAY(__display)		(DISPLAY_INFO(__display)->has_overlay)
 #define HAS_PEAK_BW_THRESHOLD(__display)	(DISPLAY_VER(__display) >= 30)
 #define HAS_PIPEDMC(__display)		(DISPLAY_VER(__display) >= 12)
-#define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 35)
+#define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 30)
 #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >= 35)
 #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >= 14)
-#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
+#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 20))
 #define HAS_PSR(__display)		(DISPLAY_INFO(__display)->has_psr)
 #define HAS_PSR_HW_TRACKING(__display)	(DISPLAY_INFO(__display)->has_psr_hw_tracking)
 #define HAS_PSR2_SEL_FETCH(__display)	(DISPLAY_VER(__display) >= 12)
-- 
2.34.1

