Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E65F606A334
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 09:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdjBHyFx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D28601120B4;
	Wed,  9 Dec 2026 09:07:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59468112098;
 Wed,  9 Dec 2026 09:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796807233; x=1828343233;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MoGKqR41m5FQ1urnqWn34IcIq5D2gNq8mlM7Qlnh4fI=;
 b=VdjBHyFxuDqDX9oMYiEjBF9gEaSYNvkbv3UKVVLxyeEkEd66Ncw7tBy2
 /PY/H2oaYyXWV3V8Awm2M4xYwKxhrySyLjWbh0pf7J4VKpEFbrvhdVghO
 lMWbXr6QUnagYgSA1zMAqOarOHrg1HD2cVsVQ5Q4CWRqJlCtaCkFfZuCP
 k4o0qKHT8X2w/Guzm+igb/gg4CuCKflcLeXYuo6wvBWmCBHRjGt72W6rn
 GNVD2lhpoyAuGi/kw0xjCJWSXuJLeynPFOCiFsuZTlt9Ozzvu+A+RqeZF
 hQ21YLk9i9FuMasJv/HUGk8Bpa+Qo/TCVCOfxC93X8velMh04SKv9cANX Q==;
X-CSE-ConnectionGUID: pb/n0oWaTfKGK60w22g3ZQ==
X-CSE-MsgGUID: 0r9P45DpS6m2eSBDAUPFPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5793513"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5793513"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:07:13 -0800
X-CSE-ConnectionGUID: ZtGXNVPXSHKE0qNuBMXACA==
X-CSE-MsgGUID: WPo3cGqAQt+WIDOYo5NlXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15627032"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa006.fm.intel.com with ESMTP; 09 Dec 2026 01:07:11 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v5 12/17] drm/i915/pipelock: Compute pipelock groups for DP
 tiled displays
Date: Wed,  9 Dec 2026 14:36:40 +0530
Message-Id: <20261209090645.3316236-13-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209090645.3316236-1-suraj.kandpal@intel.com>
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Port sync has been off on NVL since it was defeatured, so the tiles of
a tiled DP display run unsynchronized there. Use pipelock to sync them
instead.

On top of the port sync checks, pipelock needs the tiles to have the
same PLL, bpp, set context latency, VRR timings and guardband, and the
same SDPs. DP to HDMI protocol converters can't be locked, as they
retime the signal. The timing generator start delay is computed from
the link M/N ratio, plus the MTP slots left unused for 128b/132b. If
the delay doesn't fit in a line, fall back to syncing just once, which
is only allowed without VRR.

A group mixing tiles on TBT alt and other ports isn't caught yet, as
the Type-C mode is only known at commit time. Leave a TODO for it.

Also make sure a CRTC only computes a sync group it's part of, so that
a tile that can't be locked doesn't end up as a secondary.

PSR, panel replay and LOBF can't be used with pipelock either. Compute
the group before the DP late config, and turn them off in their late
config when the CRTC is in a pipelock group. Recompute the VSC SDP
after that, so it doesn't carry the panel replay revision, and leave
it out of the group SDP check, as it's only final then. Panel replay
is enabled in the sink regardless of the CRTC state, so write it as
disabled there for a pipelocked tile.

Bspec: 68938, 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
v4 -> v5:
- Drop the TBT alt mode check, add a TODO for the limitation (Sashiko)
- Keep panel replay disabled in the sink of a pipelocked tile (Sashiko)
- Recompute the VSC SDP once panel replay is off and leave it out of the SDP check (Sashiko)

v3 -> v4:
- Require the same TBT alt mode on all tiles (Sashiko)

v2 -> v3:
- Check vrr.enable instead of vrr.in_range and intel_vrr_is_fixed_rr() (Ankit)
- Turn off PSR, panel replay and LOBF for CRTCs in a pipelock group (Ankit)
- Compute the group before the DP late config (Ankit)
- Set pipelock.enable on secondaries (Ankit)

v1 -> v2:
- Add HAS_PORT_SYNC() in a new patch and use it here (Jani)
- Rename transcoders to transcoder_mask in a new patch (Jani)

 drivers/gpu/drm/i915/display/intel_alpm.c     |   2 +
 drivers/gpu/drm/i915/display/intel_ddi.c      |  27 +++--
 drivers/gpu/drm/i915/display/intel_dp.c       |   7 ++
 drivers/gpu/drm/i915/display/intel_pipelock.c | 107 ++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_pipelock.h |   7 ++
 drivers/gpu/drm/i915/display/intel_psr.c      |  22 +++-
 drivers/gpu/drm/i915/display/intel_psr.h      |   3 +-
 7 files changed, 161 insertions(+), 14 deletions(-)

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
index 393a3ed79160..8fdfea85f5ce 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -79,6 +79,7 @@
 #include "intel_modeset_lock.h"
 #include "intel_panel.h"
 #include "intel_pfit.h"
+#include "intel_pipelock.h"
 #include "intel_pps.h"
 #include "intel_psr.h"
 #include "intel_quirks.h"
@@ -3012,7 +3013,7 @@ static void intel_ddi_pre_enable_dp(struct intel_atomic_state *state,
 					    crtc_state);
 
 	/* Panel replay has to be enabled in sink dpcd before link training. */
-	intel_psr_panel_replay_enable_sink(enc_to_intel_dp(encoder));
+	intel_psr_panel_replay_enable_sink(enc_to_intel_dp(encoder), crtc_state);
 
 	if (DISPLAY_VER(display) >= 14)
 		mtl_ddi_pre_enable_dp(state, encoder, crtc_state, conn_state);
@@ -4677,7 +4678,7 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
 	 * From, xe3lpd onwards we have defeatured this with reference to
 	 * Wa_16024710867
 	 */
-	if (!HAS_PORT_SYNC(display))
+	if (!HAS_PORT_SYNC(display) && !HAS_PIPELOCK(display))
 		return 0;
 
 	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
@@ -4699,9 +4700,18 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
 		if (!crtcs_port_sync_compatible(ref_crtc_state,
 						crtc_state))
 			continue;
+
+		if (HAS_PIPELOCK(display) &&
+		    (!intel_pipelock_possible(crtc_state, to_intel_connector(connector)) ||
+		     !intel_pipelock_compatible(ref_crtc_state, crtc_state)))
+			continue;
+
 		transcoder_mask |= BIT(crtc_state->cpu_transcoder);
 	}
 
+	if (!(transcoder_mask & BIT(ref_crtc_state->cpu_transcoder)))
+		return 0;
+
 	return transcoder_mask;
 }
 
@@ -4713,13 +4723,6 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
 	struct intel_display *display = to_intel_display(encoder);
 	struct drm_connector *connector = conn_state->connector;
 	u16 port_sync_transcoder_mask = 0;
-	int ret = 0;
-
-	if (intel_crtc_has_dp_encoder(crtc_state))
-		ret = intel_dp_compute_config_late(encoder, crtc_state, conn_state);
-
-	if (ret)
-		return ret;
 
 	drm_dbg_kms(display->drm, "[ENCODER:%d:%s] [CRTC:%d:%s]\n",
 		    encoder->base.base.id, encoder->base.name,
@@ -4745,6 +4748,12 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
 			~REG_BIT(crtc_state->cpu_transcoder);
 	}
 
+	if (HAS_PIPELOCK(display))
+		intel_pipelock_compute_config(crtc_state);
+
+	if (intel_crtc_has_dp_encoder(crtc_state))
+		return intel_dp_compute_config_late(encoder, crtc_state, conn_state);
+
 	return 0;
 }
 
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
index ef8a12440733..5284727d1fd2 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.c
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
@@ -3,8 +3,17 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include <linux/math64.h>
+
+#include <drm/display/drm_dp_helper.h>
+#include <drm/drm_print.h>
+
+#include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_types.h"
+#include "intel_dp.h"
+#include "intel_dpll_mgr.h"
+#include "intel_hdmi.h"
 #include "intel_pipelock.h"
 
 /**
@@ -55,6 +64,9 @@
  * configuration.
  */
 
+#define PIPELOCK_CLOCK_CROSSING_DELAY	8
+#define MTP_TIME_SLOTS			64
+
 bool intel_pipelock_connector_possible(const struct intel_connector *connector)
 {
 	struct intel_display *display = to_intel_display(connector);
@@ -63,3 +75,98 @@ bool intel_pipelock_connector_possible(const struct intel_connector *connector)
 		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
 		!connector->mst.dp;
 }
+
+static int pipelock_tg_start_delay(const struct intel_crtc_state *crtc_state)
+{
+	const struct intel_link_m_n *m_n = &crtc_state->dp_m_n;
+	int delay = PIPELOCK_CLOCK_CROSSING_DELAY;
+
+	delay += DIV_ROUND_UP(m_n->link_n, m_n->link_m);
+
+	if (intel_dp_is_uhbr(crtc_state))
+		delay += MTP_TIME_SLOTS - m_n->tu;
+
+	return delay;
+}
+
+static int pipelock_line_time(const struct intel_crtc_state *crtc_state)
+{
+	const struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
+	int symbol_clock = intel_dp_link_symbol_clock(crtc_state->port_clock);
+
+	return div_u64(mul_u32_u32(adjusted_mode->crtc_htotal, symbol_clock),
+		       adjusted_mode->crtc_clock);
+}
+
+static bool pipelock_per_frame_sync(const struct intel_crtc_state *crtc_state)
+{
+	return pipelock_tg_start_delay(crtc_state) < pipelock_line_time(crtc_state);
+}
+
+bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
+			     struct intel_connector *connector)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+	struct intel_dp *intel_dp = intel_attached_dp(connector);
+
+	if (!intel_pipelock_connector_possible(connector))
+		return false;
+
+	if (drm_dp_is_branch(intel_dp->dpcd) && intel_dp_has_hdmi_sink(intel_dp)) {
+		drm_dbg_kms(display->drm,
+			    "[CONNECTOR:%d:%s] No pipelock behind an HDMI converter\n",
+			    connector->base.base.id, connector->base.name);
+		return false;
+	}
+
+	if (crtc_state->vrr.enable && !pipelock_per_frame_sync(crtc_state)) {
+		drm_dbg_kms(display->drm,
+			    "[CONNECTOR:%d:%s] No pipelock, start delay too long for VRR\n",
+			    connector->base.base.id, connector->base.name);
+		return false;
+	}
+
+	return true;
+}
+
+bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
+			       const struct intel_crtc_state *crtc_state2)
+{
+	struct intel_display *display = to_intel_display(crtc_state1);
+	/* The VSC SDP is recomputed after panel replay is turned off. */
+	u32 infoframes_mask = ~intel_hdmi_infoframe_enable(DP_SDP_VSC);
+
+	/*
+	 * TODO: A tile on a TBT-alt port runs off the TBT PLL, a tile on a
+	 * DP-alt or native port off its own port PLL. The Type-C mode is only
+	 * known at commit time, so a group mixing such tiles isn't caught here.
+	 */
+	return crtc_state1->pipe_bpp == crtc_state2->pipe_bpp &&
+		crtc_state1->set_context_latency == crtc_state2->set_context_latency &&
+		crtc_state1->vrr.enable == crtc_state2->vrr.enable &&
+		crtc_state1->vrr.vmin == crtc_state2->vrr.vmin &&
+		crtc_state1->vrr.vmax == crtc_state2->vrr.vmax &&
+		crtc_state1->vrr.flipline == crtc_state2->vrr.flipline &&
+		crtc_state1->vrr.guardband == crtc_state2->vrr.guardband &&
+		(crtc_state1->infoframes.enable & infoframes_mask) ==
+		(crtc_state2->infoframes.enable & infoframes_mask) &&
+		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
+					    &crtc_state2->dpll_hw_state);
+}
+
+bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+
+	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
+}
+
+void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
+{
+	if (crtc_state->sync_primary_transcoder == INVALID_TRANSCODER)
+		return;
+
+	crtc_state->pipelock.enable = true;
+	crtc_state->pipelock.tg_start_delay = pipelock_tg_start_delay(crtc_state);
+	crtc_state->pipelock.per_frame_sync = pipelock_per_frame_sync(crtc_state);
+}
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
index b08b10f8da34..03ab979dc157 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.h
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
@@ -9,7 +9,14 @@
 #include <linux/types.h>
 
 struct intel_connector;
+struct intel_crtc_state;
 
 bool intel_pipelock_connector_possible(const struct intel_connector *connector);
+bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
+			     struct intel_connector *connector);
+bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
+			       const struct intel_crtc_state *crtc_state2);
+bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state);
+void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state);
 
 #endif /* __INTEL_PIPELOCK_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index d3c7d18feff4..ca97f9c559e1 100644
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
@@ -4726,6 +4730,16 @@ void intel_psr_compute_config_late(struct intel_dp *intel_dp,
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

