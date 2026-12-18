Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472C6606A68B
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 16:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHkvXU/B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 112AF1138C0;
	Fri, 18 Dec 2026 16:46:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D159D1138C0
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 16:46:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B35B844976;
 Fri, 18 Dec 2026 16:46:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852B81F000E4;
 Fri, 18 Dec 2026 16:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612384;
 bh=hVcU5y+kHYqTWYHPCjGRLmKqxu6x7DEPcuAtdTFqDao=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WHkvXU/BIOfHkZy5qk3Jkkr3gMekNGnisEjxfNmT1OeaDtXqF8FRYX3dq5V6UaLo/
 AqZ/1RSI27KPWJx9NEU1NoVhe5dsMD4B0NOwBYT6g+7EIOSN6IbgAdHq1SlHdNcZdB
 anlcgGKv+X6VOb1BW75QUUFrXgRgamA6A5gZ1tdr8YHAawkaAZvJpqsZPqc186ndJY
 yQSgxU9TY4REmPVS0NDBmLZM9WvvQXsaM3Z2USnljylLhLfB/CMpsm+ukCILY+DXQf
 2m+36yBBg9gr2WfbwidP2Qek5jDqE2PZfuhzY5jdqWMc26GvY5Gky8E5hCgjNoCuDi
 8ac/knIwrJqPA==
Message-ID: <sashiko-outbox-278202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] [DO NOT REVIEW] [CI ONLY]: drm/xe/svm: Bound -EBUSY
 retries from get_pages like userptr
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261218163207.1587631-2-himal.prasad.ghimiray@intel.com>
References: <20261218163207.1587631-2-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:46:24 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] drm/xe: inline SVM retry in xe_pagefault_service() starves
  pagefault_wq
- [Medium] drm/xe: xe_pagefault_service() retries speculative hardware
  prefetch faults
- [Medium] drm/xe: xe_pagefault_service() retry loop ignores device
  unplug and wedge
- [Medium] drm/xe: xe_log_err() downgraded to drm_dbg() on non-EBUSY SVM
  fault failure
- [Medium] drm/xe: outer SVM retries reset migration backoff and inflate
  fault stats
- [Low] drm/xe: empty commit message omits sysfs ABI and behavioral
  changes
- [Low] drm/xe: busy_start timeout in xe_pagefault_service() mishandles
  jiffies =3D=3D 0
- [Low] drm/xe: xe_pagefault_service() passes stale vma pointer on retry
  VM close
- [Low] drm/xe: empty commit message omits VM_BIND prefetch and sysfs
  ABI changes
--

commit 7964516bdea9d16294d7b0a31154d17ca36f7204
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

> drm/xe/svm: Bound -EBUSY retries from get_pages like userptr
>
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

[Severity: Low]
Should this commit have a message body explaining the behavioral and ABI
changes?

Beyond bounding SVM page fault retries, the patch expands the semantics of
the userptr_repin_timeout_ms sysfs attribute, changes VM_BIND SVM prefetch
handling on -EBUSY, and downgrades structured xe_log_err() reporting to
drm_dbg() in __xe_svm_handle_pagefault().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pa=
gefault.c
> index fdc20ddfac27f..61673219f8bd0 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -281,6 +281,7 @@ static int xe_pagefault_service(struct xe_pagefault *=
pf)
>  	struct xe_device *xe =3D gt_to_xe(gt);
>  	struct xe_vm *vm;
>  	struct xe_vma *vma =3D NULL;
> +	unsigned long busy_start =3D 0;
>  	int err;
>  	bool atomic;
>  	u32 asid =3D FIELD_GET(XE_PAGEFAULT_ASID_MASK, pf->consumer.id);
> @@ -300,6 +301,7 @@ static int xe_pagefault_service(struct xe_pagefault *=
pf)
> =20
>  	xe_migrate_ulls_enter(gt_to_tile(gt)->migrate);
> =20
> +retry:
>  	down_read(&vm->lock);
> =20
>  	if (xe_vm_is_closed(vm)) {

[Severity: Low]
Can this pass a freed vma pointer to trace_xe_pagefault_fail() when the VM
closes between retries?

vma is only initialized to NULL above the retry label.  When the retry path
drops vm->lock, a concurrent xe_vm_close_and_put() can close the VM and free
its VMAs; on the next pass, xe_vm_is_closed(vm) jumps directly to unlock_vm
and logs the dangling vma pointer.  Resetting vma =3D NULL at the retry lab=
el
would preserve the invariant.

> @@ -324,11 +326,28 @@ static int xe_pagefault_service(struct xe_pagefault=
 *pf)
> =20
>  	atomic =3D xe_pagefault_access_is_atomic(pf->consumer.access_type);
> =20
> -	if (xe_vma_is_cpu_addr_mirror(vma))
> +	if (xe_vma_is_cpu_addr_mirror(vma)) {
>  		err =3D xe_svm_handle_pagefault(vm, vma, pf, gt,
>  					      xe_pagefault_addr(pf), atomic);

[Severity: Medium]
Does re-entering xe_svm_handle_pagefault() from scratch on each -EAGAIN
reset the per-fault backoff state and distort fault stats?

In __xe_svm_handle_pagefault(), migrate_try_count, ctx.timeslice_ms, the
start timestamp, and the XE_GT_STATS_ID_SVM_PAGEFAULT_COUNT increment all s=
it
above the internal retry label.  Under CPU/GPU contention on preferred-VRAM
or atomic ranges, each outer retry re-runs xe_svm_alloc_vram() with an
un-backed-off timeslice, causing repeated VRAM migrations, CPU TLB shootdow=
ns,
and exclusive write-lock escalation on the module-global driver_migrate_loc=
k,
while inflating fault counts and under-reporting latency for a single fault.

> -	else
> +		if (err =3D=3D -EAGAIN) {

[Severity: Medium]
Should speculative hardware prefetch faults be exempted from this retry loo=
p?

Hardware prefetch faults tagged with XE_PAGEFAULT_ACCESS_PREFETCH are
advisory (xe_pagefault_queue_work() ignores their errors aside from a stats
counter), and prefetch_thread_func() in xe_vm.c fails fast on -EBUSY in this
same patch.  Retrying a prefetch fault here pins a pagefault_wq worker and
keeps its 2MB pf_work->cache entry active for 10-30 s (or forever when
userptr_repin_timeout_ms is 0), chaining and stalling subsequent demand
faults in that 2MB window.

> +			/* Shares the userptr repin budget */
> +			u32 timeout_ms =3D READ_ONCE(xe->userptr_repin_timeout_ms);
> +
> +			if (!busy_start)
> +				busy_start =3D jiffies;
> +			if (!timeout_ms ||
> +			    time_before(jiffies, busy_start +
> +					msecs_to_jiffies(timeout_ms))) {

[Severity: Low]
Can busy_start collide with jiffies =3D=3D 0 and also force an extra ~1 s r=
etry?

Because 0 is used as the uninitialized sentinel, a first -EAGAIN when jiffi=
es
wraps through 0 leaves busy_start at 0 so it is overwritten on the next
iteration.  In addition, busy_start is recorded only after the first
drm_gpusvm_get_pages() already spent HMM_RANGE_DEFAULT_TIMEOUT (~1 s) and
jiffies is read twice, so any non-zero timeout_ms forces at least one extra
~1 s retry.

Reusing struct xe_userptr_repin with xe_userptr_repin_begin() (which avoids
the 0 sentinel via now ?: 1) and xe_userptr_repin_should_retry() would remo=
ve
the duplicated logic and match userptr repin timeout semantics.

> +				up_read(&vm->lock);
> +				cond_resched();
> +				xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
> +				goto retry;
> +			}
> +			err =3D -EBUSY;
> +		}
> +	} else {
>  		err =3D xe_pagefault_handle_vma(gt, vma, pf, atomic);
> +	}

[Severity: High]
Can this inline retry loop starve the shared xe->usm.pagefault_wq workqueue
across all VMs?

xe_pagefault_init() creates a single device-wide pagefault_wq with max_acti=
ve
equal to num_pf_work (default 2, min 1), and
xe_svm_garbage_collector_add_range() queues every VM's
svm.garbage_collector.work onto the same workqueue.  An unprivileged user c=
an
trigger num_pf_work concurrent SVM faults while mutating CPU mappings,
keeping all slots occupied for 10-30 s (or forever when
userptr_repin_timeout_ms is 0):

pagefault_wq (all slots)          Userspace (other VM)
xe_pagefault_queue_work()
  xe_pagefault_service()
    goto retry (10-30s / forever)
                                  xe_vm_bind_ioctl()
                                    xe_svm_flush()
                                      flush_work(&gc.work)  <-- hangs

While all slots are pinned, GPU page faults for other VMs stall and
xe_vm_bind_ioctl(), xe_vm_madvise_ioctl(), and xe_vm_close_and_put() block =
in
uninterruptible sleep waiting for garbage_collector.work.

[Severity: Medium]
Can this retry loop hang PCI hot-unplug, driver unbind, or FLR?

xe_pagefault_service() runs on a kworker that never receives signals, and t=
he
retry loop does not check drm_dev_is_unplugged(&xe->drm) or xe_wedged(xe).
During device removal (xe_device_remove() -> xe_pagefault_fini()) or FLR
(xe_migrate_flr_prepare()), open user VMs are not closed before
destroy_workqueue() or flush_workqueue() waits on xe->usm.pagefault_wq, so a
process continuously mutating CPU mappings stalls teardown for the full
timeout or deadlocks permanently when userptr_repin_timeout_ms is 0.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57b..d82ed0be3ddb4 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -1391,13 +1391,14 @@ static int __xe_svm_handle_pagefault(struct xe_vm=
 *vm, struct xe_vma *vma,
>  			range_debug(range, "PAGE FAULT - RETRY PAGES");
>  			goto retry;
>  		} else {
> -			xe_log_err(gt, PAGEFAULT, err,
> -				   "Get pages failed, retry count exceeded, ASID=3D%u, GPUVM=3D%s\n",
> -				   vm->usm.asid, vm->svm.gpusvm.name);
> +			drm_dbg(&vm->xe->drm,
> +				"Get pages failed, retry count exceeded, asid=3D%u, gpusvm=3D%p, err=
no=3D%pe\n",
> +				vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
>  		}
>  	}

[Severity: Medium]
Was downgrading xe_log_err() to drm_dbg() here intentional?

The enclosing if-statement only matches -EOPNOTSUPP, -EFAULT, and -EPERM
(never -EBUSY), and this else branch is a terminal failure when a devmem-on=
ly
fault exhausts retries.  Commit 36ba01e43061 ("drm/xe/svm: Report terminal
page-fault failures using SIGID") converted both this log and the sibling
VRAM allocation exhaustion log just above it to xe_log_err() for structured
SIGID/CPER reporting, so this change silently drops that error telemetry.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca5567..d536f730f306a 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -3316,7 +3316,8 @@ static void prefetch_thread_func(struct prefetch_th=
read *thread)
>  	if (err) {
>  		drm_dbg(&vm->xe->drm, "Get pages failed, asid=3D%u, gpusvm=3D%p, errno=
=3D%pe\n",
>  			vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
> -		if (err =3D=3D -EOPNOTSUPP || err =3D=3D -EFAULT || err =3D=3D -EPERM)
> +		if (err =3D=3D -EOPNOTSUPP || err =3D=3D -EFAULT || err =3D=3D -EPERM =
||
> +		    err =3D=3D -EBUSY)
>  			err =3D -ENODATA;
>  		thread->err =3D err;
>  		return;

[Severity: Low]
This changes DRM_IOCTL_XE_VM_BIND SVM prefetch on -EBUSY from failing the
ioctl with -EBUSY to returning -ENODATA internally (signaling fences and
succeeding while deferring to page faults), which is undisclosed in the
commit message.  The kernel-doc for @userptr_repin_timeout_ms in
drivers/gpu/drm/xe/xe_device_types.h also still describes only userptr repin
retries, out of sync with the updated sysfs documentation in
xe_device_sysfs.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218163207.1587=
631-2-himal.prasad.ghimiray@intel.com?part=3D1
