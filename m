Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63042606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 09:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=USANoYUi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 276891125E4;
	Wed, 16 Dec 2026 09:16:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 974741125E4;
 Wed, 16 Dec 2026 09:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797412574; x=1828948574;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=XRX8yMb4IjXjAHa/G/8qrU/vCzVavfj4gRp+mTIs/lI=;
 b=USANoYUiOO8JqS0oVVGZgkLFC64l3uZmAeVRCIagPgVf0eIJ0dUEflOG
 4xi3qAVfksyz8LjSs0h2cWn1R3JfJ1dOD1dagxg6Fw1L4/qi75/j+KpWu
 DOYK67vkvMstbg7d+p8IybpwN1Gj5Sa3ja9fAZIkTgj1CmSZmfHtlMnN8
 I1LmDuGZ0aKbnxUj0o53zbDvksQi1+PkSa8txNNxu/uA29aPLMBfssNpt
 HKkJ0q0sGDAJgLkw0zBaicVKgCTszVpl3rKo3dod3PwWTDSGtYwqC51Z5
 H4bPw7PK/satEfCjNUuWpm1FBu8Xocdqx8UjfOslMKRqXRYixqsJv0DJx g==;
X-CSE-ConnectionGUID: 0OiTNkd6Rjaav7+/QHE7xw==
X-CSE-MsgGUID: VKlRUA+hQZiNcveG7UmQmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6495492"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6495492"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:16:11 -0800
X-CSE-ConnectionGUID: btNwbvErRra/GRw4VOLoIQ==
X-CSE-MsgGUID: Tq97j2Z/Ro+KNTG+30zZBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="19278322"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.245.20])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:16:09 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 1/4] drm/i915: Call
 intel_display_driver_mmio_suspend_late() during system suspend
In-Reply-To: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
Date: Wed, 16 Dec 2026 11:16:06 +0200
Message-ID: <21d0b64995712575b937b5ddd17077925d679b94@intel.com>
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
> Currently intel_display_driver_mmio_suspend_late() is only
> called during runtime suspend. Also call it during system
> suspend to make the suspend paths more symmetric. The
> resume counterpart (intel_display_driver_mmio_resume_early())
> is already called from both runtime and system resume paths.
>
> Signed-off-by: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>
> ---
>  drivers/gpu/drm/i915/i915_driver.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i9=
15_driver.c
> index 017871b9aaa2..0fbde92b5eaf 100644
> --- a/drivers/gpu/drm/i915/i915_driver.c
> +++ b/drivers/gpu/drm/i915/i915_driver.c
> @@ -1137,6 +1137,8 @@ static int i915_drm_suspend_late(struct drm_device =
*dev, bool hibernation)
>  	if (!dev_priv->uncore.user_forcewake_count)
>  		intel_runtime_pm_driver_release(rpm);
>=20=20
> +	intel_display_driver_mmio_suspend_late(display);
> +

Might be easier for i915+xe unification if this were closer to the
intel_display_driver_pm_suspend_late() call?

Anyway,

Reviewed-by: Jani Nikula <jani.nikula@intel.com>

>  	return ret;
>  }

--=20
Jani Nikula, Intel
