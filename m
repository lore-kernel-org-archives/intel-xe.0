Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1823606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 12:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CN9goIS8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 688A5112FAA;
	Thu, 17 Dec 2026 12:06:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F53F112FB1
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 12:06:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797509195; x=1829045195;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=dY8He5EwdweOsTT5pUmDSzIANTKSpk3FFr/btGG3PXk=;
 b=CN9goIS8KHRit3Jf2iWfWD5N9Pqe8BoTbNpGXjT5Oq4JlxYIRvxg7pnf
 +eKMzVe9lj5M7D3mnsWa6sE+isVOb8TmdZ5OGluXt/PtuBCMiJK6v2H4p
 /0t6JFQpa7cejaWBwE1H7aFad2vac8IJJAHmAQ9dmD4o+3hXwcfBR6p3H
 gF73GOhuM98j7JGO/eWQvRuJo1JoWo5rHupQYXLWdjDY/rjS6jBD3nc+M
 LPYc0lk4H6XwpqWZ1+zFMUXjThqI3G7YMlDpqxz4ILhdqBuKATJ4H9YyI
 ylPtPpdmu4oVr4mwscvAOIQh5bsoUyBETNTqfd0xSOPaIlBMGra1Yg28i A==;
X-CSE-ConnectionGUID: DP+gdOwPShea4gblcDl/yA==
X-CSE-MsgGUID: JWDBAQLEQXKkADFiIzg+2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6492344"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6492344"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:06:34 -0800
X-CSE-ConnectionGUID: pdfLl0nTRiSueBfDCCEPPw==
X-CSE-MsgGUID: buUXnayNR/uf9iSz8IkG4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17594853"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.233])
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:06:33 -0800
Message-ID: <d6d0864c-c235-4fe6-96e9-4d75d732cea0@intel.com>
Date: Thu, 17 Dec 2026 12:06:31 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/6] drm/xe/vm: make PREFETCH to TT sticky
To: sashiko-reviews@lists.linux.dev, intel-xe@lists.freedesktop.org
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-3-0c580467a11d@intel.com>
 <sashiko-outbox-274079@kernel.org>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <sashiko-outbox-274079@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 22:02, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: shared bo->sticky_tt clobbered by xe_dma_buf_detach()
>    after TT prefetch
> - [Medium] drm/xe/vm: bo->sticky_tt not rolled back on VM_BIND error
>    unwind
> It also noticed 1 related pre-existing issue this patch does not
> introduce:
> - [Critical] drm/xe: out-of-bounds array access in op_lock_and_prep()
>    [1]
> --
> 
> commit bfbdfc6a3d764444fc1d4ec2f91fda988539da95
> Author: Matthew Auld <matthew.auld@intel.com>
> 
> drm/xe/vm: make PREFETCH to TT sticky
> 
> This commit updates op_lock_and_prep() to call xe_bo_migrate_tt_sticky()
> when handling DRM_GPUVA_OP_PREFETCH targeting XE_PL_TT, so prefetched
> buffers remain in system memory across subsequent validations.
> 
>> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
>> index c774804ca5567..01f61bd863369 100644
>> --- a/drivers/gpu/drm/xe/xe_vm.c
>> +++ b/drivers/gpu/drm/xe/xe_vm.c
>> @@ -3517,7 +3517,10 @@ static int op_lock_and_prep(struct drm_exec *exec, struct xe_vm *vm,
>>   				mem_type = region_to_mem_type[region];
>>   			}
> 
> [Severity: Critical]
> This problem wasn't introduced by this patch, but can
> region_to_mem_type[region] read out of bounds [1]?
> 
> Earlier in op_lock_and_prep(), the assertion checks
> region <= ARRAY_SIZE(region_to_mem_type) instead of using strict less-than.
> If userspace passes a region equal to ARRAY_SIZE(region_to_mem_type), the
> check passes and region_to_mem_type[region] reads one element past the end
> of the array, passing a garbage mem_type to xe_bo_migrate().

This is fixed in patch 6. Will try to address the below issues.

> 
>>   
>> -			err = xe_bo_migrate(bo, mem_type, NULL, exec);
>> +			if (mem_type == XE_PL_TT)
>> +				err = xe_bo_migrate_tt_sticky(bo, NULL, exec);
>> +			else
>> +				err = xe_bo_migrate(bo, mem_type, NULL, exec);
> 
> [Severity: Medium]
> Can xe_dma_buf_detach() clobber bo->sticky_tt after a PREFETCH to XE_PL_TT?
> 
> bo->sticky_tt is a single boolean now shared between non-p2p dma-buf
> attachments and DRM_XE_VM_BIND_OP_PREFETCH.  If an exported VRAM+TT BO is
> prefetched to XE_PL_TT and a non-p2p dma-buf importer later detaches,
> xe_dma_buf_detach() sees no remaining non-p2p attachments and calls
> xe_bo_reset_sticky_placement(bo), clearing bo->sticky_tt.
> 
> This can also race when the detach happens concurrently, because
> dma_buf_detach() drops dmabuf->resv before calling xe_dma_buf_detach():
> 
> CPU0                              CPU1
> dma_buf_detach()
>    dma_resv_lock(dmabuf->resv)
>    list_del(&attach->node)
>    dma_resv_unlock(dmabuf->resv)
>                                    op_lock_and_prep()
>                                      ...
>                                      xe_bo_migrate_tt_sticky(bo, ...)
>                                        bo->sticky_tt = true
>    xe_dma_buf_detach()
>      dma_resv_lock(dmabuf->resv)
>      xe_bo_reset_sticky_placement(bo)  <-- clears bo->sticky_tt
> 
> On the next xe_bo_validate(), TTM falls back to bo->placement and migrates
> the BO back to VRAM, undoing the prefetch.  Tracking dma-buf and prefetch
> sticky ownership with separate flags, so xe_dma_buf_detach() clears only
> its own bit, would avoid this.
> 
> [Severity: Medium]
> Is bo->sticky_tt left set if the VM_BIND ioctl fails and unwinds?
> 
> op_lock_and_prep() sets bo->sticky_tt before later ops in vops->list and
> ops_execute() have succeeded.  If a subsequent op in an array of binds fails
> or ops_execute() returns an error, xe_vma_op_unwind() does nothing for
> DRM_GPUVA_OP_PREFETCH and never restores bo->sticky_tt.
> 
> A failed DRM_IOCTL_XE_VM_BIND then leaves bo->sticky_tt set on earlier BOs,
> keeping them in system memory across future exec validations instead of
> returning to VRAM.  Setting bo->sticky_tt at commit time (e.g. in
> vm_bind_ioctl_ops_fini()) or rolling it back on unwind would avoid this.
> 
> [1] https://sashiko.dev/#/bug/linux-154f4d89-4be6-49da-8a41-d8c96b12998b
> 

