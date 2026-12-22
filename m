Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A421606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 10:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GcLhGwq8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1A3C10E197;
	Tue, 22 Dec 2026 10:43:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5ED3710E40A
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 10:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797936227; x=1829472227;
 h=message-id:subject:from:to:cc:date:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=GweZAS1Yfk1kqNdwqRO631cKr2rgVqTVFXhWfxfcETI=;
 b=GcLhGwq8hTe+lc/lWtyTYXdg4fhAfv2I7PDofwL2DGFRX6a36quf3Mvf
 TB0MYNFOK5FzaFcYSfSSilS1eaMDd3d+XKzdFJNKu8s/hj5W7T5P6P6Vz
 e0NJR5K20fskTlUV8QeUKqP+SIIK3qdYRKEFOV82nNZTkzGjLmpzCPsko
 9Sy9+7sY+2QwvJBPz8ND56e5pIzd6GbIfuYOVFgFSs1NvScolUUBBYZIz
 BAcbAvbDC3AVnQSS3aYsKnxvxFb+l73lhuxu2rpNPFszZ1TLT3RBUT7b4
 s8nQwrb+VecTSDdE3WNhgASbAu/8exn9BfpvacOIQduzgQOT7kY7G2HQH Q==;
X-CSE-ConnectionGUID: uo3tuy7HQ1GIep0CkcGUbA==
X-CSE-MsgGUID: tcSuE+89Try/o9/nSZpV4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7039855"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7039855"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:43:47 -0800
X-CSE-ConnectionGUID: G0ZtgiCYRhWV4x466wQfzw==
X-CSE-MsgGUID: M7Wmef4xSM+dQL7SthGVhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19111855"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [10.245.244.55])
 ([10.245.244.55])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:43:46 -0800
Message-ID: <6cdaa6a166550470f218b01f0020f3e41bd36dd3.camel@linux.intel.com>
Subject: Re: [PATCH 1/6] drm/xe/pagefault: drop vm->lock across -EAGAIN retries
From: Thomas =?ISO-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
To: Matthew Auld <matthew.auld@intel.com>, Matthew Brost
 <matthew.brost@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 22 Dec 2026 11:43:43 +0100
In-Reply-To: <955b87e1-7bd9-4004-a157-528fa0802dc8@intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
 <20261221-numa-userptr-fault-mode-v1-1-643450ccc271@intel.com>
 <aynCdlH5K6glKGu8@gsse-cloud1.jf.intel.com>
 <955b87e1-7bd9-4004-a157-528fa0802dc8@intel.com>
Organization: Intel Sweden AB, Registration Number: 556189-6027
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 2026-12-22 at 10:25 +0000, Matthew Auld wrote:
> On 22/12/2026 00:21, Matthew Brost wrote:
> > On Mon, Dec 21, 2026 at 03:49:28PM +0000, Matthew Auld wrote:
> > > xe_pagefault_handle_vma() currently loops in place on -EAGAIN
> > > from
> > > xe_vma_userptr_pin_pages() and xe_vma_rebind() while holding
> > > vma->fault_lock and vm->lock in read mode. Since commit
> > > 457a17202e25
> > > ("drm/xe/userptr: Make the repin retry loop non-fatal"), userptr
> > > repin
> > > retries can span up to userptr_repin_timeout_ms (30s by default
> > > on NUMA
> > > systems, or indefinitely when set to 0).
> > >=20
> > > Return -EAGAIN from xe_pagefault_handle_vma() so vma->fault_lock
> > > is
> > > released and retry from xe_pagefault_service() after dropping vm-
> > > >lock,
> > > re-checking VM closure and re-looking up the VMA on each attempt.
> > > Guard
> > > the VMA pagefault stats and tracepoint so retries are not double-
> > > counted.
> > >=20
> >=20
> > I'm not getting the 'why' from this commit message...
> >=20
> > Is the 'why' to allow IOCTLs which need the vm->lock in write mode
> > to
> > come in make forward progress? I guess I don't see how a page fault
> > holding this lock is worse than a IOCTL.
>=20
> Yeah, just to yield the lock for something else. For example, if the=20
> process is killed or vm closed, I think you need vm->lock in write
> mode.=20
> At least for the useptr repin retry stuff we added, I think all
> current=20
> ioctls drop locks like vm->lock for the retry, but the page fault
> path=20
> was missed.
>=20
> >=20
> > What is bad if a work item runs for 30s without yield itself - I'm
> > fairly certain this go badly in workqueue core if this occurs but
> > I'm
> > not seeing anything in this patch prevent this - i.e., on -EAGAIN
> > we
>=20
> Yeah, good point. That is indeed another issue.
>=20
> > don't yield work item rather just loop on lock. Likewise if an
> > IOCTL is
> > looping on userptr for 30s we'd wait on the vm->lock for 30s.
> >=20
> > In any case, all of this seems bad and unsure how this patch
> > actually
> > helps anything.
>=20
> Yeah, its bad. I think yielding the lock is still an improvement IMO,
> but yeah the stuck-in-a-worker is also bad. Maybe we can try to
> requeue=20
> the fault somehow.

I think the rebind worker now requeues, right? I guess we could requeue
page-faults as well or rely on the hardware re-faulting.

For IOCTLs I believe a check for signal pending on -EAGAIN would
probably be sufficient, and then convert it to -EINTR or -ERESTARTSYS
and return.

But as for the why, waiting for a long time interruptible in the kernel
is OK, but holding a lock meanwhile should be avoided.

/Thomas



>=20
> >=20
> > Matt
> >=20
> > > Fixes: 457a17202e25 ("drm/xe/userptr: Make the repin retry loop
> > > non-fatal")
> > > Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> > > ---
> > > =C2=A0 drivers/gpu/drm/xe/xe_pagefault.c | 114 ++++++++++++++++++++--=
-
> > > ---------------
> > > =C2=A0 1 file changed, 61 insertions(+), 53 deletions(-)
> > >=20
> > > diff --git a/drivers/gpu/drm/xe/xe_pagefault.c
> > > b/drivers/gpu/drm/xe/xe_pagefault.c
> > > index fdc20ddfac27..038d09557041 100644
> > > --- a/drivers/gpu/drm/xe/xe_pagefault.c
> > > +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> > > @@ -146,7 +146,8 @@ static int xe_pagefault_begin(struct drm_exec
> > > *exec, struct xe_vma *vma,
> > > =C2=A0 }
> > > =C2=A0=20
> > > =C2=A0 static int xe_pagefault_handle_vma(struct xe_gt *gt, struct
> > > xe_vma *vma,
> > > -				=C2=A0=C2=A0 struct xe_pagefault *pf, bool
> > > atomic)
> > > +				=C2=A0=C2=A0 struct xe_pagefault *pf, bool
> > > atomic,
> > > +				=C2=A0=C2=A0 bool retry)
> > > =C2=A0 {
> > > =C2=A0=C2=A0	struct xe_vm *vm =3D xe_vma_vm(vma);
> > > =C2=A0=C2=A0	struct xe_tile *tile =3D gt_to_tile(gt);
> > > @@ -167,11 +168,13 @@ static int xe_pagefault_handle_vma(struct
> > > xe_gt *gt, struct xe_vma *vma,
> > > =C2=A0=C2=A0		return -EACCES;
> > > =C2=A0=C2=A0	}
> > > =C2=A0=20
> > > -	xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_COUNT,
> > > 1);
> > > -	xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_KB,
> > > -			 xe_vma_size(vma) / SZ_1K);
> > > +	if (!retry) {
> > > +		xe_gt_stats_incr(gt,
> > > XE_GT_STATS_ID_VMA_PAGEFAULT_COUNT, 1);
> > > +		xe_gt_stats_incr(gt,
> > > XE_GT_STATS_ID_VMA_PAGEFAULT_KB,
> > > +				 xe_vma_size(vma) / SZ_1K);
> > > =C2=A0=20
> > > -	trace_xe_vma_pagefault(vma);
> > > +		trace_xe_vma_pagefault(vma);
> > > +	}
> > > =C2=A0=20
> > > =C2=A0=C2=A0	guard(mutex)(&vma->fault_lock);
> > > =C2=A0=20
> > > @@ -183,58 +186,52 @@ static int xe_pagefault_handle_vma(struct
> > > xe_gt *gt, struct xe_vma *vma,
> > > =C2=A0=C2=A0		return 0;
> > > =C2=A0=C2=A0	}
> > > =C2=A0=20
> > > -	do {
> > > -		xe_pagefault_set_error(pf,
> > > XE_PAGEFAULT_ERROR_NONE);
> > > +	if (xe_vma_is_userptr(vma) &&
> > > +	=C2=A0=C2=A0=C2=A0 xe_vma_userptr_check_repin(to_userptr_vma(vma)))=
 {
> > > +		struct xe_userptr_vma *uvma =3D
> > > to_userptr_vma(vma);
> > > =C2=A0=20
> > > -		if (xe_vma_is_userptr(vma) &&
> > > -		=C2=A0=C2=A0=C2=A0
> > > xe_vma_userptr_check_repin(to_userptr_vma(vma))) {
> > > -			struct xe_userptr_vma *uvma =3D
> > > to_userptr_vma(vma);
> > > -
> > > -			err =3D xe_vma_userptr_pin_pages(uvma);
> > > -			if (err =3D=3D -EAGAIN) {
> > > -				cond_resched();
> > > -				continue;
> > > -			}
> > > -			if (err) {
> > > +		err =3D xe_vma_userptr_pin_pages(uvma);
> > > +		if (err) {
> > > +			if (err !=3D -EAGAIN)
> > > =C2=A0=C2=A0				xe_pagefault_set_error(pf,
> > > XE_PAGEFAULT_ERROR_VMA_USERPTR_PIN);
> > > -				return err;
> > > -			}
> > > +			return err;
> > > +		}
> > > +	}
> > > +
> > > +	/* Lock VM and BOs dma-resv */
> > > +	xe_validation_ctx_init(&ctx, &vm->xe->val, &exec,
> > > +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (struct xe_val_flags) {});
> > > +	drm_exec_until_all_locked(&exec) {
> > > +		struct xe_bo *bo =3D xe_vma_bo(vma);
> > > +
> > > +		err =3D xe_pagefault_begin(&exec, vma, tile-
> > > >mem.vram,
> > > +					 needs_vram =3D=3D 1);
> > > +		drm_exec_retry_on_contention(&exec);
> > > +		xe_validation_retry_on_oom(&ctx, &err);
> > > +		if (err) {
> > > +			xe_pagefault_set_error(pf,
> > > XE_PAGEFAULT_ERROR_VMA_VALIDATE);
> > > +			break;
> > > =C2=A0=C2=A0		}
> > > =C2=A0=20
> > > -		/* Lock VM and BOs dma-resv */
> > > -		xe_validation_ctx_init(&ctx, &vm->xe->val,
> > > &exec,
> > > -				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 (struct xe_val_flags)
> > > {});
> > > -		drm_exec_until_all_locked(&exec) {
> > > -			struct xe_bo *bo =3D xe_vma_bo(vma);
> > > -
> > > -			err =3D xe_pagefault_begin(&exec, vma,
> > > tile->mem.vram,
> > > -						 needs_vram =3D=3D
> > > 1);
> > > -			drm_exec_retry_on_contention(&exec);
> > > +		/* Bind VMA only to the GT that has faulted */
> > > +		trace_xe_vma_pf_bind(vma);
> > > +		xe_vm_set_validation_exec(vm, &exec);
> > > +		fence =3D xe_vma_rebind(vm, vma, BIT(tile->id));
> > > +		xe_vm_set_validation_exec(vm, NULL);
> > > +		if (IS_ERR(fence)) {
> > > +			err =3D PTR_ERR(fence);
> > > =C2=A0=C2=A0			xe_validation_retry_on_oom(&ctx, &err);
> > > -			if (err) {
> > > -				xe_pagefault_set_error(pf,
> > > XE_PAGEFAULT_ERROR_VMA_VALIDATE);
> > > -				break;
> > > -			}
> > > -
> > > -			/* Bind VMA only to the GT that has
> > > faulted */
> > > -			trace_xe_vma_pf_bind(vma);
> > > -			xe_vm_set_validation_exec(vm, &exec);
> > > -			fence =3D xe_vma_rebind(vm, vma, BIT(tile-
> > > >id));
> > > -			xe_vm_set_validation_exec(vm, NULL);
> > > -			if (IS_ERR(fence)) {
> > > -				err =3D PTR_ERR(fence);
> > > -				xe_validation_retry_on_oom(&ctx,
> > > &err);
> > > +			if (err !=3D -EAGAIN)
> > > =C2=A0=C2=A0				xe_pagefault_set_error(pf,
> > > XE_PAGEFAULT_ERROR_VMA_REBIND);
> > > -				break;
> > > -			}
> > > -
> > > -			if (bo) {
> > > -				scoped_guard(spinlock, &vm->xe-
> > > >ttm.lru_lock)
> > > -
> > > 					xe_bo_bump_lru_locked(bo);
> > > -			}
> > > +			break;
> > > =C2=A0=C2=A0		}
> > > -		xe_validation_ctx_fini(&ctx);
> > > -	} while (err =3D=3D -EAGAIN);
> > > +
> > > +		if (bo) {
> > > +			scoped_guard(spinlock, &vm->xe-
> > > >ttm.lru_lock)
> > > +				xe_bo_bump_lru_locked(bo);
> > > +		}
> > > +	}
> > > +	xe_validation_ctx_fini(&ctx);
> > > =C2=A0=20
> > > =C2=A0=C2=A0	if (!err) {
> > > =C2=A0=C2=A0		/* Give hint to immediately ack faults */
> > > @@ -280,9 +277,9 @@ static int xe_pagefault_service(struct
> > > xe_pagefault *pf)
> > > =C2=A0=C2=A0	struct xe_gt *gt =3D pf->gt;
> > > =C2=A0=C2=A0	struct xe_device *xe =3D gt_to_xe(gt);
> > > =C2=A0=C2=A0	struct xe_vm *vm;
> > > -	struct xe_vma *vma =3D NULL;
> > > +	struct xe_vma *vma;
> > > =C2=A0=C2=A0	int err;
> > > -	bool atomic;
> > > +	bool atomic, retry =3D false;
> > > =C2=A0=C2=A0	u32 asid =3D FIELD_GET(XE_PAGEFAULT_ASID_MASK, pf-
> > > >consumer.id);
> > > =C2=A0=20
> > > =C2=A0=C2=A0	/* Producer flagged this fault to be nacked */
> > > @@ -300,6 +297,10 @@ static int xe_pagefault_service(struct
> > > xe_pagefault *pf)
> > > =C2=A0=20
> > > =C2=A0=C2=A0	xe_migrate_ulls_enter(gt_to_tile(gt)->migrate);
> > > =C2=A0=20
> > > +retry:
> > > +	vma =3D NULL;
> > > +	xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
> > > +
> > > =C2=A0=C2=A0	down_read(&vm->lock);
> > > =C2=A0=20
> > > =C2=A0=C2=A0	if (xe_vm_is_closed(vm)) {
> > > @@ -328,9 +329,16 @@ static int xe_pagefault_service(struct
> > > xe_pagefault *pf)
> > > =C2=A0=C2=A0		err =3D xe_svm_handle_pagefault(vm, vma, pf, gt,
> > > =C2=A0=C2=A0					=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> > > xe_pagefault_addr(pf), atomic);
> > > =C2=A0=C2=A0	else
> > > -		err =3D xe_pagefault_handle_vma(gt, vma, pf,
> > > atomic);
> > > +		err =3D xe_pagefault_handle_vma(gt, vma, pf,
> > > atomic, retry);
> > > =C2=A0=20
> > > =C2=A0 unlock_vm:
> > > +	if (err =3D=3D -EAGAIN) {
> > > +		up_read(&vm->lock);
> > > +		retry =3D true;
> > > +		cond_resched();
> > > +		goto retry;
> > > +	}
> > > +
> > > =C2=A0=C2=A0	if (err)
> > > =C2=A0=C2=A0		trace_xe_pagefault_fail(xe, vm, vma, asid,
> > > =C2=A0=C2=A0					xe_pagefault_addr(pf),
> > >=20
> > > --=20
> > > 2.56.1
> > >=20
