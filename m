Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C218606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 09:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mFccEciQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C617A1125FF;
	Wed, 16 Dec 2026 09:21:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A2961125FF;
 Wed, 16 Dec 2026 09:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797412856; x=1828948856;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=9NS+TT7EuoYE+LC90fzICZ7MMMNLaG8n8ic9Em95LBw=;
 b=mFccEciQh/NaWjD7uGVdPth0QeDg1hPLDW/wItOnj0ll3sWHg9I0oZ2C
 QJzl/xiP+splYB/52M7clXOQUVOMZvUEreLqBMzMmeKfnl9j/fUv6yoyw
 LZKSC5Yw91DTVOx1YPVoCA7OoIhNx7WNYh6+AoYExeCRTYpEhJMIyCJi2
 lbI3VKVZjJBOONhpcFidbNILvNG7yVMT2RF6fpv+QU9uch2ikJ7kHD6Sp
 vR6A1bPFOUPm9pWQNLBXniwQ5hqC84DC30wMBzr2ehp19A+wXZ6TfViIu
 I1BnSb6nvCvDR3iUGsxlT4pXjk7zkS65YGCckTSwuxkNRle1OrDJd3nN/ Q==;
X-CSE-ConnectionGUID: jV/z6ACfQ2itdXzPIjGAvQ==
X-CSE-MsgGUID: pghXecJXSxixGTpsKB8gdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6484813"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6484813"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:20:56 -0800
X-CSE-ConnectionGUID: EwOIcIqSRWajL/VHylhvZA==
X-CSE-MsgGUID: 1cgKvwGhRFyi6XOy3k5rxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17529873"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.20])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:20:55 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 3/4] drm/xe: Enable unclaimed register detection on
 xe for pre-LNL/BMG
In-Reply-To: <20261215153745.13501-3-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
 <20261215153745.13501-3-ville.syrjala@linux.intel.com>
Date: Wed, 16 Dec 2026 11:20:52 +0200
Message-ID: <e0f1200690d277c5aafb4406bcfd36d62c99816a@intel.com>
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Ville Syrjala <ville.syrjala@linux.intel.com> wrote:
> From: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> Now that the unclaimed register detection code no longer relies
> on the lock we can enable it on xe, without bringing the lock
> along for the ride.
>
> xe only supports TGL+ class hardware, so that's all we have
> to care about here.
>
> The first attempt to enable this for all xe supported platforms
> ended in fire, so let's try to limit this to pre-LNL/BMG at
> first since those platforms already have unclaimed mmio
> detection on i915.
>
> One weird thing here is that the default value for the modparam
> still comes from i915's CONFIG_DRM_I915_DEBUG_MMIO. So xe will
> only get the modparam turned on by default if i915 is also
> included in the build.
>
> Note that BMG has some kind of hardware issue where
> FPGA_DBG_RM_NOCLAIM is permanently set while PG1 is disabled.
> So as soon as we allow DC5/6 we can no longer trust the bit
> to not give false positives. For the time being let's not
> enable unclaimed register detection on BMG at all. Enabling
> it when DC5/6 is not possible could be done, but would
> require some thought. Another option might be to change the
> DMC firmware to always clear the bit on DC5/6 exit, so the
> driver wouldn't see it. Currently the BMG DMC firmware never
> touches FPGA_DBG.
>
> On other platforms FPGA_DBG_RM_NOCLAIM works fine during
> DC5, and just stops detecting unclaimed accesses during DC6.
> The reason for not detection anything when DC6 is enabled
> is probably twofold:
> - if DC6 is actually reached PG0 gets disabled which will
>   reset FPGA_DBG before it can be read back
> - the DMC firmware saves/restores FPGA_DBG when DC6
>   is enabled without applying any kind of mask, so
>   even if DC6 isn't actually reached the bit will get
>   written with 1 (which will clear it) if the saved
>   value had the bit set
>
> v2: Exclude BMG since it's misbehaving
>
> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

Reviewed-by: Jani Nikula <jani.nikula@intel.com>

> ---
>  drivers/gpu/drm/i915/display/intel_de.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i9=
15/display/intel_de.c
> index ed91e70fdabb..fd6c1ed26ad4 100644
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
>  	}
>=20=20
>  	if (display->mmio.funcs->check_for_unclaimed_mmio)

--=20
Jani Nikula, Intel
