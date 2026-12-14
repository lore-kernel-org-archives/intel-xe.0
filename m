Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BFF606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aDmPjHuT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61C1210E76F;
	Mon, 14 Dec 2026 05:05:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1EBE110EA14;
 Mon, 14 Dec 2026 05:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797224738; x=1828760738;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=bs0be84alI+iupPuNqMAEV2PD5ROBUGV+81Mi01W6Y0=;
 b=aDmPjHuTmm+nG1SOm/npkyDD6BJcnxl3/KgtsEC5g/upN/fD46rQ5aHq
 a3u8Y6ObyIjb2ZX+Z5biOPGRyEW3BImy54iqfo6MPgVJgZtrN2TQvmH3N
 Abx2zqPnu1RKVGBzTl9JPtriTxPBeWiUZP2Jf5vMXxXyKYEfOu1oqlgeD
 VmGMHExnd0M5TpKmT8CE0/jhQzmv+ltnh4Wq5AISEMed7GEkhUHXNV4gn
 wJkmHclLvUe8J5ltV8Ejz4iIm/UkM+hrU+xOuYMezFomE1gVzQVFDj+xf
 UI/KxEFezkZfjQGgfk0BOh04bIUsXWeCV15ml/Z/t0oGzXt5DMXhjsiiE A==;
X-CSE-ConnectionGUID: HXOrwH4jQiOxgvzc59EVHg==
X-CSE-MsgGUID: oIlmXqu9RUy+h68wXumb3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6305789"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6305789"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 21:05:37 -0800
X-CSE-ConnectionGUID: 3MRitITlSVmwaPDvfJ3mVQ==
X-CSE-MsgGUID: y3yUAWrZSKqS9n9OgfMggw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17109118"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa010.fm.intel.com with ESMTP; 13 Dec 2026 21:05:35 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v9 12/18] drm/i915/pipelock: Turn PSR,
 panel replay and LOBF off on pipelocked CRTCs
Date: Mon, 14 Dec 2026 10:34:58 +0530
Message-Id: <20261214050503.1231136-13-suraj.kandpal@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PSR, panel replay and LOBF can't be used on a pipelocked transcoder.
Whether a CRTC is in a pipelock group is only known in the late
config, so turn them off in their late config when it is.
Recompute the VSC SDP after that, so it doesn't carry the panel replay
revision. Panel replay is enabled in the sink regardless of the CRTC
state, so write it as disabled there for a pipelocked tile.

Bspec: 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
v8 -> v9:
- New patch, split out of "Compute pipelock groups for DP tiled displays" (Ankit)

 drivers/gpu/drm/i915/display/intel_alpm.c     |  2 ++
 drivers/gpu/drm/i915/display/intel_ddi.c      |  2 +-
 drivers/gpu/drm/i915/display/intel_dp.c       |  7 ++++++
 drivers/gpu/drm/i915/display/intel_pipelock.c |  8 +++++++
 drivers/gpu/drm/i915/display/intel_pipelock.h |  2 ++
 drivers/gpu/drm/i915/display/intel_psr.c      | 22 +++++++++++++++----
 drivers/gpu/drm/i915/display/intel_psr.h      |  3 ++-
 7 files changed, 40 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index 897b24c7fafd..01a8e52f9bb0 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -14,6 +14,7 @@
 #include "intel_display_utils.h"
 #include "intel_dp.h"
 #include "intel_dp_aux.h"
+#include "intel_pipelock.h"
 #include "intel_psr.h"
 #include "intel_psr_regs.h"
 #include "intel_vrr.h"
@@ -293,6 +294,7 @@ void intel_alpm_lobf_compute_config_late(struct intel_dp *intel_dp,
 		return;
 
 	if (crtc_state->has_psr ||
+	    intel_pipelock_enabled(crtc_state) ||
 	    !intel_vrr_is_fixed_rr(crtc_state) ||
 	    !intel_alpm_lobf_is_window1_sufficient(crtc_state)) {
 		crtc_state->has_lobf = false;
diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index 393a3ed79160..a4831f2d5f16 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -3012,7 +3012,7 @@ static void intel_ddi_pre_enable_dp(struct intel_atomic_state *state,
 					    crtc_state);
 
 	/* Panel replay has to be enabled in sink dpcd before link training. */
-	intel_psr_panel_replay_enable_sink(enc_to_intel_dp(encoder));
+	intel_psr_panel_replay_enable_sink(enc_to_intel_dp(encoder), crtc_state);
 
 	if (DISPLAY_VER(display) >= 14)
 		mtl_ddi_pre_enable_dp(state, encoder, crtc_state, conn_state);
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 1a144a5ef921..1b5faa29c485 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -94,6 +94,7 @@
 #include "intel_panel.h"
 #include "intel_pch_display.h"
 #include "intel_pfit.h"
+#include "intel_pipelock.h"
 #include "intel_pps.h"
 #include "intel_psr.h"
 #include "intel_quirks.h"
@@ -7659,6 +7660,12 @@ int intel_dp_compute_config_late(struct intel_encoder *encoder,
 
 	intel_psr_compute_config_late(intel_dp, crtc_state);
 
+	if (intel_pipelock_enabled(crtc_state)) {
+		crtc_state->infoframes.enable &= ~intel_hdmi_infoframe_enable(DP_SDP_VSC);
+		memset(&crtc_state->infoframes.vsc, 0, sizeof(crtc_state->infoframes.vsc));
+		intel_dp_compute_vsc_sdp(intel_dp, crtc_state, conn_state);
+	}
+
 	ret = intel_dp_sdp_compute_config_late(crtc_state);
 	if (ret)
 		return ret;
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
index 41bbd96ecbe0..4f8facffc060 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.c
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
@@ -3,6 +3,7 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_types.h"
 #include "intel_pipelock.h"
@@ -67,3 +68,10 @@ bool intel_pipelock_connector_possible(const struct intel_connector *connector)
 		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
 		!connector->mst.dp;
 }
+
+bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+
+	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
+}
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
index b08b10f8da34..ac930dac1bde 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.h
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
@@ -9,7 +9,9 @@
 #include <linux/types.h>
 
 struct intel_connector;
+struct intel_crtc_state;
 
 bool intel_pipelock_connector_possible(const struct intel_connector *connector);
+bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state);
 
 #endif /* __INTEL_PIPELOCK_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 6c68d63a2c55..0eed052e1710 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -51,6 +51,7 @@
 #include "intel_dsb.h"
 #include "intel_frontbuffer.h"
 #include "intel_hdmi.h"
+#include "intel_pipelock.h"
 #include "intel_psr.h"
 #include "intel_psr_regs.h"
 #include "intel_quirks.h"
@@ -851,16 +852,19 @@ static void intel_psr_enable_sink(struct intel_dp *intel_dp,
 		drm_dp_dpcd_write_byte(&intel_dp->aux, DP_SET_POWER, DP_SET_POWER_D0);
 }
 
-void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp)
+void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp,
+					const struct intel_crtc_state *crtc_state)
 {
 	/*
 	 * NOTE: We might want to trigger mode set when
 	 * disabling/enabling Panel Replay via debugfs interface to
 	 * ensure this bit is cleared/set accordingly.
 	 */
-	if (CAN_PANEL_REPLAY(intel_dp) && panel_replay_global_enabled(intel_dp))
-		drm_dp_dpcd_write_byte(&intel_dp->aux, PANEL_REPLAY_CONFIG,
-				       DP_PANEL_REPLAY_ENABLE);
+	if (!CAN_PANEL_REPLAY(intel_dp) || !panel_replay_global_enabled(intel_dp))
+		return;
+
+	drm_dp_dpcd_write_byte(&intel_dp->aux, PANEL_REPLAY_CONFIG,
+			       intel_pipelock_enabled(crtc_state) ? 0 : DP_PANEL_REPLAY_ENABLE);
 }
 
 static u32 intel_psr1_get_tp_time(struct intel_dp *intel_dp)
@@ -4727,6 +4731,16 @@ void intel_psr_compute_config_late(struct intel_dp *intel_dp,
 	int vblank = intel_crtc_vblank_length(crtc_state);
 	int wake_lines;
 
+	if (intel_pipelock_enabled(crtc_state) &&
+	    (crtc_state->has_psr || crtc_state->has_panel_replay)) {
+		drm_dbg_kms(display->drm, "PSR condition failed: Tiled display with pipelock\n");
+		crtc_state->has_psr = false;
+		crtc_state->has_panel_replay = false;
+		crtc_state->has_sel_update = false;
+		crtc_state->enable_psr2_su_region_et = false;
+		crtc_state->enable_psr2_sel_fetch = false;
+	}
+
 	if (intel_psr_needs_alpm_aux_less(intel_dp, crtc_state))
 		wake_lines = crtc_state->alpm_state.aux_less_wake_lines;
 	else if (intel_psr_needs_alpm(intel_dp, crtc_state))
diff --git a/drivers/gpu/drm/i915/display/intel_psr.h b/drivers/gpu/drm/i915/display/intel_psr.h
index d545fdaa0de7..3ae8738fd871 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.h
+++ b/drivers/gpu/drm/i915/display/intel_psr.h
@@ -29,7 +29,8 @@ bool intel_encoder_can_psr(struct intel_encoder *encoder);
 bool intel_psr_needs_aux_io_power(struct intel_encoder *encoder,
 				  const struct intel_crtc_state *crtc_state);
 void intel_psr_init_dpcd(struct intel_dp *intel_dp, struct intel_connector *connector);
-void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp);
+void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp,
+					const struct intel_crtc_state *crtc_state);
 void intel_psr_pre_plane_update(struct intel_atomic_state *state,
 				struct intel_crtc *crtc);
 void intel_psr_post_plane_update(struct intel_atomic_state *state,
-- 
2.34.1

