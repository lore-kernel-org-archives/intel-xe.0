Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C1F606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 15:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKIV2E0/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D13D112078;
	Tue, 15 Dec 2026 15:46:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC02D112078;
 Tue, 15 Dec 2026 15:46:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0B57A61E17;
 Tue, 15 Dec 2026 15:46:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AE181F00936;
 Tue, 15 Dec 2026 15:46:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797349563;
 bh=oqYzz9xk0E2aqdfrBR7h+t6Ca/PdakAd4UOjcIWS4A0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OKIV2E0/nTidHDcQO0Xr+g7EHxKUIDH0cUpgAwfSP2cGXz85zAPD7euXBvm8RarM2
 yvIW5iAeAh/nBxzBenbqKr97c1CJzTTDrqGf+OxuMzWMwAtQXqOb1CVt06kwNSjLmg
 4doPOs2GPdY7o1bTWtTvBrZ4Omr73dKhx5XnP890247ua7xl3qab5VJjfTjJqHovwg
 U8Hi4eGOGgifdVuou1b3DknG08Sk8UpFPoP8ny0iFq7EwkMdA/5G5HsOwxF6YEBxXu
 uqbpYBo2jirOZzoWAaIBsEjbDWojS2x5hL41A1mrsoKlSdfeWAJADQkeY1mIGA0gU/
 KiROILqb708Bg==
Message-ID: <sashiko-outbox-270999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] drm/xe: Enable unclaimed register detection on
 xe for pre-LNL/BMG
To: "Ville Syrjala" <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261215153745.13501-3-ville.syrjala@linux.intel.com>
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
 <20261215153745.13501-3-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:46:03 +0000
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
- [Low] drm/i915/display: hardcoded i915.mmio_debug=3D1 log on xe
--

commit 551f687e3ae133b914b11ea64a3db049b8ca867b
Author: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

drm/xe: Enable unclaimed register detection on xe for pre-LNL/BMG

This commit enables unclaimed MMIO register detection on xe for pre-LNL/BMG
platforms by selecting tgl_mmio_funcs in intel_de_init(), while explicitly
keeping it disabled on Battlemage.

> diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i9=
15/display/intel_de.c
> index ed91e70fdabb1..fd6c1ed26ad40 100644
> --- a/drivers/gpu/drm/i915/display/intel_de.c
> +++ b/drivers/gpu/drm/i915/display/intel_de.c
> @@ -627,12 +627,20 @@ void intel_de_init(struct intel_display *display)
>  		else
>  			display->mmio.funcs =3D &i9xx_mmio_funcs;
>  	} else {
> -		if (DISPLAY_VER(display) >=3D 30)
> +		/*
> +		 * TODO: On BMG FPGA_DBG_RM_NOCLAIM is stuck on
> +		 * while PG1 is disabled. Thus unclaimed register
> +		 * detection will give false positives while DC5/6
> +		 * is possible. For now disable it altogether.
> +		 */
> +		if (display->platform.battlemage)
> +			display->mmio.funcs =3D &i9xx_mmio_funcs;
> +		else if (DISPLAY_VER(display) >=3D 30)
>  			display->mmio.funcs =3D &ptl_mmio_funcs;
>  		else if (DISPLAY_VER(display) >=3D 20)
>  			display->mmio.funcs =3D &lnl_mmio_funcs;
>  		else
> -			display->mmio.funcs =3D &i9xx_mmio_funcs;
> +			display->mmio.funcs =3D &tgl_mmio_funcs;

[Severity: Low]
Should intel_de_arm_unclaimed_mmio_detection() use display->drm->driver->na=
me
instead of hardcoding i915.mmio_debug=3D1?

Selecting tgl_mmio_funcs sets unclaimed_mmio_check on pre-LNL/BMG xe
platforms for the first time.  When an unclaimed access is detected with
mmio_debug=3D0, intel_de_arm_unclaimed_mmio_detection() logs "Please use
i915.mmio_debug=3D1 for more information.", even though the module paramete=
r on
xe is xe.mmio_debug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215153745.1350=
1-1-ville.syrjala@linux.intel.com?part=3D3
