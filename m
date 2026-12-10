Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA106606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 07:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJdbV5XQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8320210EC44;
	Thu, 10 Dec 2026 07:14:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43E3B10EC44;
 Thu, 10 Dec 2026 07:14:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F29014191A;
 Thu, 10 Dec 2026 07:14:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B76591F0092B;
 Thu, 10 Dec 2026 07:14:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796886858;
 bh=/VuBe9XagSH97xef/oT3c9coeZSXLc2JZsSI4wDNK0Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bJdbV5XQ7ds5CDCC2nV3hl2Nj34KjR2itXTk/+jVdBsjSrNL14v+eqyUYmhmVpnFY
 4Vke5hx8pyEyzS1Bl+L7wJtOFoYwFZQ8H8SDkqoSLTjVqa0+j8FHHu7zIXrvScFkpM
 WZcVXO8/v9n57d4LCz2jjBjGEmgmm7ku8Avkz3ZQH0U8WfjCTC8r87jXU9To8zIKtT
 UcnEboyM3A4TibAsEfdU9LYyUx5WG6+BElE+3Wu60faA1U9OwhynjGRIXnwCLr55so
 gTU11l43a3KjtNJpVX8Tc9aRMd+peeHEcuTUlz0IA4YZWeAceJiWgX6Ogok3YCwBHS
 ajUdpu0Zuk05A==
Message-ID: <sashiko-outbox-260387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210064158.3725998-13-suraj.kandpal@intel.com>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
 <20261210064158.3725998-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:14:18 +0000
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
- [Medium] drm/i915: intel_ddi_compute_config() connects idle TC PHY in
  atomic check
- [Medium] drm/i915/pipelock: non-modeset sibling CRTCs included in sync
  group
- [Medium] drm/i915/tc: intel_tc_port_link_in_tbt_alt_mode() ignores
  lane fallback
- [Medium] drm/i915/pipelock: stale TC mode race in
  intel_tc_port_link_in_tbt_alt_mode()
--

commit 68016713355e1177779da7010b22956b0a17c90f
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Compute pipelock groups for DP tiled displays

This commit computes pipelock sync groups for DP tiled displays on
platforms with HAS_PIPELOCK(), checking Type-C TBT-alt mode and port PLL
compatibility across tiles and disabling PSR, panel replay, and LOBF on
pipelocked transcoders.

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

[Severity: Medium]
Should intel_ddi_compute_config() connect an idle Type-C PHY during
atomic check?

When a tiled DP connector on an idle Type-C port is checked via
DRM_MODE_ATOMIC_TEST_ONLY or a commit that fails later,
intel_tc_port_link_in_tbt_alt_mode() -> __intel_tc_port_lock() ->
intel_tc_port_reset_mode() flushes async display power work, blocks
TC-cold, enables TCSS power, claims XELPDP_TC_PHY_OWNERSHIP, and updates
tc->mode and pin configuration.  intel_tc_port_unlock() then queues
disconnect_phy_work for 1000 ms, leaving the idle PHY display-owned and
TC-cold blocked even though nothing was committed.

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
that is not undergoing a modeset?

If one tile shares a DP tunnel group with another connector,
__intel_link_bw_reduce_bpp() -> intel_modeset_pipes_in_mask_early() can
force a modeset on that tile alone after drm_atomic_helper_check_modeset()
completes, without pulling in the sibling tile via
intel_modeset_tile_group().  Because the non-modeset sibling skips
intel_modeset_pipe_config() and intel_modeset_pipe_config_late(), only
the modesetting CRTC updates its sync group, pipelock, and PSR/LOBF
state, producing a one-sided pipelock group (triggering a state-check
warning on sync_secondaries_mask or genlocking to a primary that still
has PSR/LOBF enabled and sync_secondaries_mask =3D=3D 0).

In addition, pipelock.tbt_alt_mode is never read out in get_config, so a
non-modeset sibling whose last modeset ran before has_tile was set has a
stale false value and pipelock_dpll_hw_state() compares the wrong
icl_port_dplls[] slot.

[ ... ]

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
Does the tc->link_refcount branch miss DP-alt lane-count fallback to
TC_PORT_TBT_ALT?

When a link is active (tc->link_refcount > 0), tc_phy_get_target_mode()
only inspects live HPD and ignores required_lanes.  If an active 4-lane
Type-C port is replugged or renegotiated to a 2-lane DP-alt sink (Pin
Assignment D) while cached link caps still allow 4 lanes, atomic check
sees DP-alt live HPD and enables pipelock assuming the PHY PLL.  During
commit, intel_ddi_post_pll_disable() -> intel_tc_port_put_link()
disconnects the PHY, and intel_ddi_pre_pll_enable() ->
intel_tc_port_get_link(dig_port, 4) -> tc_phy_connect() fails the lane
check and falls back to TC_PORT_TBT_ALT, leaving GENLOCK_ENABLE
programmed across a TBT PLL tile and a PHY PLL partner.

> +	intel_tc_port_unlock(dig_port);
> +
> +	return mode =3D=3D TC_PORT_TBT_ALT;
> +}

[Severity: Medium]
Can the Type-C port mode change between intel_tc_port_unlock() in atomic
check and intel_ddi_pre_pll_enable() during commit?

pipelock.enable is frozen in atomic check, while Type-C DPLL selection
remains live in commit via icl_update_active_dpll().  Because
intel_tc_port_link_in_tbt_alt_mode() drops tc->lock without pinning
tc->link_refcount, a Type-C mode change or TCSS connect fallback before
enable switches the active DPLL without re-checking pipelock:

modeset / commit_work                 kworker / firmware
intel_ddi_compute_config()
  intel_tc_port_link_in_tbt_alt_mode()
    __intel_tc_port_lock() -> DP-alt
    intel_tc_port_unlock()
intel_ddi_compute_config_late()
  pipelock.enable =3D true
                                      HPD / TCSS changes (e.g.
                                      firmware updates HPD after
                                      another port disconnects)
intel_ddi_pre_pll_enable()
  intel_tc_port_get_link()
    tc_phy_connect() -> TBT-alt
  icl_update_active_dpll() -> TBT PLL
intel_ddi_enable_transcoder_func()
  writes GENLOCK_ENABLE               <-- mismatched PLLs

Programming GENLOCK_ENABLE across tiles on different PLLs violates the
same-PLL requirement and can stall secondary vblanks and flip_done
waits, with no recovery from __intel_tc_port_link_needs_reset() when a
port falls back to TC_PORT_TBT_ALT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210064158.3725=
998-1-suraj.kandpal@intel.com?part=3D12
