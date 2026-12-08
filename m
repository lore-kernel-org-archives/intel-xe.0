Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CC3606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 17:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S4gw6ls9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF15F10E064;
	Tue,  8 Dec 2026 17:57:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC65810E064
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 17:57:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796752657; x=1828288657;
 h=message-id:date:mime-version:subject:from:to:cc:
 references:in-reply-to:content-transfer-encoding;
 bh=IOM6YbvvwwflQYV4KbgMGfIRqOCb4PJp1HwdijtpBiM=;
 b=S4gw6ls9XHYgEmjzHACt4afmfayXxwpHotGvDS8Q1zRhqEqDcwuBo50p
 FnMEs/dLQYj4j4j4yQ/Ip1FqezTEKw2UOTildh62lSJvY/cx19jaDEQqR
 V7d6jKVncrvwi6Nfy53aGvUNaLsTIEVLAw/FoWKhSQX43WCk7V9SMrWsd
 dU5nqVmmq3qSv2aMr9ojf/6/gUG7tOZG68ATDo9so68nSTETEQ0jar9HM
 bo0yvQ8aZhCRe7HQsRctGhoryoa3XEfxUmQM8IpBM8UO9FMw0mPyhAfOI
 goHZQOSafaXkKTCqIr44av1vqDnOcLo79sPwrCHxtbxCwgNJe0MjLQvJq A==;
X-CSE-ConnectionGUID: tHIEh9M6SyOi62x8OcY8rg==
X-CSE-MsgGUID: aXe/gl6QTRKdKne5nESIKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5573772"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5573772"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 09:57:34 -0800
X-CSE-ConnectionGUID: xW87/WSeSoWhestazj5SnQ==
X-CSE-MsgGUID: ZruufMtmTtyia/Cc1xBQBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14933999"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO [10.245.244.170])
 ([10.245.244.170])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 09:57:34 -0800
Message-ID: <b02eb270-24a4-4e9d-8c98-75e08d6ce959@intel.com>
Date: Tue, 8 Dec 2026 17:57:31 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/8] drm/xe: Define zoned VRAM manager types
From: Matthew Auld <matthew.auld@intel.com>
To: =?UTF-8?Q?Pi=C3=B3rkowski=2C_Piotr?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: Matthew Brost <matthew.brost@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-3-piotr.piorkowski@intel.com>
 <96d5a613-00ac-4490-bd48-f9626f57af45@intel.com>
Content-Language: en-GB
In-Reply-To: <96d5a613-00ac-4490-bd48-f9626f57af45@intel.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 16:51, Matthew Auld wrote:
> On 08/12/2026 12:08, Piórkowski, Piotr wrote:
>> From: Piotr Piórkowski <piotr.piorkowski@intel.com>
>>
>> We want to reserve a fixed part of a tile's VRAM for a dedicated use,
>> e.g. kernel-only BOs. Doing that with fpfn/lpfn on every allocation
>> would push all VRAM allocations through GPU_BUDDY_RANGE_ALLOCATION, even
>> though the split is static and known at probe time.
>>
>> Add struct xe_ttm_vram_mgr_zone so that one xe_ttm_vram_mgr can divide
>> its region into up to XE_TTM_VRAM_MGR_MAX_ZONES non-overlapping zones,
>> each with its own buddy allocator and CPU visible usage counter. Buddy
>> offsets become zone relative, so xe_ttm_vram_mgr_resource and
>> xe_ttm_vram_offline_resource now record the zone their blocks belong to,
>> and zone offsets must be aligned to XE_TTM_VRAM_MGR_ZONE_ALIGN.
>>
>> No functional change, nothing uses the new types yet.
>>
>> v5:
>>   - Rename partitions to zones (Matthew Auld).
>>   - Keep the zone offset and size in the zone and drop the pool pointer.
>>
>> v6:
>>   - Document that zones with an offset not aligned to 1G can't use 1G
>>     pages, which is why new zones are carved out of the top of the region
>>     unless on small BAR (Sashiko).
>>
>> Suggested-by: Matthew Brost <matthew.brost@intel.com>
>> Cc: Matthew Auld <matthew.auld@intel.com>
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h | 52 ++++++++++++++++++++++
>>   1 file changed, 52 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h b/drivers/gpu/ 
>> drm/xe/xe_ttm_vram_mgr_types.h
>> index 0a6d8f8c2aa83..ba2f87b805423 100644
>> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
>> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
>> @@ -7,6 +7,7 @@
>>   #define _XE_TTM_VRAM_MGR_TYPES_H_
>>   #include <linux/gpu_buddy.h>
>> +#include <linux/sizes.h>
>>   #include <linux/workqueue.h>
>>   #include <drm/ttm/ttm_device.h>
>> @@ -17,6 +18,49 @@ enum xe_page_offline_mode {
>>       XE_PAGE_OFFLINE_HARD,
>>   };
>> +/**
>> + * struct xe_ttm_vram_mgr_zone - Non-overlapping part of a VRAM region
>> + *
>> + * Each zone is backed by a separate buddy allocator, so an 
>> allocation is
>> + * always served by exactly one zone and never crosses a zone boundary.
>> + * Allocating a whole zone does not need %GPU_BUDDY_RANGE_ALLOCATION, 
>> which
>> + * has to walk the buddy tree looking for free blocks inside the range.
>> + *
>> + * The zone layout is set up before the manager is initialized and is 
>> fixed
>> + * afterwards. The buddy allocators are created by 
>> xe_ttm_vram_mgr_init().
>> + */
>> +struct xe_ttm_vram_mgr_zone {
>> +    /** @offset: offset of the zone from the start of the VRAM region */
>> +    u64 offset;
>> +    /** @size: size of the zone in bytes */
>> +    u64 size;
>> +    /** @mm: DRM buddy allocator which manages this zone */
>> +    struct gpu_buddy mm;
>> +    /** @used_visible: CPU visible bytes allocated from this zone */
>> +    u64 used_visible;
>> +};
>> +
>> +/**
>> + * define XE_TTM_VRAM_MGR_MAX_ZONES - Maximum number of zones in a 
>> VRAM region
>> + */
>> +#define XE_TTM_VRAM_MGR_MAX_ZONES    2
>> +
>> +/**
>> + * define XE_TTM_VRAM_MGR_ZONE_ALIGN - Required alignment of a zone 
>> offset
>> + *
>> + * Buddy offsets are relative to the start of the zone, so a block 
>> aligned
>> + * within the zone is only aligned in the region if the zone offset 
>> is. Align
>> + * zone offsets to 2M, which keeps 64K and 2M pages usable in every 
>> zone, as
>> + * a zone that has to fit in the CPU visible VRAM can't be 1G aligned.
>> + *
>> + * In a zone with an offset not aligned to 1G, blocks are not 1G 
>> aligned in
>> + * the region, so they are mapped with 2M PTEs instead of 1G PTEs, 
>> and the
> 
> Do you have some idea for how this will be split up in practice? The 
> kernel zone or similar is at the end somewhere and the user portion is 
> at the start (offset=0) so we still benefit from 1G VRAM pages for user 
> allocations?

This is answered later in the series.

Only comment is maybe give each zone a name, instead of plain 0/1?

Anyway,
Reviewed-by: Matthew Auld <matthew.auld@intel.com>

> 
>> + * allocations that need 1G alignment are rejected by 
>> xe_ttm_vram_mgr_new().
>> + * Hence a new zone is carved out of the top of the region, unless it 
>> has to
>> + * be CPU visible on small BAR, so that zones[0] keeps starting at 0.
>> + */
>> +#define XE_TTM_VRAM_MGR_ZONE_ALIGN    SZ_2M
>> +
>>   /**
>>    * struct xe_ttm_vram_mgr - Xe TTM VRAM manager
>>    *
>> @@ -27,6 +71,10 @@ struct xe_ttm_vram_mgr {
>>       struct ttm_resource_manager manager;
>>       /** @mm: DRM buddy allocator which manages the VRAM */
>>       struct gpu_buddy mm;
>> +    /** @zones: Zones the VRAM region is split into */
>> +    struct xe_ttm_vram_mgr_zone zones[XE_TTM_VRAM_MGR_MAX_ZONES];
>> +    /** @num_zones: Number of valid entries in @zones */
>> +    unsigned int num_zones;
>>       /** @offlined_pages: List of offlined pages */
>>       struct list_head offlined_pages;
>>       /** @n_offlined_pages: Number of offlined pages */
>> @@ -59,6 +107,8 @@ struct xe_ttm_vram_mgr_resource {
>>       struct ttm_resource base;
>>       /** @blocks: list of DRM buddy blocks */
>>       struct list_head blocks;
>> +    /** @zone: Zone @blocks were allocated from */
>> +    struct xe_ttm_vram_mgr_zone *zone;
>>       /** @used_visible_size: How many CPU visible bytes this resource 
>> is using */
>>       u64 used_visible_size;
>>       /** @flags: flags associated with the resource */
>> @@ -85,6 +135,8 @@ struct xe_ttm_vram_offline_resource {
>>       struct list_head queued_link;
>>       /** @blocks: Buddy blocks reserved for this page */
>>       struct list_head blocks;
>> +    /** @zone: Zone @blocks were reserved from */
>> +    struct xe_ttm_vram_mgr_zone *zone;
>>       /** @used_visible_size: CPU-visible bytes consumed */
>>       u64 used_visible_size;
>>       /** @addr: Faulty DPA reported by HW */
> 

