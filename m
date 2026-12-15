Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C99606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDpe1SMI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A271110E5D7;
	Tue, 15 Dec 2026 03:45:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC60910E2AA;
 Tue, 15 Dec 2026 03:45:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E534B60E3F;
 Tue, 15 Dec 2026 03:45:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F6B01F00936;
 Tue, 15 Dec 2026 03:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797306320;
 bh=F8QQoV5VmI025S8B2s6eziaMXy31sdGUSUFQ1aO9usM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=fDpe1SMIqY1cxDON/thAgwrDh2WXGrWfsC0V1Sj6YqM6BnphzxZzsElObSxPkV6Zc
 a0AaVHiSUhAGgvK/YA4y5/clXTuTtOkNxUuxjIfcmNNUecWIBju9rc1LWwxs/V5de/
 4fBV5xSSbNUvxLZXXowzHcGq+OW3PckRs5zJnSdMWDaHq8QkQs6XZ2gw17Y9HtxnCs
 CUN8+FTyyb8+N6f0/XUks9d0SVFGjbINWH1Dg0kzEyxMcUzK4eyHjvYYbX7fnWlaQ6
 gGHW9Ar6AD04ptW3egZfi7P6HHFIwuSjYtezpU4F21F//A3DTD9GTSVgKyV/Op+bb8
 nuU756kn43wZg==
Message-ID: <sashiko-outbox-269946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 16/18] drm/i915/pipelock: Equalize the guardband
 across a pipelock group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215032321.1614255-17-suraj.kandpal@intel.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-17-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:45:20 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/pipelock: non-modesetting peer tile skips guardband
  equalization
--

commit 08dbcca9802116dddd4b3a5d02d9ca0f2e56d588
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Equalize the guardband across a pipelock group

This commit drops the VRR guardband equality check from
intel_pipelock_compatible() and raises each pipelocked CRTC's guardband
to the maximum in its group during intel_pipelock_compute_config().

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index f0618dc93bb5b..5a6ce83f60e1b 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> @@ -166,7 +167,6 @@ bool intel_pipelock_compatible(const struct intel_crt=
c_state *crtc_state1,
>  		crtc_state1->vrr.vmin =3D=3D crtc_state2->vrr.vmin &&
>  		crtc_state1->vrr.vmax =3D=3D crtc_state2->vrr.vmax &&
>  		crtc_state1->vrr.flipline =3D=3D crtc_state2->vrr.flipline &&
> -		crtc_state1->vrr.guardband =3D=3D crtc_state2->vrr.guardband &&
>  		(crtc_state1->infoframes.enable & infoframes_mask) =3D=3D
>  		(crtc_state2->infoframes.enable & infoframes_mask) &&
>  		intel_dpll_compare_hw_state(display, pipelock_dpll_hw_state(crtc_state=
1),
> @@ -180,8 +180,27 @@ bool intel_pipelock_enabled(const struct intel_crtc_=
state *crtc_state)
>  	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
>  }
> =20
> -void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
> +static int pipelock_group_guardband(struct intel_atomic_state *state, u1=
6 transcoder_mask)
>  {
> +	const struct intel_crtc_state *crtc_state;
> +	struct intel_crtc *crtc;
> +	int guardband =3D 0;
> +
> +	for_each_new_intel_crtc_in_state(state, crtc, crtc_state) {
> +		if (crtc_state->hw.enable &&
> +		    transcoder_mask & BIT(crtc_state->cpu_transcoder))
> +			guardband =3D max_t(int, guardband, crtc_state->vrr.guardband);
> +	}
> +
> +	return guardband;
> +}
> +
> +void intel_pipelock_compute_config(struct intel_atomic_state *state,
> +				   struct intel_crtc_state *crtc_state,
> +				   u16 transcoder_mask)
> +{
> +	int guardband;
> +
>  	if (!intel_crtc_in_sync_group(crtc_state))
>  		return;
> =20
> @@ -192,6 +211,10 @@ void intel_pipelock_compute_config(struct intel_crtc=
_state *crtc_state)
>  	 */
>  	crtc_state->update_lrr =3D false;
> =20
> +	guardband =3D pipelock_group_guardband(state, transcoder_mask);
> +	if (guardband !=3D crtc_state->vrr.guardband)
> +		intel_vrr_set_guardband(crtc_state, guardband);

[Severity: Medium]
Can a peer tile CRTC in transcoder_mask skip guardband equalization if it
is in the atomic state without a modeset?

intel_ddi_port_sync_transcoder_mask() includes any compatible peer tile in
the state without checking intel_crtc_needs_modeset(), whereas
intel_atomic_check_config() only calls intel_modeset_pipe_config_late()
for CRTCs that need a modeset.

With DP tunneling, __intel_link_bw_reduce_bpp() can modeset one tile via
intel_modeset_pipes_in_mask_early() after drm_atomic_helper_check_modeset()
finishes, bypassing intel_modeset_tile_group() while a peer tile is in the
state without a modeset.

Now that intel_pipelock_compatible() no longer checks vrr.guardband, the
modesetting tile still pairs with that peer, which keeps its old guardband
and unsynced state.  That either enables pipelock against a primary with a
different guardband or trips a sync_secondaries_mask state mismatch.

Should intel_ddi_port_sync_transcoder_mask() skip peers that do not need a
modeset, or should single-pipe modesets also mark the tile group?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215032321.1614=
255-1-suraj.kandpal@intel.com?part=3D16
