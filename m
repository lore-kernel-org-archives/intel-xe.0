Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D666C606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 15:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vfg5aE7b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F4F71122E2;
	Wed,  2 Dec 2026 15:25:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A51B1122E2;
 Wed,  2 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796225149; x=1827761149;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=ArBV429cbY0cHMySimaiNmFxRIoEzunO/9nOpUhNspY=;
 b=Vfg5aE7b0QTg4/mZUMseaXmRvKL5G67F3Gwlk/WzhF99muebQddNrekf
 cjzO/kEwwuP/01pXKYgyD/uEZim1mRYkOpNv9XI/gpmpRWoN469QBBfBV
 gbaUJfyoBmrXAx1ZbuDauL/p+pWMVSziVoQ2gLIu0A6ZhSAP/eBMQ/SN/
 ixLstzYAyC1HiBca0PNJY4v6/pTGSUg3Clm6BhfUnDRnVRhoxtsbTNRhX
 7tty1+ctNUy8MbwPhDgEsjJ79PUxpiY2JTkTkJWTyWbOrexdVAGu6Nt3E
 pF5Ing53vdkKfm1LtQ7oXF56dSb+ipaxHLUaweN6EuGaL5rMaZt2BrZ1Z A==;
X-CSE-ConnectionGUID: Kf3sWV69Ro6E4vcJ9ION2w==
X-CSE-MsgGUID: lqn0RwmZSBSuLfbqrOCySA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5158299"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5158299"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:25:48 -0800
X-CSE-ConnectionGUID: m7hTx3RVSI6LNVgs2o6FfQ==
X-CSE-MsgGUID: YIJd0i5DRiCB0WJ5YFhWCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="14073620"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 07:25:46 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 =?utf-8?Q?Micha=C5=82?= Grzelak
 <michal.grzelak@intel.com>, =?utf-8?Q?Micha=C5=82?= Grzelak
 <michal.grzelak@linux.intel.com>
Subject: Re: [PATCH v1 2/4] drm/i915/display: s/vbt_firmware/i915_vbt/
In-Reply-To: <20261126180614.224327-3-michal.grzelak@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261126180614.224327-1-michal.grzelak@linux.intel.com>
 <20261126180614.224327-3-michal.grzelak@linux.intel.com>
Date: Wed, 02 Dec 2026 17:25:43 +0200
Message-ID: <be71cd02d72d9c0ec10a4d143768236739d5c935@intel.com>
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

On Thu, 26 Nov 2026, Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com> w=
rote:
> There is a naming incosistency between debugfs file for capturing VBT
> and module parameter for passing custom one. Stick to one convention of
> naming it i915_vbt.

Please don't rename module parameters for the heck of it. It's a PITA
for users. Internally to the kernel, you can rename stuff willy nilly,
but user facing stuff is different.

Module parameters should *not* repeat the module name, anyway. Even less
so for our display parameters which are shared between drivers.

This would now become i915.i915_vbt, xe.i915_vbt, or (future)
intel-display.i915_vbt, depending on the driver.

Please drop the patch altogether.

The direction we're headed is prefixing the names of the display debugfs
files intel_ instead of i915_. But even there it's just a PITA all over
the place to rename i915_vbt to intel_vbt, because all the documentation
and muscle memory everywhere is i915_vbt.

BR,
Jani.


>
> Cc: Jani Nikula <jani.nikula@intel.com>
> Cc: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
> Signed-off-by: Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_bios.c           | 2 +-
>  drivers/gpu/drm/i915/display/intel_display_params.c | 2 +-
>  drivers/gpu/drm/i915/display/intel_display_params.h | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/=
i915/display/intel_bios.c
> index 01ba0372bbe47..9bd2bc2e042b4 100644
> --- a/drivers/gpu/drm/i915/display/intel_bios.c
> +++ b/drivers/gpu/drm/i915/display/intel_bios.c
> @@ -3185,7 +3185,7 @@ static struct vbt_header *firmware_get_vbt(struct i=
ntel_display *display,
>  {
>  	struct vbt_header *vbt =3D NULL;
>  	const struct firmware *fw =3D NULL;
> -	const char *name =3D display->params.vbt_firmware;
> +	const char *name =3D display->params.i915_vbt;
>  	int ret;
>=20=20
>  	if (!name || !*name)
> diff --git a/drivers/gpu/drm/i915/display/intel_display_params.c b/driver=
s/gpu/drm/i915/display/intel_display_params.c
> index 20398deaa4878..25390b7fe93ad 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_params.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_params.c
> @@ -36,7 +36,7 @@ intel_display_param_named_unsafe(dmc_firmware_path, cha=
rp, 0400,
>  	"DMC firmware path to use instead of the default one. "
>  	"Use /dev/null to disable DMC and runtime PM.");
>=20=20
> -intel_display_param_named_unsafe(vbt_firmware, charp, 0400,
> +intel_display_param_named_unsafe(i915_vbt, charp, 0400,
>  	"Load VBT from specified file under /lib/firmware");
>=20=20
>  intel_display_param_named_unsafe(lvds_channel_mode, int, 0400,
> diff --git a/drivers/gpu/drm/i915/display/intel_display_params.h b/driver=
s/gpu/drm/i915/display/intel_display_params.h
> index 50096a5c961cb..a647f84743d20 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_params.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_params.h
> @@ -24,7 +24,7 @@ struct drm_printer;
>   */
>  #define INTEL_DISPLAY_PARAMS_FOR_EACH(param) \
>  	param(char *, dmc_firmware_path, NULL, 0400) \
> -	param(char *, vbt_firmware, NULL, 0400) \
> +	param(char *, i915_vbt, NULL, 0400) \
>  	param(int, lvds_channel_mode, 0, 0400) \
>  	param(int, panel_use_ssc, -1, 0600) \
>  	param(int, vbt_sdvo_panel_type, -1, 0400) \

--=20
Jani Nikula, Intel
