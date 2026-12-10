Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657E4606A32D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MP38OsT6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C91510E35A;
	Thu, 10 Dec 2026 12:49:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F79610E35A
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796906979; x=1828442979;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=SD0BxD6K+TIaOaHiURNn+ziAenYc7RTOOJg/ClE+HyU=;
 b=MP38OsT6W37xOxGVZWK3SKAY0RZ6pwYa0DxIQkzNgxJZTcRxDRsfKBvt
 2giyorCCboXHzMdltZTHSP/uMswuQ0ayTAJaJOjlw6YU97AOksQqWv5DT
 EaR7hfw2fMy6Tq143+CDYyiSwVhyf4Mba42598pbwP9g2Lw1Ivn7y3OaJ
 zhIiXRok9JwVXr1Pe8sw6swlZSorLxUiI/aPaPk6dkSbEYDi+ZOy04Sa0
 r6YjjtE4CS7d4+WMFq9qXYMTgIKS4+FAHqG1+vr7EJ57BplHqHv3mut63
 UFqdohyJk+oqVREcMAmhv8M7WcfkvqSM8MjDCYpWHWSzbteKQNtRg5jmV Q==;
X-CSE-ConnectionGUID: FKz9GufEQvO3Bk3wBQObFg==
X-CSE-MsgGUID: vjpAZeLZTHWWx1DA1QO8qg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5881186"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5881186"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:49:38 -0800
X-CSE-ConnectionGUID: Vr+NOfFoRoOQLfewV2TMYA==
X-CSE-MsgGUID: LmKoCb1yTVCjWh/UpgloJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15468402"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [10.245.244.3])
 ([10.245.244.3])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:47:55 -0800
Message-ID: <0eee5fea-23c3-419f-ad90-5d7ef3a180fe@intel.com>
Date: Thu, 10 Dec 2026 12:47:54 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/vm: destroy BO VMAs synchronously on unbind
To: sashiko-reviews@lists.linux.dev, intel-xe@lists.freedesktop.org
References: <20261210-xe-sync-bo-vma-destroy-v1-1-d87d6b4f8afd@intel.com>
 <sashiko-outbox-260976@kernel.org>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <sashiko-outbox-260976@kernel.org>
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 12:03, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe/vm: vm->lock contention and TTM workqueue saturation
>    on BO unbind
> - [Low] drm/xe/vm: missing Fixes trailer for BO VMA destruction race fix
> --
> 
> commit 18037155ea589a8d5c3103601b4c2a1d0c9ee033
> Author: Matthew Auld <matthew.auld@intel.com>
> 
>> drm/xe/vm: destroy BO VMAs synchronously on unbind
>>
>> In vm_bind_ioctl_ops_fini(), unbinding a BO VMA attaches two callbacks to
>> the unbind dma-fence that execute on separate workqueues: vma_destroy_cb()
>> queues xe_vma_destroy_late() onto xe_destroy_wq, while user_fence_cb()
>> queues user_fence_worker() onto xe->ordered_wq (and syncobj out-syncs
>> signal directly from the fence callback). When userspace unmaps a BO,
>> waits on the out-sync, closes the GEM handle, and queries VRAM usage, the
>> two paths race:
>>
>>    CPU0 (user / ordered_wq)             CPU1 (xe_destroy_wq)
>>    ------------------------             --------------------
>>    /* unbind fence signals */
>>    user_fence_worker()
>>      /* signal */
>>    DRM_IOCTL_XE_WAIT_USER_FENCE returns
>>    DRM_IOCTL_GEM_CLOSE
>>      xe_bo_put(bo) /* kref 2 -> 1 */
>>    DRM_XE_DEVICE_QUERY_MEM_REGIONS
>>      /* BO still counted in used */
>>                                         vma_destroy_work_func()
>>                                           xe_vma_destroy_late()
>>                                             xe_bo_put(bo) /* kref 1 -> 0 */
>>
>> As a result, DRM_XE_DEVICE_QUERY_MEM_REGIONS intermittently reports
>> freed BOs as still occupying VRAM after GEM_CLOSE has returned.
>>
>> It doesn't look like we need the extra indirection and can destroy
>> BO VMAs synchronously, deferring only non-BO VMAs onto the unbind
>> fence. BO VMAs already have the fences attached to their dma_resv
>> by xe_pt_update_ops_run(), so TTM already keeps the backing store
>> alive until the GPU is done, while dropping the VMA's BO reference
>> upfront allows GEM_CLOSE to release the VRAM when the unbind fence has
>> signalled, giving more reliable VRAM usage reporting, especially for
>> single-process workloads.
>>
>> Alternative idea is some kind of extra flush when querying
>> DRM_XE_DEVICE_QUERY_MEM_REGIONS.
>>
>> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
>> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Cc: Arvind Yadav <arvind.yadav@intel.com>
> 
> [Severity: Low]
> This looks like a fix for a BO VMA destruction race present since the
> initial driver import.  Should this include:
> 
>    Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> 
>> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
>> index c774804ca5567..29b50eb30eb79 100644
>> --- a/drivers/gpu/drm/xe/xe_vm.c
>> +++ b/drivers/gpu/drm/xe/xe_vm.c
>> @@ -1368,7 +1368,14 @@ static void xe_vma_destroy(struct xe_vma *vma, struct dma_fence *fence)
>>   	}
>>   
>>   	xe_vm_assert_held(vm);
>> -	if (fence) {
>> +	/*
>> +	 * BO VMAs already have the unbind / TLB-invalidation fence(s) attached
>> +	 * to the BO's dma_resv, so TTM will keep the backing store alive until
>> +	 * the GPU is done. Destroy BO VMAs synchronously so the VMA's BO
>> +	 * reference does not race with userspace waiting on the unbind fence
>> +	 * and calling GEM_CLOSE.
>> +	 */
>> +	if (fence && !bo) {
>>   		int ret = dma_fence_add_callback(fence, &vma->destroy_cb,
>>   						 vma_destroy_cb);
> 
> [Severity: Medium]
> Can destroying BO VMAs synchronously here regress vm->lock contention
> and saturate the device-wide TTM workqueue?
> 
> When userspace closes a GEM handle before unbinding, the VMA holds the
> last BO reference.  Calling xe_vma_destroy_late() -> xe_bo_put() here
> drops VM-private BOs to kref 0 under vm->lock in write mode, and
> external BOs hit 0 in drm_exec_fini() under the same write lock.
> 
> In a VM_BIND batch unmapping many such BOs, ttm_bo_release() runs per
> BO under vm->lock in write mode, running ttm_bo_individualize_resv()
> and taking bdev->lru_lock and drm_vma_offset_remove().  That stalls
> concurrent xe_exec_ioctl() submissions and pagefaults on the VM.

Maybe, but we already do a bo_put() directly here, if the fence has 
signalled, so not super convinced this is a big deal. If this is a 
concern we could maybe check if the bo has been closed? For the case we 
case about the unbind out-fence is waited on before the close, followed 
by querying the VRAM stats.

> 
> Because xe_bo_put() now runs before the in-flight unbind fence signals,
> dma_resv_test_signaled() in ttm_bo_release() returns false and queues
> ttm_bo_delayed_delete() onto bdev->wq, where each worker blocks in
> dma_resv_wait_timeout().
> 
> Since ttm_device_init() creates bdev->wq with max_active = 16 for the
> entire device, unmapping 16 or more closed-handle BOs behind active GPU
> work saturates bdev->wq and starves BO cleanup across all VMs.

bdev->wq flow is specifically for object destruction, so not sure we 
really need some intermediate queue in the middle.

> 

