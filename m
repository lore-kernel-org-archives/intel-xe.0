Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CBD606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 04:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UN9ztIWX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D684D10FD08;
	Thu, 10 Dec 2026 04:37:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79538112050;
 Thu, 10 Dec 2026 04:37:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9D2B660D52;
 Thu, 10 Dec 2026 04:37:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39ADF1F0092B;
 Thu, 10 Dec 2026 04:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796877437;
 bh=z/xBTkP35ZkqfQreJObEVRXoTYvqbCGb1mcVIytfN20=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UN9ztIWXEmZ5Sg1xV2B6sZ96PcrkApVT9j6fe2ucpNJEtENHECFURpylHVVA4nYQI
 w31zaYpzc7Pg3nJlzaIXqHglwle2DzUC57mgNLxvjUbAhPBTjWu7S3ZCPmn9hGL6Sg
 InymEBUSn/uma+l1mN9eur26zKJIz/7VyndirwwM1PAS9MUY0oaF6/1ph1My7awMQ0
 W5+UTcJtWxCkMyDmt5tVGWHtiVGjb/jUw4ciQOohr9xsTsvvvjB7xvuGXP8XDE86iv
 TJ2EoAjpcvxxhnbbmenagT9ZHlkep2swexFkV9C6lIwzgBMVyHOiLbRdCoJBwUsu3i
 fY7cLj7nYDm2g==
Message-ID: <sashiko-outbox-260187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210040711.3662842-13-suraj.kandpal@intel.com>
References: <20261210040711.3662842-1-suraj.kandpal@intel.com>
 <20261210040711.3662842-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:37:16 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/i915/pipelock: stale TC mode in
  intel_tc_port_link_in_tbt_alt_mode()
- [Medium] drm/i915/pipelock: stale TC mode check in
  intel_ddi_compute_config()
- [Medium] drm/i915/pipelock: intel_pipelock_compatible() ignores VSC
  colorimetry SDP
- [Medium] drm/i915/pipelock: missing DSC/PPS check in
  intel_pipelock_compatible()
- [Medium] drm/i915/pipelock: provisional tbt_mode breaks
  intel_pipelock_compatible()
--

commit 51a23184b260a7e6e69c1eb473f20d8423ccc74f
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Compute pipelock groups for DP tiled displays

This patch computes transcoder pipelock groups for DP tiled displays on
platforms with HAS_PIPELOCK(), checking tile compatibility, recording each
tile's Type-C TBT-alt mode, and disabling PSR, Panel Replay and LOBF for
pipelocked transcoders.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i=
915/display/intel_ddi.c
> index 393a3ed79160b..e238438eaae95 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c

[ ... ]

> @@ -4607,6 +4608,10 @@ static int intel_ddi_compute_config(struct intel_a=
tomic_state *state,
>  	if (ret)
>  		return ret;
> =20
> +	if (intel_pipelock_connector_possible(to_intel_connector(conn_state->co=
nnector)))
> +		pipe_config->pipelock.tbt_alt_mode =3D
> +			intel_tc_port_link_in_tbt_alt_mode(enc_to_dig_port(encoder));

[Severity: Medium]
Can pipelock.tbt_alt_mode go stale between atomic check and commit, leaving
pipelocked tiles on mismatched PLLs?

CPU0 (atomic check)                   kworker (nonblocking commit)
intel_ddi_compute_config()
  intel_tc_port_link_in_tbt_alt_mode()
    intel_tc_port_lock()  (DP-alt)
    intel_tc_port_unlock()
  pipelock.tbt_alt_mode =3D false
(TC HPD switches to TBT-alt)
                                      intel_ddi_pre_pll_enable()
                                        intel_tc_port_get_link()  (TBT-alt)
                                        intel_ddi_update_active_dpll()
                                          <-- switches to TBT PLL

Because intel_tc_port_link_in_tbt_alt_mode() releases tc->lock without
taking a link reference, tc->mode can change before
intel_ddi_pre_pll_enable() acquires the link and icl_update_active_dpll()
selects the active DPLL.

Since intel_cx0pll_compare_hw_state() and
intel_lt_phy_pll_compare_hw_state() return true whenever either state has
tbt_mode set, pipelock.tbt_alt_mode is the only guard against mixing TBT
and native PHY PLLs.  A mismatch violates the same-PLL pipelock
requirement and can stall vblank interrupts on the secondary tile.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index ef8a12440733b..94a054dbcdfbc 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state=
1,
> +			       const struct intel_crtc_state *crtc_state2)
> +{
> +	struct intel_display *display =3D to_intel_display(crtc_state1);
> +	/* The VSC SDP is recomputed after panel replay is turned off. */
> +	u32 infoframes_mask =3D ~intel_hdmi_infoframe_enable(DP_SDP_VSC);

[Severity: Medium]
Should intel_pipelock_compatible() still check whether VSC colorimetry SDP
will remain enabled when masking out DP_SDP_VSC?

After intel_ddi_compute_config_late() forms the pipelock group and disables
PSR/Panel Replay, intel_dp_compute_config_late() calls
intel_dp_compute_vsc_sdp(), which re-enables DP_SDP_VSC whenever
intel_dp_needs_vsc_colorimetry() is true.  Because that depends on
per-connector conn_state->colorspace and intel_dp->colorimetry_support, one
tile can transmit a VSC colorimetry SDP while its sibling does not.

If pipelock requires identical SDPs across the group as documented in
intel_pipelock.c, VSC colorimetry state should be compared too.  If only
SDP transmission lines need to match, only DP_SDP_ADAPTIVE_SYNC affects
them in intel_dip_cmn_sdp_tl_compute_config_late().

[ ... ]

> +		(crtc_state1->infoframes.enable & infoframes_mask) =3D=3D
> +		(crtc_state2->infoframes.enable & infoframes_mask) &&

[Severity: Medium]
Does comparing infoframes.enable miss asymmetric DSC and DP_SDP_PPS
transmission?

DP_SDP_PPS is not in infoframe_type_to_idx[], so infoframes.enable never
tracks it; intel_dsc_dp_pps_write() enables VDIP_ENABLE_PPS solely from
crtc_state->dsc.compression_enable, which also enables
TRANSCONF_PIXEL_COUNT_SCALING_X4 in intel_enable_transcoder().

On UHBR links, a compressed and an uncompressed tile can still produce
identical pipe_bpp and dp_m_n whenever drm_dp_link_symbol_cycles() matches
(for example under asymmetric DP tunnel bandwidth), grouping tiles with
mismatched PPS SDPs and transcoder scaling.  Comparing
dsc.compression_enable and fec_enable here would prevent that.

> +		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
> +					    &crtc_state2->dpll_hw_state);
> +}

[Severity: Medium]
Can a provisional tbt_mode in dpll_hw_state let incompatible C10 and C20
tiles match here on PTL and WCL (once pipelock is enabled there in commit
"drm/i915/display: Use pipelock & disable Port Sync PTL")?

When intel_pipelock_compatible() runs, icl_update_active_dpll() has not
updated the active port DPLL yet.  If a DP-alt or legacy Type-C tile's CRTC
previously used DPLL_ID_ICL_TBTPLL, mtl_compute_tc_phy_dplls()
provisionally loads ICL_PORT_DPLL_DEFAULT (tbt_mode =3D true) into
dpll_hw_state even though pipelock.tbt_alt_mode is false.

intel_cx0pll_compare_hw_state() returns true on a->tbt_mode || b->tbt_mode
before checking use_c10, so a C10 external DP tile and a stale-TBT C20 tile
match.  In a 3-tile setup with a C10 tile, a clean C20 tile, and a
stale-TBT C20 tile, this breaks transitivity so two primaries claim the
same secondary in sync_secondaries_mask, failing intel_pipe_config_compare()
(and computing mismatched guardbands after commit "drm/i915/pipelock:
Equalize the guardband across a pipelock group").

When !tbt_alt_mode, comparing the non-TBT port PHY PLL state directly
(ICL_PORT_DPLL_MG_PHY for TC encoders and ICL_PORT_DPLL_DEFAULT for non-TC
encoders) avoids the provisional tbt_mode wildcard.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i9=
15/display/intel_tc.c
> index f878494bcb388..2d1a3b07f9d2e 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> @@ -1701,6 +1701,27 @@ void intel_tc_port_sanitize_mode(struct intel_digi=
tal_port *dig_port,
>  	mutex_unlock(&tc->lock);
>  }
> =20
> +/**
> + * intel_tc_port_link_in_tbt_alt_mode - check if a link on the port uses=
 TBT-alt mode
> + * @dig_port: digital port
> + *
> + * Unlike intel_tc_port_in_tbt_alt_mode() this also works for a port wit=
hout an
> + * enabled link, as the PHY gets connected first in the mode a link woul=
d use.
> + */
> +bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_p=
ort)
> +{
> +	bool tbt_alt;
> +
> +	if (!intel_encoder_is_tc(&dig_port->base))
> +		return false;
> +
> +	intel_tc_port_lock(dig_port);
> +	tbt_alt =3D intel_tc_port_in_tbt_alt_mode(dig_port);
> +	intel_tc_port_unlock(dig_port);
> +
> +	return tbt_alt;
> +}

[Severity: Medium]
Will intel_tc_port_link_in_tbt_alt_mode() return a stale mode when the
Type-C port already has an active link?

intel_tc_port_lock() calls __intel_tc_port_lock(tc, 1), which skips
intel_tc_port_update_mode() whenever tc->link_refcount is non-zero.  During
a full modeset on an active port, tc->link_refcount is not dropped until
intel_ddi_post_pll_disable() runs at commit time.

If one of two active DP-alt tiles disconnects or switches to TBT-alt,
intel_tc_port_link_reset_work() submits reset_link_commit() while
tc->link_refcount is still 1.  Atomic check reads the stale TC_PORT_DP_ALT
mode and groups both tiles, then commit disconnects the PHY and
intel_ddi_pre_pll_enable() reconnects that tile in TC_PORT_TBT_ALT on
DPLL_ID_ICL_TBTPLL while its sibling stays on its port PHY PLL.

In addition, intel_tc_port_lock() passes required_lanes =3D 1 instead of
pipe_config->lane_count; on an idle port with fewer available lanes than
lane_count, this reports DP-alt during check while intel_tc_port_get_link()
falls back to TBT-alt at commit time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210040711.3662=
842-1-suraj.kandpal@intel.com?part=3D12
