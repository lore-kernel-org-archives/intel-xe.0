Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A75F606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 05:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQLBBpa/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3401A10E4D3;
	Thu, 10 Dec 2026 05:38:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8138410E4D3;
 Thu, 10 Dec 2026 05:38:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A68DF605C9;
 Thu, 10 Dec 2026 05:38:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE951F00A04;
 Thu, 10 Dec 2026 05:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796881119;
 bh=OmU46maltd2b58vsQR8tlqIlXaH+0lr/MJpkytKO6Z4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PQLBBpa/N+YFnhXUS+GONhdauIN6WakxFyNoKaVdODz48Qg7sS6ek7gF1qvDWbIg0
 LrkZReoDCp7Ob+Ib4hA2x+93NHIRMoaYDTpBtNvhpuposC669M1ouvoHseYZfcCvS0
 0sa7ZZQ7XrjtxILaxrK2s3+7H87tmc6g4YQRUVlv9k5giO2MndaoTqeWdugC2FQICL
 eACMNxa5MT7BpApNmMrhFgljygj8Q0UhD++gekhuojRYn4xfxtfCzos/cJy2is7DPh
 rnm+IWd1G3ALC66DEDG6kJtFb7tgRwLCgqm44YCxMVUbymSGY/MT+0THkrWHhXwg8V
 +dZUtN3J5aSbw==
Message-ID: <sashiko-outbox-260254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 14/17] drm/i915/pipelock: Equalize the guardband
 across a pipelock group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210051705.3694851-15-suraj.kandpal@intel.com>
References: <20261210051705.3694851-1-suraj.kandpal@intel.com>
 <20261210051705.3694851-15-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 05:38:38 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/pipelock: Non-modesetting peer tile skips guardband
  equalization
--

commit 8c8b03dfdc129182103755c17a36d06c72b67190
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Equalize the guardband across a pipelock group

This commit removes the VRR guardband equality check from
intel_pipelock_compatible() and raises each modesetting tile's guardband
to the maximum in its pipelock group during intel_pipelock_compute_config().

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 6edd26117b530..8ee3ac93e2776 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> @@ -167,7 +168,6 @@ bool intel_pipelock_compatible(const struct intel_crt=
c_state *crtc_state1,
>  		crtc_state1->vrr.vmin =3D=3D crtc_state2->vrr.vmin &&
>  		crtc_state1->vrr.vmax =3D=3D crtc_state2->vrr.vmax &&
>  		crtc_state1->vrr.flipline =3D=3D crtc_state2->vrr.flipline &&
> -		crtc_state1->vrr.guardband =3D=3D crtc_state2->vrr.guardband &&
>  		(crtc_state1->infoframes.enable & infoframes_mask) =3D=3D
>  		(crtc_state2->infoframes.enable & infoframes_mask) &&
>  		intel_dpll_compare_hw_state(display, pipelock_dpll_hw_state(crtc_state=
1),
> @@ -181,8 +181,34 @@ bool intel_pipelock_enabled(const struct intel_crtc_=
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
> +	if (!transcoder_mask)
> +		return;
> +
> +	guardband =3D pipelock_group_guardband(state, transcoder_mask);
> +	if (guardband !=3D crtc_state->vrr.guardband)
> +		intel_vrr_set_guardband(crtc_state, guardband);

[Severity: Medium]
Can a peer tile CRTC in transcoder_mask skip guardband equalization if it
does not have intel_crtc_needs_modeset() set?

intel_atomic_check_config() only calls intel_modeset_pipe_config_late() on
CRTCs that need a modeset, whereas intel_ddi_port_sync_transcoder_mask()
adds any compatible peer tile in state without checking
intel_crtc_needs_modeset().

This can happen after drm_atomic_helper_check_modeset() finishes when
__intel_link_bw_reduce_bpp() forces a modeset on a single DP-tunneled tile
pipe via intel_modeset_pipes_in_mask_early() and retries without calling
intel_modeset_tile_group().

If a peer tile is in the atomic state without a modeset and its pipe_bpp
now matches while their guardbands differ, both tiles enter
transcoder_mask, but only the modesetting tile runs
intel_pipelock_compute_config().

The non-modesetting peer keeps its smaller vrr.guardband, stale SDP lines,
and unsynced pipelock state.  Depending on which tile becomes primary, this
either trips a sync_secondaries_mask mismatch in intel_modeset_verify_crtc()
or locks a secondary to a primary with a different guardband.

Should intel_ddi_port_sync_transcoder_mask() require
intel_crtc_needs_modeset() on peer tiles?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210051705.3694=
851-1-suraj.kandpal@intel.com?part=3D14
