Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148F3606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 08:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GVwiR20l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4D2D112528;
	Wed, 16 Dec 2026 08:29:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0946310E4F5;
 Wed, 16 Dec 2026 08:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797409753; x=1828945753;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=ORqSkcnD2mpNeZi3+P8hU2ePl4MS/T7bq81hLaxiu20=;
 b=GVwiR20l4bSZnu8RYVbVOahykD388c9/t47Qp3hhAU/ZRQRYqDMBNsu8
 ztfes5bZ1OQ0quoG6XjZLzrPZPq21Xl7kRxIDXZgAx5g7AylYsnI49TQ5
 xPdYPpItAF4Tq94FFMASM/PpFSgqwpT6kYcmkFF5zaIp9ekDdv3uqro8T
 1v/PSJVya8aZLKfMlROu8sLb0TYTjRPhGNjk+quE5i3TpxB6gATvT4imM
 AkP30Esd4It/uuyuKE27iixkItSDG9nHh8IK/imB+MjUvqqKeuayWF9Hh
 2KyGs0+pj99L8J5tSDQ7wP6Gm7US7SQaRoeAnHC9NcGojtCIpfyju9JQV A==;
X-CSE-ConnectionGUID: Zup0/qyvT5qdCm1oK97/Ng==
X-CSE-MsgGUID: Fd+sM+zNSf69sZocob4Bug==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6442807"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6442807"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 00:29:01 -0800
X-CSE-ConnectionGUID: O1dREL01QrutYNub5FMbKw==
X-CSE-MsgGUID: TQTk6eGfSZ2Tk8Qexl59uA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17182040"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.249])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 00:29:00 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org, =?utf-8?Q?Andr=C3=A9?= Jerleke - NaDox
 <andre@nadox.se>
Subject: Re: [PATCH] drm/i915: Track SSC in crtc_state
In-Reply-To: <20261216003727.5603-1-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261216003727.5603-1-ville.syrjala@linux.intel.com>
Date: Wed, 16 Dec 2026 10:28:57 +0200
Message-ID: <47015c70c51d0780e891dc248e3af147dd09eab8@intel.com>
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> Track whether we are supposed to use SSC or not in the crtc state.
> This cover the current LVDS use cases, and should serve as a
> reasonable starting point for extending SSC support to other
> output types.
>
> Smoke tested on PNV with LVDS+SSC.
>
> Cc: Andr=C3=A9 Jerleke - NaDox <andre@nadox.se>
> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

Reviewed-by: Jani Nikula <jani.nikula@intel.com>

> ---
>  .../drm/i915/display/intel_crtc_state_dump.c  |  7 +-
>  drivers/gpu/drm/i915/display/intel_display.c  |  1 +
>  .../drm/i915/display/intel_display_types.h    |  3 +
>  drivers/gpu/drm/i915/display/intel_dpll.c     | 96 +++++++++----------
>  drivers/gpu/drm/i915/display/intel_lvds.c     |  2 +
>  5 files changed, 56 insertions(+), 53 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c b/drive=
rs/gpu/drm/i915/display/intel_crtc_state_dump.c
> index 6e46ec67ca8b..21a695cff17f 100644
> --- a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> +++ b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> @@ -337,9 +337,10 @@ void intel_crtc_state_dump(const struct intel_crtc_s=
tate *pipe_config,
>  	drm_printf(&p, "pipe mode: " DRM_MODE_FMT "\n",
>  		   DRM_MODE_ARG(&pipe_config->hw.pipe_mode));
>  	intel_dump_crtc_timings(&p, &pipe_config->hw.pipe_mode);
> -	drm_printf(&p, "port clock: %d, pixel rate %d, min cdclk %d, min voltag=
e level %d\n",
> -		   pipe_config->port_clock, pipe_config->pixel_rate,
> -		   pipe_config->min_cdclk, pipe_config->min_voltage_level);
> +	drm_printf(&p, "port clock: %d, ssc: %s, pixel rate %d, min cdclk %d, m=
in voltage level %d\n",
> +		   pipe_config->port_clock, str_yes_no(pipe_config->ssc),
> +		   pipe_config->pixel_rate, pipe_config->min_cdclk,
> +		   pipe_config->min_voltage_level);
>=20=20
>  	drm_printf(&p, "linetime: %d, ips linetime: %d\n",
>  		   pipe_config->linetime, pipe_config->ips_linetime);
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 19caae633d29..91dd9d3c9f35 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -5598,6 +5598,7 @@ intel_pipe_config_compare(const struct intel_crtc_s=
tate *current_config,
>  		PIPE_CONF_CHECK_I(hw.adjusted_mode.crtc_clock);
>  	}
>  	PIPE_CONF_CHECK_I(port_clock);
> +	PIPE_CONF_CHECK_BOOL(ssc);
>=20=20
>  	PIPE_CONF_CHECK_I(min_voltage_level);
>=20=20
> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers=
/gpu/drm/i915/display/intel_display_types.h
> index 514ca067e139..de1fd7e142bd 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -1151,6 +1151,9 @@ struct intel_crtc_state {
>  	 * work correctly, we need to track this at runtime.*/
>  	bool sdvo_tv_clock;
>=20=20
> +	/* Use spread spectrum clock (SSC)? */
> +	bool ssc;
> +
>  	/*
>  	 * crtc bandwidth limit, don't increase pipe bpp or clock if not really
>  	 * required. This is set in the 2nd loop of calling encoder's
> diff --git a/drivers/gpu/drm/i915/display/intel_dpll.c b/drivers/gpu/drm/=
i915/display/intel_dpll.c
> index 20fd091cb9db..5bb2acabda20 100644
> --- a/drivers/gpu/drm/i915/display/intel_dpll.c
> +++ b/drivers/gpu/drm/i915/display/intel_dpll.c
> @@ -20,7 +20,6 @@
>  #include "intel_lt_phy.h"
>  #include "intel_lvds.h"
>  #include "intel_lvds_regs.h"
> -#include "intel_panel.h"
>  #include "intel_pps.h"
>  #include "vlv_dpio_phy_regs.h"
>  #include "vlv_sideband.h"
> @@ -431,6 +430,9 @@ void i9xx_crtc_clock_get(struct intel_crtc_state *crt=
c_state)
>  	int port_clock;
>  	int refclk =3D i9xx_pll_refclk(crtc_state);
>=20=20
> +	if ((dpll & PLL_REF_INPUT_MASK) =3D=3D PLLB_REF_INPUT_SPREADSPECTRUMIN)
> +		crtc_state->ssc =3D true;
> +
>  	if ((dpll & DISPLAY_RATE_SELECT_FPA1) =3D=3D 0)
>  		fp =3D hw_state->fp0;
>  	else
> @@ -1059,8 +1061,7 @@ static u32 i9xx_dpll(const struct intel_crtc_state =
*crtc_state,
>=20=20
>  	if (crtc_state->sdvo_tv_clock)
>  		dpll |=3D PLL_REF_INPUT_TVCLKINBC;
> -	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS) &&
> -		 intel_panel_use_ssc(display))
> +	else if (crtc_state->ssc)
>  		dpll |=3D PLLB_REF_INPUT_SPREADSPECTRUMIN;
>  	else
>  		dpll |=3D PLL_REF_INPUT_DREFCLK;
> @@ -1127,8 +1128,7 @@ static u32 i8xx_dpll(const struct intel_crtc_state =
*crtc_state,
>  	    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DVO))
>  		dpll |=3D DPLL_DVO_2X_MODE;
>=20=20
> -	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS) &&
> -	    intel_panel_use_ssc(display))
> +	if (crtc_state->ssc)
>  		dpll |=3D PLLB_REF_INPUT_SPREADSPECTRUMIN;
>  	else
>  		dpll |=3D PLL_REF_INPUT_DREFCLK;
> @@ -1198,7 +1198,7 @@ static int ilk_fb_cb_factor(const struct intel_crtc=
_state *crtc_state)
>  	struct intel_display *display =3D to_intel_display(crtc_state);
>=20=20
>  	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS) &&
> -	    ((intel_panel_use_ssc(display) && display->vbt.lvds_ssc_freq =3D=3D=
 100000) ||
> +	    ((crtc_state->ssc && display->vbt.lvds_ssc_freq =3D=3D 100000) ||
>  	     (HAS_PCH_IBX(display) && intel_is_dual_link_lvds(display))))
>  		return 25;
>=20=20
> @@ -1287,8 +1287,7 @@ static u32 ilk_dpll(const struct intel_crtc_state *=
crtc_state,
>  	}
>  	WARN_ON(reduced_clock->p2 !=3D clock->p2);
>=20=20
> -	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS) &&
> -	    intel_panel_use_ssc(display))
> +	if (crtc_state->ssc)
>  		dpll |=3D PLLB_REF_INPUT_SPREADSPECTRUMIN;
>  	else
>  		dpll |=3D PLL_REF_INPUT_DREFCLK;
> @@ -1323,14 +1322,14 @@ static int ilk_crtc_compute_clock(struct intel_at=
omic_state *state,
>  	if (!crtc_state->has_pch_encoder)
>  		return 0;
>=20=20
> -	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS)) {
> -		if (intel_panel_use_ssc(display)) {
> -			drm_dbg_kms(display->drm,
> -				    "using SSC reference clock of %d kHz\n",
> -				    display->vbt.lvds_ssc_freq);
> -			refclk =3D display->vbt.lvds_ssc_freq;
> -		}
> +	if (crtc_state->ssc) {
> +		refclk =3D display->vbt.lvds_ssc_freq;
>=20=20
> +		drm_dbg_kms(display->drm,
> +			    "using SSC reference clock of %d kHz\n", refclk);
> +	}
> +
> +	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS)) {
>  		if (intel_is_dual_link_lvds(display)) {
>  			if (refclk =3D=3D 100000)
>  				limit =3D &ilk_limits_dual_lvds_100m;
> @@ -1494,14 +1493,14 @@ static int g4x_crtc_compute_clock(struct intel_at=
omic_state *state,
>  	const struct intel_limit *limit;
>  	int refclk =3D 96000;
>=20=20
> -	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS)) {
> -		if (intel_panel_use_ssc(display)) {
> -			refclk =3D display->vbt.lvds_ssc_freq;
> -			drm_dbg_kms(display->drm,
> -				    "using SSC reference clock of %d kHz\n",
> -				    refclk);
> -		}
> +	if (crtc_state->ssc) {
> +		refclk =3D display->vbt.lvds_ssc_freq;
> +
> +		drm_dbg_kms(display->drm,
> +			    "using SSC reference clock of %d kHz\n", refclk);
> +	}
>=20=20
> +	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS)) {
>  		if (intel_is_dual_link_lvds(display))
>  			limit =3D &intel_limits_g4x_dual_channel_lvds;
>  		else
> @@ -1543,18 +1542,17 @@ static int pnv_crtc_compute_clock(struct intel_at=
omic_state *state,
>  	const struct intel_limit *limit;
>  	int refclk =3D 96000;
>=20=20
> -	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS)) {
> -		if (intel_panel_use_ssc(display)) {
> -			refclk =3D display->vbt.lvds_ssc_freq;
> -			drm_dbg_kms(display->drm,
> -				    "using SSC reference clock of %d kHz\n",
> -				    refclk);
> -		}
> +	if (crtc_state->ssc) {
> +		refclk =3D display->vbt.lvds_ssc_freq;
>=20=20
> +		drm_dbg_kms(display->drm,
> +			    "using SSC reference clock of %d kHz\n", refclk);
> +	}
> +
> +	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS))
>  		limit =3D &pnv_limits_lvds;
> -	} else {
> +	else
>  		limit =3D &pnv_limits_sdvo;
> -	}
>=20=20
>  	if (!crtc_state->clock_set &&
>  	    !pnv_find_best_dpll(limit, crtc_state, crtc_state->port_clock,
> @@ -1581,18 +1579,17 @@ static int i9xx_crtc_compute_clock(struct intel_a=
tomic_state *state,
>  	const struct intel_limit *limit;
>  	int refclk =3D 96000;
>=20=20
> -	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS)) {
> -		if (intel_panel_use_ssc(display)) {
> -			refclk =3D display->vbt.lvds_ssc_freq;
> -			drm_dbg_kms(display->drm,
> -				    "using SSC reference clock of %d kHz\n",
> -				    refclk);
> -		}
> +	if (crtc_state->ssc) {
> +		refclk =3D display->vbt.lvds_ssc_freq;
>=20=20
> +		drm_dbg_kms(display->drm,
> +			    "using SSC reference clock of %d kHz\n", refclk);
> +	}
> +
> +	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS))
>  		limit =3D &intel_limits_i9xx_lvds;
> -	} else {
> +	else
>  		limit =3D &intel_limits_i9xx_sdvo;
> -	}
>=20=20
>  	if (!crtc_state->clock_set &&
>  	    !i9xx_find_best_dpll(limit, crtc_state, crtc_state->port_clock,
> @@ -1621,20 +1618,19 @@ static int i8xx_crtc_compute_clock(struct intel_a=
tomic_state *state,
>  	const struct intel_limit *limit;
>  	int refclk =3D 48000;
>=20=20
> -	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS)) {
> -		if (intel_panel_use_ssc(display)) {
> -			refclk =3D display->vbt.lvds_ssc_freq;
> -			drm_dbg_kms(display->drm,
> -				    "using SSC reference clock of %d kHz\n",
> -				    refclk);
> -		}
> +	if (crtc_state->ssc) {
> +		refclk =3D display->vbt.lvds_ssc_freq;
> +
> +		drm_dbg_kms(display->drm,
> +			    "using SSC reference clock of %d kHz\n", refclk);
> +	}
>=20=20
> +	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_LVDS))
>  		limit =3D &intel_limits_i8xx_lvds;
> -	} else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DVO)) {
> +	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DVO))
>  		limit =3D &intel_limits_i8xx_dvo;
> -	} else {
> +	else
>  		limit =3D &intel_limits_i8xx_dac;
> -	}
>=20=20
>  	if (!crtc_state->clock_set &&
>  	    !i9xx_find_best_dpll(limit, crtc_state, crtc_state->port_clock,
> diff --git a/drivers/gpu/drm/i915/display/intel_lvds.c b/drivers/gpu/drm/=
i915/display/intel_lvds.c
> index 872753478cf2..d2b6f9b7e19e 100644
> --- a/drivers/gpu/drm/i915/display/intel_lvds.c
> +++ b/drivers/gpu/drm/i915/display/intel_lvds.c
> @@ -438,6 +438,8 @@ static int intel_lvds_compute_config(struct intel_ato=
mic_state *state,
>  			return -EINVAL;
>  	}
>=20=20
> +	crtc_state->ssc =3D intel_panel_use_ssc(display);
> +
>  	if (lvds_encoder->a3_power =3D=3D LVDS_A3_POWER_UP)
>  		lvds_bpp =3D 8*3;
>  	else

--=20
Jani Nikula, Intel
