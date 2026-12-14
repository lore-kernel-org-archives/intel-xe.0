Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1229606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H2YlOg/9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7121110E891;
	Mon, 14 Dec 2026 05:05:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDF7B10E677;
 Mon, 14 Dec 2026 05:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797224731; x=1828760731;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Z4/4Mz41Cp6lQu8iYZuf53l9E8mYBtTWlbSVMKM1F08=;
 b=H2YlOg/9DLn3ezCnSAch4QgdCeIdjAQA4BThvLFUvVEi17auL106j7Cm
 AqZ8XcwKPeCA6MKB64Pmg3gam+T6RlgkymwW3Ss/QkkOPqVs85IrbUj84
 5J1zlKntHmH/YhY//ENMFF4z7tY5EoMMNdeUcrIlH0V4YLANP75GUiZl6
 jC3/qXeYhre4hvt35J1Vzx6dIn7q4MLOMnJkDNXJPA5witHefuAaU9UOi
 48Kj7akF5chOKjDh/xca12KBhuGn9pJemi9FFXT10MkUVJH83CwIeSD3j
 lFb0YpOJ74w70/NABG+d7spcI7dX+RcgJNFv6JUoXYNsstdqUobECp+zq g==;
X-CSE-ConnectionGUID: Ix8VYk+MQc+Sr2tPp2R7tg==
X-CSE-MsgGUID: J4LhCaPVToKNTZb1uokELg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6305778"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6305778"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 21:05:30 -0800
X-CSE-ConnectionGUID: 5EdxGt2KQH2lz4IEFu9GEQ==
X-CSE-MsgGUID: RjUfljQjQDe5A0xOnPizzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17109082"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa010.fm.intel.com with ESMTP; 13 Dec 2026 21:05:29 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v9 08/18] drm/i915/pipelock: Keep SSC and CMRR off on pipelock
 tiles
Date: Mon, 14 Dec 2026 10:34:54 +0530
Message-Id: <20261214050503.1231136-9-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214050503.1231136-1-suraj.kandpal@intel.com>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A few features can't be used on a pipelocked transcoder:

- SSC, as every port has its own PLL and the PLLs have to match
- CMRR and DC balance, which mess with the vtotal before the
  secondary has locked

The PLL and these features are computed before we know which tiles end
up in a sync group, so keep them off for any DP SST tile on platforms
with pipelock. Tiled monitors don't use them in practice anyway.
Add intel_pipelock.[ch] for the pipelock specific code, starting with
the check for such connectors.

PSR and panel replay can't be used with pipelock either, but they can
still be turned off once the group is known, so that is left to the
commit computing the groups.

Bspec: 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
v3 -> v4:
- Only check pipelock for SST outputs (Sashiko)

v2 -> v3:
- Turn off PSR and panel replay later, in the group commit (Ankit)
- Add a TODO to only turn off CMRR and DC balance for pipelocked tiles (Ankit)

v1 -> v2:
- Add the pipelock documentation in a new patch (Jani)

 drivers/gpu/drm/i915/Makefile                 |  1 +
 drivers/gpu/drm/i915/display/intel_lt_phy.c   |  5 +++++
 drivers/gpu/drm/i915/display/intel_pipelock.c | 17 +++++++++++++++++
 drivers/gpu/drm/i915/display/intel_pipelock.h | 15 +++++++++++++++
 drivers/gpu/drm/i915/display/intel_vrr.c      | 12 ++++++++++--
 drivers/gpu/drm/xe/Makefile                   |  1 +
 6 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.c
 create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.h

diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
index ba7eecfffdca..a61642c3e71b 100644
--- a/drivers/gpu/drm/i915/Makefile
+++ b/drivers/gpu/drm/i915/Makefile
@@ -305,6 +305,7 @@ i915-y += \
 	display/intel_pch.o \
 	display/intel_pch_display.o \
 	display/intel_pch_refclk.o \
+	display/intel_pipelock.o \
 	display/intel_plane.o \
 	display/intel_pmdemand.o \
 	display/intel_psr.o \
diff --git a/drivers/gpu/drm/i915/display/intel_lt_phy.c b/drivers/gpu/drm/i915/display/intel_lt_phy.c
index 86492651b01d..792002098894 100644
--- a/drivers/gpu/drm/i915/display/intel_lt_phy.c
+++ b/drivers/gpu/drm/i915/display/intel_lt_phy.c
@@ -20,6 +20,7 @@
 #include "intel_lt_phy.h"
 #include "intel_lt_phy_regs.h"
 #include "intel_panel.h"
+#include "intel_pipelock.h"
 #include "intel_psr.h"
 #include "intel_tc.h"
 
@@ -1338,6 +1339,10 @@ intel_lt_phy_pll_is_ssc_enabled(struct intel_crtc_state *crtc_state,
 		if (intel_panel_use_ssc(display)) {
 			struct intel_dp *intel_dp = enc_to_intel_dp(encoder);
 
+			if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP) &&
+			    intel_pipelock_connector_possible(intel_dp->attached_connector))
+				return false;
+
 			return (intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5);
 		}
 	}
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
new file mode 100644
index 000000000000..67c643b6626c
--- /dev/null
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include "intel_display_core.h"
+#include "intel_display_types.h"
+#include "intel_pipelock.h"
+
+bool intel_pipelock_connector_possible(const struct intel_connector *connector)
+{
+	struct intel_display *display = to_intel_display(connector);
+
+	return HAS_PIPELOCK(display) && connector->base.has_tile &&
+		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
+		!connector->mst.dp;
+}
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
new file mode 100644
index 000000000000..b08b10f8da34
--- /dev/null
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef __INTEL_PIPELOCK_H__
+#define __INTEL_PIPELOCK_H__
+
+#include <linux/types.h>
+
+struct intel_connector;
+
+bool intel_pipelock_connector_possible(const struct intel_connector *connector);
+
+#endif /* __INTEL_PIPELOCK_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index e59345bd1d33..20278c08baa9 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -25,6 +25,7 @@
 #include "intel_dmc.h"
 #include "intel_dmc_regs.h"
 #include "intel_dp.h"
+#include "intel_pipelock.h"
 #include "intel_psr.h"
 #include "intel_vrr.h"
 #include "intel_vrr_regs.h"
@@ -483,6 +484,7 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
 	struct intel_connector *connector =
 		to_intel_connector(conn_state->connector);
 	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
+	bool pipelock = intel_pipelock_connector_possible(connector);
 	int vmin, vmax;
 
 	if (!HAS_VRR(display))
@@ -522,8 +524,13 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
 		 * CMRR is a fixed average Vtotal mode and is only computed on
 		 * the fixed refresh rate path. It is generic across transcoders
 		 * and gated on platform support and a valid debugfs ratio.
+		 *
+		 * TODO: CMRR and DC balance are kept off for every DP tile, even
+		 * when the tile isn't used as part of a tiled display. Only turn
+		 * them off once the tile is in a pipelock group.
 		 */
-		intel_vrr_cmrr_compute_config(crtc_state);
+		if (!pipelock)
+			intel_vrr_cmrr_compute_config(crtc_state);
 		intel_vrr_compute_fixed_rr_timings(crtc_state);
 	}
 
@@ -536,7 +543,8 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
 			 crtc_state->hw.adjusted_mode.crtc_vsync_end);
 	}
 
-	intel_vrr_dc_balance_compute_config(crtc_state);
+	if (!pipelock)
+		intel_vrr_dc_balance_compute_config(crtc_state);
 }
 
 static int
diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index 3bfffdf5cbf6..66805f86ed4e 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -329,6 +329,7 @@ xe-$(CONFIG_DRM_XE_DISPLAY) += \
 	i915-display/intel_parent.o \
 	i915-display/intel_pch.o \
 	i915-display/intel_pfit.o \
+	i915-display/intel_pipelock.o \
 	i915-display/intel_plane.o \
 	i915-display/intel_pmdemand.o \
 	i915-display/intel_pps.o \
-- 
2.34.1

