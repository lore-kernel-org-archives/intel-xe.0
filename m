Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3022606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 12:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TH0IMrkI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC1A410E86A;
	Tue, 15 Dec 2026 12:31:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 490ED10E298;
 Tue, 15 Dec 2026 12:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797337864; x=1828873864;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version:content-transfer-encoding;
 bh=jHfqizq+PGgP02PuBVQBIo8LjYLrK0fC6N/1vOU2Ozw=;
 b=TH0IMrkIthZCDCtc2ZnTUmApuQBteQ/ijfSgXerf2ORf2cpu2Hbon6jK
 epJ6Zwn3gK2KZpOXMVAcE4NSBaVpQhWaXVcvRzwEtoaO4RKhUaeOLJzvX
 XrMPVMRfpVAmCBOIIwfzlAIsKEF2uQJdJjGIlcuIVCMVyWQK6QQXq6WsA
 DvXys/5U+V+np6qpUZl3Qm/wfA8cJjjVduiJOaQ1pmozVkPCLW8uZLD+K
 7pNp32bfuYAySdRWL7rgU+DHxdHU9AqvZ9RmnKv+Z46fTTRRc3MvqNJJU
 iWg+wcxKb7JTCb4N2NM6j/bPSjCAaTrFK7Z6H50jE5GN/JYVQaFQaNZtd A==;
X-CSE-ConnectionGUID: A1wkptzVQAyQ/Oy70YmFzw==
X-CSE-MsgGUID: jVVZMaoiQwGvMoBY4K47+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="140967"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="140967"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:31:04 -0800
X-CSE-ConnectionGUID: sp8/DLt1SYCVHsii3JPIKQ==
X-CSE-MsgGUID: KI9QV6GNRdilyAeC2dGpTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16771306"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.110])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:31:01 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Vinod Govindapillai <vinod.govindapillai@intel.com>,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Cc: vinod.govindapillai@intel.com, uma.shankar@intel.com,
 antony.chen@intel.com, "Syrjala, Ville" <ville.syrjala@intel.com>, Maarten
 Lankhorst <maarten.lankhorst@intel.com>
Subject: Re: [PATCH] drm/xe: Share frontbuffer tracking per BO
In-Reply-To: <20261215113255.446291-1-vinod.govindapillai@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261215113255.446291-1-vinod.govindapillai@intel.com>
Date: Tue, 15 Dec 2026 14:30:58 +0200
Message-ID: <3efbc473e3614c4326905808780bf720a3444113@intel.com>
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026, Vinod Govindapillai <vinod.govindapillai@intel.com> wr=
ote:
> Multiple framebuffers can reference the same XE buffer object. Track
> frontbuffer plane bits on the BO rather than separately for each
> framebuffer, so DIRTYFB notifications reach FBC and PSR correctly.
>
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/8282
> Suggested-by: Uma Shankar <uma.shankar@intel.com>
> Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>
> ---
>  drivers/gpu/drm/xe/display/xe_display.c     |  2 +
>  drivers/gpu/drm/xe/display/xe_frontbuffer.c | 44 +++++++++++++++++++--
>  drivers/gpu/drm/xe/xe_bo_types.h            |  3 ++
>  drivers/gpu/drm/xe/xe_device_types.h        |  4 ++
>  4 files changed, 50 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe=
/display/xe_display.c
> index 9f452a1317f8b..01218d7faed02 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.c
> +++ b/drivers/gpu/drm/xe/display/xe_display.c
> @@ -503,6 +503,8 @@ int xe_display_probe(struct xe_device *xe)
>  	if (!xe->info.probe_display)
>  		goto no_display;
>=20=20
> +	spin_lock_init(&xe->frontbuffer_lock);
> +
>  	display =3D intel_display_device_probe(pdev, &parent);
>  	if (IS_ERR(display))
>  		return PTR_ERR(display);
> diff --git a/drivers/gpu/drm/xe/display/xe_frontbuffer.c b/drivers/gpu/dr=
m/xe/display/xe_frontbuffer.c
> index 113fc017ee948..74cd4b6dd2970 100644
> --- a/drivers/gpu/drm/xe/display/xe_frontbuffer.c
> +++ b/drivers/gpu/drm/xe/display/xe_frontbuffer.c
> @@ -1,10 +1,13 @@
>  // SPDX-License-Identifier: MIT
>  /* Copyright =C2=A9 2026 Intel Corporation */
>=20=20
> +#include <linux/spinlock.h>
> +
>  #include <drm/drm_gem.h>
>  #include <drm/intel/display_parent_interface.h>
>=20=20
>  #include "intel_frontbuffer.h"
> +#include "xe_bo.h"
>  #include "xe_frontbuffer.h"
>=20=20
>  struct xe_frontbuffer {
> @@ -15,7 +18,18 @@ struct xe_frontbuffer {
>=20=20
>  static struct intel_frontbuffer *xe_frontbuffer_get(struct drm_gem_objec=
t *obj)
>  {
> -	struct xe_frontbuffer *front;
> +	struct xe_bo *bo =3D gem_to_xe_bo(obj);
> +	struct xe_device *xe =3D xe_bo_device(bo);
> +	struct xe_frontbuffer *front, *cur;
> +
> +	spin_lock(&xe->frontbuffer_lock);
> +	cur =3D bo->frontbuffer;
> +	if (cur)
> +		kref_get(&cur->ref);
> +	spin_unlock(&xe->frontbuffer_lock);
> +
> +	if (cur)
> +		return &cur->base;
>=20=20
>  	front =3D kmalloc_obj(*front);
>  	if (!front)
> @@ -28,7 +42,23 @@ static struct intel_frontbuffer *xe_frontbuffer_get(st=
ruct drm_gem_object *obj)
>  	drm_gem_object_get(obj);
>  	front->obj =3D obj;
>=20=20
> -	return &front->base;
> +	spin_lock(&xe->frontbuffer_lock);
> +	cur =3D bo->frontbuffer;
> +	if (cur) {
> +		kref_get(&cur->ref);
> +	} else {
> +		cur =3D front;
> +		bo->frontbuffer =3D cur;
> +	}
> +	spin_unlock(&xe->frontbuffer_lock);
> +
> +	if (cur !=3D front) {
> +		intel_frontbuffer_fini(&front->base);
> +		drm_gem_object_put(front->obj);
> +		kfree(front);
> +	}
> +
> +	return &cur->base;
>  }
>=20=20
>  static void xe_frontbuffer_ref(struct intel_frontbuffer *_front)
> @@ -40,9 +70,15 @@ static void xe_frontbuffer_ref(struct intel_frontbuffe=
r *_front)
>  }
>=20=20
>  static void frontbuffer_release(struct kref *ref)
> +	__releases(&xe->frontbuffer_lock)
>  {
>  	struct xe_frontbuffer *front =3D
>  		container_of(ref, typeof(*front), ref);
> +	struct xe_bo *bo =3D gem_to_xe_bo(front->obj);
> +	struct xe_device *xe =3D xe_bo_device(bo);
> +
> +	bo->frontbuffer =3D NULL;
> +	spin_unlock(&xe->frontbuffer_lock);
>=20=20
>  	intel_frontbuffer_fini(&front->base);
>=20=20
> @@ -55,8 +91,10 @@ static void xe_frontbuffer_put(struct intel_frontbuffe=
r *_front)
>  {
>  	struct xe_frontbuffer *front =3D
>  		container_of(_front, typeof(*front), base);
> +	struct xe_bo *bo =3D gem_to_xe_bo(front->obj);
> +	struct xe_device *xe =3D xe_bo_device(bo);
>=20=20
> -	kref_put(&front->ref, frontbuffer_release);
> +	kref_put_lock(&front->ref, frontbuffer_release, &xe->frontbuffer_lock);
>  }
>=20=20
>  static void xe_frontbuffer_flush_for_display(struct intel_frontbuffer *f=
ront)
> diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_=
types.h
> index beae25d3ad4be..46ffeeb184508 100644
> --- a/drivers/gpu/drm/xe/xe_bo_types.h
> +++ b/drivers/gpu/drm/xe/xe_bo_types.h
> @@ -21,6 +21,7 @@ struct xe_device;
>  struct xe_mem_pool_node;
>  struct xe_vm;
>  struct xe_exec_queue;
> +struct xe_frontbuffer;
>=20=20
>  #define XE_BO_MAX_PLACEMENTS	3
>=20=20
> @@ -39,6 +40,8 @@ struct xe_exec_queue;
>  struct xe_bo {
>  	/** @ttm: TTM base buffer object */
>  	struct ttm_buffer_object ttm;
> +	/** @frontbuffer: Shared display frontbuffer, protected by xe_frontbuff=
er_lock */
> +	struct xe_frontbuffer *frontbuffer;
>  	/** @backup_obj: The backup object when pinned and suspended (vram only=
) */
>  	struct xe_bo *backup_obj;
>  	/** @parent_obj: Ref to parent bo if this a backup_obj */
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe=
_device_types.h
> index b1674a9e6c8c2..f45e3d3cba70e 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -7,6 +7,7 @@
>  #define _XE_DEVICE_TYPES_H_
>=20=20
>  #include <linux/pci.h>
> +#include <linux/spinlock_types.h>
>  #include <linux/workqueue.h>
>=20=20
>  #include <drm/drm_device.h>
> @@ -99,6 +100,9 @@ struct xe_device {
>  #if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
>  	/** @display: display device data, must be placed after drm device memb=
er */
>  	struct intel_display *display;
> +
> +	/** @frontbuffer_lock: Protects BO frontbuffer lookup and lifetime. */
> +	spinlock_t frontbuffer_lock;

Without looking into the problem or the solution *at all*, the code
smell for this line is bad.

We've worked so hard to minimize all display-related stuff to the one
pointer above, and adding more feels like a small defeat. This sticks
out like a sore thumb.


BR,
Jani.

>  #endif
>=20=20
>  	/** @devcoredump: device coredump */

--=20
Jani Nikula, Intel
