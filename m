Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18330606A334
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 08:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jwUKXRBn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBFE0112062;
	Wed,  9 Dec 2026 08:33:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A83F11206D
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 08:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796805204; x=1828341204;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=l7BUhOXILjMx74TFuv4leaeFOACaHRnobxjj8WSLqSE=;
 b=jwUKXRBn6NddvzHexJwvH6WLi3NKZ19iGiGZNIeI6+pe/Xjy8zq8We3m
 qpFWBywIkiZHrgXu1R2+FiMgdQXdv5HXd4b5a6z52Lt/C7R+eks8zi6I6
 rNxEF2B+EjQECilappJvGn9WEGYuYcY2hVswt6Egq54yzPn3Zk0dGSYU9
 bDv0enMHf6fg+HB6VjQvG2a4YR4bLoEFE0Ls/L8tp4GaOjjhITy9EvdNt
 bB/A7BDRcTFfbwG0/EelS3ORzLPGbIHULrYZxzyMfMJsPn6n+U33Ts0bz
 w/+wqrMb6Qz/Lf6Wt+74ZNWUIUBIFR5+iuraPa3GNDfJrlqlxui24TGrO w==;
X-CSE-ConnectionGUID: fRr7uydYRUm3q7rGp+cuJQ==
X-CSE-MsgGUID: xiKhmtjgRYSxTuMsVrhpSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5772297"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5772297"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:33:23 -0800
X-CSE-ConnectionGUID: vM6uhOiASKOyvjSQeVsIGg==
X-CSE-MsgGUID: 4lMiKgqwQHSdgL7YfiZ1Kg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15330522"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO [10.245.245.60])
 ([10.245.245.60])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:33:20 -0800
Message-ID: <8db2b33a9e2193697311d33fa88509a61c8457be.camel@linux.intel.com>
Subject: Re: [PATCH 1/2] drm/xe: Add enable_media module parameter
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com, 
 matthew.brost@intel.com, umesh.nerlige.ramappa@intel.com, 
 gustavo.sousa@intel.com, matthew.d.roper@intel.com, 
 daniele.ceraolospurio@intel.com, shuicheng.lin@intel.com
Date: Wed, 09 Dec 2026 09:33:17 +0100
In-Reply-To: <20261208203850.236315-5-stuart.summers@intel.com>
References: <20261208203850.236315-4-stuart.summers@intel.com>
 <20261208203850.236315-5-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-08 at 20:38 +0000, Stuart Summers wrote:
> The gt_types_allowed configfs attribute is intended for debug only,
> so provide a supported way to disable the media GT in production.
> Disabling media through the modparam takes precedence over configfs,
> so a single knob is enough to guarantee the media GT is left alone.
>=20
> The parameter is tri-state so that -1 can leave the decision to the
> driver, which currently enables media wherever it is present. It only
> applies to platforms with a standalone media GT.

Did we reach any consensus in whether this should be selectable per
device? I'm missing that from the commit message?

I was thinking about a case where the sysadmin might want to watch
youtube on an integrated gpu while a CRI is churning away with
computations...

/Thomas



>=20
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> ---
> =C2=A0drivers/gpu/drm/xe/xe_configfs.c=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 3 =
+++
> =C2=A0drivers/gpu/drm/xe/xe_defaults.h=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 1 =
+
> =C2=A0drivers/gpu/drm/xe/xe_device.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
| 14 ++++++++++
> =C2=A0drivers/gpu/drm/xe/xe_device.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 1 +
> =C2=A0drivers/gpu/drm/xe/xe_device_types.h |=C2=A0 2 ++
> =C2=A0drivers/gpu/drm/xe/xe_module.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 7 +++++
> =C2=A0drivers/gpu/drm/xe/xe_module.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
|=C2=A0 1 +
> =C2=A0drivers/gpu/drm/xe/xe_pci.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 | 40 +++++++++++++++++++++++---
> --
> =C2=A08 files changed, 63 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_configfs.c
> b/drivers/gpu/drm/xe/xe_configfs.c
> index 3a05e1cd9dda..7f1a809b0999 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c
> @@ -220,6 +220,9 @@
> =C2=A0 * will always return one GT type per line. "primary" and "media"
> are the
> =C2=A0 * GT type names supported by this interface.
> =C2=A0 *
> + * Note that the ``enable_media=3D0`` module parameter takes
> precedence over
> + * this attribute: it disables the media GT even if "media" is
> listed here.
> + *
> =C2=A0 * This attribute can only be set before binding to the device.
> =C2=A0 *
> =C2=A0 * Examples:
> diff --git a/drivers/gpu/drm/xe/xe_defaults.h
> b/drivers/gpu/drm/xe/xe_defaults.h
> index 0884224ef7c7..8d69df72fe4e 100644
> --- a/drivers/gpu/drm/xe/xe_defaults.h
> +++ b/drivers/gpu/drm/xe/xe_defaults.h
> @@ -13,6 +13,7 @@
> =C2=A0#define XE_DEFAULT_GUC_LOG_LEVEL		1
> =C2=A0#endif
> =C2=A0
> +#define XE_DEFAULT_ENABLE_MEDIA			-1
> =C2=A0#define
> XE_DEFAULT_PROBE_DISPLAY		IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
> =C2=A0#define XE_DEFAULT_VRAM_BAR_SIZE		0
> =C2=A0#define
> XE_DEFAULT_FORCE_PROBE			CONFIG_DRM_XE_FORCE_PROBE
> diff --git a/drivers/gpu/drm/xe/xe_device.c
> b/drivers/gpu/drm/xe/xe_device.c
> index d1a6ed2d1500..db68ccaad9a1 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -379,6 +379,20 @@ bool xe_device_is_admin_only(const struct
> xe_device *xe)
> =C2=A0}
> =C2=A0#endif
> =C2=A0
> +/**
> + * xe_device_media_allowed() - Check whether the media IP may be
> used.
> + * @xe: the &xe_device to check
> + *
> + * Returns the decision latched during early probe, see
> + * &xe_device.info.media_allowed.
> + *
> + * Return: true if the media GT may be used, false otherwise.
> + */
> +bool xe_device_media_allowed(const struct xe_device *xe)
> +{
> +	return xe->info.media_allowed;
> +}
> +
> =C2=A0/* Number of allocated struct xe_device */
> =C2=A0static atomic_t xe_device_count;
> =C2=A0
> diff --git a/drivers/gpu/drm/xe/xe_device.h
> b/drivers/gpu/drm/xe/xe_device.h
> index 6b1e48369bdd..19b8914cd047 100644
> --- a/drivers/gpu/drm/xe/xe_device.h
> +++ b/drivers/gpu/drm/xe/xe_device.h
> @@ -282,6 +282,7 @@ static inline bool xe_device_is_admin_only(const
> struct xe_device *xe)
> =C2=A0}
> =C2=A0#endif
> =C2=A0
> +bool xe_device_media_allowed(const struct xe_device *xe);
> =C2=A0void xe_device_exit(void);
> =C2=A0
> =C2=A0/*
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h
> b/drivers/gpu/drm/xe/xe_device_types.h
> index b1674a9e6c8c..594bec394597 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -233,6 +233,8 @@ struct xe_device {
> =C2=A0		u8 has_pt_mirror:1;
> =C2=A0		/** @info.is_dgfx: is discrete device */
> =C2=A0		u8 is_dgfx:1;
> +		/** @info.media_allowed: Media IP may be used */
> +		u8 media_allowed:1;
> =C2=A0		/** @info.needs_scratch: needs scratch page for oob
> prefetch to work */
> =C2=A0		u8 needs_scratch:1;
> =C2=A0		/**
> diff --git a/drivers/gpu/drm/xe/xe_module.c
> b/drivers/gpu/drm/xe/xe_module.c
> index 897724cb5cfb..029443ec252a 100644
> --- a/drivers/gpu/drm/xe/xe_module.c
> +++ b/drivers/gpu/drm/xe/xe_module.c
> @@ -22,6 +22,7 @@
> =C2=A0#include "xe_sched_job.h"
> =C2=A0
> =C2=A0struct xe_modparam xe_modparam =3D {
> +	.enable_media =3D		XE_DEFAULT_ENABLE_MEDIA,
> =C2=A0	.probe_display =3D	XE_DEFAULT_PROBE_DISPLAY,
> =C2=A0	.guc_log_level =3D	XE_DEFAULT_GUC_LOG_LEVEL,
> =C2=A0	.force_probe =3D		XE_DEFAULT_FORCE_PROBE,
> @@ -38,6 +39,12 @@ module_param_named(svm_notifier_size,
> xe_modparam.svm_notifier_size, uint, 0600)
> =C2=A0MODULE_PARM_DESC(svm_notifier_size, "Set the svm notifier size in
> MiB, must be power of 2 "
> =C2=A0		 "[default=3D"
> __stringify(XE_DEFAULT_SVM_NOTIFIER_SIZE) "]");
> =C2=A0
> +module_param_named(enable_media, xe_modparam.enable_media, int,
> 0444);
> +MODULE_PARM_DESC(enable_media, "Enable the standalone media GT, when
> present (-1=3Dauto, 0=3Ddisable, 1=3Denable). "
> +		 "Disabling overrides any media GT selected via the
> gt_types_allowed "
> +		 "configfs attribute "
> +		 "[default=3D" __stringify(XE_DEFAULT_ENABLE_MEDIA)
> "]");
> +
> =C2=A0#if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
> =C2=A0module_param_named(probe_display, xe_modparam.probe_display, bool,
> 0444);
> =C2=A0MODULE_PARM_DESC(probe_display, "Probe display HW, otherwise it's
> left untouched "
> diff --git a/drivers/gpu/drm/xe/xe_module.h
> b/drivers/gpu/drm/xe/xe_module.h
> index 6272d9e41207..ffa5ca462207 100644
> --- a/drivers/gpu/drm/xe/xe_module.h
> +++ b/drivers/gpu/drm/xe/xe_module.h
> @@ -12,6 +12,7 @@ struct work_struct;
> =C2=A0
> =C2=A0/* Module modprobe variables */
> =C2=A0struct xe_modparam {
> +	int enable_media;
> =C2=A0	bool probe_display;
> =C2=A0	int force_vram_bar_size;
> =C2=A0	int guc_log_level;
> diff --git a/drivers/gpu/drm/xe/xe_pci.c
> b/drivers/gpu/drm/xe/xe_pci.c
> index 2af9258f74b1..339c8af8571c 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -654,7 +654,7 @@ static int read_gmdid(struct xe_device *xe, enum
> xe_gmdid_type type, u32 *ver, u
> =C2=A0		int err;
> =C2=A0
> =C2=A0		/* Don't try to read media ver if media GT is not
> allowed */
> -		if (type =3D=3D GMDID_MEDIA &&
> !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> +		if (type =3D=3D GMDID_MEDIA &&
> !xe_device_media_allowed(xe)) {
> =C2=A0			*ver =3D *revid =3D 0;
> =C2=A0			return 0;
> =C2=A0		}
> @@ -676,8 +676,21 @@ static int read_gmdid(struct xe_device *xe, enum
> xe_gmdid_type type, u32 *ver, u
> =C2=A0		xe_guc_comm_init_early(&gt->uc.guc);
> =C2=A0
> =C2=A0		err =3D xe_gt_sriov_vf_bootstrap(gt);
> -		if (err)
> +		if (err) {
> +			/*
> +			 * The PF may have disabled media
> independently of this
> +			 * VF's own decision, leaving no media GuC
> to talk to.
> +			 */
> +			if (type =3D=3D GMDID_MEDIA) {
> +				drm_info(&xe->drm,
> +					 "media not available from
> PF (%pe), continuing without media\n",
> +					 ERR_PTR(err));
> +				xe->info.media_allowed =3D false;
> +				*ver =3D *revid =3D 0;
> +				return 0;
> +			}
> =C2=A0			return err;
> +		}
> =C2=A0
> =C2=A0		val =3D xe_gt_sriov_vf_gmdid(gt);
> =C2=A0	} else {
> @@ -791,6 +804,18 @@ static int xe_probe_info_early(struct xe_device
> *xe,
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> +/*
> + * Whether the user wants media at all.=C2=A0 The default (-1) leaves th=
e
> decision
> + * to the driver.
> + */
> +static bool media_wanted(struct xe_device *xe)
> +{
> +	if (xe_modparam.enable_media < 0)
> +		return true;
> +
> +	return xe_modparam.enable_media;
> +}
> +
> =C2=A0/*
> =C2=A0 * Initialize device info content that only depends on static
> driver_data
> =C2=A0 * passed to the driver at probe time from PCI ID table.
> @@ -817,6 +842,9 @@ static int xe_info_init_early(struct xe_device
> *xe,
> =C2=A0
> =C2=A0	xe_wa_process_device_oob(xe);
> =C2=A0
> +	xe->info.media_allowed =3D media_wanted(xe) &&
> +		xe_configfs_media_gt_allowed(to_pci_dev(xe-
> >drm.dev));
> +
> =C2=A0	xe->info.dma_mask_size =3D desc->dma_mask_size;
> =C2=A0	xe->info.va_bits =3D desc->va_bits;
> =C2=A0	xe->info.vm_max_level =3D desc->vm_max_level;
> @@ -966,13 +994,13 @@ static struct xe_gt *alloc_media_gt(struct
> xe_tile *tile,
> =C2=A0	struct xe_device *xe =3D tile_to_xe(tile);
> =C2=A0	struct xe_gt *gt;
> =C2=A0
> -	if (!xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev)))
> {
> -		xe_tile_info(tile, "Media GT disabled via
> configfs\n");
> +	if (MEDIA_VER(xe) < 13 || !media_desc)
> =C2=A0		return NULL;
> -	}
> =C2=A0
> -	if (MEDIA_VER(xe) < 13 || !media_desc)
> +	if (!xe_device_media_allowed(xe)) {
> +		xe_tile_info(tile, "Media GT disabled\n");
> =C2=A0		return NULL;
> +	}
> =C2=A0
> =C2=A0	gt =3D xe_gt_alloc(tile);
> =C2=A0	if (IS_ERR(gt))
