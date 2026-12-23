Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DB7606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 15:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NwtIDuen
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 940CF10E06B;
	Wed, 23 Dec 2026 15:10:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D06F10E06B
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 15:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798038601; x=1829574601;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=opfjr8444HwOhAbEWa1oE+TIc+y6DcryeODLWD0kZ4o=;
 b=NwtIDuenOFxrXM2gziHosrt7HRBdygXCvOTYyfljtHr9KHWyEaWjwBrD
 IbNHtFkL1xdDr+vxQ+tFKlCOgCyz+ljtCgVZF+YuAH9P+ZX6qFOZUWlIn
 4YuDUfXqKQEVVokY1dVXmMYGtshavTH6g8PyrwyAXQogOyYIGWLKWpTCl
 WQqWaqZhZa+HxH3CDNsacgYd8P0a0w9vOvPtpk9MFFXm/tIkZZqQOjUVm
 RFRdSGb5PA8jukYImd99Da/EMQppPJ62y6Y9zsC2DRrO1asU6qeS26kyH
 X08OqQDZTCLMjuMEu7T0IVSn6rlHvWO80Qk1beWSHMlAV1CPFBFaUU8yi g==;
X-CSE-ConnectionGUID: VbuR7WywSz2vWrL8pVVI3g==
X-CSE-MsgGUID: 9/0/hMWNR2eXU5u/2PjTYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7176852"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7176852"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 07:09:59 -0800
X-CSE-ConnectionGUID: SNslX6wwTVe1Fh+076qSoA==
X-CSE-MsgGUID: n+sGv+fVRvaT/ttHYxp0yA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="17095868"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [10.245.244.182])
 ([10.245.244.182])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 07:09:57 -0800
Message-ID: <7584db91-e8f2-406b-8797-0e4fb1936a76@intel.com>
Date: Wed, 23 Dec 2026 15:09:55 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/xe/migrate: Identity map each usable VRAM region
To: David Meriin <david.meriin@intel.com>, intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Robert Zmuda Trzebiatowski <robert.zmuda.trzebiatowski@intel.com>
References: <20261209235015.638254-1-david.meriin@intel.com>
 <20261209235015.638254-2-david.meriin@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261209235015.638254-2-david.meriin@intel.com>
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 23:50, David Meriin wrote:
> Identity map each usable VRAM region at its own DPA, instead of one range
> of xe_vram_region_usable_size(xe->mem.vram) from the VRAM base.
> 
> On multi-tile devices such as PVC, that size is the sum of the usable
> sizes of the tiles, while the usable VRAM of each tile is followed by
> memory reserved for that tile. The range therefore misses valid memory at
> the end of the last tile, the last 16M of tile 1 on a two-tile PVC. BCS
> jobs on BOs there fault. One of them is the clear of the VRAM memtest BO,
> so with CONFIG_DRM_XE_DEBUG_MEM the driver fails to load.
> 
> Mapping each region also covers a separate kernel VRAM region, which may
> lie outside that range. Mapping all physical VRAM instead would also map
> the memory reserved for each tile.
> 
> Find the regions with a new for_each_vram_region(), which walks mem.vram
> and mem.kernel_vram of each tile and returns each region once. Leave the
> reserved memory between the regions unmapped. Allocate the 2M and 4K page
> tables at the region boundaries after the level-2 page tables, which now
> start at the slots reserved for the identity map. Count them in a dry run
> of the mapping first, to size the page-table BO. Fail migrate init if a
> region is not 4K aligned or does not fit in the identity map.
> 
> Fixes: 188d8139945c ("drm/xe/migrate: support 4K PTEs for identity map")
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: David Meriin <david.meriin@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_migrate.c     | 310 +++++++++++++++++++---------
>   drivers/gpu/drm/xe/xe_migrate_doc.h |   5 +-
>   drivers/gpu/drm/xe/xe_vram.c        |  42 ++++
>   drivers/gpu/drm/xe/xe_vram.h        |   6 +
>   4 files changed, 265 insertions(+), 98 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
> index 45096d3db817..849a985769cf 100644
> --- a/drivers/gpu/drm/xe/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/xe_migrate.c
> @@ -6,6 +6,7 @@
>   #include "xe_migrate.h"
>   
>   #include <linux/bitfield.h>
> +#include <linux/overflow.h>
>   #include <linux/sizes.h>
>   
>   #include <drm/drm_drv.h>
> @@ -49,6 +50,16 @@
>   #include "xe_vm.h"
>   #include "xe_vram.h"
>   
> +/**
> + * struct xe_migrate_identity - Layout of the VRAM identity map
> + * @size: Span of the map from the VRAM DPA base.
> + * @next_pt: Byte offset in the PT BO of the next free 2M or 4K PT.
> + */
> +struct xe_migrate_identity {
> +	u64 size;
> +	u64 next_pt;

next_pt looks like some temp state from the init flow? Probably don't 
want to put that in the struct. If we drop that, that just leaves size, 
so could maybe drop xe_migrate_identity and just have something like:

u64 identity_num_gb/size;

I think next_pt can then just be local variable for the init flow. For 
example: 
https://gitlab.freedesktop.org/mwa/kernel/-/commit/323abdc12ed2409549b1e38e4e35a955d8a25737

(only compile tested)

> +};
> +
>   /**
>    * DOC: ULLS (Ultra Low Latency Submission) for migration jobs
>    *
> @@ -224,6 +235,8 @@ struct xe_migrate {
>   	struct mutex job_mutex;
>   	/** @pt_bo: Page-table buffer object. */
>   	struct xe_bo *pt_bo;
> +	/** @identity: Identity-map span and page-table allocation. */
> +	struct xe_migrate_identity identity;
>   	/** @batch_base_ofs: VM offset of the migration batch buffer */
>   	u64 batch_base_ofs;
>   	/** @usm_batch_base_ofs: VM offset of the usm batch buffer */
> @@ -267,9 +280,12 @@ struct xe_migrate {
>   #define MAX_NUM_PTE 512
>   /*
>    * VRAM identity map starts at 512GiB, i.e. level-3 PDE 1. Each 512GiB chunk
> - * uses a dedicated level-2 PT, appended after NUM_PT_SLOTS in the PT BO.
> + * uses a dedicated level-2 PT. The level-2 PTs start at IDENTITY_PT_START in
> + * the PT BO, followed by the 2M and 4K PTs at the VRAM region boundaries.
>    */
>   #define IDENTITY_OFFSET 512ULL
> +#define VRAM_IDENTITY_MAP_PT_COUNT 4
> +#define IDENTITY_PT_START ((NUM_PT_SLOTS - VRAM_IDENTITY_MAP_PT_COUNT) * XE_PAGE_SIZE)
>   
>   /*
>    * Although MI_STORE_DATA_IMM's "length" field is 10-bits, 0x3FE is the largest
> @@ -358,8 +374,32 @@ static u64 xe_migrate_vm_addr(u64 slot, u32 level)
>   	return (slot + 1ULL) << xe_pt_shift(level + 1);
>   }
>   
> -static u64 xe_migrate_vram_ofs(struct xe_device *xe, u64 addr, bool is_comp_pte)
> +/* Xe2+ with flat CCS keeps a second identity map with the compressed PAT index. */
> +static bool xe_migrate_has_comp_identity(struct xe_device *xe)
> +{
> +	return GRAPHICS_VER(xe) >= 20 && xe_device_has_flat_ccs(xe);
> +}
> +
> +/*
> + * Identity map span: from the VRAM DPA base to the end of the furthest region,
> + * at least the physical VRAM size. The compressed copy starts above it.
> + */
> +static u64 xe_migrate_identity_size(struct xe_device *xe)
> +{
> +	u64 base = xe_vram_region_dpa_base(xe->mem.vram);
> +	u64 size = xe_vram_region_actual_physical_size(xe->mem.vram);
> +	struct xe_vram_region *vram;
> +	unsigned int index;
> +
> +	for_each_vram_region(vram, xe, index)
> +		size = max(size, vram->dpa_base - base + vram->usable_size);
> +
> +	return size;
> +}
> +
> +static u64 xe_migrate_vram_ofs(struct xe_migrate *m, u64 addr, bool is_comp_pte)
>   {
> +	struct xe_device *xe = tile_to_xe(m->tile);
>   	/*
>   	 * Remove the DPA to get a correct offset into identity table for the
>   	 * migrate offset
> @@ -367,94 +407,151 @@ static u64 xe_migrate_vram_ofs(struct xe_device *xe, u64 addr, bool is_comp_pte)
>   	u64 identity_offset = IDENTITY_OFFSET;
>   
>   	if (GRAPHICS_VER(xe) >= 20 && is_comp_pte)
> -		identity_offset += DIV_ROUND_UP_ULL(xe_vram_region_actual_physical_size
> -							(xe->mem.vram), SZ_1G);
> +		identity_offset += DIV_ROUND_UP_ULL(m->identity.size, SZ_1G);
>   
>   	addr -= xe_vram_region_dpa_base(xe->mem.vram);
>   	return addr + (identity_offset << xe_pt_shift(2));
>   }
>   
> -static u32 xe_migrate_identity_num_l2_pts(struct xe_device *xe)
> +static u32 xe_migrate_identity_num_l2_pts(struct xe_migrate *m)
>   {
> +	struct xe_device *xe = tile_to_xe(m->tile);
>   	u64 num_gb;
>   
>   	if (!IS_DGFX(xe))
>   		return 0;
>   
> -	num_gb = DIV_ROUND_UP_ULL(xe_vram_region_actual_physical_size(xe->mem.vram),
> -				  SZ_1G);
> -	if (GRAPHICS_VER(xe) >= 20 && xe_device_has_flat_ccs(xe))
> +	num_gb = DIV_ROUND_UP_ULL(m->identity.size, SZ_1G);
> +	if (xe_migrate_has_comp_identity(xe))
>   		num_gb *= 2;
>   
>   	return DIV_ROUND_UP_ULL(num_gb, MAX_NUM_PTE);
>   }
>   
> -static void xe_migrate_program_identity(struct xe_device *xe, struct xe_vm *vm, struct xe_bo *bo,
> -					u64 l2_pt_ofs, u64 vram_offset, u16 pat_index,
> -					u64 pt_2m_ofs, u64 pt_4k_ofs)
> +/* Check the VRAM regions and set the span of the identity map */
> +static int xe_migrate_identity_init(struct xe_device *xe, struct xe_migrate_identity *identity)
>   {
> -	struct xe_vram_region *vram = xe->mem.vram;
> -	resource_size_t dpa_base = xe_vram_region_dpa_base(vram);
> -	u64 pos, ofs, flags;
> -	u64 entry;
> -	u64 vram_limit = xe_vram_region_usable_size(vram) + dpa_base;
> -	u32 level = 2;
> +	u64 base = xe_vram_region_dpa_base(xe->mem.vram);
> +	struct xe_vram_region *vram;
> +	unsigned int index;
>   
> -	/* Identity level-2 PTs are contiguous, so this may span several PTs */
> -	ofs = l2_pt_ofs + (vram_offset - IDENTITY_OFFSET) * 8;
> -	flags = vm->pt_ops->pte_encode_addr(xe, 0, pat_index, level,
> -					    true, 0);
> +	memset(identity, 0, sizeof(*identity));
> +	for_each_vram_region(vram, xe, index) {
> +		u64 end;
>   
> -	/*
> -	 * Use 1GB pages when possible, last chunk always use 2M
> -	 * pages as mixing reserved memory (stolen, WOCPM) with a single
> -	 * mapping is not allowed on certain platforms.
> -	 */
> -	for (pos = dpa_base; pos < vram_limit;
> -	     pos += SZ_1G, ofs += 8) {
> -		if (pos + SZ_1G >= vram_limit) {
> -			entry = vm->pt_ops->pde_encode_bo(bo, pt_2m_ofs);
> -			xe_map_wr(xe, &bo->vmap, ofs, u64, entry);
> -
> -			flags = vm->pt_ops->pte_encode_addr(xe, 0,
> -							    pat_index,
> -							    level - 1,
> -							    true, 0);
> -
> -			for (ofs = pt_2m_ofs; pos < vram_limit;
> -			     pos += SZ_2M, ofs += 8) {
> -				if (pos + SZ_2M > vram_limit) {
> -					entry = vm->pt_ops->pde_encode_bo(bo, pt_4k_ofs);
> -					xe_map_wr(xe, &bo->vmap, ofs, u64, entry);
> -
> -					flags = vm->pt_ops->pte_encode_addr(xe, 0,
> -									    pat_index,
> -									    level - 2,
> -									    true, 0);
> -
> -					for (ofs = pt_4k_ofs; pos < vram_limit;
> -					     pos += SZ_4K, ofs += 8)
> -						xe_map_wr(xe, &bo->vmap, ofs, u64, pos | flags);
> -					break;
> -				}
> +		/* The walk maps 4K pages at u64 offsets from the DPA base */
> +		if (vram->dpa_base < base ||
> +		    !IS_ALIGNED(vram->dpa_base | vram->usable_size, SZ_4K) ||
> +		    check_add_overflow(vram->dpa_base, vram->usable_size, &end))
> +			return -EINVAL;
> +	}
>   
> -				xe_map_wr(xe, &bo->vmap, ofs, u64, pos | flags);
> -			}
> -			break;	/* Ensure pos == vram_limit assert correct */
> +	identity->size = xe_migrate_identity_size(xe);
> +
> +	return 0;
> +}
> +
> +/*
> + * Set the identity entry covering [pos, pos + page size) to a leaf, a new child
> + * table or 0. Return true for a child table. Without a BO, only count child tables.
> + */
> +static bool xe_migrate_program_identity_entry(struct xe_device *xe, struct xe_vm *vm,
> +					      struct xe_bo *bo,
> +					      struct xe_migrate_identity *identity,
> +					      u64 ofs, u64 pos, u32 level, u16 pat_index)
> +{
> +	u64 page_size = 1ULL << xe_pt_shift(level);
> +	u64 base = xe_vram_region_dpa_base(xe->mem.vram);
> +	bool overlap = false, full = false;
> +	struct xe_vram_region *vram;
> +	unsigned int index;
> +	u64 entry = 0;
> +
> +	for_each_vram_region(vram, xe, index) {
> +		u64 range_start = vram->dpa_base - base;
> +		u64 range_end = range_start + vram->usable_size;
> +
> +		if (pos >= range_end || pos + page_size <= range_start)
> +			continue;
> +
> +		overlap = true;
> +		/* The last 1G of a region always uses 2M pages */
> +		if (level == 2 && pos + page_size == range_end)
> +			continue;
> +
> +		if (pos >= range_start && pos + page_size <= range_end &&
> +		    IS_ALIGNED(base + pos, page_size)) {
> +			full = true;
> +			break;
>   		}
> +	}
>   
> -		xe_map_wr(xe, &bo->vmap, ofs, u64, pos | flags);
> +	if (full) {
> +		if (bo)
> +			entry = vm->pt_ops->pte_encode_addr(xe, base + pos, pat_index,
> +						    level, true, 0);
> +	} else if (overlap) {
> +		u64 child_ofs = identity->next_pt;
> +
> +		xe_assert(xe, level);
> +		identity->next_pt += XE_PAGE_SIZE;
> +		if (bo) {
> +			xe_assert(xe, identity->next_pt <= xe_bo_size(bo));
> +			entry = vm->pt_ops->pde_encode_bo(bo, child_ofs);
> +		}
>   	}
>   
> -	xe_assert(xe, pos == vram_limit);
> +	if (bo)
> +		xe_map_wr(xe, &bo->vmap, ofs, u64, entry);
> +
> +	return overlap && !full;
> +}
> +
> +/* Identity map the usable VRAM regions from VA vram_offset GiB */
> +static void xe_migrate_program_identity(struct xe_device *xe, struct xe_vm *vm, struct xe_bo *bo,
> +					u64 l2_pt_ofs, u64 vram_offset, u16 pat_index,
> +					struct xe_migrate_identity *identity)
> +{
> +	/*
> +	 * The level-2 PTs at l2_pt_ofs are contiguous, with one entry per GiB
> +	 * from VA IDENTITY_OFFSET GiB on. This is the entry of vram_offset GiB.
> +	 */
> +	u64 pt_1g_ofs = l2_pt_ofs + (vram_offset - IDENTITY_OFFSET) * sizeof(u64);
> +	u64 pos_1g;
> +
> +	/* A split entry gets its child table at identity->next_pt */
> +	for (pos_1g = 0; pos_1g < identity->size; pos_1g += SZ_1G, pt_1g_ofs += sizeof(u64)) {
> +		u64 pt_2m_ofs = identity->next_pt;
> +		u64 pos_2m;
> +
> +		if (!xe_migrate_program_identity_entry(xe, vm, bo, identity, pt_1g_ofs, pos_1g,
> +						       2, pat_index))
> +			continue;
> +
> +		for (pos_2m = pos_1g; pos_2m < pos_1g + SZ_1G;
> +		     pos_2m += SZ_2M, pt_2m_ofs += sizeof(u64)) {
> +			u64 pt_4k_ofs = identity->next_pt;
> +			u64 pos_4k;
> +
> +			if (!xe_migrate_program_identity_entry(xe, vm, bo, identity,
> +							       pt_2m_ofs, pos_2m, 1, pat_index))
> +				continue;
> +
> +			for (pos_4k = pos_2m; pos_4k < pos_2m + SZ_2M;
> +			     pos_4k += SZ_4K, pt_4k_ofs += sizeof(u64))
> +				xe_migrate_program_identity_entry(xe, vm, bo, identity,
> +								  pt_4k_ofs, pos_4k, 0, pat_index);
> +		}
> +	}
>   }
>   
>   static int xe_migrate_pt_bo_alloc(struct xe_tile *tile, struct xe_migrate *m,
>   				  struct xe_vm *vm, struct drm_exec *exec)
>   {
>   	struct xe_bo *bo, *batch = tile->mem.kernel_bb_pool->bo;
> -	u32 num_entries = NUM_PT_SLOTS;
> -	u32 num_identity_pts = xe_migrate_identity_num_l2_pts(vm->xe);
> +	u64 bo_size = NUM_PT_SLOTS * XE_PAGE_SIZE;
> +	struct xe_device *xe = tile_to_xe(tile);
> +	int err;
>   
>   	/* Can't bump NUM_PT_SLOTS too high */
>   	BUILD_BUG_ON(NUM_PT_SLOTS > SZ_2M/XE_PAGE_SIZE);
> @@ -464,12 +561,35 @@ static int xe_migrate_pt_bo_alloc(struct xe_tile *tile, struct xe_migrate *m,
>   	/* Need to be sure everything fits in the first PT, or create more */
>   	xe_tile_assert(tile, m->batch_base_ofs + xe_bo_size(batch) < SZ_2M);
>   
> -	/* Level-3 PDE 0 is used for the kernel mappings */
> -	xe_tile_assert(tile, num_identity_pts < MAX_NUM_PTE);
> +	if (IS_DGFX(xe)) {
> +		u32 num_identity_pts;
> +		u64 tables;
> +
> +		err = xe_migrate_identity_init(xe, &m->identity);
> +		if (err)
> +			return err;
> +
> +		/* Level-3 PDE 0 is used for the kernel mappings */
> +		num_identity_pts = xe_migrate_identity_num_l2_pts(m);
> +		if (num_identity_pts >= MAX_NUM_PTE)
> +			return -E2BIG;
>   
> -	bo = xe_bo_create_pin_map(vm->xe, tile, vm,
> -				  num_entries * XE_PAGE_SIZE +
> -				  round_up((u64)num_identity_pts * XE_PAGE_SIZE, SZ_64K),
> +		/*
> +		 * Dry run: the walk of xe_migrate_prepare_vm() without a BO
> +		 * writes nothing and only moves next_pt, so it counts the
> +		 * bytes of the 2M and 4K PTs that follow the level-2 PTs. The
> +		 * compressed copy needs as many again.
> +		 */
> +		xe_migrate_program_identity(xe, vm, NULL, 0, IDENTITY_OFFSET, 0, &m->identity);
> +		tables = m->identity.next_pt;
> +		if (xe_migrate_has_comp_identity(xe))
> +			tables *= 2;
> +		bo_size = max_t(u64, bo_size, IDENTITY_PT_START +
> +				(u64)num_identity_pts * XE_PAGE_SIZE + tables);
> +		bo_size = round_up(bo_size, SZ_64K);
> +	}
> +
> +	bo = xe_bo_create_pin_map(vm->xe, tile, vm, bo_size,
>   				  ttm_bo_type_kernel,
>   				  XE_BO_FLAG_VRAM_IF_DGFX(tile) |
>   				  XE_BO_FLAG_PAGETABLE, exec);
> @@ -488,16 +608,13 @@ static void xe_migrate_prepare_vm(struct xe_tile *tile, struct xe_migrate *m,
>   	u8 id = tile->id;
>   	u32 num_entries = NUM_PT_SLOTS, num_level =
>   		xe_vm_pt_root(vm, id)->level;
> -#define VRAM_IDENTITY_MAP_PT_COUNT	4
>   	u32 num_setup = num_level + VRAM_IDENTITY_MAP_PT_COUNT;
> -#undef VRAM_IDENTITY_MAP_PT_COUNT
>   	u32 map_ofs, level, i;
>   	struct xe_bo *bo = m->pt_bo, *batch = tile->mem.kernel_bb_pool->bo;
>   	u64 entry;
> -	u64 pt_slots_end = NUM_PT_SLOTS * XE_PAGE_SIZE;
>   
> -	/* PT44..PT47 reserved for 4K and 2M identity map */
> -	u64 l1_pt_ofs = pt_slots_end - 5 * XE_PAGE_SIZE;
> +	/* Highest-level page table, right below the identity page tables */
> +	u64 l1_pt_ofs = IDENTITY_PT_START - XE_PAGE_SIZE;
>   
>   	entry = vm->pt_ops->pde_encode_bo(bo, l1_pt_ofs);
>   	xe_pt_write(xe, &xe_vm_pt_root(vm, id)->bo->vmap, 0, entry);
> @@ -551,12 +668,12 @@ static void xe_migrate_prepare_vm(struct xe_tile *tile, struct xe_migrate *m,
>   	} else {
>   		u64 batch_addr = xe_bo_addr(batch, 0, XE_PAGE_SIZE);
>   
> -		m->batch_base_ofs = xe_migrate_vram_ofs(xe, batch_addr, false);
> +		m->batch_base_ofs = xe_migrate_vram_ofs(m, batch_addr, false);
>   
>   		if (xe->info.has_usm) {
>   			batch = tile->primary_gt->usm.bb_pool->bo;
>   			batch_addr = xe_bo_addr(batch, 0, XE_PAGE_SIZE);
> -			m->usm_batch_base_ofs = xe_migrate_vram_ofs(xe, batch_addr, false);
> +			m->usm_batch_base_ofs = xe_migrate_vram_ofs(m, batch_addr, false);
>   		}
>   	}
>   
> @@ -593,15 +710,10 @@ static void xe_migrate_prepare_vm(struct xe_tile *tile, struct xe_migrate *m,
>   		  | XE_PTE_NULL);
>   	m->cleared_mem_ofs = (255ULL << xe_pt_shift(level));
>   
> -	/* Identity map the entire vram at 512GiB offset */
> +	/* Identity map usable VRAM regions at 512GiB offset */
>   	if (IS_DGFX(xe)) {
> -		u64 pt44_ofs = pt_slots_end - 4 * XE_PAGE_SIZE;
> -		u64 pt45_ofs = pt_slots_end - 3 * XE_PAGE_SIZE;
> -		u64 pt46_ofs = pt_slots_end - 2 * XE_PAGE_SIZE;
> -		u64 pt47_ofs = pt_slots_end - XE_PAGE_SIZE;
> -		u32 num_identity_pts = xe_migrate_identity_num_l2_pts(xe);
> -		resource_size_t actual_phy_size = xe_vram_region_actual_physical_size(xe->mem.vram);
> -		u64 identity_pts_ofs = pt_slots_end;
> +		u32 num_identity_pts = xe_migrate_identity_num_l2_pts(m);
> +		u64 identity_pts_ofs = IDENTITY_PT_START;
>   
>   		xe_tile_assert(tile, num_level >= 3);
>   		xe_tile_assert(tile, xe_bo_size(bo) >= identity_pts_ofs +
> @@ -621,31 +733,38 @@ static void xe_migrate_prepare_vm(struct xe_tile *tile, struct xe_migrate *m,
>   					  idx * 8, u64, entry);
>   		}
>   
> +		/*
> +		 * Same walk as the dry run in xe_migrate_pt_bo_alloc(), now writing the
> +		 * PTs, so they fit in the BO it sized. The 2M and 4K PTs follow the
> +		 * level-2 PTs. xe_migrate_reinit() repeats this on the same BO after an
> +		 * FLR.
> +		 */
> +		m->identity.next_pt = identity_pts_ofs + (u64)num_identity_pts * XE_PAGE_SIZE;
>   		xe_migrate_program_identity(xe, vm, bo, identity_pts_ofs,
> -					    IDENTITY_OFFSET, pat_index, pt46_ofs,
> -					    pt44_ofs);
> +					    IDENTITY_OFFSET, pat_index, &m->identity);
>   
>   		/*
> -		 * Identity map the entire vram for compressed pat_index for xe2+
> +		 * Identity map usable VRAM for compressed pat_index for xe2+
>   		 * if flat ccs is enabled.
>   		 */
> -		if (GRAPHICS_VER(xe) >= 20 && xe_device_has_flat_ccs(xe)) {
> +		if (xe_migrate_has_comp_identity(xe)) {
>   			u16 comp_pat_index = xe_cache_pat_idx(xe, XE_CACHE_NONE_COMPRESSION);
>   			u64 vram_offset = IDENTITY_OFFSET +
> -				DIV_ROUND_UP_ULL(actual_phy_size, SZ_1G);
> +				DIV_ROUND_UP_ULL(m->identity.size, SZ_1G);
>   
>   			xe_migrate_program_identity(xe, vm, bo, identity_pts_ofs,
>   						    vram_offset, comp_pat_index,
> -						    pt47_ofs, pt45_ofs);
> +						    &m->identity);
>   		}
>   	}
>   
>   	/*
>   	 * Example layout created above, with root level = 3:
>   	 * [PT0...PT7]: kernel PT's for copy/clear; 64 or 4KiB PTE's
> -	 * [PT41 = PDE 0] [PT44...PT47 = 4K and 2M vram identity maps]
> -	 * [PT48...]: dGPU only, level-2 PTs for the 1GiB vram identity maps,
> -	 *            hooked into level-3 PDE 1 onward (512GiB+ VA)
> +	 * [PT41 = PDE 0]
> +	 * [PT44...]: dGPU only, level-2 PTs for the 1GiB vram identity maps,
> +	 *            hooked into level-3 PDE 1 onward (512GiB+ VA), then the
> +	 *            2M and 4K PTs at the VRAM region boundaries
>   	 *
>   	 * This makes the lowest part of the VM point to the pagetables.
>   	 * Hence the lowest 2M in the vm should point to itself, with a few writes
> @@ -1041,7 +1160,7 @@ static u32 pte_update_size(struct xe_migrate *m,
>   	*L0_pt = pt_ofs;
>   	if (is_vram && xe_migrate_allow_identity(*L0, cur)) {
>   		/* Offset into identity map. */
> -		*L0_ofs = xe_migrate_vram_ofs(tile_to_xe(m->tile),
> +		*L0_ofs = xe_migrate_vram_ofs(m,
>   					      cur->start + vram_region_gpu_offset(res),
>   					      is_comp_pte);
>   		cmds += cmd_size;
> @@ -1860,8 +1979,7 @@ struct dma_fence *xe_migrate_vram_copy_chunk(struct xe_bo *vram_bo, u64 vram_off
>   	u32 vram_L0_pt, sysmem_L0_pt;
>   	u64 vram_L0, sysmem_L0;
>   	bool to_sysmem = (dir == XE_MIGRATE_COPY_TO_SRAM);
> -	bool use_comp_pat = to_sysmem &&
> -		GRAPHICS_VER(xe) >= 20 && xe_device_has_flat_ccs(xe);
> +	bool use_comp_pat = to_sysmem && xe_migrate_has_comp_identity(xe);
>   	int pass = 0;
>   	int err;
>   
> @@ -2502,10 +2620,10 @@ static struct dma_fence *xe_migrate_vram(struct xe_migrate *m,
>   			src_L0_ofs = m->large_page_copy_ofs + sram_offset;
>   		else
>   			src_L0_ofs = xe_migrate_vm_addr(pt_slot, 0) + sram_offset;
> -		dst_L0_ofs = xe_migrate_vram_ofs(xe, vram_addr, false);
> +		dst_L0_ofs = xe_migrate_vram_ofs(m, vram_addr, false);
>   
>   	} else {
> -		src_L0_ofs = xe_migrate_vram_ofs(xe, vram_addr, false);
> +		src_L0_ofs = xe_migrate_vram_ofs(m, vram_addr, false);
>   		if (use_pde)
>   			dst_L0_ofs = m->large_page_copy_ofs + sram_offset;
>   		else
> @@ -2882,10 +3000,10 @@ int xe_migrate_debug_ccs_overlap(struct xe_migrate *m,
>   		return -EINVAL;
>   
>   	first_page_dpa = xe_vram_region_dpa_base(m->tile->mem.vram);
> -	clear_L0_ofs = xe_migrate_vram_ofs(xe, first_page_dpa, true);
> +	clear_L0_ofs = xe_migrate_vram_ofs(m, first_page_dpa, true);
>   
>   	scratch_dpa = xe_bo_addr(scratch_bo, 0, XE_PAGE_SIZE);
> -	scratch_L0_ofs = xe_migrate_vram_ofs(xe, scratch_dpa, false);
> +	scratch_L0_ofs = xe_migrate_vram_ofs(m, scratch_dpa, false);
>   
>   	bb = xe_bb_new(gt, EMIT_COPY_CCS_DW + 1, xe->info.has_usm);
>   	if (IS_ERR(bb)) {
> diff --git a/drivers/gpu/drm/xe/xe_migrate_doc.h b/drivers/gpu/drm/xe/xe_migrate_doc.h
> index c082bc0b7068..d099ab2afe1d 100644
> --- a/drivers/gpu/drm/xe/xe_migrate_doc.h
> +++ b/drivers/gpu/drm/xe/xe_migrate_doc.h
> @@ -18,8 +18,9 @@
>    *
>    * The special VM is configured with a page structure where we can dynamically
>    * map BOs which need to be copied and cleared, dynamically map other VM's page
> - * table BOs for updates, and identity map the entire device's VRAM with 1 GB
> - * pages.
> + * table BOs for updates, and identity map the usable VRAM regions. Reserved
> + * gaps remain unmapped. The identity map uses 1 GB pages where possible, with
> + * 2 MB and 4 KB pages at region boundaries.
>    *
>    * Currently the page structure consists of 32 physical pages with 16 being
>    * reserved for BO mapping during copies and clear, 1 reserved for kernel binds,
> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index 946970236208..66b02a73b885 100644
> --- a/drivers/gpu/drm/xe/xe_vram.c
> +++ b/drivers/gpu/drm/xe/xe_vram.c
> @@ -207,6 +207,48 @@ static void vram_fini(void *arg)
>   	}
>   }
>   
> +/* Each tile has two region slots: 2 * id for mem.vram and 2 * id + 1 for mem.kernel_vram. */
> +static struct xe_vram_region *vram_region_slot(struct xe_device *xe, unsigned int slot)
> +{
> +	struct xe_tile *tile = &xe->tiles[slot / 2];
> +
> +	return slot % 2 ? tile->mem.kernel_vram : tile->mem.vram;
> +}
> +
> +/**
> + * xe_vram_region_next() - Find the next distinct usable VRAM region
> + * @xe: the &xe_device
> + * @index: position in the walk, 0 to start, advanced past the returned region
> + *
> + * Walk mem.vram and mem.kernel_vram of each tile. Skip regions without usable
> + * memory, and regions already returned, as mem.kernel_vram can be mem.vram.
> + * Use for_each_vram_region() rather than calling this directly.
> + *
> + * Return: the next region, or NULL at the end of the walk
> + */
> +struct xe_vram_region *xe_vram_region_next(struct xe_device *xe, unsigned int *index)
> +{
> +	while (*index < 2 * xe->info.tile_count) {
> +		unsigned int slot = (*index)++, previous;
> +		struct xe_vram_region *vram = vram_region_slot(xe, slot);
> +
> +		if (!vram || !vram->usable_size)
> +			continue;
> +
> +		/*
> +		 * Return a region only at its first slot, as two slots can hold
> +		 * the same region (kernel_vram can be mem.vram).
> +		 */
> +		for (previous = 0; previous < slot; previous++)
> +			if (vram_region_slot(xe, previous) == vram)
> +				break;
> +		if (previous == slot)
> +			return vram;
> +	}
> +
> +	return NULL;
> +}
> +
>   struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 placement)
>   {
>   	struct xe_vram_region *vram;
> diff --git a/drivers/gpu/drm/xe/xe_vram.h b/drivers/gpu/drm/xe/xe_vram.h
> index 38425d81f777..a0893cd818c7 100644
> --- a/drivers/gpu/drm/xe/xe_vram.h
> +++ b/drivers/gpu/drm/xe/xe_vram.h
> @@ -15,6 +15,12 @@ struct ttm_resource;
>   struct xe_vram_region *xe_map_resource_to_region(struct ttm_resource *res);
>   int xe_vram_probe(struct xe_device *xe);
>   
> +struct xe_vram_region *xe_vram_region_next(struct xe_device *xe, unsigned int *index);
> +
> +/* Walk the distinct usable VRAM regions of all tiles */
> +#define for_each_vram_region(vram, xe, index) \
> +	for ((index) = 0; ((vram) = xe_vram_region_next((xe), &(index))); )
> +
>   struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 placement);
>   
>   resource_size_t xe_vram_region_io_start(const struct xe_vram_region *vram);

