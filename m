Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFB3606A322
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 09:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aueYpI8I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B020610E8CF;
	Wed, 16 Dec 2026 09:22:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5C6410E2AF;
 Wed, 16 Dec 2026 09:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797412946; x=1828948946;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=NKFtHI5H8BMHUNlEXpT6Y5TzG1oHfMVYYPquMJvNGAI=;
 b=aueYpI8I+qKRXsc+aIKih7V34gDXVVLdAXYZlCV27FCGrjMT0OhfVgrE
 nDzrtYwX3eNMOdJB57GZi5lqcC/87W+/OJPWgn7pqG+ygbI/fqs4UpVPY
 MVp6VIIFt3tr/o6Zf/J9VlJjSVWxVr4LsFOSwLmMWkVyQlo1skJgsQ7Xo
 kUsBUZUltB9B5PrLsZfIWtdQOboRqqENM6LV5viTov2CPAH1yrpwONn6E
 /bX3AjWsd/a0WkKhv/vxJvBgp1qWr4AyeIcO5telQZvcD3gwLVlbsYvef
 Tt1HvCsGOzUC58ti6vLC57ShFtYDCHAJZRC+DQp2Jg2zTXb+4wViTNoGD Q==;
X-CSE-ConnectionGUID: zVh/EP8YTx6Dz3hM16H+aA==
X-CSE-MsgGUID: FeU0mBmSSN+WVdbS6S0R/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6513171"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6513171"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:22:26 -0800
X-CSE-ConnectionGUID: 7cipmXecQO+fVBKThHaRMg==
X-CSE-MsgGUID: Y3njB1lUQZuG6yUFFbTDbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17380080"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.20])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:22:24 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 4/4] drm/i915/de: Nuke driver_is_i915()
In-Reply-To: <20261215153745.13501-4-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
 <20261215153745.13501-4-ville.syrjala@linux.intel.com>
Date: Wed, 16 Dec 2026 11:22:21 +0200
Message-ID: <db784fb5061d5bfe227d8060a9823d0fc54f49c7@intel.com>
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> Now that both i915 and xe use the same mmio funcs for
> TGL+ we can unify the intel_de_init() if-ladders for
> the two drivers and get rid of driver_is_i915().
>
> Reviewed-by: Jani Nikula <jani.nikula@intel.com>

Yup.

> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_de.c | 61 +++++++++----------------
>  1 file changed, 21 insertions(+), 40 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i9=
15/display/intel_de.c
> index fd6c1ed26ad4..e50a44303f5a 100644
> --- a/drivers/gpu/drm/i915/display/intel_de.c
> +++ b/drivers/gpu/drm/i915/display/intel_de.c
> @@ -594,15 +594,6 @@ static const struct intel_mmio_funcs ptl_mmio_funcs =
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
> @@ -610,38 +601,28 @@ void intel_de_init(struct intel_display *display)
>  	spin_lock_init(&display->mmio.lock);
>=20=20
>  	/*
> -	 * TODO: enable unclaimed register detection
> -	 * (ideally without the lock) for xe and get
> -	 * rid of driver_is_i915().
> +	 * TODO: On BMG FPGA_DBG_RM_NOCLAIM is stuck on
> +	 * while PG1 is disabled. Thus unclaimed register
> +	 * detection will give false positives while DC5/6
> +	 * is possible. For now disable it altogether.
>  	 */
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
> -		/*
> -		 * TODO: On BMG FPGA_DBG_RM_NOCLAIM is stuck on
> -		 * while PG1 is disabled. Thus unclaimed register
> -		 * detection will give false positives while DC5/6
> -		 * is possible. For now disable it altogether.
> -		 */
> -		if (display->platform.battlemage)
> -			display->mmio.funcs =3D &i9xx_mmio_funcs;
> -		else if (DISPLAY_VER(display) >=3D 30)
> -			display->mmio.funcs =3D &ptl_mmio_funcs;
> -		else if (DISPLAY_VER(display) >=3D 20)
> -			display->mmio.funcs =3D &lnl_mmio_funcs;
> -		else
> -			display->mmio.funcs =3D &tgl_mmio_funcs;
> -	}
> +	if (display->platform.battlemage)
> +		display->mmio.funcs =3D &i9xx_mmio_funcs;
> +	else if (DISPLAY_VER(display) >=3D 30)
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
