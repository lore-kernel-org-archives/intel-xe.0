Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA300606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 05:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=In/u6Uwm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EE2710EC44;
	Thu, 10 Dec 2026 05:50:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDDCB10EC44;
 Thu, 10 Dec 2026 05:50:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B2A5A40244;
 Thu, 10 Dec 2026 05:50:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A6C91F0092B;
 Thu, 10 Dec 2026 05:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796881805;
 bh=xJQ8KTS3+nHvbHrplhHaN2tKc3FXEnhskgTw0OVJWnw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=In/u6Uwm8B3Hkx+YH8IYaCFUwfBC6LQPr8qhGFhAVdwbuVpYMLzq+lWz/iA81z2yp
 zqu+amJcocTZUlcqj3nqmCZuNg4d0thP3acHerwuhgfAwurp+jlwLAm30ScRo6pHtS
 22QmEnoE6MIMlL9fYQVtg/swQulZhDh3zOq3IDrEmHJFeQS3DAyNvzQfjtETZUMHlI
 5MkaRhtOHhEn72I9OsJjmvjH2c0Q59VUTF3FxhYOd+TAoxpLza88FsS5+Ro8AyYoB5
 Oskfz9r2b2PlzRxrPYRqp3aETBzuZFeUBTKiw5DqPbv8DFAxqaPmmMZxOWIEyEaDaO
 MA0tmojGZbK8Q==
Message-ID: <sashiko-outbox-260279@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210051705.3694851-13-suraj.kandpal@intel.com>
References: <20261210051705.3694851-1-suraj.kandpal@intel.com>
 <20261210051705.3694851-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 05:50:05 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/i915: intel_ddi_compute_config() connects idle TC PHY on
  TEST_ONLY checks
- [Medium] drm/i915/pipelock: stale TC mode in
  intel_tc_port_link_in_tbt_alt_mode()
- [Medium] drm/i915/pipelock: TOCTOU between cached tbt_alt_mode and
  live TC PLL
- [Medium] drm/i915/pipelock: intel_pipelock_compatible() ignores VSC
  colorimetry SDP
- [Medium] drm/i915/pipelock: non-modeset sibling CRTCs included in
  pipelock group
--

commit 7585eda0c76d0ef5775b82ec0fb91b6b0de40b00
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Compute pipelock groups for DP tiled displays

This commit computes pipelock sync groups for DP tiled displays on
HAS_PIPELOCK() platforms, checking tile compatibility including Type-C
TBT-alt mode and port PLL state, and disabling PSR, Panel Replay, and
LOBF for pipelocked CRTCs.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i=
915/display/intel_ddi.c
> index 393a3ed79160b..36aab8ff87df9 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c

[ ... ]

> @@ -4607,6 +4608,11 @@ static int intel_ddi_compute_config(struct intel_a=
tomic_state *state,
>  	if (ret)
>  		return ret;
> =20
> +	if (intel_pipelock_connector_possible(to_intel_connector(conn_state->co=
nnector)))
> +		pipe_config->pipelock.tbt_alt_mode =3D
> +			intel_tc_port_link_in_tbt_alt_mode(enc_to_dig_port(encoder),
> +							   pipe_config->lane_count);
> +
>  	if (display->platform.haswell && crtc->pipe =3D=3D PIPE_A &&
>  	    pipe_config->cpu_transcoder =3D=3D TRANSCODER_EDP)
>  		pipe_config->pfit.force_thru =3D

[Severity: Medium]
Can calling intel_tc_port_link_in_tbt_alt_mode() from
intel_ddi_compute_config() mutate live Type-C PHY and power state during
DRM_MODE_ATOMIC_TEST_ONLY or failed atomic checks?

When the port is idle (!tc->link_refcount), __intel_tc_port_lock() calls
intel_tc_port_update_mode() -> intel_tc_port_reset_mode(), which flushes
async display power work, blocks TC-cold, enables TCSS power, and takes
XELPDP_TC_PHY_OWNERSHIP.  intel_tc_port_unlock() then queues
disconnect_phy_work for 1000 ms, keeping the idle PHY display-owned and
TC-cold blocked for a second even though nothing was committed.

[ ... ]

> @@ -4699,9 +4705,18 @@ intel_ddi_port_sync_transcoder_mask(struct intel_a=
tomic_state *state,
>  		if (!crtcs_port_sync_compatible(ref_crtc_state,
>  						crtc_state))
>  			continue;
> +
> +		if (HAS_PIPELOCK(display) &&
> +		    (!intel_pipelock_possible(crtc_state, to_intel_connector(connector=
)) ||
> +		     !intel_pipelock_compatible(ref_crtc_state, crtc_state)))
> +			continue;
> +
>  		transcoder_mask |=3D BIT(crtc_state->cpu_transcoder);
>  	}

[Severity: Medium]
Can intel_ddi_port_sync_transcoder_mask() include a sibling tile CRTC
that is not undergoing a modeset (!intel_crtc_needs_modeset(crtc_state))?

If a sibling tile connector is already in the atomic state without
needing a modeset and a DP tunnel bandwidth reduction
(__intel_link_bw_reduce_bpp() -> intel_modeset_pipes_in_mask_early())
forces a modeset on only one tile after drm_atomic_helper_check_modeset()
has finished, the sibling skips both intel_modeset_pipe_config() and
intel_modeset_pipe_config_late().

Without running compute_config, pipelock.tbt_alt_mode on the sibling can
be stale or false (selecting the wrong icl_port_dplls[] slot in
pipelock_dpll_hw_state()), and including the sibling creates a one-sided
pipelock group where only the modesetting CRTC updates its sync group,
pipelock, and PSR/Panel Replay/LOBF state.  Should this loop skip CRTCs
that do not need a modeset (or force a modeset on the sibling tiles)?

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index ef8a12440733b..6edd26117b530 100644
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
> +
> +	/*
> +	 * TODO: DSC is enabled per tile, based on the bandwidth of its own
> +	 * link. Enable it on all the tiles if one of them needs it, instead
> +	 * of not locking tiles that differ.
> +	 */
> +	return crtc_state1->pipelock.tbt_alt_mode =3D=3D crtc_state2->pipelock.=
tbt_alt_mode &&
> +		crtc_state1->dsc.compression_enable =3D=3D crtc_state2->dsc.compressio=
n_enable &&
> +		crtc_state1->pipe_bpp =3D=3D crtc_state2->pipe_bpp &&
> +		crtc_state1->set_context_latency =3D=3D crtc_state2->set_context_laten=
cy &&
> +		crtc_state1->vrr.enable =3D=3D crtc_state2->vrr.enable &&
> +		crtc_state1->vrr.vmin =3D=3D crtc_state2->vrr.vmin &&
> +		crtc_state1->vrr.vmax =3D=3D crtc_state2->vrr.vmax &&
> +		crtc_state1->vrr.flipline =3D=3D crtc_state2->vrr.flipline &&
> +		crtc_state1->vrr.guardband =3D=3D crtc_state2->vrr.guardband &&
> +		(crtc_state1->infoframes.enable & infoframes_mask) =3D=3D
> +		(crtc_state2->infoframes.enable & infoframes_mask) &&
> +		intel_dpll_compare_hw_state(display, pipelock_dpll_hw_state(crtc_state=
1),
> +					    pipelock_dpll_hw_state(crtc_state2));
> +}

[Severity: Medium]
Does masking out DP_SDP_VSC here allow pipelocking tiles with mismatched
VSC colorimetry SDPs?

intel_dp_compute_config_late() clears and recomputes DP_SDP_VSC per tile
after Panel Replay is disabled, re-enabling it whenever
intel_dp_needs_vsc_colorimetry() is true (which depends on per-connector
conn_state->colorspace and intel_dp->colorimetry_support).  Group
compatibility is not re-checked afterward, so one tile can transmit a
colorimetry VSC SDP and set DP_MSA_MISC_COLOR_VSC_SDP while the other
does not, violating the same-SDP requirement documented in
DOC: Transcoder Pipelock.

> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i9=
15/display/intel_tc.c
> index f878494bcb388..a374829bf229f 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> @@ -1936,6 +1936,32 @@ void intel_tc_port_unlock(struct intel_digital_por=
t *dig_port)
>  	mutex_unlock(&tc->lock);
>  }
> =20
> +/**
> + * intel_tc_port_link_in_tbt_alt_mode - check if a link enabled on the p=
ort uses TBT-alt mode
> + * @dig_port: digital port
> + * @required_lanes: lanes the link needs
> + *
> + * Unlike intel_tc_port_in_tbt_alt_mode() this returns the mode a link e=
nabled
> + * now would use. An idle PHY gets connected in that mode, the same way =
as when
> + * enabling the link. With a link held, the PHY only switches to the tar=
get mode
> + * when the link gets re-enabled, so return the target mode then.
> + */
> +bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_p=
ort,
> +					int required_lanes)
> +{
> +	struct intel_tc_port *tc =3D to_tc_port(dig_port);
> +	enum tc_port_mode mode;
> +
> +	if (!intel_encoder_is_tc(&dig_port->base))
> +		return false;
> +
> +	__intel_tc_port_lock(tc, required_lanes);
> +	mode =3D tc->link_refcount ? tc_phy_get_target_mode(tc) : tc->mode;

[Severity: Medium]
Can intel_tc_port_link_in_tbt_alt_mode() predict DP-alt mode when the
commit-time intel_tc_port_get_link() will fall back to TC_PORT_TBT_ALT?

When tc->link_refcount is non-zero (for example, a port currently active
in TC_PORT_TBT_ALT where get_max_lane_count() returns 4),
tc_phy_get_target_mode(tc) only checks live HPD and ignores
required_lanes.  If the live DP-alt sink only supports 2 lanes while
compute_config picks 4 lanes, this returns false (DP-alt), but at commit
time intel_tc_port_get_link() fails tc_phy_verify_legacy_or_dp_alt_mode()
and tc_phy_connect() falls back to TC_PORT_TBT_ALT, leaving the tile on
the TBT PLL while its pipelocked partner runs off a native PHY PLL.

The same mismatch can happen when tc->link_refcount is 0 and the PHY is
still connected in TC_PORT_DP_ALT from an earlier 1-lane AUX lock, since
intel_tc_port_update_mode() skips lane verification when tc->mode already
matches the target mode.

> +	intel_tc_port_unlock(dig_port);
> +
> +	return mode =3D=3D TC_PORT_TBT_ALT;
> +}

[Severity: Medium]
Does releasing tc->lock without pinning tc->link_refcount leave a TOCTOU
race between caching pipelock.tbt_alt_mode and enabling the link?

CPU0 (atomic check / commit)          Type-C HPD / PHY event
intel_ddi_compute_config()
  intel_tc_port_link_in_tbt_alt_mode()
    __intel_tc_port_lock()
    intel_tc_port_unlock()
  pipelock.tbt_alt_mode =3D false
intel_ddi_compute_config_late()
  pipelock.enable =3D true
                                      DP-alt disconnect / TCSS fallback
intel_ddi_pre_pll_enable()
  intel_tc_port_get_link()
    tc_phy_connect() -> TC_PORT_TBT_ALT
  intel_ddi_update_active_dpll()      <-- switches tile to TBT PLL
intel_ddi_enable_transcoder_func()
  write TRANS_DDI_FUNC_CTL2           <-- GENLOCK_ENABLE on mismatched PLL

Because pipelock.enable is frozen during atomic check and
intel_ddi_update_active_dpll() switches the active DPLL from the live
Type-C mode at commit time, one tile can run off the TBT PLL while its
pipelocked partner runs off a PHY PLL, risking timing generator sync
failure or stalled secondary vblanks without being caught by
intel_tc_port_link_needs_reset() or state verification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210051705.3694=
851-1-suraj.kandpal@intel.com?part=3D12
