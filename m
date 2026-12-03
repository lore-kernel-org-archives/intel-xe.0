Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F57606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cKW5g8M6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A896010E724;
	Thu,  3 Dec 2026 13:10:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98E8610E6FA;
 Thu,  3 Dec 2026 13:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796303402; x=1827839402;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=EdIwu+FCJj1nPdkSab8kUDIvvVFaugnNbNN3wJn6gC0=;
 b=cKW5g8M6Q+h31IJWqKm6tLmPT9Jgsrcs66RoAeDNlnNFJwQBHm4RBf83
 FYtks4+yx4qbPUt8JBlrlBAT5vB3rVfEqcDroGGRC+jM0Rv7e33MLrCuu
 PZkQ/OxhenVjLnQCZPF9cQoMbtOFrYC5KH59Uhdmx1YGYF8+4R3POLmuz
 DNHNuIwJFgRu9C7oUZMzJeTS4DaxJOYi2qskdgnqO2YsMIDa3m8ZQGaGF
 uNyoVZpZW8VdQQ95zlKbf1ZZ6IFlbWaR5ASJwAZCNGWhRYu4kgD2xAycc
 bmD2z/KE0gXvBPKB9DDDSNHzlh4JZ+sVqRxAFEBDFoZF8dmjk5WuCwrfI Q==;
X-CSE-ConnectionGUID: omgYq7YVTVeFNSN7vxT42w==
X-CSE-MsgGUID: td4nbCwXRkSY/d8EZEqJjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5267050"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5267050"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:09:59 -0800
X-CSE-ConnectionGUID: 0BR59u16TKC+9d6bu5Mrww==
X-CSE-MsgGUID: GOtc7UdRSyGtRrlaUDisKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13633887"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.132])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:09:57 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 2/2] drm/i915/de: Nuke driver_is_i915()
In-Reply-To: <20261203124025.3616-2-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261203124025.3616-1-ville.syrjala@linux.intel.com>
 <20261203124025.3616-2-ville.syrjala@linux.intel.com>
Date: Thu, 03 Dec 2026 15:09:54 +0200
Message-ID: <68e77d58e6d5c551beccab83a98203ca3011a6c8@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> Now that both i915 and xe use the same mmio funcs for
> TGL+ we can unify the intel_de_init() if-ladders for
> the two drivers and get rid of driver_is_i915().
>
> Reviewed-by: Jani Nikula <jani.nikula@intel.com>

Yup.

So after this we're still missing enabling unclaimed access checks for
display version 20+.

BR,
Jani.


> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_de.c | 49 ++++++++-----------------
>  1 file changed, 15 insertions(+), 34 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i9=
15/display/intel_de.c
> index 9fec9229c9ae..b05535178690 100644
> --- a/drivers/gpu/drm/i915/display/intel_de.c
> +++ b/drivers/gpu/drm/i915/display/intel_de.c
> @@ -594,46 +594,27 @@ static const struct intel_mmio_funcs ptl_mmio_funcs=
 =3D {
>  	.write =3D ptl_mmio_write,
>  };
>=20=20
> -static bool driver_is_i915(void)
> -{
> -#ifdef I915
> -	return true;
> -#else
> -	return false;
> -#endif
> -}
> -
>  void intel_de_init(struct intel_display *display)
>  {
>  	display->mmio.regs =3D intel_parent_mmio_regs(display);
>=20=20
>  	spin_lock_init(&display->mmio.lock);
>=20=20
> -	/*
> -	 * TODO: enable unclaimed register detection
> -	 * (ideally without the lock) for xe and get
> -	 * rid of driver_is_i915().
> -	 */
> -	if (driver_is_i915()) {
> -		if (DISPLAY_VER(display) >=3D 12)
> -			display->mmio.funcs =3D &tgl_mmio_funcs;
> -		else if (DISPLAY_VER(display) >=3D 9 ||
> -			 display->platform.broadwell || display->platform.haswell)
> -			display->mmio.funcs =3D &hsw_mmio_funcs;
> -		else if (display->platform.valleyview || display->platform.cherryview)
> -			display->mmio.funcs =3D &vlv_mmio_funcs;
> -		else if (DISPLAY_VER(display) >=3D 6)
> -			display->mmio.funcs =3D &snb_mmio_funcs;
> -		else
> -			display->mmio.funcs =3D &i9xx_mmio_funcs;
> -	} else {
> -		if (DISPLAY_VER(display) >=3D 30)
> -			display->mmio.funcs =3D &ptl_mmio_funcs;
> -		else if (DISPLAY_VER(display) >=3D 20)
> -			display->mmio.funcs =3D &lnl_mmio_funcs;
> -		else
> -			display->mmio.funcs =3D &tgl_mmio_funcs;
> -	}
> +	if (DISPLAY_VER(display) >=3D 30)
> +		display->mmio.funcs =3D &ptl_mmio_funcs;
> +	else if (DISPLAY_VER(display) >=3D 20)
> +		display->mmio.funcs =3D &lnl_mmio_funcs;
> +	else if (DISPLAY_VER(display) >=3D 12)
> +		display->mmio.funcs =3D &tgl_mmio_funcs;
> +	else if (DISPLAY_VER(display) >=3D 9 ||
> +		 display->platform.broadwell || display->platform.haswell)
> +		display->mmio.funcs =3D &hsw_mmio_funcs;
> +	else if (display->platform.valleyview || display->platform.cherryview)
> +		display->mmio.funcs =3D &vlv_mmio_funcs;
> +	else if (DISPLAY_VER(display) >=3D 6)
> +		display->mmio.funcs =3D &snb_mmio_funcs;
> +	else
> +		display->mmio.funcs =3D &i9xx_mmio_funcs;
>=20=20
>  	if (display->mmio.funcs->check_for_unclaimed_mmio)
>  		WRITE_ONCE(display->mmio.unclaimed_mmio_check, true);

--=20
Jani Nikula, Intel
