Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B46606A31F
	for <intel-xe@archiver.kernel.org>; Sat,  2 Jan 2027 12:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMF9Rl9X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE25C10E1FD;
	Sat,  2 Jan 2027 12:53:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFE2310E122;
 Sat,  2 Jan 2027 12:53:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CE6E560F2E;
 Sat,  2 Jan 2027 12:53:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AE071F000C4;
 Sat,  2 Jan 2027 12:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798894384;
 bh=nQpnz1+lZalc3zuMzWtjfLIBoe+8nJe2ZCpRPYGHbVk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WMF9Rl9XcoiuapmG7STyzZvlsyjwoFpejcT7nJsUPMzCkcFmiqsYTKUeSgOYyJbPy
 CECRgcFY0iO6AZUF3NzbFxo4hyhjzauqyt4jDQ9CiJ5XHWWL945x89n9nwPY5BzHzf
 xALY5fOHo8DUMuARP1v7AbHdQ0uA1L+3QFJ9d3LhqU2ZqBrcZmaWfAsgCibQlONarn
 TgzkFj5SVL1VZrlTztGl3bP1cfKxjXtYYpCY4nWS5DmhDnbaAw8ChwPDm5jbK7t5E/
 maG8z3zZszR7Ckl/ULcNo1AZmaYAJ0IwO4FM6w1yPgNVW2ixqtQfrhLzbRRLhqjKHt
 R0kkuS5ixD+ZA==
Message-ID: <sashiko-outbox-295413@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/display: Dither from more than 8 bpc to 8 bpc
To: "Dirk Nehring" <dnehring@gmx.net>, intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20270102124018.591898-1-dnehring@gmx.net>
References: <20270102124018.591898-1-dnehring@gmx.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 12:53:04 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/display: missing PSR2 full update on dynamic dither
  change
- [Medium] drm/i915/display: intel_crtc_atomic_check() splits dither
  across joined pipes
- [Low] drm/i915/display: dither_force_disable never set for 8 bpc DP
  compliance
--

commit a8688861989e4248a4bf40af36c2315e944295f0
Author: Dirk Nehring <dnehring@gmx.net>

drm/i915/display: Dither from more than 8 bpc to 8 bpc

This commit tracks visible planes with formats wider than 8 bpc in a new
hbd_planes bitmask and dynamically toggles PIPE_MISC dithering for 8 bpc
output on Broadwell and display version 9+ without a modeset.

Link: https://lists.freedesktop.org/archives/dri-devel/2015-August/087818.h=
tml

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 2c61f42771bf9..2040999e846b0 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -4488,6 +4488,16 @@ static int intel_crtc_atomic_check(struct intel_at=
omic_state *state,
>  	if (ret)
>  		return ret;
> =20
> +	/*
> +	 * Dithering to 8 bpc also changes 8 bpc pixels, so do it only while
> +	 * a plane with more than 8 bpc is visible. PIPE_MISC is updated on
> +	 * every commit, no modeset needed.
> +	 */
> +	if ((DISPLAY_VER(display) >=3D 9 || display->platform.broadwell) &&
> +	    crtc_state->pipe_bpp =3D=3D 8 * 3)
> +		crtc_state->dither =3D crtc_state->hbd_planes &&
> +			!crtc_state->dither_force_disable;

[Severity: Medium]
Does toggling crtc_state->dither here without a modeset miss triggering a
PSR2 full-frame update?

Neither psr2_sel_fetch_pipe_state_supported() nor
psr2_sel_fetch_compute_su_area() checks for a dither change, and
intel_psr_pre_plane_update() does not disable PSR on one either.

When a sub-screen >8 bpc plane (such as a 10-bit video overlay) appears or
disappears on an 8 bpc eDP panel with PSR2 selective fetch active,
bdw_set_pipe_misc() flips PIPE_MISC_DITHER_ENABLE for the whole pipe while
only the plane's selective-update band is transmitted.

Because 8 bpc dithering alters 8 bpc pixels too, scanlines outside that band
stay in the old dithering state in the panel's remote framebuffer, causing
visible horizontal seam artifacts until a full update.  Forcing full_update
when old_crtc_state->dither !=3D crtc_state->dither would avoid this.

[Severity: Low]
Can crtc_state->dither_force_disable ever be true when pipe_bpp =3D=3D 8 * =
3?

The only assignment to dither_force_disable is in
intel_dp_test_compute_config(), which sets it to bpp =3D=3D 6 * 3, so this =
check
is currently dead code.

Since intel_dp_autotest_video_pattern() also handles DP_TEST_BIT_DEPTH_8, an
8 bpc DP compliance test with a visible >8 bpc plane will still enable
dithering and risk CRC mismatches unless intel_dp_test_compute_config() sets
dither_force_disable for 8 bpc as well.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm=
/i915/display/intel_plane.c
> index 59fb769417d06..a4da3c7b26842 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c

[ ... ]

> @@ -914,6 +941,10 @@ int intel_plane_atomic_check_with_state(const struct=
 intel_crtc_state *old_crtc_
>  	    fb->format->format =3D=3D DRM_FORMAT_C8)
>  		new_crtc_state->c8_planes |=3D BIT(plane->id);
> =20
> +	if (new_plane_state->uapi.visible &&
> +	    intel_format_is_hbd(fb->format->format))
> +		new_crtc_state->hbd_planes |=3D BIT(plane->id);

[Severity: Medium]
Will this split dithering across joined pipes on bigjoiner or ultrajoiner
displays?

intel_plane_check_clipping() clips each plane against the individual joined
pipe's pipe_src slice, so a >8 bpc plane confined to one slice only sets
hbd_planes on that pipe.

intel_crtc_atomic_check() then computes crtc_state->dither per CRTC without
aggregating hbd_planes across intel_crtc_joined_pipe_mask(), and
bdw_set_pipe_misc() writes PIPE_MISC per pipe.

As a result, 8 bpc content spanning the joiner boundary is dithered on one
slice and undithered on the other, producing a visible vertical seam.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102124018.5918=
98-1-dnehring@gmx.net?part=3D1
