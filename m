Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC18A606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 07:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiiPOHkT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F3C910E1E2;
	Thu, 10 Dec 2026 07:02:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C32B10E139;
 Thu, 10 Dec 2026 07:02:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E8F5D445F5;
 Thu, 10 Dec 2026 07:02:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C971F0092B;
 Thu, 10 Dec 2026 07:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796886145;
 bh=VzGrD4a8jFbualvpuOv1ll5afi7P8uEGtk4PcWqHtsE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=EiiPOHkT89N4CzyVQg4b+LNh7/HyltkoZsV0agGL6DU6mxZj52LSLBiY+aIFcoEp1
 1Bv18xA6MW5EbWwZ3yyPbtBabDULxOrCMXPS1w3KIl6/qyIOLycgdokWItKHIydF7K
 0cozRhtF7jcHziYWqP+JPu0wqeejvskSYDTDQvEqv52YmSY05JK6uFFI1TOH38VmvX
 V70tYCssALrhlpyWQ7PVRGzFz0XwnIyu1L/S3eWWPRv9Lao7SnnwrtaZi4iZksUREP
 ABtLCjrD1wEbs8l7G0Z+3SMBp44W7bkqgQaQFRjUqka9vxogywDZ6ueEOuzvKgmkCb
 KBdhC3h53gDgw==
Message-ID: <sashiko-outbox-260368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/17] drm/i915/pipelock: Equalize the guardband
 across a pipelock group
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210064158.3725998-15-suraj.kandpal@intel.com>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
 <20261210064158.3725998-15-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:02:25 +0000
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
- [Medium] drm/i915/pipelock: non-modesetting peer tile skips guardband
  equalization
--

commit 0894bed58e346905cd0c37d462422648cd913d0a
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/pipelock: Equalize the guardband across a pipelock group

This commit drops the VRR guardband equality check from
intel_pipelock_compatible() and raises each pipelock group member's
guardband to the maximum across the group during
intel_pipelock_compute_config().

> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/=
drm/i915/display/intel_pipelock.c
> index 8a8ac8177bd0c..5520817221d5a 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c

[ ... ]

> @@ -171,7 +172,6 @@ bool intel_pipelock_compatible(const struct intel_crt=
c_state *crtc_state1,
>  		crtc_state1->vrr.vmin =3D=3D crtc_state2->vrr.vmin &&
>  		crtc_state1->vrr.vmax =3D=3D crtc_state2->vrr.vmax &&
>  		crtc_state1->vrr.flipline =3D=3D crtc_state2->vrr.flipline &&
> -		crtc_state1->vrr.guardband =3D=3D crtc_state2->vrr.guardband &&
>  		(crtc_state1->infoframes.enable & infoframes_mask) =3D=3D
>  		(crtc_state2->infoframes.enable & infoframes_mask) &&
>  		intel_dpll_compare_hw_state(display, pipelock_dpll_hw_state(crtc_state=
1),
> @@ -185,8 +185,34 @@ bool intel_pipelock_enabled(const struct intel_crtc_=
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
is present in the atomic state without intel_crtc_needs_modeset() set?

intel_atomic_check_config() only calls intel_modeset_pipe_config_late()
for CRTCs that need a modeset, whereas intel_ddi_port_sync_transcoder_mask()
includes any compatible peer tile CRTC in state without checking
intel_crtc_needs_modeset().

This happens when enabling a DP-tunneled connector sharing a tunnel group
with an active tile while its peer tile is in state without a modeset.
__intel_link_bw_reduce_bpp() flags only that single pipe for modeset and
returns -EAGAIN, bypassing intel_modeset_tile_group().

The non-modesetting peer then keeps its old vrr.guardband and unsynced
state while the modesetting tile joins a pipelock group with it, causing a
sync_secondaries_mask mismatch in intel_modeset_verify_crtc() or pipelock
with mismatched guardbands.

Checking intel_crtc_needs_modeset() in
intel_ddi_port_sync_transcoder_mask() or propagating the modeset to peer
tiles on late single-pipe modesets would keep the group consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210064158.3725=
998-1-suraj.kandpal@intel.com?part=3D14
