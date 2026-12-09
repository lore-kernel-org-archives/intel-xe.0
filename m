Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998D0606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:52:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgsTTXbO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6302D112174;
	Wed,  9 Dec 2026 10:52:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50690112175;
 Wed,  9 Dec 2026 10:52:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C73A3618F7;
 Wed,  9 Dec 2026 10:52:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 628C71F0092B;
 Wed,  9 Dec 2026 10:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796813538;
 bh=8fB/BKj0qTq/uSY+jYHIsJGK3tTYLYazoH9Z2CWu55Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=dgsTTXbOH8G6iK7cE2lGpQL07KBGvAIDmrtYyByzETPk9Fc9A6A+7Dnc8mzodnOCj
 ak5RwkrGQh9MXf3LFouj/G94T03gxQI0LXD1afEbEWe5yAir4tVL1+zUAmKLPfuCVY
 LD5HphS3syp7MYkxtqjvySjJyDhBfGgRuxM5g7NbSdqViKZo6ScoCu41PSygaaFVpP
 Vbn1/zSg5KnXBzjuw0OOgXZphZBFeTDMypErp7erdeOrkHMQNWM4gOhywY/Yf65bzw
 d1i+oYkSSiyAzEX+VJ4UT9pA/ADk8Wek4BlmaResj92FPdo6xwYcSHZdO65qqPTRhY
 GDjO/Z4YVFZpA==
Message-ID: <sashiko-outbox-258553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209090645.3316236-13-suraj.kandpal@intel.com>
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
 <20261209090645.3316236-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:52:18 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/i915/pipelock: intel_pipelock_compatible() ignores VSC
  colorimetry SDP
- [Medium] drm/i915/pipelock: missing DSC/PPS check in
  intel_pipelock_compatible()
- [Medium] drm/i915/pipelock: provisional tbt_mode breaks
  intel_pipelock_compatible()
- [Medium] drm/i915/pipelock: intel_pipelock_compatible() misses TBT PLL
  mismatch
--

commit 1f3f9b4154a0b5864bbfa8dcffdc59d784e8b6fa
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Compute pipelock groups for DP tiled displays

This commit computes pipelock synchronization groups and timing generator
start delays for DP tiled displays, checks pipelock compatibility across
tiles, and disables PSR, panel replay, and LOBF for pipelocked CRTCs.

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index ef8a12440733b..5284727d1fd2c 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> @@ -63,3 +75,98 @@ bool intel_pipelock_connector_possible(const struct in=
tel_connector *connector)

[ ... ]

> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state=
1,
> +			       const struct intel_crtc_state *crtc_state2)
> +{
> +	struct intel_display *display =3D to_intel_display(crtc_state1);
> +	/* The VSC SDP is recomputed after panel replay is turned off. */
> +	u32 infoframes_mask =3D ~intel_hdmi_infoframe_enable(DP_SDP_VSC);

[Severity: Medium]
Can masking out DP_SDP_VSC here let two pipelocked tiles end up with
mismatched colorimetry VSC SDPs?

After intel_dp_compute_config_late() disables panel replay and calls
intel_dp_compute_vsc_sdp(), DP_SDP_VSC is re-enabled whenever
intel_dp_needs_vsc_colorimetry() is true.  If one tile connector requests a
colorspace such as DRM_MODE_COLORIMETRY_BT2020_RGB while another tile in the
same group does not, one transcoder transmits a colorimetry VSC SDP and the
other does not without re-checking group compatibility, violating the
pipelock requirement that all locked tiles send identical SDPs.

> +
> +	/*
> +	 * TODO: A tile on a TBT-alt port runs off the TBT PLL, a tile on a
> +	 * DP-alt or native port off its own port PLL. The Type-C mode is only
> +	 * known at commit time, so a group mixing such tiles isn't caught here.
> +	 */

[Severity: Medium]
Does leaving mixed TBT-alt and port-PLL tiles unguarded still allow broken
pipelock groups, even when a tile is already active in TBT-alt mode?

On an initial modeset from off, intel_ddi_pre_pll_enable() switches a TBT-a=
lt
tile to DPLL_ID_ICL_TBTPLL at commit time after atomic check has already
grouped it with a port-PLL tile, which violates the same-PLL requirement and
can leave the secondary waiting for sync with vblank timeouts.

Even when a Type-C tile is already active in TBT-alt mode, both
intel_lt_phy_pll_compare_hw_state() and intel_cx0pll_compare_hw_state()
return true whenever a->tbt_mode || b->tbt_mode.  That lets an active TBT
tile match a native or DP-alt tile, and on PTL (once commit
"drm/i915/display: Use pipelock & disable Port Sync PTL" enables pipelock
there) the non-transitive wildcard can assign a secondary transcoder as
another secondary's primary in a 3-tile group, triggering drm_WARN_ON() in
intel_ddi_read_transcoder_port_sync_config().

> +	return crtc_state1->pipe_bpp =3D=3D crtc_state2->pipe_bpp &&
> +		crtc_state1->set_context_latency =3D=3D crtc_state2->set_context_laten=
cy &&
> +		crtc_state1->vrr.enable =3D=3D crtc_state2->vrr.enable &&
> +		crtc_state1->vrr.vmin =3D=3D crtc_state2->vrr.vmin &&
> +		crtc_state1->vrr.vmax =3D=3D crtc_state2->vrr.vmax &&
> +		crtc_state1->vrr.flipline =3D=3D crtc_state2->vrr.flipline &&
> +		crtc_state1->vrr.guardband =3D=3D crtc_state2->vrr.guardband &&
> +		(crtc_state1->infoframes.enable & infoframes_mask) =3D=3D
> +		(crtc_state2->infoframes.enable & infoframes_mask) &&

[Severity: Medium]
Should intel_pipelock_compatible() also check dsc.compression_enable and
fec_enable?

DP_SDP_PPS is not in infoframe_type_to_idx[], so infoframes.enable does not
reflect PPS SDP transmission; intel_dsc_dp_pps_write() enables it directly
from crtc_state->dsc.compression_enable.  On UHBR links, bpp_x16 cancels out
in drm_dp_bw_overhead() when symbol_cycles matches between compressed and
uncompressed streams, so two tiles with asymmetric DSC (for example under
asymmetric DP tunnel bandwidth limits) can produce identical pipe_bpp and
dp_m_n and still be grouped with mismatched PPS SDPs.

> +		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
> +					    &crtc_state2->dpll_hw_state);

[Severity: Medium]
Can a stale tbt_mode in crtc_state->dpll_hw_state bypass the C10 vs C20 PLL
check even when no tile is in TBT-alt mode?

Before icl_update_active_dpll() runs, mtl_compute_tc_phy_dplls()
provisionally loads ICL_PORT_DPLL_DEFAULT (tbt_mode =3D true) into
crtc_state->dpll_hw_state whenever old_crtc_state used DPLL_ID_ICL_TBTPLL,
even if the Type-C port is now in DP-alt or legacy mode.
intel_cx0pll_compare_hw_state() then returns true on a->tbt_mode ||
b->tbt_mode before checking use_c10 !=3D use_c10:

drivers/gpu/drm/i915/display/intel_cx0_phy.c:intel_cx0pll_compare_hw_state(=
) {
	if (a->tbt_mode || b->tbt_mode)
		return true;

	if (a->use_c10 !=3D b->use_c10)
		return false;
	...
}

On PTL/WCL, this lets a native C10 tile group with a DP-alt/legacy C20 tile,
and in a 3-tile group mixing C10, non-TBT C20, and stale-TBT C20 tiles it
breaks transitivity so two primaries claim the same secondary, failing
PIPE_CONF_CHECK_X(sync_secondaries_mask).  Comparing the non-TBT port PHY
PLL state directly (icl_port_dplls[ICL_PORT_DPLL_MG_PHY].hw_state for TC
encoders and ICL_PORT_DPLL_DEFAULT for non-TC) avoids the stale tbt_mode
wildcard.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209090645.3316=
236-1-suraj.kandpal@intel.com?part=3D12
