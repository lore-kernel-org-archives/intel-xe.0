Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18177606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovj6nTBL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0C9010E11A;
	Wed, 30 Dec 2026 09:35:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 915E710E11A;
 Wed, 30 Dec 2026 09:35:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 41C3743B88;
 Wed, 30 Dec 2026 09:35:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088051F000DA;
 Wed, 30 Dec 2026 09:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798623305;
 bh=RTyfYUR0HZVNEUWpLDlduoS+45TFnxykL8iqWug5hfg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ovj6nTBLU+ewnodhn4UaYng2aXj6MPgDkGGp6ye01CM2LCeSDmsh44qpJ2CTVReSI
 x1BxVRbHKK5x/d9+G+axhG6sCrq2RRfEZCthyDjKg5v01T5B6NilPsM5xRifiOBRay
 FuF7rOiOsqEmIuo1ZSIsBBHNe4CawCcj5HPwPtUIuQlDOHrCBgM6RkbzvsvRsyID2a
 8ywrpytp2dXW2KjWGXlzRIF0vlaOly6SRcTx+83KU8PT/XiCPjGmyUpx075JV3B13M
 PjgEA1eKddh5F6XrQWb+Wk8GztjdHzCUKNx7v9Kyz8ccTynYAB2U2yd2fUNFIs1xIy
 SietN1z4P5LOg==
Message-ID: <sashiko-outbox-292618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/i915/display: Export intel_plane_is_scaled()
 and handle rotation
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261230-nv12-odd-ysize-v1-1-7614626309f4@intel.com>
References: <20261230-nv12-odd-ysize-v1-0-7614626309f4@intel.com>
 <20261230-nv12-odd-ysize-v1-1-7614626309f4@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 09:35:04 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/display: intel_plane_is_scaled() double-swaps 90/270
  rotated planes
--

commit c31eff8d0fcf2dccc6aac01074920ad3ea69685a
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/display: Export intel_plane_is_scaled() and handle rotation

This commit exports intel_plane_is_scaled() and swaps the destination
dimensions for 90/270 degree rotation before comparing them to the source
dimensions.

> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm=
/i915/display/intel_plane.c
> index 4a430d6a0ba98..f5753c2d667cc 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> @@ -658,13 +658,17 @@ void intel_plane_set_invisible(struct intel_crtc_st=
ate *crtc_state,
>  	plane_state->uapi.visible =3D false;
>  }
> =20
> -static bool intel_plane_is_scaled(const struct intel_plane_state *plane_=
state)
> +bool intel_plane_is_scaled(const struct intel_plane_state *plane_state)
>  {
>  	int src_w =3D drm_rect_width(&plane_state->uapi.src) >> 16;
>  	int src_h =3D drm_rect_height(&plane_state->uapi.src) >> 16;
>  	int dst_w =3D drm_rect_width(&plane_state->uapi.dst);
>  	int dst_h =3D drm_rect_height(&plane_state->uapi.dst);
> =20
> +	/* src is in fb orientation, dst in pipe orientation */
> +	if (drm_rotation_90_or_270(plane_state->hw.rotation))
> +		swap(dst_w, dst_h);
> +
>  	return src_w !=3D dst_w || src_h !=3D dst_h;
>  }

[Severity: Medium]
Does swapping dst_w and dst_h here invert the result of
intel_plane_is_scaled() for 90/270 rotated planes?

In intel_plane_atomic_check_with_state(), intel_plane_is_scaled() runs after
plane->check_plane().  For 90/270 rotation, skl_plane_check() ->
skl_check_plane_surface() -> intel_plane_compute_gtt() already rotates
plane_state->uapi.src in place into pipe orientation.

Swapping dst_w and dst_h therefore double-swaps the dimensions.  An unscaled
non-square rotated plane (e.g. a 1920x1080 framebuffer rotated 90 degrees
onto a 1080x1920 destination) is reported as scaled and wrongly sets its bit
in new_crtc_state->scaled_planes.

Exporting intel_plane_is_scaled() without swapping dst_w and dst_h, and
dropping the rotation comment and commit message rationale, would avoid this
regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-nv12-odd-y=
size-v1-0-7614626309f4@intel.com?part=3D1
