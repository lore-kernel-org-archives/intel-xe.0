Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3E8606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n04f2dZu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5974810EA1A;
	Thu, 17 Dec 2026 15:03:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C9D110EA1A
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797519808; x=1829055808;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=2xV4fcXBBuZNl/b4wyDsMB22CInOadNo2OxsNU4L1Qw=;
 b=n04f2dZup0FSaNSR++4oI1eToDGGAM4qUH7R1coKQTZO7xJiUU397b0l
 3/UtVzgMIR1sGV0EQWxSJtjNP87h5sOBHiHCC6mw3Ffb8qU1Tqfh1JVT3
 rHCs8rpvPTTDnkOFoBs2xF61MuCNln0fqGFuFnwu2J2nBlzEFV4iIgAzh
 K2MQq4jiR+0sl/15lll5hCPfrgfotikw2tT77+ca/i73qp9c1Gs+ezVro
 aXRAQuHKpRnK34+OSpNvCdFNFPLu84sHpYsTDU8IweaegnquX7qvkOtxV
 QQFxKy30Yimsnng2XiRzkLZIQOneC3f4qGufh8Nm+nD5kj1Yzcud1PAFw Q==;
X-CSE-ConnectionGUID: rTwYww8eTZ6ZzUFAMssIow==
X-CSE-MsgGUID: fao+/HMFSvCC2Ns0DXVvSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6652133"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6652133"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:03:27 -0800
X-CSE-ConnectionGUID: HG030lf0T2CQqaHT0QoehA==
X-CSE-MsgGUID: phuDvNT5QS61RE2YPYON+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17628827"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.233])
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:03:26 -0800
Message-ID: <3a32c245-e26a-47f2-aea0-a9fe7ef28de8@intel.com>
Date: Thu, 17 Dec 2026 15:03:23 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/6] drm/xe/dma-buf: keep non-p2p imported buffers in
 system memory
To: sashiko-reviews@lists.linux.dev, intel-xe@lists.freedesktop.org
References: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
 <20261217-drm-tip-v2-2-4a3602c36d82@intel.com>
 <sashiko-outbox-275430@kernel.org>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <sashiko-outbox-275430@kernel.org>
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

On 17/12/2026 14:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: BO stranded in TT after sticky reset while pinned
> - [Medium] drm/xe: xe_bo_reset_sticky_placement() fails to trigger
>    LR/fault rebind
> --
> 
> commit 864d42a034140563fa9cd489ab855944cca19b80
> Author: Matthew Auld <matthew.auld@intel.com>
> 
> drm/xe/dma-buf: keep non-p2p imported buffers in system memory
> 
> This commit adds a sticky XE_PL_TT placement bitmask to xe_bo so that
> buffers migrated to system memory for non-p2p dma-buf attachments stay in
> TT across subsequent validations until the last non-p2p attachment detaches.
> 
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9415
> 
>> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>> index 82a32259a7316..e9d1368ea118d 100644
>> --- a/drivers/gpu/drm/xe/xe_bo.c
>> +++ b/drivers/gpu/drm/xe/xe_bo.c
> 
> [ ... ]
> 
>> @@ -4150,7 +4187,70 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
> 
> [ ... ]
> 
>> +void xe_bo_reset_sticky_placement(struct xe_bo *bo, u8 mask)
>> +{
>> +	xe_bo_assert_held(bo);
>> +
>> +	if (!bo->sticky_tt)
>> +		return;
>> +
>> +	bo->sticky_tt &= ~mask;
>> +	if (!bo->sticky_tt && !xe_bo_is_pinned(bo) && bo->ttm.resource &&
>> +	    xe_bo_is_mem_type(bo, XE_PL_TT)) {
> 
> [Severity: Medium]
> Can gating drm_gpuvm_bo_evict() on !xe_bo_is_pinned(bo) leave a
> VRAM-preferred BO stranded in XE_PL_TT after a pin is released?
> 
> If a non-p2p importer maps the buffer and sets XE_BO_STICKY_TT_DMABUF,
> exporter submissions validate it in XE_PL_TT and clear vm_bo->evicted.
> If a P2P importer then pins the same dma-buf while the non-p2p attachment
> is still present, xe_dma_buf_pin() pins it in XE_PL_TT.  When the non-p2p
> importer later detaches, xe_bo_reset_sticky_placement() clears bo->sticky_tt
> to 0 but skips drm_gpuvm_bo_evict() because xe_bo_is_pinned(bo) is true.
> 
> When the P2P importer later unpins via xe_dma_buf_unpin() ->
> xe_bo_unpin_external(), pin_count drops to 0 without marking any
> drm_gpuvm_bo evicted, so the BO remains in system memory instead of
> migrating back to VRAM until an unrelated eviction occurs.  Marking
> non-fault-mode bindings evicted in xe_bo_unpin_external() when the last
> pin is dropped on a non-sticky VRAM-capable BO in XE_PL_TT would avoid
> this.
> 

Not sure if someone is really ever going to be live mixing dma-buf P2P 
(server CPU) and non-P2P usage with the same buffer, but also this is 
more of a pre-existing issue, where buffer moved to tt could be moved 
back. But okay, this should be easy enough to fix.

>> +		struct drm_gpuvm_bo *vm_bo;
>> +
>> +		drm_gem_for_each_gpuvm_bo(vm_bo, &bo->ttm.base) {
>> +			if (!xe_vm_in_fault_mode(gpuvm_to_vm(vm_bo->vm)))
>> +				drm_gpuvm_bo_evict(vm_bo, true);
>> +		}
>> +	}
>> +}
> 
> [Severity: Medium]
> Does this loop fail to migrate the BO back to VRAM for long-running
> preempt-fence and fault-mode VMs?
> 
> For LR preempt-fence VMs, xe_exec_ioctl() skips drm_gpuvm validation and
> xe_preempt_work_begin() returns early unless preempt fences are waiting.
> Because xe_bo_reset_sticky_placement() does not enable signaling on
> DMA_RESV_USAGE_BOOKKEEP fences like xe_bo_trigger_rebind() does, marking
> vm_bo->evicted alone does not wake preempt_rebind_work_func() to revalidate
> the BO back to VRAM.
> 
> Fault-mode VMs are also skipped here without invalidating their VMAs, so
> valid GPU PTEs pointing to XE_PL_TT installed while sticky_tt was set will
> not fault again and the BO stays in system memory indefinitely.

So I think this is saying there is maybe some edgcase where dma-buf 
becomes unattached but LR job was already running so there is no place 
to re-validate to more optimal VRAM. But it was already like that before 
AFAICT, since buffer would have also been moved to tt, even if not 
sticky. And trying to fix that up once the LR job is already running 
would have trade-offs. I think this is out-of-scope here.

> 

