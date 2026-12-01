Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03786606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 15:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E4r72kAL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B278410FA1B;
	Tue,  1 Dec 2026 15:39:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C5DD10FA1B
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 15:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796139592; x=1827675592;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=VYdxJpgnLkbn2powsxSQaEMeh2AfPlK6Q4oF+JC099U=;
 b=E4r72kALYwpiaC9TLjkfGXp2f07RG9tCJvIQpjJCHA39528lnNtNo2/P
 yyXylZeFHh6oxGaMjt2VbnOvhUi+CnURryegUD79NJzQULAjTW4PPKpFa
 O2LVehYLWgiNBkXBakFdgWbI13PNsSGLYuJ4yNVqdzdrHHZ5NCljpoapP
 UTekDfCqjgEa4Tm7cjBYDUwWIiP12EcXE9DChyGgixmKrkFxQV6Oi6cEj
 58VS9m6U5tdYM2W8jM1rPRl4aHBxeNCu3E5GH4+16C1v7kCUFiT5DhDJE
 B9xoH/rR0NKJLkk1bVOHrhZP69ndnEVfsudabnDg8myG8BLoI+7hNVHym A==;
X-CSE-ConnectionGUID: /2JcIL5+RYGqqDW/GCxEHA==
X-CSE-MsgGUID: BRqBmbgSTKizmLk8scUjuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5064496"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5064496"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:39:52 -0800
X-CSE-ConnectionGUID: hlrK2n0IQTy1f6PQdvW/lw==
X-CSE-MsgGUID: qUG7rO4MSba149Crv/WaxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13433787"
Received: from amilburn-desk.amilburn-desk (HELO [10.245.245.0])
 ([10.245.245.0])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:39:51 -0800
Message-ID: <62715726-8bee-4bf5-9b8f-d00c96a6a994@intel.com>
Date: Tue, 1 Dec 2026 15:39:48 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/4] drm/xe: Lower BO TTM priority to lowest when fully
 unmapped from VM
To: Matthew Brost <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>
References: <20260715212854.3881683-1-matthew.brost@intel.com>
 <20260715212854.3881683-4-matthew.brost@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20260715212854.3881683-4-matthew.brost@intel.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/07/2026 22:28, Matthew Brost wrote:
> An UNMAP (or the unmap half of a REMAP) can leave a BO with no
> remaining VMA mappings anywhere. Such a BO is unlikely to be touched
> again soon, so rather than leaving it at whatever priority band it had
> while still in active use, drop it to XE_BO_PRIORITY_LOW, the lowest
> level, so it becomes one of the first candidates considered for
> eviction/shrinking. This applies both to BOs private to a VM and to
> extobjs shared across multiple VMs (bo->vm == NULL) -- an extobj with
> no bindings left anywhere is just as good an eviction/shrink candidate
> as an unmapped private BO. Imported bos are excluded, since their
> vma_count is never tracked (xe_bo_vma_count_inc/dec_locked() are
> no-ops for them), so it would never reflect anything meaningful.
> 
> This has to be done inside xe_vma_destroy() itself, right after
> xe_bo_vma_count_dec_locked(), rather than by its callers after the
> fact: xe_vma_destroy() may drop the last reference to the BO via
> xe_bo_put() in xe_vma_destroy_late() (called either synchronously, or
> asynchronously via a fence callback), so a caller that stashed a
> pointer to the BO before calling xe_vma_destroy() and then dereferences
> it afterwards risks a use-after-free. Doing the check and update
> before that possible final put avoids this.
> 
> bo->purgeable.vma_count, which xe_bo_vma_count_dec_locked() just
> updated, tells us whether the BO has become fully unmapped. A REMAP
> that only shrinks a mapping still leaves vma_count > 0 via the
> prev/next VMA(s) created earlier in the bind, so those are correctly
> left untouched. This runs under the BO's dma-resv, already asserted
> held via xe_bo_assert_held() just above.
> 
> Cc: Carlos Santa <carlos.santa@intel.com>
> Cc: Ryan Neph <ryanneph@google.com>
> Assisted-by: GitHub_Copilot:claude-sonnet-5
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_vm.c | 16 ++++++++++++++++
>   1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index a90f310b8fa2..f74db350abf1 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -1282,6 +1282,22 @@ static void xe_vma_destroy(struct xe_vma *vma, struct dma_fence *fence)
>   		xe_bo_vma_count_dec_locked(bo);
>   		if (vma->attr.purgeable_state == XE_MADV_PURGEABLE_WILLNEED)
>   			xe_bo_willneed_put_locked(bo);
> +
> +		/*
> +		 * @bo has just lost a VMA mapping. If it now has none left
> +		 * anywhere, it is unlikely to be used again soon, so lower
> +		 * its TTM priority to the lowest level, making it one of the
> +		 * first buffers considered for eviction/shrinking. This
> +		 * applies both to BOs private to @vm and to extobjs shared
> +		 * across multiple VMs (bo->vm == NULL), but not to imported
> +		 * bos, whose vma_count is never tracked. Must be done here,
> +		 * rather than by the caller, as this may be the last
> +		 * reference to @bo (see xe_vma_destroy_late()).
> +		 */
> +		if (!drm_gem_is_imported(&bo->ttm.base) &&
> +		    !bo->purgeable.vma_count &&
> +		    bo->ttm.priority != XE_BO_PRIORITY_LOW)
> +			xe_bo_update_ttm_priority(bo, XE_BO_PRIORITY_LOW);

Since LOW has since been hooked up to DONTNEED, do we add a new priority 
band? Do we want to victimise DONTNEED first, vs just being unmapped?

>   	}
>   
>   	xe_vm_assert_held(vm);

