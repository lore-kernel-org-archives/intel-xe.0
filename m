Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44838606A322
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 09:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BpqfRIB7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C159112602;
	Wed, 16 Dec 2026 09:21:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C05A01125FF;
 Wed, 16 Dec 2026 09:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797412880; x=1828948880;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=Bh6if9a1f9xjMjqSTu5B5HyLn1+BwAnbJD5AoYeu6cQ=;
 b=BpqfRIB7ti6usNwMWMm84YrBbP9ld3iTvAmaEa9UXOAYeiruwuzGFiuR
 yV7AGGaukvzFHjPk9mGqUbvO1UVTDVDaqSao6P9b7KZy+ftQO7Tj3C/zy
 5CzLAYNqK3Nx0Y3ap5lr9oECI+d1gRU98LDeL3ldGTcDouyLNk+uB1vhs
 nXFMtflfqT7BHNeLU9LY0jXQ65+s8Ez5nAuSBzPLFPYABXmSaYQkZg0XU
 LEgosMnPk26kMsstjNByshnLgfmWUoqAjAzFRXaXglAbSV/5Jzew1i6DK
 CH60T/ynaGQTFOfDft/FYX0qKu7h3AUg0zs0EHZLbj+laBlTh9KHtUAz5 Q==;
X-CSE-ConnectionGUID: 084j8At4QGO/fvb2KXQe0w==
X-CSE-MsgGUID: PHyUn18VTo+qQAQd3aWZIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6484867"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6484867"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:21:19 -0800
X-CSE-ConnectionGUID: KEJOwaiUS3a2Eke9cXgc6g==
X-CSE-MsgGUID: janIQq72RYumjvVDPVQo0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17530103"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.20])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:21:18 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: sashiko-reviews@lists.linux.dev, Ville Syrjala
 <ville.syrjala@linux.intel.com>, intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 3/4] drm/xe: Enable unclaimed register detection on
 xe for pre-LNL/BMG
In-Reply-To: <sashiko-outbox-270999@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
 <20261215153745.13501-3-ville.syrjala@linux.intel.com>
 <sashiko-outbox-270999@kernel.org>
Date: Wed, 16 Dec 2026 11:21:15 +0200
Message-ID: <3a4ef0ea7ac958577cdd3c5c8d6f440893d24d73@intel.com>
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/i915/display: hardcoded i915.mmio_debug=3D1 log on xe
> --
>
> commit 551f687e3ae133b914b11ea64a3db049b8ca867b
> Author: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
>
> drm/xe: Enable unclaimed register detection on xe for pre-LNL/BMG
>
> This commit enables unclaimed MMIO register detection on xe for pre-LNL/B=
MG
> platforms by selecting tgl_mmio_funcs in intel_de_init(), while explicitly
> keeping it disabled on Battlemage.
>
>> diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i=
915/display/intel_de.c
>> index ed91e70fdabb1..fd6c1ed26ad40 100644
>> --- a/drivers/gpu/drm/i915/display/intel_de.c
>> +++ b/drivers/gpu/drm/i915/display/intel_de.c
>> @@ -627,12 +627,20 @@ void intel_de_init(struct intel_display *display)
>>  		else
>>  			display->mmio.funcs =3D &i9xx_mmio_funcs;
>>  	} else {
>> -		if (DISPLAY_VER(display) >=3D 30)
>> +		/*
>> +		 * TODO: On BMG FPGA_DBG_RM_NOCLAIM is stuck on
>> +		 * while PG1 is disabled. Thus unclaimed register
>> +		 * detection will give false positives while DC5/6
>> +		 * is possible. For now disable it altogether.
>> +		 */
>> +		if (display->platform.battlemage)
>> +			display->mmio.funcs =3D &i9xx_mmio_funcs;
>> +		else if (DISPLAY_VER(display) >=3D 30)
>>  			display->mmio.funcs =3D &ptl_mmio_funcs;
>>  		else if (DISPLAY_VER(display) >=3D 20)
>>  			display->mmio.funcs =3D &lnl_mmio_funcs;
>>  		else
>> -			display->mmio.funcs =3D &i9xx_mmio_funcs;
>> +			display->mmio.funcs =3D &tgl_mmio_funcs;
>
> [Severity: Low]
> Should intel_de_arm_unclaimed_mmio_detection() use display->drm->driver->=
name
> instead of hardcoding i915.mmio_debug=3D1?
>
> Selecting tgl_mmio_funcs sets unclaimed_mmio_check on pre-LNL/BMG xe
> platforms for the first time.  When an unclaimed access is detected with
> mmio_debug=3D0, intel_de_arm_unclaimed_mmio_detection() logs "Please use
> i915.mmio_debug=3D1 for more information.", even though the module parame=
ter on
> xe is xe.mmio_debug.

Let's care about this for intel-display.ko.

--=20
Jani Nikula, Intel
