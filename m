Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2D1606A32F
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 10:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mNuDBTBF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 613E810E103;
	Fri, 18 Dec 2026 10:14:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AC4D10E103
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 10:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797588839; x=1829124839;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=tqNdoGCDUabeybf03k6BmOfyKAb1+KGoMj3EWXxpsYo=;
 b=mNuDBTBF37hKXnCvlDrrqrz/BAKGDYpKaFey7U8TowmqeCgGFzHnqiCQ
 nMwl6DX0dckLobDtus8fggZBFxTP1RYQqh99qbDFS6vL+UPYr0hhl6x7N
 K/7xfzxTL7IqMSoYiEGIUaznH+IWfXPLpJM3tTQngrXrhVcL+2IqoAMcE
 +645t4iLagL8As9AXyhjd40dHjLl75/K6Czu/2s3hm7igNy63SA4TwQl6
 5unopbJRicRb4S1cN24z86He1KwpQjtNvg+5btriTr6J5nXA+of0ckIzd
 7pweQdfi5/2wbAd0S4xjktwuEFLvt5n5Gv9UjrgN3F1CUokT3ZhXjmhMX A==;
X-CSE-ConnectionGUID: sSFB/OGHQHqdEt7zM3FCCg==
X-CSE-MsgGUID: 6Q7b9BDeRTmE5Xa9nWTsbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1503177"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1503177"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:13:59 -0800
X-CSE-ConnectionGUID: lescgogpQM+IdASSBfl++Q==
X-CSE-MsgGUID: HdcxO7oQTwiq/a/yMAmHLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17846476"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.244.159])
 ([10.245.244.159])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:13:59 -0800
Message-ID: <839d1f8d-572c-498c-b659-71e5453efc3f@intel.com>
Date: Fri, 18 Dec 2026 10:13:56 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/6] drm/xe/vm: make PREFETCH to TT sticky
To: Matthew Brost <matthew.brost@intel.com>
Cc: intel-xe@lists.freedesktop.org,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
References: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
 <20261217-drm-tip-v3-3-dba2e94b3d37@intel.com>
 <ayRc5V+q9+be6jIc@gsse-cloud1.jf.intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <ayRc5V+q9+be6jIc@gsse-cloud1.jf.intel.com>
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 22:06, Matthew Brost wrote:
> On Thu, Dec 17, 2026 at 03:49:34PM +0000, Matthew Auld wrote:
>> When userspace explicitly requests DRM_XE_VM_BIND_OP_PREFETCH to system
>> memory (XE_PL_TT), xe_bo_migrate() moves the buffer object to TT.
>> However, because XE_PL_TT is marked with TTM_PL_FLAG_FALLBACK in the
>> buffer's default placement (introduced in commit 5c87fee3c96c ("drm/xe:
>> Attempt to bring bos back to VRAM after eviction")), any subsequent
>> validation during exec immediately migrates the buffer back to VRAM,
>> completely undoing the userspace prefetch request.
>>
>> Use xe_bo_migrate_tt_sticky() with XE_BO_STICKY_TT_PREFETCH when
>> prefetching to XE_PL_TT so that the buffer remains resident in system
>> memory across subsequent validations, and unwind the prefetch sticky bit
>> if the VM_BIND transaction fails or retries.
>>
>> v2 (Sashiko):
>>    - Track PREFETCH stickiness with a dedicated XE_BO_STICKY_TT_PREFETCH
>>      bit so xe_dma_buf_detach() cannot clear a userspace TT prefetch
>>    - Track newly set prefetch stickiness per-op with
>>      XE_VMA_OP_PREFETCH_STICKY_TT and clear it on VM_BIND failure or
>>      contention/OOM retry while the BO locks are still held
>>
>> Reported-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> Fixes: 5c87fee3c96c ("drm/xe: Attempt to bring bos back to VRAM after eviction")
>> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
>> Cc: Matthew Brost <matthew.brost@intel.com>
> 
> Sashiko flagged a couple of issues which IMO are non-issues (i.e., on a
> multi-OP VM bind unwinds on errors might have some less than ideal
> behavior but I don't think anything explodes)...

Yeah, I think safe to ignore.

> 
> So unless you disagree, I think this is good to merge.
> 
> Reviewed-by: Matthew Brost <matthew.brost@intel.com>

Thanks.

> 
>> Cc: <stable@vger.kernel.org> # v6.12+
>> ---
>>   drivers/gpu/drm/xe/xe_bo.h       |  1 +
>>   drivers/gpu/drm/xe/xe_vm.c       | 43 ++++++++++++++++++++++++++++++++++++----
>>   drivers/gpu/drm/xe/xe_vm_types.h |  2 ++
>>   3 files changed, 42 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
>> index 417e7587b4b2..05144fa9d8b3 100644
>> --- a/drivers/gpu/drm/xe/xe_bo.h
>> +++ b/drivers/gpu/drm/xe/xe_bo.h
>> @@ -436,6 +436,7 @@ uint64_t vram_region_gpu_offset(struct ttm_resource *res);
>>   bool xe_bo_can_migrate(struct xe_bo *bo, u32 mem_type);
>>   
>>   #define XE_BO_STICKY_TT_DMABUF		BIT(0)
>> +#define XE_BO_STICKY_TT_PREFETCH	BIT(1)
>>   
>>   int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *ctc,
>>   		  struct drm_exec *exec);
>> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
>> index c774804ca556..c2df8ad29f63 100644
>> --- a/drivers/gpu/drm/xe/xe_vm.c
>> +++ b/drivers/gpu/drm/xe/xe_vm.c
>> @@ -3517,7 +3517,19 @@ static int op_lock_and_prep(struct drm_exec *exec, struct xe_vm *vm,
>>   				mem_type = region_to_mem_type[region];
>>   			}
>>   
>> -			err = xe_bo_migrate(bo, mem_type, NULL, exec);
>> +			if (mem_type == XE_PL_TT) {
>> +				bool had_sticky = bo->sticky_tt &
>> +						  XE_BO_STICKY_TT_PREFETCH;
>> +
>> +				err = xe_bo_migrate_tt_sticky(bo,
>> +							      XE_BO_STICKY_TT_PREFETCH,
>> +							      NULL, exec);
>> +				if (!err && !had_sticky &&
>> +				    (bo->sticky_tt & XE_BO_STICKY_TT_PREFETCH))
>> +					op->flags |= XE_VMA_OP_PREFETCH_STICKY_TT;
>> +			} else {
>> +				err = xe_bo_migrate(bo, mem_type, NULL, exec);
>> +			}
>>   		}
>>   		break;
>>   	}
>> @@ -3548,6 +3560,21 @@ static int vm_bind_ioctl_ops_prefetch_ranges(struct xe_vm *vm,
>>   	return 0;
>>   }
>>   
>> +static void vm_bind_ioctl_ops_unwind_prefetch(struct xe_vma_ops *vops)
>> +{
>> +	struct xe_vma_op *op;
>> +
>> +	list_for_each_entry(op, &vops->list, link) {
>> +		if (op->flags & XE_VMA_OP_PREFETCH_STICKY_TT) {
>> +			struct xe_vma *vma = gpuva_to_vma(op->base.prefetch.va);
>> +
>> +			xe_bo_reset_sticky_placement(xe_vma_bo(vma),
>> +						     XE_BO_STICKY_TT_PREFETCH);
>> +			op->flags &= ~XE_VMA_OP_PREFETCH_STICKY_TT;
>> +		}
>> +	}
>> +}
>> +
>>   static int vm_bind_ioctl_ops_lock_and_prep(struct drm_exec *exec,
>>   					   struct xe_vm *vm,
>>   					   struct xe_vma_ops *vops)
>> @@ -3562,16 +3589,22 @@ static int vm_bind_ioctl_ops_lock_and_prep(struct drm_exec *exec,
>>   	list_for_each_entry(op, &vops->list, link) {
>>   		err = op_lock_and_prep(exec, vm, vops, op);
>>   		if (err)
>> -			return err;
>> +			goto err_unwind;
>>   	}
>>   
>>   #ifdef TEST_VM_OPS_ERROR
>>   	if (vops->inject_error &&
>> -	    vm->xe->vm_inject_error_position == FORCE_OP_ERROR_LOCK)
>> -		return -ENOSPC;
>> +	    vm->xe->vm_inject_error_position == FORCE_OP_ERROR_LOCK) {
>> +		err = -ENOSPC;
>> +		goto err_unwind;
>> +	}
>>   #endif
>>   
>>   	return 0;
>> +
>> +err_unwind:
>> +	vm_bind_ioctl_ops_unwind_prefetch(vops);
>> +	return err;
>>   }
>>   
>>   static void op_trace(struct xe_vma_op *op)
>> @@ -3778,6 +3811,8 @@ static struct dma_fence *vm_bind_ioctl_ops_execute(struct xe_vm *vm,
>>   		if (IS_ERR(fence)) {
>>   			if (PTR_ERR(fence) == -ENODATA)
>>   				vm_bind_ioctl_ops_fini(vm, vops, NULL);
>> +			else
>> +				vm_bind_ioctl_ops_unwind_prefetch(vops);
>>   			return fence;
>>   		}
>>   
>> diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
>> index 9e11c1142c3c..7eb68f10c34f 100644
>> --- a/drivers/gpu/drm/xe/xe_vm_types.h
>> +++ b/drivers/gpu/drm/xe/xe_vm_types.h
>> @@ -520,6 +520,8 @@ enum xe_vma_op_flags {
>>   	XE_VMA_OP_PREV_COMMITTED	= BIT(1),
>>   	/** @XE_VMA_OP_NEXT_COMMITTED: Next VMA operation committed */
>>   	XE_VMA_OP_NEXT_COMMITTED	= BIT(2),
>> +	/** @XE_VMA_OP_PREFETCH_STICKY_TT: Prefetch set sticky TT bit */
>> +	XE_VMA_OP_PREFETCH_STICKY_TT	= BIT(3),
>>   };
>>   
>>   /** enum xe_vma_subop - VMA sub-operation */
>>
>> -- 
>> 2.56.1
>>

