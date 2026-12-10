Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39728606A32E
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Op2K/Gr6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0232710E2BB;
	Thu, 10 Dec 2026 10:09:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A25510E2BB;
 Thu, 10 Dec 2026 10:09:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 595DE40DB8;
 Thu, 10 Dec 2026 10:09:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6CA1F0092B;
 Thu, 10 Dec 2026 10:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796897344;
 bh=d+tkyZdfUsDzKWeIdNqLnnlF+3Sjj4upebRibfWy384=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Op2K/Gr6pc1pJRPO46n+MMgfB6k4ZzEHOGoTPVGtlrOigY2ZGeMdF9RZEjoCdpqCJ
 HRyb0Calx6C9iOy9AC7WtlGdqyb0vLQZmYrxPqXMczNyBzDdOUfBUT5Xdpy//tSUWV
 0mgIifsV99JtIc5VMGdjrI+d109alBgS3G48TEMLRqfwZDbIi7rlk73H0Gc8D6gzcv
 dYAyOOlPwOVj/JI/dDdOgOJQBdV5rikT22cH/dDXbyruG8VI+3MFb96JHi8jOL8tg5
 jzpdDKv1GSi58KYvLpE2vDrA6NDvYYgOP1psCiuTEsP4VA4UlnG9hRk7DX2Bcs6Y5l
 RmYhpqIwxpDfA==
Message-ID: <sashiko-outbox-260752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 8/8] drm/i915/color: Skip plane color pipeline
 programming when unchanged
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210091340.1257377-9-chaitanya.kumar.borah@intel.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-9-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:09:03 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/color: icl_plane_update_noarm() skips color restore on
  fastset
- [Medium] drm/i915: async flips drop plane colorop and force_black
  updates permanently
--

commit f438dabf244af376955aa8bcb2d1bd13dab7678f
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/color: Skip plane color pipeline programming when unchanged

This commit skips writing the plane LUT, CSC, and 3D LUT registers in
icl_plane_update_noarm() unless the plane's color_mgmt_changed flag is
set or the CRTC needs a modeset, and moves the DSB space request to
intel_plane_atomic_calc_changes().

> diff --git a/drivers/gpu/drm/i915/display/skl_universal_plane.c b/drivers=
/gpu/drm/i915/display/skl_universal_plane.c
> index 9fe9c6e213fc8..aa8e0f8cda978 100644
> --- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
> +++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
> @@ -1580,7 +1580,9 @@ icl_plane_update_noarm(struct intel_dsb *dsb,
>  	plane_color_ctl =3D plane_state->color_ctl |
>  		glk_plane_color_ctl_crtc(crtc_state);
> =20
> -	intel_color_plane_program_pipeline(dsb, plane_state);
> +	if (plane_state->uapi.color_mgmt_changed ||
> +	    intel_crtc_needs_modeset(crtc_state))
> +		intel_color_plane_program_pipeline(dsb, plane_state);
> =20
>  	/* The scaler will handle the output position */
>  	if (plane_state->scaler_id >=3D 0) {

[Severity: High]
Does this skip restoring plane LUT, CSC, and 3D LUT tables on a fastset
resume?

Before suspend or display reset, drm_atomic_helper_duplicate_state()
clears plane_state->uapi.color_mgmt_changed, and power-down loses the
hardware tables.  On resume, intel_modeset_setup_hw_state() leaves a
BIOS-enabled primary plane visible, so intel_plane_atomic_calc_changes()
does not set color_mgmt_changed.

If the BIOS pipe state is compatible, intel_crtc_check_fastset()
downgrades the resume commit to a fastset, leaving
intel_crtc_needs_modeset() false.  icl_plane_update_noarm() then skips
intel_color_plane_program_pipeline() while PLANE_COLOR_CTL and
LUT_3D_CTL still enable those stages, resulting in persistent display
corruption or a black primary plane.

Checking intel_crtc_needs_fastset(crtc_state) here, matching
intel_crtc_needs_color_update(), would restore the tables on fastset
commits without needing extra DSB space since fastsets commit via MMIO.

[Severity: Medium]
Can an async flip drop a plane color pipeline update or force_black
change permanently?

drm_atomic_set_property() omits the async_flip check for
DRM_MODE_OBJECT_COLOROP, and intel_async_flip_check_hw() does not reject
uapi.color_mgmt_changed or force_black transitions.  When do_async_flip
is set, intel_crtc_planes_update_noarm() returns early and skips
icl_plane_update_noarm(), while the atomic state swap still commits the
new plane color state.

On the next synchronous flip, __drm_atomic_helper_plane_duplicate_state()
clears color_mgmt_changed, so icl_plane_update_noarm() enables the new
color stages in PLANE_COLOR_CTL and LUT_3D_CTL without programming the
tables.  The plane LUT, CSC, and 3D LUT tables stay stale or stuck at
all-zero until a modeset, plane disable/re-enable, or another color
change.

Rejecting color_mgmt_changed in intel_async_flip_check_hw() would
prevent async flips from consuming pending color updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210091340.1257=
377-1-chaitanya.kumar.borah@intel.com?part=3D8
