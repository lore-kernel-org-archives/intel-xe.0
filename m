Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 976B5606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 03:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZc6+daP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EA0710E109;
	Wed,  9 Dec 2026 03:19:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2E3D10E109;
 Wed,  9 Dec 2026 03:19:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F24D460229;
 Wed,  9 Dec 2026 03:19:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8690B1F00936;
 Wed,  9 Dec 2026 03:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796786391;
 bh=gxfMqkBQFRJAyAmebLXl5XCZWhubIXyR5ujyGBScjBY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VZc6+daPAfbDg44UrHDoXUJYhXuLsE1sSy/OEAv14S8RXGcN2UC37ijfAqTtFoFXY
 SIeqrQ2C0NgVfd1wvgd8/zmYRcufGiJuVSIhzeaLFIGRtzgxD59QIWK8Hj1AIfWkA1
 vuYntsq1ANT58bctht08HEWqufgCUaQbSNwyOdvvNvFPmMtSqGh9XD+A113hPmgH4W
 RG26oeZjWYXdVS7RzhELQ9LkCWThACCnElM5Ml9Jk7cuG2DVVTIlgGnSyVR5Oy6Bsf
 cNwmj4K4PjGsjjJlt660dWcWSr3yu6bUdguccfM/+GtbE813Eiuj4OaAhe1payu45S
 8iUeogSjjeDGg==
Message-ID: <sashiko-outbox-257968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209025429.2998691-13-suraj.kandpal@intel.com>
References: <20261209025429.2998691-1-suraj.kandpal@intel.com>
 <20261209025429.2998691-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:19:51 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/pipelock: intel_pipelock_compatible() misses TBT PLL
  mismatch
- [Medium] drm/i915/psr: disabling Panel Replay for pipelock leaves
  stale VSC SDP
--

commit f252aacc1171d1325b2dfd09f3dee7b224e24e44
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Compute pipelock groups for DP tiled displays

This commit enables pipelock sync group computation for tiled DP displays on
platforms with HAS_PIPELOCK(), adding compatibility checks and timing
generator start delay calculation.  It also moves DP late config after sync
group computation so PSR, Panel Replay, and LOBF can be disabled for
pipelocked CRTCs.

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 51dca712c04aa..f584a5996f558 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state=
1,
> +			       const struct intel_crtc_state *crtc_state2)
> +{
> +	struct intel_display *display =3D to_intel_display(crtc_state1);
> +
> +	return crtc_state1->pipe_bpp =3D=3D crtc_state2->pipe_bpp &&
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

[Severity: High]
Can intel_dpll_compare_hw_state() miss a Thunderbolt vs native/DP-alt PLL
mismatch between tiles?

On Xe3p_LPD, xe3plpd_compare_hw_state() delegates to
intel_lt_phy_pll_compare_hw_state(), which treats tbt_mode as a wildcard:

drivers/gpu/drm/i915/display/intel_lt_phy.c:intel_lt_phy_pll_compare_hw_sta=
te() {
	if (a->tbt_mode || b->tbt_mode)
		return true;
    ...
}

Comparing a TBT-mode tile against a native or DP-alt LT PHY tile therefore
returns true and places them in the same pipelock group despite using
different PLLs, risking timing generator lock failure or vblank timeouts.

With three or more tiles where a TBT tile matches two incompatible non-TBT
tiles, this wildcard also breaks transitivity and produces asymmetric
sync_primary_transcoder and sync_secondaries_mask assignments.

In addition, intel_pipelock_compatible() runs before
intel_ddi_update_active_dpll() selects the live Type-C DPLL at commit time.
On an initial modeset from off, xe3plpd_compute_tc_phy_dplls() provisionally
loads ICL_PORT_DPLL_MG_PHY, so a TBT tile joins the group before switching.

[ ... ]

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
>  	if (intel_psr_needs_alpm_aux_less(intel_dp, crtc_state))

[Severity: Medium]
Does disabling Panel Replay here leave stale VSC SDP state in
crtc_state->infoframes?

On a DP 2.0 Panel Replay-capable tiled display, intel_dp_compute_vsc_sdp()
already set DP_SDP_VSC in crtc_state->infoframes.enable with Panel Replay
VSC revision 0x6 (or 0x7 with colorimetry).  Without clearing or recomputing
it, intel_dp_set_infoframes() still enables VIDEO_DIP_ENABLE_VSC_HSW.

Immediately afterward, intel_dp_sdp_compute_config_late() still enforces VSC
SDP guardband lines for the stale DP_SDP_VSC bit and can spuriously reject
valid modes with -EINVAL.

Because intel_pipelock_compatible() compares infoframes.enable before this
runs, Panel Replay enabled on only one tile blocks pipelock over a VSC SDP
that would be disabled anyway.  Clearing infoframes.enable here would also
mutate one CRTC before the next CRTC checks intel_pipelock_compatible().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209025429.2998=
691-1-suraj.kandpal@intel.com?part=3D12
