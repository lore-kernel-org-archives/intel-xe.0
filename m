Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BAC606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 11:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gaXJM3f1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 009B910E56B;
	Thu, 17 Dec 2026 11:14:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EEB610EE44
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 11:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797506041; x=1829042041;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=wrmM2r/9enExDrlW+e0z/9bQfsuwQQG4D7Ap5sxBGf8=;
 b=gaXJM3f19xNtBdcZDjSInEvR2QvZ+rIT+CrL644dUkRdeGJJ7ayzBRSy
 jx+Rm2IdZJyE2KXvE4iDqLpZPtHl1SJTnII8y7kmoKNuNa5pofXacp55G
 fuSfbP5uVRxiVHJxE9mAPhB87v9+33BD/3M7TeaK0aJtuWoKiF5fitgbM
 3ZZS5nejMcmpEUZgET1wg1osAHlsoyBPEc21ynV/GtmzSswHhG35th6Dq
 ANXAFs5K8aAP0sT1ZItGRnZVN4ys1zVQrLrJLsyeoqyAQG8Pbc4PRRN09
 vGJWGe98q1gYaPtbS/YqB0G9MI49XosiqCYjd8g6oYolVp56PoZaV0b4z g==;
X-CSE-ConnectionGUID: +zZJwOeEQsyOtDa6Ww3ocQ==
X-CSE-MsgGUID: mcfPw5UcTIObeBxgmYwC4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6548584"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6548584"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:14:01 -0800
X-CSE-ConnectionGUID: 3p3eY05DSvCnd9XGTgpACw==
X-CSE-MsgGUID: lz52fwQlRDKw2np0cj2k3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17756674"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.233])
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:14:00 -0800
Message-ID: <d4081f98-5040-4158-af4a-49cbace3af46@intel.com>
Date: Thu, 17 Dec 2026 11:13:58 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] drm/xe/dma-buf: keep non-p2p imported buffers in
 system memory
To: Matthew Brost <matthew.brost@intel.com>, sashiko-reviews@lists.linux.dev
Cc: intel-xe@lists.freedesktop.org
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-2-0c580467a11d@intel.com>
 <sashiko-outbox-274074@kernel.org>
 <ayN9axmEDmdwE62V@gsse-cloud1.jf.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <ayN9axmEDmdwE62V@gsse-cloud1.jf.intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 06:12, Matthew Brost wrote:
> On Wed, Dec 16, 2026 at 09:59:13PM +0000, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] drm/xe: xe_dma_buf_detach() leaves detached BOs stranded in
>>    XE_PL_TT
>> --
>>
>> commit 8289ce2f666d027f85d05b45f32ba5c694ffa789
>> Author: Matthew Auld <matthew.auld@intel.com>
>>
>> drm/xe/dma-buf: keep non-p2p imported buffers in system memory
>>
>> This commit adds a sticky XE_PL_TT placement flag for VRAM-capable BOs
>> migrated to system memory for non-p2p dma-buf attachments, so subsequent
>> validations keep them in system memory until the non-p2p attachment
>> detaches or memory pressure forces a fallback.
>>
>> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9415
>>
>>> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
>>> index 90c9b90de552c..b23fcfebae5bd 100644
>>> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
>>> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
>>> @@ -59,6 +59,23 @@ static void xe_dma_buf_detach(struct dma_buf *dmabuf,
>>>   			      struct dma_buf_attachment *attach)
>>>   {
>>>   	struct drm_gem_object *obj = attach->dmabuf->priv;
>>> +	struct xe_bo *bo = gem_to_xe_bo(obj);
>>> +
>>> +	if (!attach->peer2peer) {
>>> +		bool has_non_p2p = false;
>>> +		struct dma_buf_attachment *a;
>>> +
>>> +		dma_resv_lock(dmabuf->resv, NULL);
>>> +		list_for_each_entry(a, &dmabuf->attachments, node) {
>>> +			if (!a->peer2peer) {
>>> +				has_non_p2p = true;
>>> +				break;
>>> +			}
>>> +		}
>>> +		if (!has_non_p2p)
>>> +			xe_bo_reset_sticky_placement(bo);
>>> +		dma_resv_unlock(dmabuf->resv);
>>> +	}
>>>   
>>>   	xe_pm_runtime_put(to_xe_device(obj->dev));
>>>   }
>>
>> [Severity: Medium]
>> Can resetting bo->sticky_tt here leave a previously bound BO stranded in
>> XE_PL_TT after the non-p2p importer detaches?
>>
>> While the non-p2p attachment is active, a dGPU submission validates the BO
>> in XE_PL_TT via xe_gpuvm_validate(), removing vm_bo from gpuvm->evict.list
>> with drm_gpuvm_bo_evict(vm_bo, false).  When the importer later detaches,
>> xe_bo_reset_sticky_placement() only clears bo->sticky_tt.
>>
>> Because drm_gpuvm_validate_locked() only validates entries on
>> gpuvm->evict.list, later submissions will never call xe_bo_validate() on
>> this BO again.  The buffer stays in system memory over PCIe bandwidth
>> instead of migrating back to VRAM.
>>
>> Marking the BO's bound drm_gpuvm_bo entries evicted with
>> drm_gpuvm_bo_evict(vm_bo, true) under the held dmabuf->resv lock (and
>> invalidating fault-mode VMAs) would let the next submission revalidate it
>> back to VRAM.
>>
> 
> I think this one is techincally right. Probably worth adding to the
> evicted list if the BO has VRAM placement, right?

Yeah, makes sense.

> 
> Matt
> 
>> -- 
>> Sashiko AI review · https://sashiko.dev/#/patchset/20261216-drm-tip-v1-0-0c580467a11d@intel.com?part=2

