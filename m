Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E964606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 12:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aH0NTRHE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01FD9112FA2;
	Thu, 17 Dec 2026 12:05:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06F3C112FA9
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 12:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797509134; x=1829045134;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=zOMV6chMwvmqxXEw6WU8cCm4Nnx6RC7Xw1TPjSsWJSA=;
 b=aH0NTRHEoH4+PlJaH9zv85habgFDcRoo8lUcwrhIawCEhJ650IQojg/b
 kEp802nmzNFxSpS3TpIFjq+LKoThdT2plwRWBgwHYEvMFS6N0s4QdK64i
 FDTZVZJTTOcU5Dfb+fwv6QjEWdGfieyOS3WQ35lR0NofY1oApxk47yDQf
 XudrOtdEN3+2pSEVEp26ZGueEbkzs/b+DXlG/waEbnezic0jdLkddwr2y
 ZPTKZIBp2k4lHkIyR6MdK8Hx1mGQW0x9SnQj6QOOFT0LwIiwSD6abwoDl
 fANbHzxVK/qL7R6U4bN8KjtjCX7yW0HhVBjrV4ouZ6MSyt8M7LOMTzpm3 g==;
X-CSE-ConnectionGUID: 2C4bsdqnTy+OOrqzsjBKvg==
X-CSE-MsgGUID: GX3d1gReTyiHLzMQK5i/5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6492288"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6492288"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:05:32 -0800
X-CSE-ConnectionGUID: 3GtKgtxVQVOci0UJw3/Q7w==
X-CSE-MsgGUID: sonxzJYuQgWW1UYyF4SVaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17594499"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.233])
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:05:31 -0800
Message-ID: <c629530e-56d1-4052-86d7-2d7d743cafdd@intel.com>
Date: Thu, 17 Dec 2026 12:05:28 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/6] drm/xe/dma-buf: reject mapping VRAM-pinned BOs for
 non-p2p importers
To: Matthew Brost <matthew.brost@intel.com>
Cc: intel-xe@lists.freedesktop.org,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-5-0c580467a11d@intel.com>
 <ayOBO0IoivrhSZLA@gsse-cloud1.jf.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <ayOBO0IoivrhSZLA@gsse-cloud1.jf.intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 06:29, Matthew Brost wrote:
> On Wed, Dec 16, 2026 at 09:44:18PM +0000, Matthew Auld wrote:
>> If a BO with VRAM and system placements is pinned in VRAM (for example
>> for scanout or by a P2P importer), a dynamic non-P2P importer passes
>> xe_dma_buf_attach() because xe_bo_can_migrate(bo, XE_PL_TT) is true. In
>> xe_dma_buf_map(), the !xe_bo_is_pinned(bo) guard skips migration and
>> falls through to xe_ttm_vram_mgr_alloc_sgt(), returning a PCIe P2P BAR
>> sg_table to an importer that does not support P2P DMA.
>>
>> Drop the !xe_bo_is_pinned(bo) guard in xe_dma_buf_map():
>> xe_bo_migrate_tt_sticky() already returns 0 when the BO is pinned in
>> XE_PL_TT and -EBUSY when pinned in VRAM, while xe_bo_validate() already
>> returns 0 early for pinned BOs.
>>
>> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
>> Cc: <stable@vger.kernel.org> # v6.12+
>> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_dma_buf.c | 16 +++++++---------
>>   1 file changed, 7 insertions(+), 9 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
>> index 5ca06b769ed1..fef0ef184c4a 100644
>> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
>> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
>> @@ -133,7 +133,7 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>>   	struct xe_bo *bo = gem_to_xe_bo(obj);
>>   	struct drm_exec *exec = XE_VALIDATION_UNSUPPORTED;
>>   	struct sg_table *sgt;
>> -	int r = 0;
>> +	int r;
>>   
>>   	if (xe_bo_is_purged(bo))
>>   		return ERR_PTR(-ENOENT);
>> @@ -141,14 +141,12 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>>   	if (!attach->peer2peer && !xe_bo_can_migrate(bo, XE_PL_TT))
>>   		return ERR_PTR(-EOPNOTSUPP);
>>   
>> -	if (!xe_bo_is_pinned(bo)) {
>> -		if (!attach->peer2peer)
>> -			r = xe_bo_migrate_tt_sticky(bo, NULL, exec);
>> -		else
>> -			r = xe_bo_validate(bo, NULL, false, exec);
>> -		if (r)
>> -			return ERR_PTR(r);
>> -	}
>> +	if (!attach->peer2peer)
>> +		r = xe_bo_migrate_tt_sticky(bo, NULL, exec);
>> +	else
>> +		r = xe_bo_validate(bo, NULL, false, exec);
>> +	if (r)
>> +		return ERR_PTR(r);
> 
> I get why we have mirgate here but any issues with a migrate on pinned a BO?
> 
> I assume dma-resv + fences still make all of this safe like anyother
> buffer but just an unexpected perf hit of BO someone has said please
> don't move?

If pinned and we need to move to tt, the migrate will now return -EBUSY 
here. So no actual move happens when pinned.

> 
> Assuming I got the reasoning right:
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>
> 
>>   
>>   	switch (bo->ttm.resource->mem_type) {
>>   	case XE_PL_TT:
>>
>> -- 
>> 2.56.1
>>

