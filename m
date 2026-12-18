Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56673606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 04:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lcy8kTOM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C0CC10E9E7;
	Fri, 18 Dec 2026 04:40:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7E7C10E04B;
 Fri, 18 Dec 2026 04:40:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9439E41755;
 Fri, 18 Dec 2026 04:40:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C7A01F000D9;
 Fri, 18 Dec 2026 04:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797568833;
 bh=o0R7jfY36hLvWZz4/qyBo44n1k1G+HYUqhAZ7YFRoXc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Lcy8kTOMunJxYRtEQZpPypAjGV1bdt8n7GSP7Wfhc3j7Zl/zOFW8nt5URudEqG6JM
 zh+Lr6HeJUXjzcHWRM+CrT3GLEzxTKn74rCEGp8bXL8G1/KzYqFv+1kDtm/oBw55OK
 DET7daZ2UzGO55Iw4AZUdarSXsxCxKEbaPo8OWSErbrfA5FSSTuUd1mZ/6DM92mpBr
 TA/XeBYIxQX1VR8pstX7z2ZyNsof1YtjfC/rVo0N+2mfYcaBPm5rK2CwBSMs8ZDgMY
 8Syr7iYQF8ngwtYJrCpIp+BMnddAJ1DA/pMDPaTm2uHdzILxNINC66ZmQAUfjBH/N6
 2s2AJYkU/VEiw==
Message-ID: <sashiko-outbox-276706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] drm/i915/display: Clip joiner pipe_src and pfit dst
To: "Nemesa Garg" <nemesa.garg@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218042603.1087470-5-nemesa.garg@intel.com>
References: <20261218042603.1087470-1-nemesa.garg@intel.com>
 <20261218042603.1087470-5-nemesa.garg@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 04:40:32 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/i915: zero-width pipe_src in
  intel_joiner_compute_pfit_dst()
--

commit 050252161eadf6105387c6826fdd3027d19734aa
Author: Nemesa Garg <nemesa.garg@intel.com>

drm/i915/display: Clip joiner pipe_src and pfit dst

This commit clips the panel fitter destination window to each joined
pipe's horizontal slice of the output and updates pipe_src accordingly
via drm_rect_clip_scaled().

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 1cd54319cf3c1..0fb5557f3631b 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -2436,27 +2436,69 @@ void intel_encoder_get_config(struct intel_encode=
r *encoder,
>  	intel_crtc_readout_derived_state(crtc_state);
>  }
> =20
> -static void intel_joiner_compute_pipe_src(struct intel_crtc_state *crtc_=
state)
> +static int intel_joiner_compute_pfit_dst(struct intel_crtc_state *crtc_s=
tate,
> +					 const struct drm_rect *clip)
>  {
> +	struct intel_display *display =3D to_intel_display(crtc_state);
> +	struct drm_rect *dst =3D &crtc_state->pfit.dst;
> +	struct drm_rect src;
> +
> +	/* drm_rect_clip_scaled() wants src in 16.16 fixed point */
> +	drm_rect_init(&src, 0, 0,
> +		      drm_rect_width(&crtc_state->pipe_src) << 16,
> +		      drm_rect_height(&crtc_state->pipe_src) << 16);
> +
> +	if (!drm_rect_clip_scaled(&src, dst, clip)) {
> +		drm_dbg_kms(display->drm, "pfit dst doesn't reach this pipe\n");
> +		return -EINVAL;
> +	}
> +
> +	/* convert the edges, not the width, so adjacent pipes share an edge */
> +	crtc_state->pipe_src.x1 =3D src.x1 >> 16;
> +	crtc_state->pipe_src.x2 =3D src.x2 >> 16;

[Severity: High]
Can shifting src.x1 and src.x2 right by 16 leave crtc_state->pipe_src
with zero width and trigger a divide-by-zero in intel_adjusted_rate()?

drm_rect_clip_scaled() only checks drm_rect_visible(dst), so a narrow
destination slice can leave src narrower than one pixel. On a 4-pipe
7680x4320 panel with a 1000x1124 DRM_MODE_SCALE_ASPECT mode, pipe 0
gets a 2-pixel pfit.dst slice, collapsing pipe_src.x1 and x2 to 0.

intel_crtc_compute_config_final() then runs
intel_crtc_compute_pixel_rate() -> intel_adjusted_rate() before
skl_update_scaler_crtc() checks minimum scaler width. With src_w =3D=3D 0,
intel_adjusted_rate() clamps dst_w to 0 and divides by dst_w * dst_h.

Rejecting !drm_rect_visible(&crtc_state->pipe_src) with -EINVAL after
converting src.x1 and src.x2 would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218042603.1087=
470-1-nemesa.garg@intel.com?part=3D4
