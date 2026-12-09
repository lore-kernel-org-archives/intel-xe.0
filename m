Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB012606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 09:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ASis5pAk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 756AA1120B7;
	Wed,  9 Dec 2026 09:07:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD9C4112096;
 Wed,  9 Dec 2026 09:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796807243; x=1828343243;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=zL/NRBYK5ZdNXrmaOV5GKkWdOSzY2/cabafhOBF4IXE=;
 b=ASis5pAkC7I5ivmyw1TD2vUGjvrIxj7wmptQw6IoYI7P/z84egFCD8Ha
 tmxR/2w0BfbGkTqiXwRRFOrv1+RlahXU2jdDU7VZgekMYvzgm3nNTI4Bh
 o9VlEcjghTWQe1fmy+zUmdMY08O1wsyg3k0f56CEkMJQFATs6e04IEi7M
 PsvAtfeSp1mF/lN4R8aH9EMrj1C6fcBLZgXi84FAIFgeQJu0uqK1PwzIL
 wsEyUvxA5+tajnCBWLAictT5WuqPk+mQAzLSAXrt1o8bl2+ST+gJTMz5Z
 4P2eHsGedRFtQy7MaVdR+DWvZg6Nu33PqtwXwk2JRrdbOg3sxt33o8F1g g==;
X-CSE-ConnectionGUID: IOnPZYQ/Tx2isJR/plhQQg==
X-CSE-MsgGUID: ++e6lHRySKqZO/5ccL9OBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5793518"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5793518"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:07:23 -0800
X-CSE-ConnectionGUID: Tut/xB8kQDqcyF8gkFI7xA==
X-CSE-MsgGUID: XATBJ+hCQzi1qaU9Th7dWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15627071"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa006.fm.intel.com with ESMTP; 09 Dec 2026 01:07:21 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v5 17/17] drm/i915/display: Use pipelock & disable Port Sync
 PTL
Date: Wed,  9 Dec 2026 14:36:45 +0530
Message-Id: <20261209090645.3316236-18-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209090645.3316236-1-suraj.kandpal@intel.com>
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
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

