Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B2D606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 14:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ACjWecnB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7628D10EFF3;
	Tue, 22 Dec 2026 14:26:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C028210FB15
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 14:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797949575; x=1829485575;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=ZeJFPoCDc4aVcFssvgfTIEyKX85MBYuAVEanMttsG28=;
 b=ACjWecnBiQQWkkFTBXKpfGis1HVTMFiKOElTtf7mzaACw8tCC+LJkfqF
 haaKQUTjpZDGpDpqJVsxWSEDa/XwGf4mgqSJwm2P88rp4vx5XPGuDEqG7
 IwrqeNKKqzAYMNk1WQb91Q12kRTq22MstTSLjjeDBtr1qFTZGSMx1Udw0
 cNWNtGTZxI7i7Iw92sO4F74XbEtrsvf2Nr3ncZwqmAtAp7Svpuq3Gen1f
 CnLoinwFi2Ti23zVmwhpF0FOzPwEXDZPfsZqF2xohq3CUN4DSgz9XCUyL
 d3aCT4B8Dgy78SJnO2jVJuipXHi/dCH4bWMZC6f+r7iWhOuwCSV8y/A7O g==;
X-CSE-ConnectionGUID: KMmq7PrORoqGQ6DcqhCEng==
X-CSE-MsgGUID: 7FPPtsx4QdWH+0zaNVQFuA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6945031"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6945031"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:26:14 -0800
X-CSE-ConnectionGUID: iViJ4TRyQcSWBC+J3v6QWA==
X-CSE-MsgGUID: 1dWtDth8R/a43VQl+6bDtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18943367"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.244.51])
 ([10.245.244.51])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:26:14 -0800
Message-ID: <9ff1ac56-1e31-47cb-9d92-2792043dd464@intel.com>
Date: Tue, 22 Dec 2026 14:26:11 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 6/8] drm/xe/vram: Allow splitting a region into pools
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-7-piotr.piorkowski@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261208120838.1094716-7-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 12:08, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> 
> Add xe_ttm_vram_mgr_add_zone() and xe_vram_pool_create() to carve a
> dedicated zone out of a tile VRAM region before its manager is
> initialized. zones[0], and with it the general pool, is shrunk by the
> same size, and the manager later creates a separate buddy allocator for
> the new zone.
> 
> Buddy offsets are zone relative, so the general pool can only use 1G
> pages if its zone starts at a 1G aligned offset. Carve the new zone out
> of the top of the region, so the general pool keeps starting at 0.
> 
> The BAR maps a region from its bottom, so on small BAR only the bottom
> is CPU visible. A zone is a single range, so only one zone can span both
> the CPU visible and the non-visible part. Keep that zone the general
> one: on small BAR, carve the new zone out of the bottom of the region,
> it has to fit in the CPU visible range and leave some of it to the
> general pool. Kernel allocations need CPU access, so this keeps a kernel
> pool CPU visible, at the cost of 1G pages in the general pool.

I have some early local WIP patches to try to teach GPU buddy a non-zero 
offset (gpu_buddy_init_offset), which I think would help here. Plus I 
think maybe leads to other cleanup/simplification.

> 
> The general pool always exists, so only a kernel pool can be created.
> 
> The new pool is not used until the caller publishes it in the tile,
> e.g. in tile->mem.kernel_vram. Nothing calls xe_vram_pool_create() yet,
> a follow-up change will use it to reserve kernel-only VRAM.
> 
> v5:
>   - Do the split in the VRAM manager zones, the pool only points to the
>     new zone (Matthew Auld).
>   - Reword commit message (Matthew Auld).
>   - Log the new pool with xe_log_info() like the rest of the VRAM setup.
>   - Keep only the general pool across the end of the CPU visible range,
>     a new zone has to fit below it.
>   - Only allow creating a kernel pool.
> 
> v6:
>   - Carve the new zone out of the top of the region, unless on small BAR,
>     so the general pool keeps 1G pages (Sashiko).
> 
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

> ---
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 59 +++++++++++++++++
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
>   drivers/gpu/drm/xe/xe_vram.c         | 97 +++++++++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_vram.h         |  2 +
>   4 files changed, 159 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 0efc0a9e8d1d5..0c31dcd78eeea 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -626,6 +626,65 @@ void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size)
>   	mgr->num_zones = 1;
>   }
>   
> +/**
> + * xe_ttm_vram_mgr_add_zone - Carve a new zone out of a region
> + * @mgr: the VRAM manager, not initialized yet
> + * @size: size of the new zone
> + * @top: carve the new zone out of the top of zones[0], not the bottom
> + *
> + * Carve the new zone out of zones[0] and shrink zones[0] by the same size.
> + * With @top, the new zone is carved out of the top of zones[0], so zones[0]
> + * keeps its offset, see %XE_TTM_VRAM_MGR_ZONE_ALIGN. As the zone offset has to
> + * be aligned, a new zone at the top extends up to the end of zones[0] if that
> + * end is not aligned. Without @top, the new zone is carved out of the bottom
> + * of zones[0].
> + *
> + * Return: the new zone, or NULL if it cannot be added, e.g. because the
> + * manager is already initialized, all zones are in use, @size is not aligned
> + * to %XE_TTM_VRAM_MGR_ZONE_ALIGN or zone 0 is not larger than @size.
> + */
> +struct xe_ttm_vram_mgr_zone *
> +xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size, bool top)
> +{
> +	struct xe_ttm_vram_mgr_zone *zone0 = &mgr->zones[0];
> +	struct xe_ttm_vram_mgr_zone *zone;
> +	u64 offset, end;
> +
> +	/* The zones can only change while nothing can be allocated from them */
> +	if (ttm_resource_manager_used(&mgr->manager))
> +		return NULL;
> +
> +	/* A manager without zones, e.g. of the device aggregate, cannot split */
> +	if (!mgr->num_zones || mgr->num_zones >= XE_TTM_VRAM_MGR_MAX_ZONES)
> +		return NULL;
> +
> +	if (!size || !IS_ALIGNED(size, XE_TTM_VRAM_MGR_ZONE_ALIGN) ||
> +	    size >= zone0->size)
> +		return NULL;
> +
> +	end = zone0->offset + zone0->size;
> +	if (top) {
> +		offset = ALIGN_DOWN(end - size, XE_TTM_VRAM_MGR_ZONE_ALIGN);
> +		/* zones[0] can't be left empty */
> +		if (offset <= zone0->offset)
> +			return NULL;
> +		size = end - offset;
> +	} else {
> +		offset = zone0->offset;
> +	}
> +
> +	zone = &mgr->zones[mgr->num_zones++];
> +	*zone = (struct xe_ttm_vram_mgr_zone) {
> +		.offset = offset,
> +		.size = size,
> +	};
> +	if (!top)
> +		zone0->offset += size;
> +	zone0->size -= size;
> +
> +	return zone;
> +}
> +
>   /**
>    * xe_ttm_vram_mgr_addr_to_zone - Find the zone containing an address
>    * @mgr: the VRAM manager
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> index 5d100759a9727..a0cf9ba99d658 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> @@ -17,6 +17,8 @@ struct xe_vram_region;
>   int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram);
>   void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_mgr *mgr, u64 size);
>   struct xe_ttm_vram_mgr_zone *
> +xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size, bool top);
> +struct xe_ttm_vram_mgr_zone *
>   xe_ttm_vram_mgr_addr_to_zone(struct xe_ttm_vram_mgr *mgr, u64 addr);
>   void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root);
>   int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index e6b64faab824f..a74cf941495f9 100644
> --- a/drivers/gpu/drm/xe/xe_vram.c
> +++ b/drivers/gpu/drm/xe/xe_vram.c
> @@ -42,6 +42,18 @@ static const char *stringify_vram_binding(enum xe_vram_binding binding)
>   	return "Unknown";
>   }
>   
> +static const char *stringify_vram_pool_purpose(enum xe_vram_pool_purpose purpose)
> +{
> +	switch (purpose) {
> +	case XE_VRAM_POOL_GENERAL:
> +		return "General";
> +	case XE_VRAM_POOL_KERNEL:
> +		return "Kernel";
> +	}
> +
> +	return "Unknown";
> +}
> +
>   static bool resource_is_valid(struct pci_dev *pdev, int bar)
>   {
>   	if (!pci_resource_flags(pdev, bar))
> @@ -308,7 +320,8 @@ struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vr
>    * xe_vram_tile_alloc_kernel - Initialize the kernel VRAM pool of a tile
>    * @tile: the &xe_tile, with its general purpose VRAM pool already allocated
>    *
> - * Kernel allocations use the general-purpose pool by default.
> + * Kernel allocations use the general pool by default. A kernel only pool with
> + * a zone of its own can be created with xe_vram_pool_create().
>    *
>    * Return: 0 on success, negative error code on failure.
>    */
> @@ -382,6 +395,88 @@ static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
>   	return 0;
>   }
>   
> +/**
> + * xe_vram_pool_create - Create a VRAM pool backed by a dedicated zone
> + * @vram: the tile VRAM region
> + * @purpose: what allocations from the new pool are for
> + * @size: size of the new pool
> + *
> + * Carve a zone of @size out of @vram, see xe_ttm_vram_mgr_add_zone(), and
> + * create a pool backed by it. Only possible before the region manager is
> + * initialized.
> + *
> + * The new zone is carved out of the top of the region, so the general pool
> + * keeps starting at 0 and its blocks stay aligned for 1G pages, see
> + * %XE_TTM_VRAM_MGR_ZONE_ALIGN.
> + *
> + * On small BAR, the BAR maps the region from its bottom, so only the general
> + * pool, which spans the rest of the region, may cross the end of the CPU
> + * visible range. The new zone is carved out of the bottom of the region, has
> + * to fit in the CPU visible range and leave some of it to the general pool.
> + * This keeps a kernel pool CPU visible, as kernel allocations need CPU access,
> + * but the general pool no longer starts at 0 and can't use 1G pages.
> + *
> + * The general pool always exists, so only a kernel pool can be created.
> + *
> + * The caller has to publish the pool in the tile, e.g. in
> + * &xe_tile.mem.kernel_vram for a kernel-only pool, before any allocation
> + * uses it.
> + *
> + * Return: the new pool, or NULL if it cannot be created.
> + */
> +struct xe_vram_pool *xe_vram_pool_create(struct xe_vram_region *vram,
> +					 enum xe_vram_pool_purpose purpose, u64 size)
> +{
> +	struct xe_ttm_vram_mgr_zone *zone0 = &vram->ttm.zones[0];
> +	struct xe_device *xe = vram->xe;
> +	struct xe_ttm_vram_mgr_zone *zone;
> +	struct xe_vram_pool *pool;
> +	bool small_bar;
> +
> +	switch (purpose) {
> +	case XE_VRAM_POOL_KERNEL:
> +		break;
> +	default:
> +		xe_log_err(xe, VRAM, -EINVAL, "%s[%u]: cannot create a %s VRAM pool\n",
> +			   stringify_vram_binding(vram->binding), vram->id,
> +			   stringify_vram_pool_purpose(purpose));
> +		return NULL;
> +	}
> +
> +	/* Rejected by xe_ttm_vram_mgr_add_zone() as well, checked first for the math below */
> +	if (!vram->ttm.num_zones || !size || size >= zone0->size)
> +		return NULL;
> +
> +	/* On small BAR, only the general pool may cross the end of the CPU visible range */
> +	small_bar = vram->io_size < vram->usable_size;
> +	if (small_bar && zone0->offset + size >= vram->io_size) {
> +		xe_log_err(xe, VRAM, -ENOSPC,
> +			   "%s[%u]: no room for a %s VRAM pool of 0x%llx bytes in the CPU visible range\n",
> +			   stringify_vram_binding(vram->binding), vram->id,
> +			   stringify_vram_pool_purpose(purpose), size);
> +		return NULL;
> +	}
> +
> +	pool = vram_pool_alloc(vram, purpose, NULL);
> +	if (!pool)
> +		return NULL;
> +
> +	zone = xe_ttm_vram_mgr_add_zone(&vram->ttm, size, !small_bar);
> +	if (!zone) {
> +		drmm_kfree(&xe->drm, pool);
> +		return NULL;
> +	}
> +	pool->zone = zone;
> +
> +	xe_log_info(xe, VRAM,
> +		    "%s[%u]: created %s VRAM pool in zone %u: offset=0x%llx size=0x%llx\n",
> +		    stringify_vram_binding(vram->binding), vram->id,
> +		    stringify_vram_pool_purpose(purpose),
> +		    (unsigned int)(zone - vram->ttm.zones), zone->offset, zone->size);
> +
> +	return pool;
> +}
> +
>   /**
>    * xe_vram_pool_place - Fill in the TTM placement of a pool
>    * @pool: the VRAM pool
> diff --git a/drivers/gpu/drm/xe/xe_vram.h b/drivers/gpu/drm/xe/xe_vram.h
> index 904a52c54d578..62de2abb0a172 100644
> --- a/drivers/gpu/drm/xe/xe_vram.h
> +++ b/drivers/gpu/drm/xe/xe_vram.h
> @@ -21,6 +21,8 @@ int xe_vram_probe(struct xe_device *xe);
>   struct xe_vram_region *xe_vram_region_alloc_device(struct xe_device *xe);
>   struct xe_vram_region *xe_vram_region_alloc_tile(struct xe_device *xe, u8 id);
>   struct xe_vram_pool *xe_vram_region_alloc_general_pool(struct xe_vram_region *vram);
> +struct xe_vram_pool *xe_vram_pool_create(struct xe_vram_region *vram,
> +					 enum xe_vram_pool_purpose purpose, u64 size);
>   int xe_vram_tile_alloc_kernel(struct xe_tile *tile);
>   
>   void xe_vram_pool_place(const struct xe_vram_pool *pool, struct ttm_place *place);

