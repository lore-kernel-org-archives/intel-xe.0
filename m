Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03CC606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 06:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YttRORqz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B79B10FF28;
	Wed,  9 Dec 2026 06:41:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52E2A10FF28;
 Wed,  9 Dec 2026 06:41:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6699A601D1;
 Wed,  9 Dec 2026 06:41:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045121F00936;
 Wed,  9 Dec 2026 06:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798472;
 bh=0OzTF61DNcPgut0iKGElByNuRzYNLMZqLsQe7s89eK0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YttRORqzqZRkoX1NTAcpkGYU3o4pHFPvogyWMtZ5jkiPuVBlref2RO2URKZArlB+p
 683xWrOOyj/vseuQA2880340FG5ex0sbPZf+SpMSrN8WSetvyJNlwAjVeihd8T0Gwk
 ORwfMtP1aHoad5ZjjUaO3QZWG2fJvdx7zgDoSLAEttXSVNJoBWg3O8XKHVZCN/P0Q2
 i8NODS9+WBSLiIp+k/BUlBJMKFFjcvkx1mBH2/7Xtns6Db3OXI0LyOQxVD5wilYXcc
 be9YtkiLowpc1BjDio3UBh6Pc2QlKQC1F1KzwpvKpJneDf9+E3kngP5EGLj60TeIu2
 liFx0RcOWoYgg==
Message-ID: <sashiko-outbox-258148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209061353.3253273-13-suraj.kandpal@intel.com>
References: <20261209061353.3253273-1-suraj.kandpal@intel.com>
 <20261209061353.3253273-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:41:11 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/i915/pipelock: unlocked and stale tc->mode read in
  pipelock_tbt()
- [Medium] drm/i915/psr: late PR disable for pipelock leaves stale VSC
  SDP
- [Medium] drm/i915/pipelock: stale tbt_mode bypasses
  intel_dpll_compare_hw_state()
--

commit 396d330fee9fc3dd3de45729e390f4532b655d48
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Compute pipelock groups for DP tiled displays

This commit computes pipelock sync groups for tiled DP displays on platforms
with HAS_PIPELOCK(), checking tile compatibility and computing timing
generator start delays.  It also moves DP late config after group
computation so PSR, Panel Replay, and LOBF can be disabled on pipelocked
CRTCs.

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index ef8a12440733b..6059f1dfa46c2 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> +static bool pipelock_tbt(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_atomic_state *state =3D to_intel_atomic_state(crtc_state->=
uapi.state);
> +	struct intel_encoder *encoder =3D intel_get_crtc_new_encoder(state, crt=
c_state);
> +
> +	return intel_encoder_is_tc(encoder) &&
> +		intel_tc_port_in_tbt_alt_mode(enc_to_dig_port(encoder));
> +}

[Severity: High]
Can pipelock_tbt() read a stale or racing tc->mode during atomic_check?

intel_tc_port_in_tbt_alt_mode() reads tc->mode directly without holding
tc->lock or a TC link reference; intel_tc_port_get_link() does not reconnect
the PHY and pin tc->mode until intel_ddi_pre_pll_enable() at commit time.
On an idle Type-C port, intel_tc_port_disconnect_phy_work() (and
intel_tc_port_put_link() on modeset disable) resets tc->mode to
TC_PORT_DISCONNECTED even when a Thunderbolt sink is attached.

On a fresh enable from off where one tile is on an idle TBT port and the
other is on a native DP or DP-alt port, pipelock_tbt() returns false for
both.  Because dpll_hw_state is provisionally set to ICL_PORT_DPLL_MG_PHY on
fresh enables, both tiles enter the same pipelock group; at commit time,
intel_ddi_pre_pll_enable() switches the TBT tile to DPLL_ID_ICL_TBTPLL,
leaving pipelocked transcoders on mismatched PLL clock domains.

Similarly, enabling two TBT tiles when only one port is idle sees different
modes and spuriously refuses pipelock.

There is also a data race because intel_tc_port_disconnect_phy_work()
updates tc->mode under tc->lock without DRM modeset locks while
intel_atomic_check_config() runs intel_modeset_pipe_config_late() per CRTC:

CPU0 (atomic_check)                 kworker
intel_atomic_check_config()
  intel_modeset_pipe_config_late(A)
    pipelock_tbt() -> reads tc->mode
                                    intel_tc_port_disconnect_phy_work()
                                      mutex_lock(&tc->lock)
                                      tc_phy_disconnect()
                                        tc->mode =3D TC_PORT_DISCONNECTED
                                      mutex_unlock(&tc->lock)
  intel_modeset_pipe_config_late(B)
    pipelock_tbt() -> reads tc->mode  <-- data race, asymmetric group

If tc->mode changes between the two CRTC iterations, CRTC A and CRTC B
compute inconsistent sync_primary_transcoder and sync_secondaries_mask
assignments.

> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state=
1,
> +			       const struct intel_crtc_state *crtc_state2)
> +{
> +	struct intel_display *display =3D to_intel_display(crtc_state1);
> +
> +	return pipelock_tbt(crtc_state1) =3D=3D pipelock_tbt(crtc_state2) &&
> +		crtc_state1->pipe_bpp =3D=3D crtc_state2->pipe_bpp &&
> +		crtc_state1->set_context_latency =3D=3D crtc_state2->set_context_laten=
cy &&
> +		crtc_state1->vrr.enable =3D=3D crtc_state2->vrr.enable &&
> +		crtc_state1->vrr.vmin =3D=3D crtc_state2->vrr.vmin &&
> +		crtc_state1->vrr.vmax =3D=3D crtc_state2->vrr.vmax &&
> +		crtc_state1->vrr.flipline =3D=3D crtc_state2->vrr.flipline &&
> +		crtc_state1->vrr.guardband =3D=3D crtc_state2->vrr.guardband &&
> +		crtc_state1->infoframes.enable =3D=3D crtc_state2->infoframes.enable &&
> +		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
> +					    &crtc_state2->dpll_hw_state);
> +}

[Severity: Medium]
Does comparing crtc_state->dpll_hw_state here let a stale tbt_mode bypass
the PLL compatibility check?

In mtl_compute_tc_phy_dplls() and xe3plpd_compute_tc_phy_dplls(),
dpll_hw_state is provisionally populated with ICL_PORT_DPLL_DEFAULT
(tbt_mode =3D true) whenever old_crtc_state->intel_dpll was
DPLL_ID_ICL_TBTPLL, regardless of the new TC mode.  The actual active port
DPLL is not selected until icl_update_active_dpll() runs later.

When a CRTC previously driving a TBT port transitions in one atomic modeset
to a DP-alt or legacy C20 TC tile paired with a non-TC C10 DP tile (on
PTL/WCL once commit "drm/i915/display: Use pipelock & disable Port Sync PTL"
enables pipelock there), pipelock_tbt() returns false for both tiles, but
intel_cx0pll_compare_hw_state() returns true immediately on
a->tbt_mode || b->tbt_mode before checking a->use_c10 !=3D b->use_c10.
icl_update_active_dpll() then switches the TC tile to ICL_PORT_DPLL_MG_PHY,
committing a pipelock group across mismatched C10 and C20 PLLs.

When not in TBT mode, comparing icl_port_dplls[ICL_PORT_DPLL_MG_PHY].hw_sta=
te
for TC encoders against icl_port_dplls[ICL_PORT_DPLL_DEFAULT].hw_state for
non-TC encoders (and skipping the comparison when both tiles are in TBT
mode) would avoid relying on the provisional dpll_hw_state.

> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i=
915/display/intel_psr.c
> index d3c7d18feff46..483a4bd29d4b6 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c

[ ... ]

> @@ -4726,6 +4727,16 @@ void intel_psr_compute_config_late(struct intel_dp=
 *intel_dp,
>  	int vblank =3D intel_crtc_vblank_length(crtc_state);
>  	int wake_lines;
> =20
> +	if (intel_pipelock_enabled(crtc_state) &&
> +	    (crtc_state->has_psr || crtc_state->has_panel_replay)) {
> +		drm_dbg_kms(display->drm, "PSR condition failed: Tiled display with pi=
pelock\n");
> +		crtc_state->has_psr =3D false;
> +		crtc_state->has_panel_replay =3D false;
> +		crtc_state->has_sel_update =3D false;
> +		crtc_state->enable_psr2_su_region_et =3D false;
> +		crtc_state->enable_psr2_sel_fetch =3D false;
> +	}
> +

[Severity: Medium]
Does clearing has_panel_replay here leave stale Panel Replay VSC SDP state
enabled and transmitted to a Panel Replay-enabled sink?

intel_dp_compute_vsc_sdp() runs earlier in intel_dp_compute_config(), where
it sets DP_SDP_VSC in crtc_state->infoframes.enable and populates
crtc_state->infoframes.vsc with Panel Replay revision 0x6 (or 0x7 with
colorimetry).  Clearing has_psr and has_panel_replay in
intel_psr_compute_config_late() leaves both intact.

At modeset commit time, intel_ddi_pre_enable_dp() still calls
intel_psr_panel_replay_enable_sink() unconditionally, writing
DP_PANEL_REPLAY_ENABLE to the sink DPCD.  intel_dp_set_infoframes() then
calls intel_write_dp_sdp(), which sees DP_SDP_VSC still set and re-enables
VIDEO_DIP_ENABLE_VSC_HSW, transmitting Panel Replay VSC SDPs while source
Panel Replay is disabled.

In addition, because intel_pipelock_compatible() compares infoframes.enable
before intel_psr_compute_config_late() runs, any per-link condition that
disables Panel Replay on only one tile causes an infoframes.enable mismatch
and prevents pipelock grouping.

Disabling Panel Replay before VSC SDP computation (or recomputing the VSC
SDP after all CRTCs have been grouped so group symmetry is preserved) and
gating intel_psr_panel_replay_enable_sink() on crtc_state->has_panel_replay
would keep source and sink state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209061353.3253=
273-1-suraj.kandpal@intel.com?part=3D12
