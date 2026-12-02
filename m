Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C87606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CHUa27B0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A516E112047;
	Wed,  2 Dec 2026 09:55:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 04FC0112047
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 09:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796205355; x=1827741355;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=4ufP024gyLeig6bcEAuBTGJ/sGoc1JisJvAHlG/MLuU=;
 b=CHUa27B0f7U5P6FAHHbNxuDz3AirY5I/qGyZJ+c3GE7LVnokJ7dMX6Rb
 my5UQqmZEgCPIg3Zu6BLiJz+AjUdbP7+bX6CuZ+Z7/lEPb3syKeDJpiSb
 XzENXwju24BD9fm7zUmvmenXrplkoGMzyARB/4RncfcdRrxhDTUdvhZov
 otqOfy7dInLSXopaFxUK0yYcpCSy4s2k9E7IjS6RhPbN9P27Z/gclfyKC
 ZoqTAR8OM36YBy8AwjanZBxMK7Pu4j34uyEXTXHsJOmJFQ/BjTAvlAIVi
 ZtN+7C+6wHBz0oUzzpWQ6nzlGuI/VBfJv0Kn4jeMA3gn2b4UUdZVxAajS A==;
X-CSE-ConnectionGUID: hcMskXUgSCWyo4jwg1jipw==
X-CSE-MsgGUID: L2YVUiA4QFuFjBHpsByDAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5084895"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5084895"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:55:54 -0800
X-CSE-ConnectionGUID: ASXFFjR2TQCKtGrMl8+Ypw==
X-CSE-MsgGUID: mPooGjU5SZiGIAG/TO9GwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="14043444"
Received: from inaky-mobl1.amr.corp.intel.com (HELO [10.245.245.166])
 ([10.245.245.166])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:55:53 -0800
Message-ID: <642aabdd-d474-4dd3-887e-1360afbdb203@intel.com>
Date: Wed, 2 Dec 2026 09:55:50 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/4] drm/xe: Fix up BO TTM priority for late VM binds
To: Matthew Brost <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org
Cc: Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>
References: <20260715212854.3881683-1-matthew.brost@intel.com>
 <20260715212854.3881683-5-matthew.brost@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20260715212854.3881683-5-matthew.brost@intel.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/07/2026 22:28, Matthew Brost wrote:
> A BO's TTM priority is only ever set once, at creation time, based on
> the priority band of exec queues attached to its VM at that moment
> (xe_vm_bo_priority()), or XE_BO_PRIORITY_HIGHEST for an extobj not
> tied to any single VM. This misses the common flow of VM create -> BO
> create -> exec queue create -> VM bind: the BO is created before any
> exec queue exists on the VM (so it gets XE_BO_PRIORITY_HIGH, the "no
> exec queues yet" default), the exec queue is added afterwards
> (xe_vm_add_exec_queue() only re-prioritizes BOs already bound to the
> VM at that time), and only then is the BO bound into the VM via
> VM_BIND, leaving it stuck at a stale priority that no longer reflects
> the VM's exec queues.
> 
> It also misses a second flow specific to extobjs: create BO with no
> vm_id (bo->vm == NULL) -> bind -> unbind -> rebind. The unbind can
> lower the BO's priority to XE_BO_PRIORITY_LOW once it has no VMA
> mappings left anywhere (see xe_vma_destroy()), but on rebind nothing
> brought it back up, leaving a still-useful, freshly rebound extobj
> stuck at the lowest priority, an easy target for eviction/shrinking.
> 
> Add xe_vma_update_bo_priority(), called from op_update_bo_priority()
> for each DRM_GPUVA_OP_MAP operation in vm_bind_ioctl_ops_fini(). For a
> BO private to the VM being bound (bo->vm == vm), recompute the current
> priority band via xe_vm_bo_priority() and, if it differs, update
> bo->ttm.priority and move the BO to the tail of its new priority's LRU
> list. For an extobj (bo->vm == NULL, potentially shared with other
> VMs), instead restore it directly to XE_BO_PRIORITY_HIGHEST, since it
> is now in active use again and extobjs aren't tied to any single VM's
> exec queue priority band.
> 
> This must only run while the BO's dma-resv is locked and the BO has
> been (re)validated: some MAP ops never lock or validate the BO at bind
> time at all, e.g. invalidate_on_bind ops, or ops on a fault-mode VM
> whose bind is deferred to the page fault handler
> (vma_lock_and_validate()'s "validate" flag is false). Track whether a
> given MAP op actually locked and validated its BO in the new
> op->map.is_validated flag, set in op_lock_and_prep(), and skip the
> priority update entirely in op_update_bo_priority() when it is not
> set. To still cover the deferred-validation, fault-mode case, also call
> xe_vma_update_bo_priority() from xe_pagefault_handle_vma(), right after
> a successful xe_vma_rebind(), where the BO has just been locked and
> validated (or intentionally left unvalidated for DONTNEED/purged BOs)
> via xe_pagefault_begin().
> 
> Cc: Carlos Santa <carlos.santa@intel.com>
> Cc: Ryan Neph <ryanneph@google.com>
> Assisted-by: GitHub_Copilot:claude-sonnet-5
> Signed-off-by: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

