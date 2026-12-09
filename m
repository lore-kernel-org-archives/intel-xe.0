Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1092606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 13:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ntWlTSlT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49B4910EA96;
	Wed,  9 Dec 2026 13:48:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4490010EA96
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 13:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796824098; x=1828360098;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=fyBb4qOeUUblc2WRu7L74FQ3NLcxG+/hJgAQ2LsCzxw=;
 b=ntWlTSlTeKqYMYOrJWGr8hg+DJn987+gYH/hkde0nMyVdZG5YbLCcGKb
 BP5BE+x6at+6tAlt73dOTUr7ddRm758btYUQC6eAOI8yRKUrFVbTy9QpS
 Q2pXFZgg2ww3JHbAXkcR7m2T57+emWpEoOZwjeSu6XAyc2gXxvvC3Omz/
 1qmYDHlqOH2zUPiq094GCp3MqnWTatuXSWMehLVLHGmM8zq2u9tDiRGxC
 YIiCMBhgYH0SUec6zJSvA+A0mtSqUOIuhvaZcteJpw4ZrTJqQfQiH6m3Q
 jEwcj9AD40xSA2/l8F6wgYUQAm/fK5CDbfhkSXA3+/X4GVrq5A15hf9Xz A==;
X-CSE-ConnectionGUID: TrafvT2MRcKveBVoTAdWCg==
X-CSE-MsgGUID: akhSmwlBQpS7TL9JVj/HKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5834632"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5834632"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:48:18 -0800
X-CSE-ConnectionGUID: crqqf1PAQHOWwR8psEDqVQ==
X-CSE-MsgGUID: OpoX3tdkTkKPnGDD1y/T3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15411170"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [10.245.245.95])
 ([10.245.245.95])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:48:01 -0800
Message-ID: <aab23221-28af-414b-80b6-585ef5867cf8@intel.com>
Date: Wed, 9 Dec 2026 13:47:58 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/8] drm/xe: Define VRAM regions and pools
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-4-piotr.piorkowski@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261208120838.1094716-4-piotr.piorkowski@intel.com>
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 12:08, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> 
> struct xe_vram_region currently describes both the physical VRAM range
> (DPA, BAR mapping, TTM manager) and the target that BO allocation paths
> ask for. Allocations carry no intended use, so there is no way to keep
> part of a tile's VRAM for kernel-only allocations such as page tables
> and LRCs, or for VRAM provisioned to VFs.
> 
> Add struct xe_vram_pool, a stateless allocation handle that ties an
> intended use (general or kernel-only) to the region and manager zone
> backing it. The split of a region stays in the manager zones only.
> 
> Also add enum xe_vram_binding to tell the device-level aggregate region
> from the tile0 region, as both use id 0, and add a DOC section
> describing how regions, zones and pools relate. Hook it up in xe_mm.rst.
> 
> v5:
>   - Make the pool a small handle, drop the pool array from the region and
>     keep the split in the manager zones only (Matthew Auld).
>   - Reword the documentation (Matthew Auld).
>   - Drop the claim that a pool can be backed by a region of its own, BO
>     placement does not support that.
>   - Include the DOC section in xe_mm.rst.
> 
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>   Documentation/gpu/xe/xe_mm.rst     |   6 ++
>   drivers/gpu/drm/xe/xe_vram_types.h | 139 ++++++++++++++++++++++++++++-
>   2 files changed, 144 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/gpu/xe/xe_mm.rst b/Documentation/gpu/xe/xe_mm.rst
> index 95864a4502dd9..0a1b83486d92f 100644
> --- a/Documentation/gpu/xe/xe_mm.rst
> +++ b/Documentation/gpu/xe/xe_mm.rst
> @@ -22,6 +22,12 @@ GGTT Internal API
>   .. kernel-doc:: drivers/gpu/drm/xe/xe_ggtt.c
>      :internal:
>   
> +VRAM
> +====
> +
> +.. kernel-doc:: drivers/gpu/drm/xe/xe_vram_types.h
> +   :doc: VRAM regions, pools and zones
> +
>   Pagetable building
>   ==================
>   
> diff --git a/drivers/gpu/drm/xe/xe_vram_types.h b/drivers/gpu/drm/xe/xe_vram_types.h
> index 646e3c12ae9f7..4e64db4aedd7a 100644
> --- a/drivers/gpu/drm/xe/xe_vram_types.h
> +++ b/drivers/gpu/drm/xe/xe_vram_types.h
> @@ -15,6 +15,141 @@
>   struct xe_device;
>   struct xe_migrate;
>   
> +/**
> + * enum xe_vram_binding - VRAM region binding types
> + * @XE_VRAM_BINDING_NONE: no binding assigned, default value of a zeroed region
> + * @XE_VRAM_BINDING_DEVICE: device-level region aggregating all tile VRAM regions
> + * @XE_VRAM_BINDING_TILE: VRAM region bound to a tile
> + */
> +enum xe_vram_binding {
> +	XE_VRAM_BINDING_NONE = 0,
> +	XE_VRAM_BINDING_DEVICE,
> +	XE_VRAM_BINDING_TILE,
> +};
> +
> +/**
> + * enum xe_vram_pool_purpose - Intended use of a VRAM pool
> + * @XE_VRAM_POOL_GENERAL: general use, available to userspace
> + * @XE_VRAM_POOL_KERNEL: kernel only, never exposed to userspace
> + */
> +enum xe_vram_pool_purpose {

pool_type is perhaps more natural IMO.

As discussed, potentially we could explore just making everything a 
zone, even if there are gaps between zones. With zone just becoming a 
lightweight region within a manager. With the idea that we don't need 
two different ways to describe the kernel region/zone, depending on the 
exact config. But not sure what that would look like exactly, or whether 
it would run into issues...

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

> +	XE_VRAM_POOL_GENERAL = 0,
> +	XE_VRAM_POOL_KERNEL,
> +};
> +
> +/**
> + * DOC: VRAM regions, pools and zones
> + *
> + * VRAM is described by three objects:
> + *
> + * - struct xe_vram_region: a physically contiguous range of VRAM with its
> + *   DPA range, BAR mapping and TTM resource manager.
> + * - struct xe_ttm_vram_mgr_zone: a non-overlapping part of a region, backed
> + *   by a separate buddy allocator.
> + * - struct xe_vram_pool: the handle used to allocate VRAM. It carries the
> + *   intended use (general or kernel-only) and points to the region and zone
> + *   backing it, so allocation paths never deal with regions or zones
> + *   directly.
> + *
> + * Regions
> + * -------
> + *
> + * A VRAM region is the physical representation of a piece of VRAM. It holds
> + * the hardware properties of that memory: its DPA range, the part mapped
> + * through the VRAM BAR and its usable size. It also owns the TTM placement
> + * and resource manager, so TTM sees every region as a separate memory type.
> + *
> + * Each tile has at least one VRAM region. A region is identified by the
> + * (binding, id) pair. For tile regions the id is the tile id, which the uAPI
> + * relies on.
> + *
> + * The device-level aggregate region only sums up the tile regions for
> + * reporting. It has no resource manager and no zones, and nothing is ever
> + * allocated from it::
> + *
> + *         xe_vram_region "device" (VRAM region id 0, binding DEVICE)
> + *         ,-------------------------------------------------------------.
> + *         | ttm:   unused, no resource manager                          |
> + *         | zones: none, nothing is allocated from this region          |
> + *         | size:  total VRAM of all tiles                              |
> + *         `-------------------------------------------------------------'
> + *
> + * Zones
> + * -----
> + *
> + * The VRAM manager of a region holds its zone layout. An allocation is
> + * always served by a single zone and never crosses a zone boundary.
> + *
> + * By default a tile region has a single zone, zones[0], spanning the whole
> + * usable range. zones[0] always backs the general pool. Before the manager
> + * is initialized, a dedicated zone can be carved out of the bottom of the
> + * region. It takes the next free index, and zones[0] is shrunk from the
> + * bottom by the same size.
> + *
> + * The VRAM BAR maps a region from its bottom, so on small BAR only the
> + * bottom of the region is CPU visible. A zone is a single range, and only
> + * zones[0] may cross the end of the CPU visible range. A dedicated zone
> + * therefore has to fit in the CPU visible range, leaving some of it to
> + * zones[0].
> + *
> + * Example of a region split for a CPU visible kernel pool and of a region
> + * with the default layout::
> + *
> + *         xe_vram_region "tile0" (VRAM region id 0, binding TILE)
> + *         ,-------------------------------------------------------------.
> + *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
> + *         | .---------------------------------------------------------. |
> + *         | |  zones[1]                 |  zones[0]                   | |
> + *         | |  offset 0                 |  offset zone_size           | |
> + *         | |  size   zone_size         |  size   usable - zone_size  | |
> + *         | |  own buddy allocator      |  own buddy allocator        | |
> + *         | `---------------------------------------------------------' |
> + *         `-------------------------------------------------------------'
> + *                  ^                               ^
> + *                  |                               |
> + *             kernel pool                     general pool
> + *
> + *         xe_vram_region "tile1" (VRAM region id 1, binding TILE)
> + *         ,-------------------------------------------------------------.
> + *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
> + *         | .---------------------------------------------------------. |
> + *         | |  zones[0]                                               | |
> + *         | |  offset 0                                               | |
> + *         | |  size   whole usable range                              | |
> + *         | |  own buddy allocator                                    | |
> + *         | `---------------------------------------------------------' |
> + *         `-------------------------------------------------------------'
> + *                                     ^
> + *                                     |
> + *                                general pool
> + *
> + * Pools
> + * -----
> + *
> + * BO placement takes the pools from the tile (&xe_tile.mem.vram and
> + * &xe_tile.mem.kernel_vram) and turns them into a TTM placement restricted
> + * to the pool's zone.
> + *
> + * A full zone never spills into another zone or another region, otherwise
> + * the reservation would be meaningless. Until a dedicated kernel zone is
> + * carved out, &xe_tile.mem.kernel_vram simply points to the general pool.
> + */
> +
> +/**
> + * struct xe_vram_pool - VRAM allocation handle
> + *
> + * Stateless handle tying an intended use to the VRAM region and zone that
> + * back it. See the DOC above.
> + */
> +struct xe_vram_pool {
> +	/** @region: VRAM region serving this pool */
> +	struct xe_vram_region *region;
> +	/** @zone: zone of the @region manager serving this pool */
> +	struct xe_ttm_vram_mgr_zone *zone;
> +	/** @purpose: what allocations from this pool are for */
> +	enum xe_vram_pool_purpose purpose;
> +};
> +
>   /**
>    * struct xe_vram_region - memory region structure
>    * This is used to describe a memory region in xe
> @@ -26,9 +161,11 @@ struct xe_vram_region {
>   	/**
>   	 * @id: VRAM region instance id
>   	 *
> -	 * The value should be unique for VRAM region.
> +	 * The pair (@binding, @id) must uniquely identify a VRAM region.
>   	 */
>   	u8 id;
> +	/** @binding: VRAM region instance binding */
> +	enum xe_vram_binding binding;
>   	/** @io_start: IO start address of this VRAM instance */
>   	resource_size_t io_start;
>   	/**

