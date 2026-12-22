Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960FF606A689
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 02:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtKIQ5eQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E84910E8D5;
	Tue, 22 Dec 2026 02:26:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D86EF10E8D5
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 02:26:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BC3A660E3A;
 Tue, 22 Dec 2026 02:26:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7EE1F000D9;
 Tue, 22 Dec 2026 02:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797906389;
 bh=iKvDWcS26mf2kjbP3qkihdLXa61X7krCOwGIpOn7238=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LtKIQ5eQibeBqY+L8KJdXMjWWAbGdP7FryYyd+gi7RbPo5BqIJloWDRJckvZdpugy
 cUl6vHVwzuso941/1nFH7GpNuZbJzP1M9Uf0L45c/FE/e4H3I+gWywwMKvIti9HL7V
 dgu8hNeK9bb86BStxxTuyVSHQBc5LDmF0E+J/v3gIvGkYebpwD9UfzGHtZoMioMniE
 +aHwGG2KdzkuYoixbRzC6gPQDwpw3bbJQcrmZxEmMV+SvGQXwkn3NdViRg+qDG2GJp
 552f4D0WUgr/EqlOIzYtuRHoWxApgGcCfR7wCP5bLybzY3DIZapPXzNc/tCDhpgEM0
 cpmU/BDHYNIcQ==
Message-ID: <sashiko-outbox-283625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe: Bind prefetched SVM ranges under the range lock
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261222020839.1756597-1-matthew.brost@intel.com>
References: <20261222020839.1756597-1-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 02:26:28 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/xe: prefetch_ranges() breaks VM_BIND in-fences and wedges
  vma->ufence
- [High] drm/xe: prefetch_range_bind() uninterruptible wait hangs IOCTL
  and prefetch_wq
- [Medium] drm/xe: -ENODATA in prefetch_thread_func() drops sibling BO
  prefetch ops
- [Medium] drm/xe: per-range xe_vm_range_rebind() regresses SVM prefetch
  scaling
- [Medium] drm/xe: xe_vma_ops_alloc() wastes pt_job_ops for dropped SVM
  prefetches
--

commit 1230db86fe680695ea6f248aa7c7d08d544fa660
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Bind prefetched SVM ranges under the range lock

This commit binds prefetched SVM ranges inside prefetch_thread_func() via
xe_vm_range_rebind() while holding svm_range->lock whenever vm->lock is
downgraded to read mode, then drops the ranges from the prefetch op so the
deferred bind step skips them.  It also adds a lockdep assertion in xe_pt.c
requiring either vm->lock in write mode or range->lock when preparing SVM
range binds and unbinds.

> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca5567..b31ebafd63d49 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -3269,9 +3269,47 @@ struct prefetch_thread {
>  	struct xe_vma *vma;
>  	struct xe_svm_range *svm_range;
>  	struct drm_pagemap *dpagemap;
> +	u8 tile_mask;
> +	bool bind;
>  	int err;
>  };
> =20
> +static int prefetch_range_bind(struct xe_vm *vm, struct xe_vma *vma,
> +			       struct xe_svm_range *svm_range, u8 tile_mask)
> +{
> +	struct xe_validation_ctx vctx;
> +	struct drm_exec exec;
> +	struct dma_fence *fence;
> +	int err =3D 0;
> +
> +	lockdep_assert_held(&svm_range->lock);
> +
> +	xe_validation_guard(&vctx, &vm->xe->val, &exec, (struct xe_val_flags) {=
}, err) {
> +		err =3D xe_vm_drm_exec_lock(vm, &exec);
> +		drm_exec_retry_on_contention(&exec);
> +		if (err)
> +			break;
> +
> +		xe_vm_set_validation_exec(vm, &exec);
> +		fence =3D xe_vm_range_rebind(vm, vma, svm_range, tile_mask);
> +		xe_vm_set_validation_exec(vm, NULL);
> +		if (IS_ERR(fence)) {
> +			drm_exec_retry_on_contention(&exec);
> +			err =3D PTR_ERR(fence);
> +			xe_validation_retry_on_oom(&vctx, &err);
> +			break;
> +		}
> +	}
> +	if (err)
> +		return err;
> +
> +	/* Wait under the range lock so the pages can't change underneath us */
> +	dma_fence_wait(fence, false);
> +	dma_fence_put(fence);
> +
> +	return 0;
> +}

[Severity: High]
Can the uninterruptible dma_fence_wait() here hang the ioctl thread and
starve xe->usm.prefetch_wq?

xe_vm_range_rebind() sets XE_VMA_OPS_FLAG_WAIT_VM_BOOKKEEP, so
xe_pt_vm_dependencies() makes the rebind job wait on every unsignaled
DMA_RESV_USAGE_BOOKKEEP fence in xe_vm_resv(vm), including prior pipelined
binds waiting on syncobj in-fences.  Both xe_validation_guard() (with empty
flags) and dma_fence_wait(fence, false) block uninterruptibly while holding
svm_range->lock, with the ioctl thread holding vm->lock in read mode in
flush_work().

An unprivileged user can chain long-running exec jobs behind a map in-fence
and issue a multi-range SVM prefetch to park workers on the device-global
xe->usm.prefetch_wq (default max_active is 2) in unkillable D-state.  That
blocks concurrent page faults and vm->lock writers, starves other users'
threaded prefetches, and stalls GPU FLR in xe_migrate_flr_prepare().

[Severity: Medium]
Does calling xe_vm_range_rebind() per range regress multi-range SVM prefetch
scaling?

Each worker now contends on vm->xe->val.lock and xe_vm_resv(vm) and executes
xe_device_wmb() once per range instead of once per batch.

Because xe_vm_range_rebind() hardcodes the device-global cpu_bind queue and
sets XE_VMA_OPS_FLAG_WAIT_VM_BOOKKEEP, any active cpu_bind job or VM bookke=
ep
fence makes xe_pt_vm_dependencies() return -ETIME.  That demotes the no-job
CPU fast path into serialized jobs while prefetch_wq workers block on fence=
s.

[ ... ]

> @@ -3322,14 +3360,39 @@ static void prefetch_thread_func(struct prefetch_=
thread *thread)
>  		return;
>  	}
>  	xe_svm_range_debug(svm_range, "PREFETCH - RANGE GET PAGES DONE");
> +
> +	if (!thread->bind)
> +		return;
> +
> +	err =3D prefetch_range_bind(vm, vma, svm_range, thread->tile_mask);
> +	if (err) {
> +		drm_dbg(&vm->xe->drm, "Bind failed, asid=3D%u, gpusvm=3D%p, errno=3D%p=
e\n",
> +			vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
> +		/*
> +		 * Don't tell user space to retry, rather let page faults fixup
> +		 * the pages.
> +		 */
> +		if (err =3D=3D -EAGAIN)
> +			err =3D -ENODATA;
> +		thread->err =3D err;
> +		return;
> +	}
> +	xe_svm_range_debug(svm_range, "PREFETCH - RANGE BIND DONE");
>  }

[Severity: Medium]
If a single range hits -EAGAIN here, does propagating -ENODATA silently drop
sibling BO prefetch ops in the same ioctl?

Neither SVM nor BO prefetch ops set XE_VMA_OPS_FLAG_MODIFIES_GPUVA, so a
mixed prefetch-only VM_BIND array downgrades vm->lock and runs this path.
Returning -ENODATA aborts vm_bind_ioctl_ops_prefetch_ranges() and makes
xe_vm_bind_ioctl() jump to unwind_ops, skipping vm_bind_ioctl_ops_execute().

Because err =3D=3D -ENODATA also skips unwind and calls
vm_bind_ioctl_signal_fences(), sibling BO prefetch migrations and binds (as
well as remaining SVM prefetch ops) are dropped while the ioctl returns 0.

[ ... ]

> @@ -3400,6 +3472,19 @@ static int prefetch_ranges(struct xe_vm *vm, struc=
t xe_vma_ops *vops,
>  		kvfree(prefetches);
>  	}
> =20
> +	/*
> +	 * Ranges are bound, drop them and their PT op accounting so the IOCTL
> +	 * bind step skips them. If no PT ops remain, ops_execute() returns
> +	 * -ENODATA and the IOCTL signals syncs via vm_bind_ioctl_signal_fences=
(),
> +	 * preserving in-fence and bind queue ordering.
> +	 */
> +	if (!err && bind) {
> +		xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask,
> +					      -(int)op->prefetch_range.ranges_count);
> +		xe_vma_svm_prefetch_ranges_fini(op);
> +		op->prefetch_range.ranges_count =3D 0;
> +	}
> +
>  	return err;
>  }

[Severity: High]
Does routing pure SVM prefetches through -ENODATA break VM_BIND in-fences
and leave vma->ufence wedged?

When num_ops drops to 0, ops_execute() returns -ENODATA and
xe_vm_bind_ioctl() calls vm_bind_ioctl_signal_fences() ->
xe_sync_in_fence_get().  Contrary to the comment above,
xe_sync_in_fence_get() rejects any syncobj or timeline-syncobj in-fence:

drivers/gpu/drm/xe/xe_sync.c:xe_sync_in_fence_get() {
	...
	/* Reject in fences */
	for (i =3D 0; i < num_sync; ++i)
		if (sync[i].fence)
			return ERR_PTR(-EOPNOTSUPP);
	...
}

As a result, a valid fault-mode SVM prefetch with an in-fence now fails with
-EOPNOTSUPP after already migrating and binding the ranges.

If userspace also supplied an out user-fence, vm_bind_ioctl_ops_execute()
already called vm_bind_ioctl_ops_fini(vm, vops, NULL) on -ENODATA.  That
installs an unsignaled vma->ufence, causing all later unmap or remap
operations on that VMA to fail with -EBUSY in check_ufence().

[Severity: Medium]
Is xe_vma_ops_alloc() in xe_vm_bind_ioctl() now wasting pt_job_ops
allocations for these dropped ranges?

xe_vma_ops_alloc() still runs before vm_bind_ioctl_ops_prefetch_ranges(), so
xe_pt_job_ops_alloc() allocates 384 bytes per range per tile via
kvmalloc_objs() even though prefetch_ranges() binds each range independently
and subtracts ranges_count back out without touching pt_job_ops.

On large SVM prefetches, that spills into vmalloc/vfree (with kernel TLB
shootdowns) only to free the buffer unused.  Moving xe_vma_ops_alloc() after
vm_bind_ioctl_ops_prefetch_ranges() would avoid this allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222020839.1756=
597-1-matthew.brost@intel.com?part=3D1
