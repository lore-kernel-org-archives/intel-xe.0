Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FF7606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 05:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kN2iJkPb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E39D10E1E3;
	Mon, 14 Dec 2026 05:33:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A79F10E2EB;
 Mon, 14 Dec 2026 05:33:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 295D04186A;
 Mon, 14 Dec 2026 05:33:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E023B1F00936;
 Mon, 14 Dec 2026 05:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797226390;
 bh=mkS/zCuSOmDCyi2m1JwqQQ9VtbbhFQlZqVdwelgHxYk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kN2iJkPbkD57Nox1MJaudEtJ1U+3PInqrIAKG3lem6NuCvWMAtazg0vvg7GBdUzsl
 057yPAa0EWjEx/mh99XCpLJ4Jv7zLquU2i9/M8cw2adcs9xCNe0GKRo2T41iyHLHN6
 ZEon9ON1fmxdzxG+kkrinkhPKCDBUuNf0DwLpjDtyUWwQkMifY4GatolxoxueMCMAl
 6TfDOodevCT+UZDpJPcxA/ck9CSE5zDk8VQV2VobJUgz3MjRAYz8igc2612XE91COS
 5LXz4DQETrq4VDdTnkSlSjbYTpvUBBy1bR6U9ocy6bOjmqRO3n5u21Np+EN5VfeP7L
 1TBlGTLkw/JeA==
Message-ID: <sashiko-outbox-267846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 13/18] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214050503.1231136-14-suraj.kandpal@intel.com>
References: <20261214050503.1231136-1-suraj.kandpal@intel.com>
 <20261214050503.1231136-14-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 05:33:09 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915: one-shot pipelock allows LRR fastsets that break
  tile sync
- [Medium] drm/i915/pipelock: non-modeset sibling tiles desync pipelock
  groups
--

commit a678fc1b4243852607552500acb57498559cf4c4
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Compute pipelock groups for DP tiled displays

This commit enables pipelock sync group computation for tiled DP displays
in intel_ddi_port_sync_transcoder_mask() and intel_ddi_compute_config_late(=
),
and adds helpers in intel_pipelock.c to check tile compatibility and compute
the timing generator start delay and per-frame sync mode.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i=
915/display/intel_ddi.c
> index a4831f2d5f161..8fdfea85f5ceb 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c

[ ... ]

> @@ -4677,7 +4678,7 @@ intel_ddi_port_sync_transcoder_mask(struct intel_at=
omic_state *state,
>  	 * From, xe3lpd onwards we have defeatured this with reference to
>  	 * Wa_16024710867
>  	 */
> -	if (!HAS_PORT_SYNC(display))
> +	if (!HAS_PORT_SYNC(display) && !HAS_PIPELOCK(display))
>  		return 0;
> =20
>  	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
> @@ -4699,9 +4700,18 @@ intel_ddi_port_sync_transcoder_mask(struct intel_a=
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
Can a non-modesetting sibling tile end up desynchronized from its pipelock
group here?

When a DP tiled display uses DP tunneling, __intel_link_bw_reduce_bpp() can
force a modeset on a single tile pipe via intel_modeset_pipes_in_mask_early=
()
without pulling in the sibling tile or its connector.  If the two tiles are
already pipelocked and Pipe A drops out of the sync group at a lower bpp,
Pipe B skips intel_modeset_pipe_config_late() and keeps its stale
sync_primary_transcoder.  Later in intel_atomic_check(), Pipe B is flagged
for a modeset without its connector in the atomic state, so
hsw_crtc_get_dpll() -> intel_get_crtc_new_encoder() returns NULL and
mtl_get_dplls() -> intel_encoder_is_tc() hits a NULL pointer dereference.

Similarly, if a non-modesetting sibling's connector is in the atomic state
(for instance via intel_dp_tunnel_atomic_add_group_state()),
intel_ddi_port_sync_transcoder_mask() still includes it in transcoder_mask
even though intel_atomic_check_config() skips recomputing its pipelock, sync
mask, and PSR/Panel Replay/LOBF state, leaving the tiles out of sync and
triggering a state readout mismatch on sync_secondaries_mask.

Should intel_modeset_pipes_in_mask_early() pull in sibling tile CRTCs and
connectors, or should intel_ddi_port_sync_transcoder_mask() skip
non-modesetting CRTCs?

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 4f8facffc0605..a2d5394e22508 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> +	if (crtc_state->vrr.enable && !pipelock_per_frame_sync(crtc_state)) {
> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock, start delay too long for VRR\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}

[ ... ]

> +void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
> +{
> +	if (crtc_state->sync_primary_transcoder =3D=3D INVALID_TRANSCODER)
> +		return;
> +
> +	crtc_state->pipelock.enable =3D true;
> +	crtc_state->pipelock.tg_start_delay =3D pipelock_tg_start_delay(crtc_st=
ate);
> +	crtc_state->pipelock.per_frame_sync =3D pipelock_per_frame_sync(crtc_st=
ate);
> +}

[Severity: Medium]
Can a seamless LRR fastset permanently desynchronize a one-shot pipelocked
display?

intel_pipelock_possible() only rejects dynamic VRR (crtc_state->vrr.enable)
when per-frame sync is unavailable, so a VRR-capable tiled DP display in
fixed refresh-rate mode (vrr.in_range true, vrr.enable false) still forms a
one-shot pipelock group while intel_vrr_compute_config() leaves update_lrr
enabled.

When userspace changes refresh rate via vtotal within the VRR range, both
tiles pass intel_crtc_check_fastset() and skl_commit_modeset_enables()
applies intel_pipe_fastset() -> intel_set_transcoder_timings_lrr() to each
CRTC in separate vblank-evaded updates.  If a vblank falls between the two
commits, one transcoder switches to the new vtotal a frame earlier than the
other; without per_frame_sync, the secondary timing generator never re-locks
until a full modeset.

Clearing update_lrr on both primary and secondary CRTCs in a pipelock group
when !pipelock_per_frame_sync(crtc_state) would force a full modeset and
keep the tiles synchronized.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214050503.1231=
136-1-suraj.kandpal@intel.com?part=3D13
