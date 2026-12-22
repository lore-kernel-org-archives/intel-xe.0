Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667B8606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VRIjOK91
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C66710E5BD;
	Tue, 22 Dec 2026 17:22:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58CF210E5BD
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797960117; x=1829496117;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=LTmssJ+GCgfPQWwbuFnu1MrU9vgftBOwUyZTF4oAi38=;
 b=VRIjOK91RMUD24poo4zGbwfzCvWqOre4uUfNMV/yb9Kel8jogarfIL5G
 ZuxY+VYhAfqRVuSXbvXtx+Cjir+HuvSNTrknBd2LDm+fxfpg1GMVxhsm0
 OlbFvIx7RvnjWLF2bDuv5BR6uV2vpRM1pZTJcLZddr423M/mGmwdVIhWw
 dqrFmtJI/sKH4JK9q+bWQYAierUlEuJ80fB0rKiCvCfheGSWZo0LvWQh+
 CzKC2u3ZOxvR/U9WDtVWLFdYM+xHGa04CMz+FQ6oZyiE++11JQfxcQ72X
 pFM74iU3cG7TvD/pqJlSA1uPsbQQL5Hq4oI/VBorpSkywSy4OJVEBiD8v A==;
X-CSE-ConnectionGUID: BnTGl+wdT9mn3ZPVG7qZcg==
X-CSE-MsgGUID: ggnpSeyETdmfqCX4b4rVJw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6998663"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6998663"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:57 -0800
X-CSE-ConnectionGUID: mxlbStdOSTyRDLmdMFzRqw==
X-CSE-MsgGUID: Vz+NmSAkT4KrSdFpu8ONXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="10665861"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.244.51])
 ([10.245.244.51])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:21:56 -0800
Message-ID: <81128f9d-95de-4a31-b457-041c47ec14c5@intel.com>
Date: Tue, 22 Dec 2026 17:21:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 5/8] drm/xe/ttm: Back each VRAM zone with its own buddy
 allocator
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-6-piotr.piorkowski@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261208120838.1094716-6-piotr.piorkowski@intel.com>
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 12:08, Piórkowski, Piotr wrote:
> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> 
> Replace the region-wide mgr->mm with one gpu_buddy per
> xe_ttm_vram_mgr_zone. An allocation whose [fpfn, lpfn) covers a whole
> zone is now served by that zone's buddy without
> GPU_BUDDY_RANGE_ALLOCATION, while narrower ranges (e.g. CPU visible
> allocations on small BAR) still use range allocation inside the zone
> that contains them.
> 
> Buddy block offsets become zone relative, so add
> xe_ttm_vram_mgr_block_offset() and xe_ttm_vram_mgr_block_size() and
> carry the zone through xe_res_cursor, SVM pfn population and RAS page
> offlining.
> 
> Clamping a placement to a zone can leave an empty range, e.g. when the
> CPU visible range on small BAR ends below the zone. Reject it early with
> -E2BIG instead of underflowing the size check and the zone relative
> offsets.
> 
> DRM_XE_DEVICE_QUERY_MEM_REGIONS and the PF free LMEM accounting now take
> size and usage from the tile's general pool rather than from the whole
> TTM manager, and CPU visible usage is tracked per zone.
> 
> All zones of a region still share one TTM manager and LRU, so eviction
> for one zone walks BOs of the other zones as well. They are skipped by
> xe_ttm_vram_mgr_intersects() and xe_ttm_vram_mgr_compatible() by
> comparing the place with the zone of the resource, without walking its
> blocks. An allocation larger than the free space, or the free CPU visible
> space, of its zone fails early.
> 
> Every tile still has a single zone, so no functional change is expected.
> 
> v5:
>   - Take the zone layout from the manager instead of the region pools, and
>     report usage per pool through its zone (Matthew Auld).
>   - Reword commit message (Matthew Auld).
>   - Move the zero lpfn fix in intersects/compatible to a separate patch.
>   - Find the zone for a range in a single pass.
>   - Compare the place with the zone of the resource in intersects/compatible
>     before walking the blocks, and fail early when the zone has not enough
>     free space or, for a CPU visible allocation, not enough free CPU
>     visible space.
> 
> v6:
>   - Don't trigger eviction when the placement can't fit in a single zone
>     or needs a larger alignment than the zone offset provides (Sashiko).
> 
> Suggested-by: Matthew Brost <matthew.brost@intel.com>
> Cc: Matthew Auld <matthew.auld@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>
