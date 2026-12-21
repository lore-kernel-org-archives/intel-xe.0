Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FC4606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GXTVRdN1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A03AB10F6F9;
	Mon, 21 Dec 2026 14:45:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C27D110E2FD;
 Mon, 21 Dec 2026 14:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797864317; x=1829400317;
 h=message-id:subject:from:to:date:in-reply-to:references:
 content-transfer-encoding:mime-version;
 bh=b7oi/sh/78r3YBgxTSTooaiSvO6kohlXYft6iFE0JMc=;
 b=GXTVRdN1NPYbrcC1laY4CkOuhteefT2I8a+OfgePihQ1cEyq1mRp4cok
 TdbA/0FOYuLKzW+RnMHIoejkvxx4vchVsTip1rQve+eetSWYjnv3P0dXO
 KbkdVLofcsxNmRcPo+/1+l4O9BZBpYU0zKsDCdVwAqhwS4sTbR7JJHrxB
 P3JFkY915/OhUXVbT1/o2mIDBEJLAbdYTZ4cm5xRIlM2TBPA6swfno2/1
 uwaI7FjAXGmUSBb1lil398wwNhOLtM7a5StQQNfdrYqmHgDre4X1BOe+H
 5k7y5+5lHz4XooSIWU8BtiZJHFA6r+EfgpsBDqVO6LgZRYz6C8pg+PaS7 g==;
X-CSE-ConnectionGUID: oZf6oashTzaWN0wq3yDxMA==
X-CSE-MsgGUID: FL7VxXBZTTSrGfRXEnDERA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6958732"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6958732"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:45:16 -0800
X-CSE-ConnectionGUID: ZB9yMNF2QeefHLY7OE7LRA==
X-CSE-MsgGUID: hPkKzR6vR+ONDJvf3/dWyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18910331"
Received: from alekseim-mobl.ger.corp.intel.com (HELO [10.245.245.134])
 ([10.245.245.134])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:45:15 -0800
Message-ID: <0b7aa9c6f34fe055cdd287446e1381d56d9c2a80.camel@linux.intel.com>
Subject: Re: [PATCH v2 04/13] drm/xe/display: Distinguish failed system
 suspend recovery
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Imre Deak <imre.deak@intel.com>, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org
Date: Mon, 21 Dec 2026 15:45:04 +0100
In-Reply-To: <20261207192418.1584765-5-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-5-imre.deak@intel.com>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 21:24 +0200, Imre Deak wrote:
> A suspend failure before xe_irq_suspend() resumes display while its
> HPD
> interrupts are still enabled. Pass that condition to the display
> resume
> path so a later DDI-pool change can preserve its cached assignments
> and
> HPD source tables on recovery.
>=20
> Normal system resume continues after interrupt reset/postinstall,
> with HPD
> masked until display initialization completes. Document replacing
> this
> distinction with display-only interrupt shutdown/reinitialization
> once
> those hooks are available.
>=20
> Signed-off-by: Imre Deak <imre.deak@intel.com>

Acked-by: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com> # For
merging through drm-intel-next


Thanks,
Thomas



> ---
> =C2=A0drivers/gpu/drm/xe/display/xe_display.c | 7 ++++++-
> =C2=A0drivers/gpu/drm/xe/display/xe_display.h | 4 ++--
> =C2=A0drivers/gpu/drm/xe/xe_device.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 | 4 ++--
> =C2=A03 files changed, 10 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/display/xe_display.c
> b/drivers/gpu/drm/xe/display/xe_display.c
> index 6a179d0683e50..0f35105b7d29c 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.c
> +++ b/drivers/gpu/drm/xe/display/xe_display.c
> @@ -283,7 +283,12 @@ void xe_display_pm_resume_early(struct xe_device
> *xe)
> =C2=A0	intel_display_driver_pm_resume_early(display);
> =C2=A0}
> =C2=A0
> -void xe_display_pm_resume(struct xe_device *xe)
> +/*
> + * FIXME: Disable display-only interrupts at the end of
> xe_display_pm_suspend()
> + * and reinitialize them here, including failed-suspend recovery.
> That would
> + * remove the need to distinguish recovery without an interrupt
> reset.
> + */
> +void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed)
> =C2=A0{
> =C2=A0	struct intel_display *display =3D xe->display;
> =C2=A0
> diff --git a/drivers/gpu/drm/xe/display/xe_display.h
> b/drivers/gpu/drm/xe/display/xe_display.h
> index 6c580d9593b03..79f94be0cfb65 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.h
> +++ b/drivers/gpu/drm/xe/display/xe_display.h
> @@ -41,7 +41,7 @@ void xe_display_irq_postinstall(struct xe_device
> *xe);
> =C2=A0void xe_display_pm_suspend(struct xe_device *xe);
> =C2=A0void xe_display_pm_suspend_late(struct xe_device *xe);
> =C2=A0void xe_display_pm_resume_early(struct xe_device *xe);
> -void xe_display_pm_resume(struct xe_device *xe);
> +void xe_display_pm_resume(struct xe_device *xe, bool
> suspend_failed);
> =C2=A0void xe_display_pm_runtime_suspend(struct xe_device *xe);
> =C2=A0void xe_display_pm_runtime_suspend_late(struct xe_device *xe);
> =C2=A0void xe_display_pm_runtime_resume_early(struct xe_device *xe);
> @@ -80,7 +80,7 @@ static inline void
> xe_display_irq_postinstall(struct xe_device *xe) {}
> =C2=A0static inline void xe_display_pm_suspend(struct xe_device *xe) {}
> =C2=A0static inline void xe_display_pm_suspend_late(struct xe_device *xe)
> {}
> =C2=A0static inline void xe_display_pm_resume_early(struct xe_device *xe)
> {}
> -static inline void xe_display_pm_resume(struct xe_device *xe) {}
> +static inline void xe_display_pm_resume(struct xe_device *xe, bool
> suspend_failed) {}
> =C2=A0static inline void xe_display_pm_runtime_suspend(struct xe_device
> *xe) {}
> =C2=A0static inline void xe_display_pm_runtime_suspend_late(struct
> xe_device *xe) {}
> =C2=A0static inline void xe_display_pm_runtime_resume_early(struct
> xe_device *xe) {}
> diff --git a/drivers/gpu/drm/xe/xe_device.c
> b/drivers/gpu/drm/xe/xe_device.c
> index d1a6ed2d1500c..195c3fbdf990f 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1480,7 +1480,7 @@ int xe_device_suspend(struct xe_device *xe,
> bool hibernate, bool flr)
> =C2=A0	return 0;
> =C2=A0
> =C2=A0err_display:
> -	xe_display_pm_resume(xe);
> +	xe_display_pm_resume(xe, true);
> =C2=A0	xe_pxp_pm_resume(xe->pxp);
> =C2=A0	xe_hwmon_suspend_abort(xe);
> =C2=A0	return err;
> @@ -1563,7 +1563,7 @@ int xe_device_resume(struct xe_device *xe, bool
> flr)
> =C2=A0		 * Try to bring up display before bailing from GT
> resume failure,
> =C2=A0		 * so we don't leave the user clueless with a blank
> screen.
> =C2=A0		 */
> -		xe_display_pm_resume(xe);
> +		xe_display_pm_resume(xe, false);
> =C2=A0		if (err)
> =C2=A0			return err;
> =C2=A0
