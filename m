Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AB0606A33F
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esuiAoZm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 904B511347E;
	Fri, 18 Dec 2026 08:46:45 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62B8E11347E;
 Fri, 18 Dec 2026 08:46:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4B1E7436FA;
 Fri, 18 Dec 2026 08:46:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116941F000E4;
 Fri, 18 Dec 2026 08:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583599;
 bh=dVElfgEsxfbZ9EiZQ4fVn81xd38R6NR9lmnz7D+cWEU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=esuiAoZmRc7bqhZ8ajE+EGtWuzV+uIuPVXj6OdhJr9oR+/u0HEp8+ZFW/WZtFdxAP
 jT7NZXc0sCLWPOqJC3VN3jm23n7A2QhV9gJgyPIvi5N4TWDNi0tkdFDbp4Pvssz5Nb
 bnZeKRrPVUx66BwD0Ghv0k2hr6Dj3YIay/oBNuLZQro6YLFix/XLgOJGNUUT7Gx3Ly
 Vy1WbRdb3inryQMGl9dDbfH5lHMB4GhlLWvvSpPkT62l/Ar/yE0SRcdZ7/FvUOBF+r
 WZ2g/8RtefGvaHLxlItNVdPlDHSknFd+4I7EebYoDz43g+TBETJdxifydrP23tTwFp
 g9YVYLAgoeShA==
Message-ID: <sashiko-outbox-277033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 14/18] drm/i915/pipelock: Allow pipelock on Type-C
 ports
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218082039.3337621-15-suraj.kandpal@intel.com>
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
 <20261218082039.3337621-15-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:46:38 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/pipelock: stale pipelock.tbt_alt_mode after
  icl_update_active_dpll()
- [Medium] drm/i915/pipelock: Type-C mode TOCTOU in
  intel_ddi_compute_config()
--

commit 34d7ecca57361350d2dcd1f4ac92d9aeb5b559cd
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Allow pipelock on Type-C ports

This commit enables pipelock on Type-C ports by recording each tile's
target TBT-alt mode during atomic check and comparing the corresponding
port PLL state when grouping tiles.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i=
915/display/intel_ddi.c
> index 218753c1cf38e..34108bd4add15 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4608,6 +4608,15 @@ static int intel_ddi_compute_config(struct intel_a=
tomic_state *state,
>  	if (ret)
>  		return ret;
> =20
> +	/*
> +	 * TODO: The Type-C mode is only checked at atomic check time, so if it
> +	 * changes before the link is enabled, the tiles could briefly end up
> +	 * on different PLLs.
> +	 */
> +	if (intel_pipelock_connector_possible(to_intel_connector(conn_state->co=
nnector)))
> +		pipe_config->pipelock.tbt_alt_mode =3D
> +			intel_tc_port_link_in_tbt_alt_mode(enc_to_dig_port(encoder));
> +
>  	if (display->platform.haswell && crtc->pipe =3D=3D PIPE_A &&
>  	    pipe_config->cpu_transcoder =3D=3D TRANSCODER_EDP)
>  		pipe_config->pfit.force_thru =3D

[Severity: Medium]
Can a Type-C mode change or PHY connect fallback between atomic check and
link enable leave tiles persistently pipelocked on different PLLs, rather
than only briefly?

intel_tc_port_link_in_tbt_alt_mode() releases tc->lock right after reading
live HPD status without pinning tc->mode.  At commit time,
intel_ddi_pre_pll_enable() -> intel_tc_port_get_link() -> tc_phy_connect()
can end up in a different mode, either from an HPD transition or by
silently falling back from TC_PORT_DP_ALT to TC_PORT_TBT_ALT on connect
failure.

intel_ddi_update_active_dpll() then switches the active DPLL to match
tc->mode without re-checking pipelock.tbt_alt_mode, and
intel_ddi_enable_transcoder_func() still programs GENLOCK_ENABLE across
transcoders on incompatible PLLs.  No recovery path fixes this:
__intel_tc_port_link_needs_reset() only resets active TC_PORT_DP_ALT links
whose target mode disagrees with tc->mode, and in the TC_PORT_TBT_ALT
fallback case intel_dp_schedule_fallback_link_training() sees
intel_tc_port_connected() return false and skips modeset retry.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index fddbc8f8dbc09..16d2f0d804c4d 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> @@ -142,6 +135,19 @@ bool intel_pipelock_possible(const struct intel_crtc=
_state *crtc_state,
>  	return true;
>  }
> =20
> +static const struct intel_dpll_hw_state *
> +pipelock_dpll_hw_state(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_atomic_state *state =3D to_intel_atomic_state(crtc_state->=
uapi.state);
> +	struct intel_encoder *encoder =3D intel_get_crtc_new_encoder(state, crt=
c_state);
> +	enum icl_port_dpll_id port_dpll_id =3D ICL_PORT_DPLL_DEFAULT;
> +
> +	if (intel_encoder_is_tc(encoder) && !crtc_state->pipelock.tbt_alt_mode)
> +		port_dpll_id =3D ICL_PORT_DPLL_MG_PHY;
> +
> +	return &crtc_state->icl_port_dplls[port_dpll_id].hw_state;
> +}

[Severity: Medium]
Can pipelock_dpll_hw_state() read the wrong icl_port_dplls[] slot when a
non-modesetting peer tile is in the atomic state?

pipelock.tbt_alt_mode is only populated in intel_ddi_compute_config().
When icl_update_active_dpll() switches a tile's active DPLL at commit time
(for example from DP-alt to TBT-alt), it updates crtc_state->intel_dpll
and dpll_hw_state without updating crtc_state->pipelock.tbt_alt_mode.

On a later atomic commit, __intel_link_bw_reduce_bpp() ->
intel_modeset_pipes_in_mask_early() can force a modeset on one tile after
drm_atomic_helper_check_modeset() without calling
intel_modeset_tile_group(), leaving a peer tile already in state without a
modeset.  intel_ddi_port_sync_transcoder_mask() then runs
intel_pipelock_compatible() on that peer, so pipelock_dpll_hw_state()
reads its inactive ICL_PORT_DPLL_MG_PHY slot instead of its active TBT
PLL, which can reject compatible TBT-alt tiles or pair a DP-alt tile with
a peer on the TBT PLL.

Updating crtc_state->pipelock.tbt_alt_mode in icl_update_active_dpll()
would keep it in sync with the active DPLL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082039.3337=
621-1-suraj.kandpal@intel.com?part=3D14
