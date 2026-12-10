Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596F7606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 04:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fw+q02un
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 150D610FBA0;
	Thu, 10 Dec 2026 04:29:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6EE910FC68;
 Thu, 10 Dec 2026 04:29:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CD5F8612A9;
 Thu, 10 Dec 2026 04:29:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A5D31F0092B;
 Thu, 10 Dec 2026 04:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796876968;
 bh=u1l6RY9noxb1v0n7XR2DZB1ZuLpZCWNJE5XXFwYeB4M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Fw+q02unqYokpvelG/DCcOyUoJ+dfpj6P4vHTb38oTDTdc0vp8qub5/b34Kb7gUAG
 pXNdQmyVn5esWDq91XieA5HgGu+STnXkk3vje3BwpgqS8eg+YdDbJ0tD9UBtOb8RAe
 RABY75JbB1V80ypICEzYW2gxmEmIGDJW0cNKTMZK7wUpZP+qHbz8iSafCDAvXKB8Sy
 tZkxkI5oHs8Q07FoR6K0PlB7aLUGXmDbz9aCI+CmqclY8VxLw4SS6ZTqn2J9uCEX6L
 go2zQhJLUCWj/GeKh9OxvCwGfDmfq4DscFz+xxxzMDxRIuQt8ZQwWVWgIt+tv9KhU9
 NwYQhaD1uWn4g==
Message-ID: <sashiko-outbox-260181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 14/17] drm/i915/pipelock: Equalize the guardband
 across a pipelock group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210040711.3662842-15-suraj.kandpal@intel.com>
References: <20261210040711.3662842-1-suraj.kandpal@intel.com>
 <20261210040711.3662842-15-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 04:29:28 +0000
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
- [Medium] drm/i915/pipelock: Asymmetric guardband equalization when
  peer skips modeset
--

commit 22fe29e4e0b5eb65e5e820d53c98100334b08f1a
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Equalize the guardband across a pipelock group

This commit drops the guardband equality requirement from
intel_pipelock_compatible() and raises each tile's VRR guardband to the
maximum across its pipelock group in intel_pipelock_compute_config().

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 94a054dbcdfbc..c444517ecc056 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> @@ -143,7 +144,6 @@ bool intel_pipelock_compatible(const struct intel_crt=
c_state *crtc_state1,
>  		crtc_state1->vrr.vmin =3D=3D crtc_state2->vrr.vmin &&
>  		crtc_state1->vrr.vmax =3D=3D crtc_state2->vrr.vmax &&
>  		crtc_state1->vrr.flipline =3D=3D crtc_state2->vrr.flipline &&
> -		crtc_state1->vrr.guardband =3D=3D crtc_state2->vrr.guardband &&
>  		(crtc_state1->infoframes.enable & infoframes_mask) =3D=3D
>  		(crtc_state2->infoframes.enable & infoframes_mask) &&
>  		intel_dpll_compare_hw_state(display, &crtc_state1->dpll_hw_state,
> @@ -157,8 +157,34 @@ bool intel_pipelock_enabled(const struct intel_crtc_=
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
Can this leave a pipelock group with mismatched vrr.guardband and
primary/secondary state when a peer tile skips modeset?

intel_ddi_port_sync_transcoder_mask() adds any compatible peer tile in
state without checking intel_crtc_needs_modeset(), while
intel_atomic_check_config() only runs intel_modeset_pipe_config_late()
for CRTCs that need a modeset.

For example, __intel_link_bw_reduce_bpp() marks only one pipe for
modeset without calling intel_modeset_tile_group().  If a peer tile is
in state without a modeset and becomes compatible after the bpp change,
only the modesetting tile runs intel_pipelock_compute_config().

The peer then keeps its smaller vrr.guardband and non-pipelocked state,
leading to state verification mismatches in intel_pipe_config_compare()
and misaligned frame-sync timing.

Should intel_ddi_port_sync_transcoder_mask() require
intel_crtc_needs_modeset() on peers, or mark peer tiles for modeset too?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210040711.3662=
842-1-suraj.kandpal@intel.com?part=3D14
