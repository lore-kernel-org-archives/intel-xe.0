Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD6C606A32E
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hd6fU+gw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C65F810E58B;
	Thu, 17 Dec 2026 15:17:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECFEE10E58B
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797520646; x=1829056646;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=hgyRvT2wAHoSh6yjpHeg14Kcrx4JUggDG7ph+PqEXeM=;
 b=hd6fU+gwR96adBBSsVgg+6eleF5BxnM57VnrG7mgFIXkgLg61KVVRwsu
 EJyTzB6o5ppn3o0maVnrKXMRD/nMIYZs09NUVcu9BnQb8G+feS7DU1TVv
 FVQ1sjKR3xEqSi1w9YuZkBcIpGb8GXrajE3TERhxSgP/9k9RhNMgGKvyQ
 cNCQxDB1YcAs3PjInmWqTgFLS7PtkVhBB8fO3Xv1wDxEGmO3zZKVwy/fJ
 a3Go5rcUPgCkJuFCD6wRCO5vK+Ew1v1jRPb6UniHmCpYYBUOftBCDReI6
 t5h3s7RW20siR2U0TQuTUqH1H2oY70wPTx3/mONdc3g4EeDVenoZswdC0 w==;
X-CSE-ConnectionGUID: ydWAR5LUQoGfezd2ZYu91g==
X-CSE-MsgGUID: tKdIP5i6Tomaugtt/G2UbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654195"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654195"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:17:26 -0800
X-CSE-ConnectionGUID: EExdNgA0TE26KgYQf5Z7wQ==
X-CSE-MsgGUID: gECbyml7SAmvimAK+GBiGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17631921"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [10.245.245.233])
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:17:24 -0800
Message-ID: <4638c65e-dfbf-44ed-885b-ad23b9c75495@intel.com>
Date: Thu, 17 Dec 2026 15:17:21 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/6] drm/xe/vm: make PREFETCH to TT sticky
To: sashiko-reviews@lists.linux.dev, intel-xe@lists.freedesktop.org
References: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
 <20261217-drm-tip-v2-3-4a3602c36d82@intel.com>
 <sashiko-outbox-275453@kernel.org>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <sashiko-outbox-275453@kernel.org>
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

On 17/12/2026 14:12, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/xe: multi-op VM_BIND unwind drops pre-existing sticky TT
>    prefetch
> --
> 
> commit 9358c31db9e6f372a690d7422a322e97bcd97002
> Author: Matthew Auld <matthew.auld@intel.com>
> 
> drm/xe/vm: make PREFETCH to TT sticky
> 
> This commit switches XE_PL_TT prefetches in op_lock_and_prep() to use
> xe_bo_migrate_tt_sticky() with a new XE_BO_STICKY_TT_PREFETCH flag so
> prefetched BOs stay in system memory across validations, and unwinds
> newly set prefetch stickiness if the VM_BIND fails or retries.
> 
>> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
>> index c774804ca5567..c2df8ad29f63f 100644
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
> 
> [Severity: Low]
> Can a failed multi-op VM_BIND drop a BO's pre-existing
> XE_BO_STICKY_TT_PREFETCH bit here?
> 
> If a BO already has XE_BO_STICKY_TT_PREFETCH set, a VRAM prefetch op
> calls xe_bo_migrate() and clears bo->sticky_tt before the transaction
> commits.  A later TT prefetch op in the same VM_BIND then sees
> had_sticky as false and sets XE_VMA_OP_PREFETCH_STICKY_TT.
> 
> When a subsequent op or ops_execute() fails,
> vm_bind_ioctl_ops_unwind_prefetch() calls xe_bo_reset_sticky_placement(),
> stripping the pre-existing sticky bit and marking non-fault-mode GPUVM
> bindings evicted so the next submission moves the BO back to VRAM.
> 
> Even without a second TT prefetch op, the non-TT prefetch clears
> bo->sticky_tt eagerly without restoring it if the VM_BIND fails.

I think this is safe to ignore.

> 

