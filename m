Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D11606A68D
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 10:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J6rPVgwI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A3E6112E3F;
	Fri,  4 Dec 2026 10:34:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27486112E1D
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 10:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796380435; x=1827916435;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=ZwaUvnLJQ4f3nCdgOT3WDQdDxVbjj2Hh+7sz2iolHzk=;
 b=J6rPVgwIqn1cK/kEC5Bbo6AUr0vZSTUW8IK/VwX7TtJ6qorZjmnfW7DQ
 hwe/1p6H9ko7EndOVQ8t/sFfMG8kZ5ItxHx7SbDIFFFTr01yW8HG8x0Rw
 tADutQtU7KR05+CU1HcO/aMjpYeKQPzB4T2A5Jk9o7slQ44seCcYQx6pJ
 9YMV72nrGlxmqBbFFOjnPnj8WgUr3ffNDo7vSwbCNqahjgW3B4igB3Avc
 VOR+dlbtFdpqf9OQXArrxClYYZWg2TQ1Vw94dxR4lJFB1lUV5WdX7oPMc
 pu4Gh3r2UegCQ6MjmIWohTqN7Mdk+nlsAOrVxXq7IYW0W5Xl5nAHfjzxf A==;
X-CSE-ConnectionGUID: nYhA+Qf4QjOvrTp9O4gKJw==
X-CSE-MsgGUID: zAzg13aGSe21B3tf4kCAig==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5404597"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5404597"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 02:33:54 -0800
X-CSE-ConnectionGUID: +uMVHMIXQPuUFuAIUBjKtw==
X-CSE-MsgGUID: pY3HdjetS8Gc9j7plGULEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13850722"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.12])
 ([10.245.245.12])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 02:33:54 -0800
Message-ID: <a024b269-1335-4f5f-ab6c-931baf14ad89@intel.com>
Date: Fri, 4 Dec 2026 10:33:51 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe: Exclude imported dma-buf BOs from the TT budget
To: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: intel-xe@lists.freedesktop.org
References: <20261127035202.2792551-2-himal.prasad.ghimiray@intel.com>
 <e5771642191d44eaba9905467a5a97244e64610c.camel@linux.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <e5771642191d44eaba9905467a5a97244e64610c.camel@linux.intel.com>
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 15:39, Thomas Hellström wrote:
> On Fri, 2026-11-27 at 09:22 +0530, Himal Prasad Ghimiray wrote:
>> Imported dma-bufs (ttm_bo_type_sg) use external pages, not host RAM,
>> so they should not count against the TT budget. Count only
>> non-imported BOs in a new mem.sys_mgr_charged counter and check the
>> budget against it. The memory region query reports the same value.
>>
>> v2 (Matt, Sashiko)
>>    - Use a separate charged counter instead of subtracting import
>> usage
>>      from the manager usage, avoiding an unsigned underflow race.
>>    - Don't dereference the BO in the free path, since the resource may
>>      have been transferred to a ghost object by then.
>>    - Make the memory region query report the charged usage.
>>
>> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel
>> GPUs")
>> Co-developed-by: Matthew Auld <matthew.auld@intel.com>
>> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
>> Signed-off-by: Himal Prasad Ghimiray
>> <himal.prasad.ghimiray@intel.com>
> 
> I wonder, considering Sashiko's reply whether we should re-purpose the
> TT charge to be a charge against max dma-mapped memory for this device.
> That might help with IOMMU + dma-masks being smaller than available
> memory.. But I guess that also requires considering having cgroups
> working properly.
> 
> With that repurpose, evicting sg bos on shortage actually makes sense.

Yeah, this sounds like a promising idea. I think Himal is OOO, but I 
could explore this a bit and see how it looks.

For sashiko, I think we could potentially check ->charged in 
xe_ttm_sys_mgr_intersects() to keep the fix minimal here, and then 
explore the re-purposed TT charging on top? Thoughts?

> 
> /Thomas
> 
> 
>> ---
>>   drivers/gpu/drm/xe/xe_device_types.h |  6 +++++
>>   drivers/gpu/drm/xe/xe_query.c        |  3 ++-
>>   drivers/gpu/drm/xe/xe_ttm_sys_mgr.c  | 38 +++++++++++++++++++++++++-
>> --
>>   drivers/gpu/drm/xe/xe_ttm_sys_mgr.h  |  3 +++
>>   4 files changed, 45 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_device_types.h
>> b/drivers/gpu/drm/xe/xe_device_types.h
>> index 9e0d7d3d07d5..450bfe07b1da 100644
>> --- a/drivers/gpu/drm/xe/xe_device_types.h
>> +++ b/drivers/gpu/drm/xe/xe_device_types.h
>> @@ -301,6 +301,12 @@ struct xe_device {
>>   		struct xe_vram_region *vram;
>>   		/** @mem.sys_mgr: system TTM manager */
>>   		struct ttm_resource_manager sys_mgr;
>> +		/**
>> +		 * @mem.sys_mgr_charged: bytes charged against the
>> @mem.sys_mgr
>> +		 * budget. Excludes imported dma-bufs (e.g. peer-GPU
>> VRAM mapped
>> +		 * for P2P), which consume no local system memory.
>> +		 */
>> +		atomic64_t sys_mgr_charged;
>>   		/** @mem.shrinker: system memory shrinker. */
>>   		struct xe_shrinker *shrinker;
>>   		/** @mem.stolen_mgr: stolen memory manager. */
>> diff --git a/drivers/gpu/drm/xe/xe_query.c
>> b/drivers/gpu/drm/xe/xe_query.c
>> index 9cc35fc83954..06e1aa6fe128 100644
>> --- a/drivers/gpu/drm/xe/xe_query.c
>> +++ b/drivers/gpu/drm/xe/xe_query.c
>> @@ -26,6 +26,7 @@
>>   #include "xe_mmio.h"
>>   #include "xe_oa.h"
>>   #include "xe_pxp.h"
>> +#include "xe_ttm_sys_mgr.h"
>>   #include "xe_ttm_vram_mgr.h"
>>   #include "xe_vram_types.h"
>>   #include "xe_wa.h"
>> @@ -278,7 +279,7 @@ static int query_mem_regions(struct xe_device
>> *xe,
>>   	mem_regions->mem_regions[0].instance = 0;
>>   	mem_regions->mem_regions[0].min_page_size = PAGE_SIZE;
>>   	mem_regions->mem_regions[0].total_size = man->size <<
>> PAGE_SHIFT;
>> -	mem_regions->mem_regions[0].used =
>> ttm_resource_manager_usage(man);
>> +	mem_regions->mem_regions[0].used = xe_ttm_sys_mgr_usage(xe);
>>   	mem_regions->num_mem_regions = 1;
>>   
>>   	for (i = XE_PL_VRAM0; i <= XE_PL_VRAM1; ++i) {
>> diff --git a/drivers/gpu/drm/xe/xe_ttm_sys_mgr.c
>> b/drivers/gpu/drm/xe/xe_ttm_sys_mgr.c
>> index 9d77ba605aec..24e2c690d992 100644
>> --- a/drivers/gpu/drm/xe/xe_ttm_sys_mgr.c
>> +++ b/drivers/gpu/drm/xe/xe_ttm_sys_mgr.c
>> @@ -16,9 +16,15 @@
>>   
>>   struct xe_ttm_sys_node {
>>   	struct ttm_buffer_object *tbo;
>> +	bool charged;
>>   	struct ttm_range_mgr_node base;
>>   };
>>   
>> +static atomic64_t *to_charged_usage(struct ttm_resource_manager
>> *man)
>> +{
>> +	return &container_of(man, struct xe_device, mem.sys_mgr)-
>>> mem.sys_mgr_charged;
>> +}
>> +
>>   static inline struct xe_ttm_sys_node *
>>   to_xe_ttm_sys_node(struct ttm_resource *res)
>>   {
>> @@ -40,10 +46,21 @@ static int xe_ttm_sys_mgr_new(struct
>> ttm_resource_manager *man,
>>   	node->tbo = tbo;
>>   	ttm_resource_init(tbo, place, &node->base.base);
>>   
>> -	if (!(place->flags & TTM_PL_FLAG_TEMPORARY) &&
>> -	    ttm_resource_manager_usage(man) > (man->size <<
>> PAGE_SHIFT)) {
>> -		r = -ENOSPC;
>> -		goto err_fini;
>> +	/*
>> +	 * Imported dma-bufs are backed by the exporter (possibly
>> peer VRAM),
>> +	 * so don't charge them against the local system memory
>> budget.
>> +	 */
>> +	if (tbo->type != ttm_bo_type_sg) {
>> +		u64 size = node->base.base.size;
>> +		u64 usage = atomic64_add_return(size,
>> to_charged_usage(man));
>> +
>> +		if (!(place->flags & TTM_PL_FLAG_TEMPORARY) &&
>> +		    usage > (man->size << PAGE_SHIFT)) {
>> +			atomic64_sub(size, to_charged_usage(man));
>> +			r = -ENOSPC;
>> +			goto err_fini;
>> +		}
>> +		node->charged = true;
>>   	}
>>   
>>   	node->base.mm_nodes[0].start = 0;
>> @@ -65,6 +82,8 @@ static void xe_ttm_sys_mgr_del(struct
>> ttm_resource_manager *man,
>>   {
>>   	struct xe_ttm_sys_node *node = to_xe_ttm_sys_node(res);
>>   
>> +	if (node->charged)
>> +		atomic64_sub(res->size, to_charged_usage(man));
>>   	ttm_resource_fini(man, res);
>>   	kfree(node);
>>   }
>> @@ -117,3 +136,14 @@ int xe_ttm_sys_mgr_init(struct xe_device *xe)
>>   	ttm_resource_manager_set_used(man, true);
>>   	return drmm_add_action_or_reset(&xe->drm,
>> xe_ttm_sys_mgr_fini, xe);
>>   }
>> +
>> +/**
>> + * xe_ttm_sys_mgr_usage() - System memory charged against the TT
>> budget
>> + * @xe: The xe device.
>> + *
>> + * Return: Bytes of system memory in use, excluding imported dma-
>> bufs.
>> + */
>> +u64 xe_ttm_sys_mgr_usage(struct xe_device *xe)
>> +{
>> +	return atomic64_read(&xe->mem.sys_mgr_charged);
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_ttm_sys_mgr.h
>> b/drivers/gpu/drm/xe/xe_ttm_sys_mgr.h
>> index e8f5cd395b28..0b4678a05986 100644
>> --- a/drivers/gpu/drm/xe/xe_ttm_sys_mgr.h
>> +++ b/drivers/gpu/drm/xe/xe_ttm_sys_mgr.h
>> @@ -6,8 +6,11 @@
>>   #ifndef _XE_TTM_SYS_MGR_H_
>>   #define _XE_TTM_SYS_MGR_H_
>>   
>> +#include <linux/types.h>
>> +
>>   struct xe_device;
>>   
>>   int xe_ttm_sys_mgr_init(struct xe_device *xe);
>> +u64 xe_ttm_sys_mgr_usage(struct xe_device *xe);
>>   
>>   #endif

