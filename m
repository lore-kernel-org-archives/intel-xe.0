Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABC6606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MovNoorA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC4591127D5;
	Fri, 18 Dec 2026 08:21:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04892112758;
 Fri, 18 Dec 2026 08:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797582068; x=1829118068;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=vo9FoxKHr5aFXpIiwArDz/48AQ24bin3ZVS9sVP9uPk=;
 b=MovNoorAFyuVDbJQ+rZKkUpD2OzvbL4oUweMiuRWb28BWw42INyGjbAR
 WpIH3dnvy+cPh3m9EthkXIDHApL5Cf1cpuPS55x5IQgBWyxrvDKrYATSW
 swuYqUbw8QByIM3Dyw0W/RkCLfBkwr7rzzz02FlZyWvNM36LpaKXB3pKQ
 G3+ZxeeYivLYdwsnOgamT9RsZjpI9K/YsnsZLu3ooDgMpV7i65k48Otxr
 N0CasAJVErxZKfYhRZoNvCDb/isPWMcwd2J1+XbK3HjsVDSq9hlrDQozz
 aw3yOI2A86e/1b7tCrKN+Sk/PeBHlkdzuvBvyoEPBgkP7zMZWV42K5Wre g==;
X-CSE-ConnectionGUID: sE3+qJvGRfiY+VhQuGQfYw==
X-CSE-MsgGUID: +ynau1N7TY62G2GYK5u2eA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6628243"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6628243"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:21:07 -0800
X-CSE-ConnectionGUID: nSNOyhNoSemVPUhDiXF6SA==
X-CSE-MsgGUID: AA9Ye1R1QBydkJUR3GDl0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19567185"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa012.fm.intel.com with ESMTP; 18 Dec 2026 00:21:05 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v11 13/18] drm/i915/pipelock: Compute pipelock groups for DP
 tiled displays
Date: Fri, 18 Dec 2026 13:50:34 +0530
Message-Id: <20261218082039.3337621-14-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218082039.3337621-1-suraj.kandpal@intel.com>
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
same SDPs. DSC is enabled per tile based on its own link bandwidth, so
also require the same DSC state, leaving a TODO to enable DSC on all the
tiles instead. Behind a branch device, only a DP downstream port can be
locked, as protocol converters retime the signal. The timing generator
start delay is computed from the link M/N ratio, plus the MTP slots left
unused for 128b/132b. If the delay doesn't fit in a line, fall back to
syncing just once, which is only allowed without VRR.
Leave Type-C ports out for now. Whether a tile on one runs off the TBT
PLL depends on its Type-C mode, which a follow-up commit takes care of.
Also make sure a CRTC only computes a sync group it's part of, so that
a tile that can't be locked doesn't end up as a secondary.
Compute the group before the DP late config, so that PSR, panel replay
and LOBF get turned off on the CRTCs in a pipelock group. The VSC SDP
is left out of the group SDP check, as it doesn't move any SDP
transmission line.
Block seamless refresh rate changes on the CRTCs of a pipelock group,
as they update the tiles one after the other, which could leave them
out of sync.

Bspec: 68938, 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
v10 -> v11:
- Only allow a DP downstream port behind a branch device (Ankit)

v9 -> v10:
- Block seamless refresh rate changes on the CRTCs of a pipelock group (Ankit)

v8 -> v9:
- Split turning PSR, panel replay and LOBF off and the Type-C support out into their own patches (Ankit)

v6 -> v7:
- Read the TC mode for the tile's lane count, and use the target mode if a link is held (Sashiko)
- Compare the port PLL state the tile runs off, not the provisional active one (Sashiko)
- Require the same DSC state on all tiles, with a TODO to enable DSC on all of them instead (Sashiko)

v5 -> v6:
- Require the same TBT alt mode on all tiles again, read under the TC port lock and stored per tile (Sashiko)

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

 drivers/gpu/drm/i915/display/intel_ddi.c      |  25 ++--
 drivers/gpu/drm/i915/display/intel_pipelock.c | 119 ++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_pipelock.h |   5 +
 3 files changed, 141 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index d8054b9e2f1e..218753c1cf38 100644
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
@@ -4676,7 +4677,7 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
 	 * due to not having adjusted the modeset sequence appropriately.
 	 * Port sync is defeatured from Xe3p onwards, see Wa_16024710867.
 	 */
-	if (!HAS_PORT_SYNC(display))
+	if (!HAS_PORT_SYNC(display) && !HAS_PIPELOCK(display))
 		return 0;
 
 	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
@@ -4698,9 +4699,18 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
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
 
@@ -4712,13 +4722,6 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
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
@@ -4744,6 +4747,12 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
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
 
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
index 097c21bd6400..fddbc8f8dbc0 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.c
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
@@ -3,9 +3,17 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include <linux/math64.h>
+
+#include <drm/display/drm_dp_helper.h>
+#include <drm/drm_print.h>
+
 #include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_types.h"
+#include "intel_dp.h"
+#include "intel_dpll_mgr.h"
+#include "intel_hdmi.h"
 #include "intel_pipelock.h"
 
 /**
@@ -60,6 +68,9 @@
  * configuration.
  */
 
+#define PIPELOCK_CLOCK_CROSSING_DELAY	8
+#define MTP_TIME_SLOTS			64
+
 bool intel_pipelock_connector_possible(const struct intel_connector *connector)
 {
 	struct intel_display *display = to_intel_display(connector);
@@ -69,9 +80,117 @@ bool intel_pipelock_connector_possible(const struct intel_connector *connector)
 		!connector->mst.dp;
 }
 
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
+	if (intel_encoder_is_tc(&dp_to_dig_port(intel_dp)->base)) {
+		drm_dbg_kms(display->drm,
+			    "[CONNECTOR:%d:%s] No pipelock on a Type-C port\n",
+			    connector->base.base.id, connector->base.name);
+		return false;
+	}
+
+	if (drm_dp_is_branch(intel_dp->dpcd) &&
+	    !drm_dp_downstream_is_type(intel_dp->dpcd, intel_dp->downstream_ports,
+				       DP_DS_PORT_TYPE_DP)) {
+		drm_dbg_kms(display->drm,
+			    "[CONNECTOR:%d:%s] No pipelock behind a protocol converter\n",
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
+	/* The VSC SDP doesn't move any SDP transmission line. */
+	u32 infoframes_mask = ~intel_hdmi_infoframe_enable(DP_SDP_VSC);
+
+	/*
+	 * TODO: DSC is enabled per tile, based on the bandwidth of its own
+	 * link. Enable it on all the tiles if one of them needs it, instead
+	 * of not locking tiles that differ.
+	 */
+	return crtc_state1->dsc.compression_enable == crtc_state2->dsc.compression_enable &&
+		crtc_state1->pipe_bpp == crtc_state2->pipe_bpp &&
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
 bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
 
 	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
 }
+
+void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
+{
+	if (!intel_crtc_in_sync_group(crtc_state))
+		return;
+
+	/*
+	 * TODO: A seamless refresh rate change updates the tiles one after the
+	 * other, so they could end up out of sync. Block it for now, it could
+	 * be allowed with per frame sync once that's validated.
+	 */
+	crtc_state->update_lrr = false;
+
+	if (crtc_state->sync_primary_transcoder == INVALID_TRANSCODER)
+		return;
+
+	crtc_state->pipelock.enable = true;
+	crtc_state->pipelock.tg_start_delay = pipelock_tg_start_delay(crtc_state);
+	crtc_state->pipelock.per_frame_sync = pipelock_per_frame_sync(crtc_state);
+}
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
index ac930dac1bde..03ab979dc157 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.h
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
@@ -12,6 +12,11 @@ struct intel_connector;
 struct intel_crtc_state;
 
 bool intel_pipelock_connector_possible(const struct intel_connector *connector);
+bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
+			     struct intel_connector *connector);
+bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
+			       const struct intel_crtc_state *crtc_state2);
 bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state);
+void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state);
 
 #endif /* __INTEL_PIPELOCK_H__ */
-- 
2.34.1

