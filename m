Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46737606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 06:08:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBs/f+rh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0EDC10E34D;
	Fri, 11 Dec 2026 06:08:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDB2710E168;
 Fri, 11 Dec 2026 06:08:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AA90361400;
 Fri, 11 Dec 2026 06:08:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462851F0093B;
 Fri, 11 Dec 2026 06:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796969300;
 bh=3JuoZGjOF6y9G/cdMS45xvY0UXDgVVCHse5q5andQu4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HBs/f+rhUrqV1UiLlAf05aGQYjdRFBlYQICT8ejJ/I+2o97HpGiXSx8FCK69wiqjs
 nVJYi9G6eMycyQ3Z8Jl0pxM1rwcCiRFqFvm1C5ho1uF+DrwOHVgnRxw0uuPdXeCoqo
 1aGbaD3dD63bqHmDVtLUPtNRWh+JQ/hoVS68P8H7Url7I993+WtRESZ2W0dj/KjpWa
 cn3w2VJGSfSFI7661WyQNdOkhtehfvvEerT9IlET9lE7eYhzHOFLLOwSNBV1UpNROU
 X2DOQo0VTWYoeZWukjO4Lm8FdcIMgdTJ9+VkXo+zi2ZpDA8LWwmVTFMqJHKB5PoCYN
 r9yB+REEzhRgw==
Message-ID: <sashiko-outbox-262632@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/psr: Fix full update area with panel fitting
To: =?utf-8?b?Sm91bmkgSMO2Z2FuZGVy?= <jouni.hogander@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261211055908.1967999-1-jouni.hogander@intel.com>
References: <20261211055908.1967999-1-jouni.hogander@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 06:08:19 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/i915/psr: raw pipe_src breaks joiner secondary selective
  fetch
--

commit 23c538129c028bbce111b4a3e9b97b4bce7ea7a8
Author: Jouni H=C3=B6gander <jouni.hogander@intel.com>

drm/i915/psr: Fix full update area with panel fitting

This commit separates the full-update selective update area from the
plane selective fetch area in psr2_sel_fetch_apply_su_area(), using
hw.pipe_mode dimensions for psr2_su_area and crtc_state->pipe_src for
plane selective fetch.

> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i=
915/display/intel_psr.c
> index d3c7d18feff46..1a1ee7bf05893 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -3116,12 +3116,7 @@ static int psr2_sel_fetch_apply_su_area(struct int=
el_atomic_state *state,
>  	struct intel_crtc_state *crtc_state =3D intel_atomic_get_new_crtc_state=
(state, crtc);
>  	struct intel_plane_state *new_plane_state, *old_plane_state;
>  	struct intel_plane *plane;
> -	struct drm_rect display_area =3D {
> -		.x1 =3D 0,
> -		.y1 =3D 0,
> -		.x2 =3D drm_rect_width(&crtc_state->pipe_src),
> -		.y2 =3D drm_rect_height(&crtc_state->pipe_src),
> -	};
> +	struct drm_rect psr2_sf_area;
>  	int i;
> =20
>  	/*
> @@ -3130,8 +3125,14 @@ static int psr2_sel_fetch_apply_su_area(struct int=
el_atomic_state *state,
>  	 * the duplicate with a zero sized area, so this has to run on full
>  	 * update as well.
>  	 */
> -	if (full_update)
> -		crtc_state->psr2_su_area =3D display_area;
> +	if (full_update) {
> +		psr2_sf_area =3D crtc_state->pipe_src;
> +		drm_rect_init(&crtc_state->psr2_su_area, 0, 0,
> +			      crtc_state->hw.pipe_mode.crtc_hdisplay,
> +			      crtc_state->hw.pipe_mode.crtc_vdisplay);
> +	} else {
> +		psr2_sf_area =3D crtc_state->psr2_su_area;
> +	}
> =20
>  	/*
>  	 * Now that we have the pipe damaged area check if it intersect with
> @@ -3146,7 +3147,7 @@ static int psr2_sel_fetch_apply_su_area(struct inte=
l_atomic_state *state,
>  		    !new_plane_state->uapi.visible)
>  			continue;
> =20
> -		inter =3D crtc_state->psr2_su_area;
> +		inter =3D psr2_sf_area;
>  		sel_fetch_area =3D &new_plane_state->psr2_sel_fetch_area;
>  		if (drm_rect_intersect(&inter, &new_plane_state->uapi.dst)) {
>  			sel_fetch_area->y1 =3D inter.y1 - new_plane_state->uapi.dst.y1;

[Severity: High]
Does copying crtc_state->pipe_src directly into psr2_sf_area break
selective fetch on joiner secondary pipes?

On joined-pipe setups, intel_joiner_adjust_pipe_src() translates
crtc_state->pipe_src horizontally to ((pipe - primary_pipe) * width, 0),
while intel_plane_check_clipping() translates plane uapi.dst into 0-based
pipe-local coordinates.

On a full update for a joiner secondary pipe, drm_rect_intersect() sees
disjoint X ranges and returns false, leaving psr2_sel_fetch_area
zero-sized.  icl_plane_update_sel_fetch_arm() then disables selective
fetch for all planes on that pipe, blanking its part of the display.

Initializing psr2_sf_area with drm_rect_init(&psr2_sf_area, 0, 0,
drm_rect_width(&crtc_state->pipe_src),
drm_rect_height(&crtc_state->pipe_src)) would keep it in pipe-local
coordinates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211055908.1967=
999-1-jouni.hogander@intel.com?part=3D1
