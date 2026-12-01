Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D8F606A33D
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 15:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CxNFvb5/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19CAE10E9C7;
	Tue,  1 Dec 2026 15:39:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CEB610E9C7
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 15:39:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796139580; x=1827675580;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=8o9D8JdTGvakxl/+VehDZY8zyEI4AH7kjgNnMDLIpnU=;
 b=CxNFvb5/8BAW7rq2COcQ2jw2kPDBhClQ9G2hyG445Z4/DPhgGmQ5wJn2
 FELVD220apq2LjqX98uFJOZXu7BDR/R8yWZiI7s711PD1KjDI25S0Bino
 6gCH573FUUg6cwE3RIRQBHGn0QaVyo0EBbrP8Gvln+RxNmhULWKUOWg2d
 bDv+5RyPpZisRejmPMOpsLlkgrZsJATEiw5qALamgeAD9Ulvgidx2tEAS
 fe38VCI+QgEzogehouRl3OljkfmcPyzPeIIUy/bgCA1K860F23Dsw1Ut/
 rcxDQHoQqyk4bh/Nsy0wGcRE37OIzDU7MUOWtJLMxefM/qByY59LW1ugQ Q==;
X-CSE-ConnectionGUID: ZShNjjA7R9y23/D78zhlLA==
X-CSE-MsgGUID: BDdM0bFYQTeMUGYnJlJ35w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4870378"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4870378"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:39:40 -0800
X-CSE-ConnectionGUID: vSdD50atTDuulXG0EglYcA==
X-CSE-MsgGUID: LYNBRCgfRXSBjMM7g6oYQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13133897"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [10.245.245.63])
 ([10.245.245.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:39:39 -0800
Message-ID: <e5771642191d44eaba9905467a5a97244e64610c.camel@linux.intel.com>
Subject: Re: [PATCH] drm/xe: Exclude imported dma-buf BOs from the TT budget
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: intel-xe@lists.freedesktop.org, Matthew Auld <matthew.auld@intel.com>
Date: Tue, 01 Dec 2026 16:39:20 +0100
In-Reply-To: <20261127035202.2792551-2-himal.prasad.ghimiray@intel.com>
References: <20261127035202.2792551-2-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-11-27 at 09:22 +0530, Himal Prasad Ghimiray wrote:
> Imported dma-bufs (ttm_bo_type_sg) use external pages, not host RAM,
> so they should not count against the TT budget. Count only
> non-imported BOs in a new mem.sys_mgr_charged counter and check the
> budget against it. The memory region query reports the same value.
>=20
> v2 (Matt, Sashiko)
> =C2=A0 - Use a separate charged counter instead of subtracting import
> usage
> =C2=A0=C2=A0=C2=A0 from the manager usage, avoiding an unsigned underflow=
 race.
> =C2=A0 - Don't dereference the BO in the free path, since the resource ma=
y
> =C2=A0=C2=A0=C2=A0 have been transferred to a ghost object by then.
> =C2=A0 - Make the memory region query report the charged usage.
>=20
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel
> GPUs")
> Co-developed-by: Matthew Auld <matthew.auld@intel.com>
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> Signed-off-by: Himal Prasad Ghimiray
> <himal.prasad.ghimiray@intel.com>

I wonder, considering Sashiko's reply whether we should re-purpose the
TT charge to be a charge against max dma-mapped memory for this device.
That might help with IOMMU + dma-masks being smaller than available
memory.. But I guess that also requires considering having cgroups
working properly.

With that repurpose, evicting sg bos on shortage actually makes sense.

/Thomas


> ---
> =C2=A0drivers/gpu/drm/xe/xe_device_types.h |=C2=A0 6 +++++
> =C2=A0drivers/gpu/drm/xe/xe_query.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 |=C2=A0 3 ++-
> =C2=A0drivers/gpu/drm/xe/xe_ttm_sys_mgr.c=C2=A0 | 38 ++++++++++++++++++++=
+++++-
> --
> =C2=A0drivers/gpu/drm/xe/xe_ttm_sys_mgr.h=C2=A0 |=C2=A0 3 +++
> =C2=A04 files changed, 45 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h
> b/drivers/gpu/drm/xe/xe_device_types.h
> index 9e0d7d3d07d5..450bfe07b1da 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -301,6 +301,12 @@ struct xe_device {
> =C2=A0		struct xe_vram_region *vram;
> =C2=A0		/** @mem.sys_mgr: system TTM manager */
> =C2=A0		struct ttm_resource_manager sys_mgr;
> +		/**
> +		 * @mem.sys_mgr_charged: bytes charged against the
> @mem.sys_mgr
> +		 * budget. Excludes imported dma-bufs (e.g. peer-GPU
> VRAM mapped
> +		 * for P2P), which consume no local system memory.
> +		 */
> +		atomic64_t sys_mgr_charged;
> =C2=A0		/** @mem.shrinker: system memory shrinker. */
> =C2=A0		struct xe_shrinker *shrinker;
> =C2=A0		/** @mem.stolen_mgr: stolen memory manager. */
> diff --git a/drivers/gpu/drm/xe/xe_query.c
> b/drivers/gpu/drm/xe/xe_query.c
> index 9cc35fc83954..06e1aa6fe128 100644
> --- a/drivers/gpu/drm/xe/xe_query.c
> +++ b/drivers/gpu/drm/xe/xe_query.c
> @@ -26,6 +26,7 @@
> =C2=A0#include "xe_mmio.h"
> =C2=A0#include "xe_oa.h"
> =C2=A0#include "xe_pxp.h"
> +#include "xe_ttm_sys_mgr.h"
> =C2=A0#include "xe_ttm_vram_mgr.h"
> =C2=A0#include "xe_vram_types.h"
> =C2=A0#include "xe_wa.h"
> @@ -278,7 +279,7 @@ static int query_mem_regions(struct xe_device
> *xe,
> =C2=A0	mem_regions->mem_regions[0].instance =3D 0;
> =C2=A0	mem_regions->mem_regions[0].min_page_size =3D PAGE_SIZE;
> =C2=A0	mem_regions->mem_regions[0].total_size =3D man->size <<
> PAGE_SHIFT;
> -	mem_regions->mem_regions[0].used =3D
> ttm_resource_manager_usage(man);
> +	mem_regions->mem_regions[0].used =3D xe_ttm_sys_mgr_usage(xe);
> =C2=A0	mem_regions->num_mem_regions =3D 1;
> =C2=A0
> =C2=A0	for (i =3D XE_PL_VRAM0; i <=3D XE_PL_VRAM1; ++i) {
> diff --git a/drivers/gpu/drm/xe/xe_ttm_sys_mgr.c
> b/drivers/gpu/drm/xe/xe_ttm_sys_mgr.c
> index 9d77ba605aec..24e2c690d992 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_sys_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_sys_mgr.c
> @@ -16,9 +16,15 @@
> =C2=A0
> =C2=A0struct xe_ttm_sys_node {
> =C2=A0	struct ttm_buffer_object *tbo;
> +	bool charged;
> =C2=A0	struct ttm_range_mgr_node base;
> =C2=A0};
> =C2=A0
> +static atomic64_t *to_charged_usage(struct ttm_resource_manager
> *man)
> +{
> +	return &container_of(man, struct xe_device, mem.sys_mgr)-
> >mem.sys_mgr_charged;
> +}
> +
> =C2=A0static inline struct xe_ttm_sys_node *
> =C2=A0to_xe_ttm_sys_node(struct ttm_resource *res)
> =C2=A0{
> @@ -40,10 +46,21 @@ static int xe_ttm_sys_mgr_new(struct
> ttm_resource_manager *man,
> =C2=A0	node->tbo =3D tbo;
> =C2=A0	ttm_resource_init(tbo, place, &node->base.base);
> =C2=A0
> -	if (!(place->flags & TTM_PL_FLAG_TEMPORARY) &&
> -	=C2=A0=C2=A0=C2=A0 ttm_resource_manager_usage(man) > (man->size <<
> PAGE_SHIFT)) {
> -		r =3D -ENOSPC;
> -		goto err_fini;
> +	/*
> +	 * Imported dma-bufs are backed by the exporter (possibly
> peer VRAM),
> +	 * so don't charge them against the local system memory
> budget.
> +	 */
> +	if (tbo->type !=3D ttm_bo_type_sg) {
> +		u64 size =3D node->base.base.size;
> +		u64 usage =3D atomic64_add_return(size,
> to_charged_usage(man));
> +
> +		if (!(place->flags & TTM_PL_FLAG_TEMPORARY) &&
> +		=C2=A0=C2=A0=C2=A0 usage > (man->size << PAGE_SHIFT)) {
> +			atomic64_sub(size, to_charged_usage(man));
> +			r =3D -ENOSPC;
> +			goto err_fini;
> +		}
> +		node->charged =3D true;
> =C2=A0	}
> =C2=A0
> =C2=A0	node->base.mm_nodes[0].start =3D 0;
> @@ -65,6 +82,8 @@ static void xe_ttm_sys_mgr_del(struct
> ttm_resource_manager *man,
> =C2=A0{
> =C2=A0	struct xe_ttm_sys_node *node =3D to_xe_ttm_sys_node(res);
> =C2=A0
> +	if (node->charged)
> +		atomic64_sub(res->size, to_charged_usage(man));
> =C2=A0	ttm_resource_fini(man, res);
> =C2=A0	kfree(node);
> =C2=A0}
> @@ -117,3 +136,14 @@ int xe_ttm_sys_mgr_init(struct xe_device *xe)
> =C2=A0	ttm_resource_manager_set_used(man, true);
> =C2=A0	return drmm_add_action_or_reset(&xe->drm,
> xe_ttm_sys_mgr_fini, xe);
> =C2=A0}
> +
> +/**
> + * xe_ttm_sys_mgr_usage() - System memory charged against the TT
> budget
> + * @xe: The xe device.
> + *
> + * Return: Bytes of system memory in use, excluding imported dma-
> bufs.
> + */
> +u64 xe_ttm_sys_mgr_usage(struct xe_device *xe)
> +{
> +	return atomic64_read(&xe->mem.sys_mgr_charged);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_ttm_sys_mgr.h
> b/drivers/gpu/drm/xe/xe_ttm_sys_mgr.h
> index e8f5cd395b28..0b4678a05986 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_sys_mgr.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_sys_mgr.h
> @@ -6,8 +6,11 @@
> =C2=A0#ifndef _XE_TTM_SYS_MGR_H_
> =C2=A0#define _XE_TTM_SYS_MGR_H_
> =C2=A0
> +#include <linux/types.h>
> +
> =C2=A0struct xe_device;
> =C2=A0
> =C2=A0int xe_ttm_sys_mgr_init(struct xe_device *xe);
> +u64 xe_ttm_sys_mgr_usage(struct xe_device *xe);
> =C2=A0
> =C2=A0#endif
