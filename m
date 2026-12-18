Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9451A606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 04:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgNJYuml
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5703210F00C;
	Fri, 18 Dec 2026 04:44:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD8A610F00C;
 Fri, 18 Dec 2026 04:44:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D39CC6110B;
 Fri, 18 Dec 2026 04:44:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD431F000DB;
 Fri, 18 Dec 2026 04:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797569078;
 bh=YVfjoo6reOVzms0Gq3pFhMelJybFGxgVG1JGh29BoE0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KgNJYumlhaDH9+6ZdzJxLByqAwtadwSkllBrwj6Fg0UwfU4/GUhzrnfWvaDtj52+Z
 XwXrSHKcfFpptK8JLhF3DUo3A2cP7bgmMtkArgAdC13Wt7UuAhO7mVhD3cJtz2iYl9
 zdiQO6kjLJBTESr9PB9OPeurUVNPOp64ZFMHZ/ascuDPIsCFuObhYnsBZ9st5EZIWa
 S3sYFUDbhYOrS8rw2YdUM9a6t/3oer0CrSjIF1thZYjger2USxtXet6Mxy94YqguvF
 m7NxoEd/D/gGBxcVVjK9HDn1cg8ISftFHWZWWQa4LmretXF2kmKMbwttSqCxCwrqqc
 RUV+iDeTyH/Lg==
Message-ID: <sashiko-outbox-276712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] drm/i915/pfit: Allow pfit scaling with joiner again
To: "Nemesa Garg" <nemesa.garg@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218042603.1087470-6-nemesa.garg@intel.com>
References: <20261218042603.1087470-1-nemesa.garg@intel.com>
 <20261218042603.1087470-6-nemesa.garg@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:44:38 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] drm/i915/pfit: divide-by-zero in intel_adjusted_rate() with
  joiner scaling
--

commit e8afe3710b7884c1963e49795de410b8906d5b1f
Author: Nemesa Garg <nemesa.garg@intel.com>

drm/i915/pfit: Allow pfit scaling with joiner again

This commit removes the joiner panel fitter scaling rejection in
ilk_pfit_compute_config() and drops the unused intel_display.h include.

> diff --git a/drivers/gpu/drm/i915/display/intel_pfit.c b/drivers/gpu/drm/=
i915/display/intel_pfit.c
> index 01a2b8bc25af3..293ec2aae0953 100644
> --- a/drivers/gpu/drm/i915/display/intel_pfit.c
> +++ b/drivers/gpu/drm/i915/display/intel_pfit.c

[ ... ]

> @@ -201,21 +200,6 @@ static int ilk_pfit_compute_config(struct intel_crtc=
_state *crtc_state,
>  	    crtc_state->hw.sharpness_strength =3D=3D 0)
>  		return 0;
> =20
> -	/*
> -	 * The pfit dst window is computed for the full joined output
> -	 * but each joined pipe only drives its own slice of it.
> -	 * Reject actual scaling with joiner until the pfit dst/pipe_src
> -	 * get clipped to each pipe's slice.
> -	 */
> -	if (intel_crtc_num_joined_pipes(crtc_state) > 1 &&
> -	    (adjusted_mode->crtc_hdisplay !=3D pipe_src_w ||
> -	     adjusted_mode->crtc_vdisplay !=3D pipe_src_h)) {
> -		drm_dbg_kms(display->drm,
> -			    "[CRTC:%d:%s] pfit scaling not supported with joiner\n",
> -			    crtc->base.base.id, crtc->base.name);
> -		return -EINVAL;
> -	}

[Severity: Critical]
Can re-enabling pfit scaling with joiner trigger a divide-by-zero in
intel_adjusted_rate()?

In intel_joiner_compute_pfit_dst(), drm_rect_clip_scaled() succeeds whenever
the clipped destination slice is at least one pixel wide, even if the clipp=
ed
16.16 fixed-point src falls within a single integer pixel:

drivers/gpu/drm/i915/display/intel_display.c:intel_joiner_compute_pfit_dst(=
) {
    ...
	if (!drm_rect_clip_scaled(&src, dst, clip)) {
		drm_dbg_kms(display->drm, "pfit dst doesn't reach this pipe\n");
		return -EINVAL;
	}

	/* convert the edges, not the width, so adjacent pipes share an edge */
	crtc_state->pipe_src.x1 =3D src.x1 >> 16;
	crtc_state->pipe_src.x2 =3D src.x2 >> 16;
    ...
}

For example, on a 4-pipe 7680x4320 ultrajoiner display with the default
DRM_MODE_SCALE_ASPECT scaling mode, a 1921x2160 mode overlaps pipe 0 by one
pixel (src.x1 =3D 0, src.x2 =3D 0x8000), truncating pipe_src to zero width.

intel_crtc_compute_config_final() then calls intel_crtc_compute_pixel_rate()
-> intel_pipe_pixel_rate() -> intel_adjusted_rate() before
skl_update_scaler_crtc() checks the source width.

With src_w =3D=3D 0, intel_adjusted_rate() sets dst_w =3D min(src_w, dst_w)=
 to 0
and DIV_ROUND_UP_ULL() divides by zero.  An unprivileged DRM_MASTER user can
trigger this kernel crash via an atomic test-only commit.

Should intel_joiner_compute_pfit_dst() reject an empty pipe_src with -EINVA=
L?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218042603.1087=
470-1-nemesa.garg@intel.com?part=3D5
