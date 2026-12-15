Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1994A606A33C
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dF/51pnc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE45610EC4B;
	Tue, 15 Dec 2026 03:24:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAB1210ECB6;
 Tue, 15 Dec 2026 03:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305032; x=1828841032;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=GUmELe7asN6JyEz9EgdV6AjpwKCgD3cLzZ4mkQm0IRY=;
 b=dF/51pncEaF0iEyAa1Bj0IW1foS7gec/i/89/s2TfK3xAcDmLqCdF82Q
 CvWCMdw7u1sDG96NNDigCD8im9IWjtftCK4ei7XNLvlCdsxzmlGfILSxf
 QYQWvNojjsMdLOAXIuOk13aBVmtIx+yKdlXBQ2n7viy2BaPnzc/OzixZL
 eFGFWipyzIJlmD0YjPSzmqgxl2TZF5aPetvArbO130PMuXe8gFplCAzOg
 UH03X6NWSLlHpoF76vBSkU6pHwV5qj6/1DRLpo8QquwNJp40R1ePVtYBN
 7v/gAp+62Zr7Ent3EZkeGWNM5YQUeNLXRy6k0EFXV18iuowkjW/VhrxC2 Q==;
X-CSE-ConnectionGUID: lcgOU146SWyaQcOPlfY/3w==
X-CSE-MsgGUID: lzJD9excTo6vOBX+tcZ7VA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6372390"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6372390"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:23:50 -0800
X-CSE-ConnectionGUID: dbhcX5ixQum9U7rEt8DEuA==
X-CSE-MsgGUID: n5QfEEOwRs6FlbXGoPo4wQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16935852"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 19:23:48 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v10 14/18] drm/i915/pipelock: Allow pipelock on Type-C ports
Date: Tue, 15 Dec 2026 08:53:17 +0530
Message-Id: <20261215032321.1614255-15-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215032321.1614255-1-suraj.kandpal@intel.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A tile on a Type-C port in TBT alt mode runs off the TBT PLL, while a
tile in DP alt or legacy mode runs off its own port PLL, so the tiles
of a pipelock group have to be in the same TBT alt mode.
The mode used is the target mode from the HPD live status, read with
the Type-C port lock held, without touching the PHY, so atomic check
doesn't connect an idle PHY. The mode is stored for each tile, so the
group check doesn't depend on when it runs.
The PLL state is compared using the port PLL the tile will run off.
The active one is only provisional at this point, and a Type-C port
that used the TBT PLL before still has the TBT PLL state there, which
would match any other PLL state.

Bspec: 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
v8 -> v9:
- New patch, split out of "Compute pipelock groups for DP tiled displays" (Ankit)
- Read the Type-C target mode with only the TC lock held, without touching the PHY (Ankit)
- Add a TODO that the Type-C mode is only checked at atomic check time (Ankit)

 drivers/gpu/drm/i915/display/intel_ddi.c      |  9 +++++++
 .../drm/i915/display/intel_display_types.h    |  5 +++-
 drivers/gpu/drm/i915/display/intel_pipelock.c | 27 ++++++++++++-------
 drivers/gpu/drm/i915/display/intel_tc.c       | 23 ++++++++++++++++
 drivers/gpu/drm/i915/display/intel_tc.h       |  1 +
 5 files changed, 54 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index ef543b481be8..e728772865dc 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -4608,6 +4608,15 @@ static int intel_ddi_compute_config(struct intel_atomic_state *state,
 	if (ret)
 		return ret;
 
+	/*
+	 * TODO: The Type-C mode is only checked at atomic check time, so if it
+	 * changes before the link is enabled, the tiles could briefly end up
+	 * on different PLLs.
+	 */
+	if (intel_pipelock_connector_possible(to_intel_connector(conn_state->connector)))
+		pipe_config->pipelock.tbt_alt_mode =
+			intel_tc_port_link_in_tbt_alt_mode(enc_to_dig_port(encoder));
+
 	if (display->platform.haswell && crtc->pipe == PIPE_A &&
 	    pipe_config->cpu_transcoder == TRANSCODER_EDP)
 		pipe_config->pfit.force_thru =
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index 5ecd5f1154f4..1700c0d604c3 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -1395,8 +1395,11 @@ struct intel_crtc_state {
 	/* Bitmask of secondary transcoders synced to this one */
 	u16 sync_secondaries_mask;
 
-	/* Only valid on a pipelock secondary */
 	struct {
+		/* Valid on every tile that can be pipelocked */
+		bool tbt_alt_mode;
+
+		/* Only valid on a pipelock secondary */
 		bool enable;
 		u16 tg_start_delay;
 		bool per_frame_sync;
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
index 3f09a15436b7..f0618dc93bb5 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.c
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
@@ -116,13 +116,6 @@ bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
 	if (!intel_pipelock_connector_possible(connector))
 		return false;
 
-	if (intel_encoder_is_tc(&dp_to_dig_port(intel_dp)->base)) {
-		drm_dbg_kms(display->drm,
-			    "[CONNECTOR:%d:%s] No pipelock on a Type-C port\n",
-			    connector->base.base.id, connector->base.name);
-		return false;
-	}
-
 	if (drm_dp_is_branch(intel_dp->dpcd) && intel_dp_has_hdmi_sink(intel_dp)) {
 		drm_dbg_kms(display->drm,
 			    "[CONNECTOR:%d:%s] No pipelock behind an HDMI converter\n",
@@ -140,6 +133,19 @@ bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
 	return true;
 }
 
+static const struct intel_dpll_hw_state *
+pipelock_dpll_hw_state(const struct intel_crtc_state *crtc_state)
+{
+	struct intel_atomic_state *state = to_intel_atomic_state(crtc_state->uapi.state);
+	struct intel_encoder *encoder = intel_get_crtc_new_encoder(state, crtc_state);
+	enum icl_port_dpll_id port_dpll_id = ICL_PORT_DPLL_DEFAULT;
+
+	if (intel_encoder_is_tc(encoder) && !crtc_state->pipelock.tbt_alt_mode)
+		port_dpll_id = ICL_PORT_DPLL_MG_PHY;
+
+	return &crtc_state->icl_port_dplls[port_dpll_id].hw_state;
+}
+
 bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
 			       const struct intel_crtc_state *crtc_state2)
 {
@@ -152,7 +158,8 @@ bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
 	 * link. Enable it on all the tiles if one of them needs it, instead
 	 * of not locking tiles that differ.
 	 */
-	return crtc_state1->dsc.compression_enable == crtc_state2->dsc.compression_enable &&
+	return crtc_state1->pipelock.tbt_alt_mode == crtc_state2->pipelock.tbt_alt_mode &&
+		crtc_state1->dsc.compression_enable == crtc_state2->dsc.compression_enable &&
 		crtc_state1->pipe_bpp == crtc_state2->pipe_bpp &&
 		crtc_state1->set_context_latency == crtc_state2->set_context_latency &&
 		crtc_state1->vrr.enable == crtc_state2->vrr.enable &&
@@ -162,8 +169,8 @@ bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
 		crtc_state1->vrr.guardband == crtc_state2->vrr.guardband &&
 		(crtc_state1->infoframes.enable & infoframes_mask) ==
 		(crtc_state2->infoframes.enable & infoframes_mask) &&
-		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
-					    &crtc_state2->dpll_hw_state);
+		intel_dpll_compare_hw_state(display, pipelock_dpll_hw_state(crtc_state1),
+					    pipelock_dpll_hw_state(crtc_state2));
 }
 
 bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
index f878494bcb38..4cdfe180b3ad 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.c
+++ b/drivers/gpu/drm/i915/display/intel_tc.c
@@ -1936,6 +1936,29 @@ void intel_tc_port_unlock(struct intel_digital_port *dig_port)
 	mutex_unlock(&tc->lock);
 }
 
+/**
+ * intel_tc_port_link_in_tbt_alt_mode - check if a link on the port would use TBT-alt mode
+ * @dig_port: digital port
+ *
+ * Unlike intel_tc_port_in_tbt_alt_mode() this returns the mode a link enabled
+ * now would use: the target mode from the HPD live status. The PHY isn't
+ * touched, so this can be used from atomic check.
+ */
+bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_port)
+{
+	struct intel_tc_port *tc = to_tc_port(dig_port);
+	enum tc_port_mode mode;
+
+	if (!intel_encoder_is_tc(&dig_port->base))
+		return false;
+
+	mutex_lock(&tc->lock);
+	mode = tc_phy_get_target_mode(tc);
+	mutex_unlock(&tc->lock);
+
+	return mode == TC_PORT_TBT_ALT;
+}
+
 bool intel_tc_port_ref_held(struct intel_digital_port *dig_port)
 {
 	struct intel_tc_port *tc = to_tc_port(dig_port);
diff --git a/drivers/gpu/drm/i915/display/intel_tc.h b/drivers/gpu/drm/i915/display/intel_tc.h
index 6719aea5bd58..66293b8b2f4c 100644
--- a/drivers/gpu/drm/i915/display/intel_tc.h
+++ b/drivers/gpu/drm/i915/display/intel_tc.h
@@ -83,6 +83,7 @@ enum intel_tc_pin_assignment {            /* Lanes (a)   Signal/   Cable   Notes
 };
 
 bool intel_tc_port_in_tbt_alt_mode(struct intel_digital_port *dig_port);
+bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_port);
 bool intel_tc_port_in_dp_alt_mode(struct intel_digital_port *dig_port);
 bool intel_tc_port_in_legacy_mode(struct intel_digital_port *dig_port);
 bool intel_tc_port_handles_hpd_glitches(struct intel_digital_port *dig_port);
-- 
2.34.1

