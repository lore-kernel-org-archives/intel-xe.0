Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F2E606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 26 Dec 2026 06:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZhE7yAR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8042D10E00A;
	Sat, 26 Dec 2026 06:53:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6781910E00A
 for <intel-xe@lists.freedesktop.org>; Sat, 26 Dec 2026 06:53:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EDF1C43CBD;
 Sat, 26 Dec 2026 06:53:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FD51F000DA;
 Sat, 26 Dec 2026 06:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798267990;
 bh=UQCbGv/BpuHqtOmzSvZVa0pw/N3pQjqEGX4qSIbPnSc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=UZhE7yARxQDuWz/LsEQfjB4FcezkYgVOqxyDV93IrR6FN0LS9kq3urkHoKl2w0/r6
 rC1hngMsspAKHMUoCyCVipocfqnnQi5GIVN+ohHyPZ3AceGj1zUmc+wKpV+zaajzru
 qaD2pAlkRx/qsIK2mqFuE3TWtNkeBLdK6NvIiwfuJ5QX3Y9wpw2pHHKN25hKXyleTn
 V2WLymQmYibef4tbAm7ToPDNXenbA0MO6oVtv8XOgcPROCuuSchgTfi+wTy+HtVtyg
 rpL1r7Mgc9efyRjscEz6618COb3Xza1okpLwyl7VsXM8nK1QWxjc2xsD5OXefUxqLn
 FhqTwQqat6I6w==
Message-ID: <sashiko-outbox-288706@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] CI_ONLY: wedge support
To: "Arvind Yadav" <arvind.yadav@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261226062501.963474-1-arvind.yadav@intel.com>
References: <20261226062501.963474-1-arvind.yadav@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 06:53:10 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,T_PDS_OTHER_BAD_TLD autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] drm/xe: workers and PT/migration/inval paths bypass
  xe_device_io_get()
- [High] drm/xe: xe_svm_copy() blocks removal eviction and hangs
  memunmap_pages()
- [Medium] drm/xe: xe_ttm_access_memory() holds io_srcu across migration
  fence waits
- [Medium] drm/xe: full-barrier io_srcu and drm_dev_is_unplugged() add
  hot-path smp_mb()
- [Medium] drm/xe: io_srcu and hardirq-dirtied ufence_wq share a
  cacheline in xe_device
- [Medium] drm/xe: xe_bo_vm_dummy_page() drops VMA prefaulting under FLR
  lock
- [Medium] drm/xe: ggtt_node_remove() resumes suspended device during
  wedge/AER
- [Medium] drm/xe: io_srcu and drm_unplug_srcu held across PM resume and
  fence wait
- [Medium] drm/xe: forcewake MMIO leaks after permanent wedge and
  non-fatal AER reset
- [Medium] drm/xe: wedge_work() and xe_device_io_blocked() break
  wedged_mode=3D2 debug
- [Medium] drm/xe: system suspend/resume never pauses or flushes
  xe->wedged.work
- [Low] drm/xe: commit retains CI_ONLY subject and omits
  userspace-visible changes
- [Low] drm/xe: redundant drm_dev_is_unplugged() SRCU barriers on
  pagefault path
- [Low] drm/xe: do_compare() runs drm_dev_is_unplugged() SRCU barriers
  per wakeup
--

commit 616a667ecfb97763fbd7e7501d612284d438e0d5
Author: Arvind Yadav <arvind.yadav@intel.com>

> CI_ONLY: wedge support
>
> A permanently wedged device may still be accessed by pending work,
> background workers and existing VRAM CPU mappings. This can leave DMA,
> interrupt or MMIO activity running after userspace has been asked to
> recover the device.
>
> Add a common device I/O gate based on the DRM SRCU domain. Hardware
> users enter the gate before checking the device state and leave it after
> their hardware access has finished. PCI error recovery and permanent
> wedge handling first publish the blocked state, signal pending GT fences
> and then drain existing readers. This closes the race between checking
> the device state and accessing hardware.
>
> Keep recoverable PCI error handling separate from permanent wedging.
> AER uses a temporary reset state and returns -ECANCELED for cancelled
> GuC requests. A permanent wedge remains terminal and returns
> -ENOTRECOVERABLE.
>
> AER recovery recreates the Xe device. Existing DRM file descriptors
> remain attached to the unplugged instance and are not recovered.
> Userspace must close them and reopen the recovered device. This series
> does not add transparent reset recovery.
>
> Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>

[Severity: Low]
The subject still has the CI_ONLY placeholder instead of the drm/xe: prefix.
The commit message also omits several userspace-visible behavioral changes:
waking xe_wait_user_fence_ioctl() via ufence_wq so do_compare() returns
-ECANCELED or -ENODEV immediately on wedge, AER, or unplug; returning -EIO
or -ECANCELED from xe_bo_vm_access() and xe_ttm_access_memory() when I/O is
blocked; and replacing ttm_bo_vm_dummy_page() with a per-BO wedged_dummy_pa=
ge
serialized by filemap_invalidate_lock() across FLR.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index ac5dacdd51b23..3057d667cc9be 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -2042,6 +2044,10 @@ static int xe_ttm_access_memory(struct ttm_buffer_=
object *ttm_bo,
>  	if (!mem_type_is_vram(ttm_bo->resource->mem_type))
>  		return -EIO;
> =20
> +	err =3D xe_device_io_get(xe, &io);
> +	if (err)
> +		return err =3D=3D -ECANCELED && xe_wedged_permanent(xe) ? -EIO : err;
> +
>  	if (!xe_bo_is_visible_vram(bo) || len >=3D SZ_16K) {
>  		struct xe_migrate *migrate =3D
>  			mem_type_to_migrate(xe, ttm_bo->resource->mem_type);

[ ... ]

> @@ -2074,6 +2080,7 @@ static int xe_ttm_access_memory(struct ttm_buffer_o=
bject *ttm_bo,
>  	} while (bytes_left);
> =20
>  out:
> +	xe_device_io_put(&io);
>  	return err ?: len;
>  }

[Severity: Medium]
Can xe_ttm_access_memory() stall xe_device_io_drain() for minutes by holding
io_srcu across xe_migrate_access_memory()'s uninterruptible dma_fence_wait(=
)?

If AER prepare_device_for_reset() or permanent wedge wedge_work() runs while
a thread is inside xe_ttm_access_memory(), the migration queue is wedged and
each job waits out the 5-second TDR timeout before signaling.  On platforms
without has_mem_copy_instr, an unaligned access enters the 64-byte
bounce-buffer loop in xe_migrate_access_memory(), which never checks
dma_fence_get_status() and keeps submitting sequential 5-second timeouts
while holding io_srcu and drm_unplug_srcu.

Similarly, xe_svm_copy() holds io_srcu across xe_migrate_vram(), whose
drm_sched_job_add_dependency() error fallback waits uninterruptibly on an
external peer pre_migrate_fence, violating xe_device_io_get()'s contract to
keep external fence waits outside the reader scope.

[ ... ]

> @@ -2323,6 +2343,26 @@ static vm_fault_t xe_bo_cpu_fault_fastpath(struct =
vm_fault *vmf, struct xe_devic
>  	return ret;
>  }
> =20
> +static vm_fault_t xe_bo_vm_dummy_page(struct vm_fault *vmf, struct xe_bo=
 *bo)
> +{
> +	struct page *page =3D READ_ONCE(bo->wedged_dummy_page);
> +
> +	if (!page) {
> +		struct page *new =3D alloc_page(GFP_KERNEL | __GFP_ZERO);
> +
> +		if (new && cmpxchg(&bo->wedged_dummy_page, NULL, new))
> +			__free_page(new);
> +
> +		/* Another fault may have installed the page even if allocation failed=
. */
> +		page =3D READ_ONCE(bo->wedged_dummy_page);
> +		if (!page)
> +			return VM_FAULT_OOM;
> +	}
> +
> +	/* All offsets of this BO alias the same page until the PTEs are zapped=
. */
> +	return vmf_insert_pfn(vmf->vma, vmf->address, page_to_pfn(page));
> +}
> +
>  static vm_fault_t xe_bo_cpu_fault(struct vm_fault *vmf)
>  {
>  	struct ttm_buffer_object *tbo =3D vmf->vma->vm_private_data;
> @@ -2337,8 +2377,25 @@ static vm_fault_t xe_bo_cpu_fault(struct vm_fault =
*vmf)
>  	int err =3D 0;
>  	int idx;
> =20
> -	if (xe_wedged(xe) || !drm_dev_enter(&xe->drm, &idx))
> -		return ttm_bo_vm_dummy_page(vmf, vmf->vma->vm_page_prot);
> +	if (xe_wedged(xe)) {
> +		struct address_space *mapping =3D ddev->anon_inode->i_mapping;
> +
> +		/* Only FLR brings the same device back. */
> +		if (xe_device_io_blocked(xe))
> +			return xe_bo_vm_dummy_page(vmf, bo);
> +
> +		/* Serialize temporary dummy PTEs with xe_pci_reset_done(). */
> +		filemap_invalidate_lock_shared(mapping);
> +		if (xe_wedged(xe)) {
> +			ret =3D xe_bo_vm_dummy_page(vmf, bo);
> +			filemap_invalidate_unlock_shared(mapping);
> +			return ret;
> +		}
> +		filemap_invalidate_unlock_shared(mapping);
> +	}

[Severity: Medium]
Does replacing ttm_bo_vm_dummy_page() with single-page vmf_insert_pfn() in
xe_bo_vm_dummy_page() regress dummy-fault handling for large BOs?

Previously, ttm_bo_vm_dummy_page() prefaulted the entire VMA in one trap.
Now a scan over a large mapping takes one fault per 4 KiB page, and during
temporary PCIe FLR each fault acquires the device-global
ddev->anon_inode->i_mapping->invalidate_lock rwsem, contending with other
faulting threads and xe_pci_reset_done().

Also, bo->wedged_dummy_page allocated during a temporary FLR is never freed
after xe_pci_reset_done() zaps the dummy PTEs, remaining allocated until
xe_ttm_bo_destroy().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index d1a6ed2d1500c..4ce9da2ba4e13 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c

[ ... ]

> @@ -473,6 +483,15 @@ int xe_device_init_early(struct xe_device *xe)
>  {
>  	int err;
> =20
> +	/* Keep the I/O domain alive through workqueue and TTM teardown. */
> +	err =3D init_srcu_struct(&xe->io_srcu);
> +	if (err)
> +		return err;

[Severity: Medium]
Could xe->io_srcu use init_srcu_struct_fast() instead of standard
full-barrier SRCU?

xe_device_io_drain() only runs during terminal AER or permanent wedge
isolation, yet __srcu_read_lock() and __srcu_read_unlock() execute
out-of-line full smp_mb() barriers on every reader.  Because
xe_device_io_get() also nests inside drm_dev_enter(), hot paths like BO CPU
faults, CPU page-table binds, async PT jobs, and GPU SVM page faults
(combined with drm_dev_is_unplugged() in xe_pagefault.c and
xe_wait_user_fence.c) now pay multiple extra smp_mb() barriers per operatio=
n.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe=
_device_types.h
> index 774bca3e68898..57a325740482b 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h

[ ... ]

> @@ -377,6 +380,9 @@ struct xe_device {
>  		} late;
>  	} pinned;
> =20
> +	/** @io_srcu: I/O readers drained by AER and permanent wedge isolation.=
 */
> +	struct srcu_struct io_srcu;
> +
>  	/** @ufence_wq: user fence wait queue */
>  	wait_queue_head_t ufence_wq;

[Severity: Medium]
Can placing io_srcu directly before ufence_wq cause cacheline false sharing
on SMP systems?

Without CONFIG_DEBUG_LOCK_ALLOC, struct srcu_struct is 32 bytes and
wait_queue_head_t is 24 bytes, so they can share a 64-byte cacheline.
xe_hw_engine_handle_irq() unconditionally calls wake_up_all() on ufence_wq =
in
hardirq context on every GPU engine interrupt, dirtying ufence_wq.lock while
concurrent hot-path readers access io_srcu.  Separating them with
____cacheline_aligned_in_smp avoids the cacheline bouncing.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
> index 065247ed358b6..3f5ce3b0e5da8 100644
> --- a/drivers/gpu/drm/xe/xe_ggtt.c
> +++ b/drivers/gpu/drm/xe/xe_ggtt.c

[ ... ]

> @@ -907,14 +906,30 @@ static void ggtt_node_remove(struct xe_ggtt_node *n=
ode)
>  	ggtt_node_fini(node);
>  }
> =20
> +static void ggtt_node_remove(struct xe_ggtt_node *node, bool resume)
> +{
> +	struct xe_device *xe =3D tile_to_xe(node->ggtt->tile);
> +	struct xe_device_io io;
> +	bool active;
> +
> +	if (xe_device_io_get(xe, &io)) {
> +		__ggtt_node_remove(node, false);
> +		return;
> +	}
> +
> +	active =3D !resume || xe_pm_runtime_resume_and_get(xe);
> +	__ggtt_node_remove(node, active);
> +	if (resume && active)
> +		xe_pm_runtime_put(xe);
> +	xe_device_io_put(&io);
> +}

[Severity: Medium]
Can ggtt_node_remove() runtime-resume a suspended device after
gt->wedge.worker has already stopped it during AER or permanent wedge?

CPU0 (ggtt_node_remove_work_func)    CPU1 (prepare_device_for_reset)
xe_device_io_get(xe, &io)
                                     state =3D XE_WEDGE_AER
                                     xe_wedge_get(xe)  (noresume)
                                     flush_work(&gt->wedge.worker)
                                     xe_device_io_drain(xe)  (waits)
xe_pm_runtime_resume_and_get(xe)
  xe_pm_runtime_resume()
    xe_guc_runtime_resume()  <-- re-enables IRQs, CT, submission
__ggtt_node_remove(node, true)

Because xe_wedge_get() only takes a noresume PM reference and
xe_pm_runtime_resume() does not check xe_device_io_blocked(), an in-flight
ggtt_node_remove() reader can wake a runtime-suspended device, re-enable GuC
IRQs, CT, and submission (or hit multi-second D3cold PCODE timeouts on a
frozen PCI channel), and issue GGTT clears right before pci_disable_device(=
).
A similar check-then-resume window exists in xe_bo_vm_access(),
xe_pagefault_queue_work(), and xe_drm_pagemap_populate_mm().

[Severity: Medium]
Does holding xe_device_io_get() across xe_pm_runtime_resume_and_get() here
(and across xe_migrate_access_memory() in xe_ttm_access_memory()) stall
global drm_unplug_srcu grace periods?

xe_device_io_get() holds both xe->io_srcu and the global drm_unplug_srcu
shared across all DRM devices.  A D3cold runtime resume in ggtt_node_remove=
()
or a multi-pass synchronous dma_fence_wait() in xe_ttm_access_memory()
(including devcoredump xe_bo_read() callers) can block
synchronize_srcu(&drm_unplug_srcu) during unplug of any unrelated DRM device
as well as xe_device_io_drain().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pa=
gefault.c
> index fdc20ddfac27f..3711539224338 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -515,8 +515,15 @@ static bool xe_pagefault_queue_pop(struct xe_pagefau=
lt_queue *pf_queue,
>  	size_t align =3D SZ_2M;
>  	int i;
> =20
> +	if (drm_dev_is_unplugged(&xe->drm))
> +		return false;
> +
>  	guard(spinlock_irq)(&pf_queue->lock);

[Severity: Low]
Are the repeated drm_dev_is_unplugged() calls in xe_pagefault_queue_pop() a=
nd
xe_pagefault_queue_work() redundant?

Each drm_dev_is_unplugged() runs a full drm_dev_enter() and drm_dev_exit()
SRCU cycle (two smp_mb() barriers) and immediately drops it before
ops->ack_fault().  Scoping a single drm_dev_enter() or xe_device_io_get()
around the hardware access would avoid paying 2 to 6 barriers per fault whi=
le
actually serializing against unplug.

[ ... ]

> @@ -677,6 +701,9 @@ static void xe_pagefault_queue_work(struct work_struc=
t *w)
>  	u64 cache_start =3D XE_PAGEFAULT_CACHE_START_INVALID, cache_end =3D 0;
>  	u32 cache_asid =3D 0;
> =20
> +	if (xe_device_io_blocked(xe) || drm_dev_is_unplugged(&xe->drm))
> +		return;
> +
>  	/*
>  	 * A live VM holds a PM reference, but a torn-down VM does not.
>  	 * Guard the entire worker loop to safely drain stale faults and

[Severity: High]
Do background workers and page-table/invalidation paths bypass
xe_device_io_get(), allowing VRAM and MMIO writes after xe_device_io_drain()
and pci_disable_device()?

CPU0 (xe_pagefault_queue_work)       CPU1 (prepare_device_for_reset)
xe_device_io_blocked(xe) =3D=3D false
                                     state =3D XE_WEDGE_AER
                                     xe_device_io_drain(xe)  (returns)
                                     pci_disable_device(pdev)
xe_pagefault_service()
  xe_pt_stage_bind_entry()
    xe_pt_populate_empty()  <-- VRAM iomem write after isolation

xe_pagefault_queue_work(), preempt_rebind_work_func(),
xe_svm_garbage_collector_work_func(), and xe_drm_pagemap_populate_mm() only
perform unlocked xe_device_io_blocked() or racy drm_dev_is_unplugged()
pre-checks without holding io_srcu or drm_dev_enter() across their hardware
writes.  As a result, xe_pt_populate_empty() and xe_pt_write() during bind
preparation, xe_pt_zap_ptes() and xe_device_wmb() in
xe_vm_invalidate_vma_submit(), and xe_sa_bo_flush_write() during
xe_migrate_clear() can all touch VRAM or MMIO after pci_disable_device() or
BAR unmapping.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index 0a2e2f847f16b..ddf8bd3bffe96 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c

[ ... ]

> @@ -629,8 +633,23 @@ static int xe_svm_copy(struct page **pages,
> =20
>  		if (!vr && spage) {
>  			vr =3D xe_page_to_vr(spage);
> -			gt =3D xe_migrate_exec_queue(vr->migrate)->gt;
>  			xe =3D vr->xe;
> +
> +			/*
> +			 * Removal evicts SVM pages after drm_dev_unplug().
> +			 * Only the removing task can still copy them to RAM.
> +			 * CPU faults use this callback too.
> +			 */
> +			removing =3D sram && READ_ONCE(xe->usm.evict_task) =3D=3D current &&
> +				   !pci_channel_offline(to_pci_dev(xe->drm.dev));
> +			if (removing)
> +				err =3D xe_device_io_lock(xe, &io);
> +			else
> +				err =3D xe_device_io_get(xe, &io);
> +			if (err)
> +				goto err_out;
> +
> +			gt =3D xe_migrate_exec_queue(vr->migrate)->gt;
>  		}

[Severity: High]
Does returning -ECANCELED or -ENODEV from xe_svm_copy() during removal
eviction hang memunmap_pages() indefinitely?

During AER slot reset (where state is XE_WEDGE_AER), unbind of a permanently
wedged device (XE_WEDGE_PERMANENT), or surprise hot-unplug (where
pci_channel_offline() makes removing false after drm_dev_unplug()),
xe_device_remove() calls xe_bo_pci_dev_remove_all() to evict resident SVM
VRAM BOs via drm_pagemap_evict_to_ram() -> xe_svm_copy().  Here
xe_device_io_lock() returns -ECANCELED (and xe_device_io_get() returns
-ENODEV), and even otherwise negative dma_fence_get_status() is now
propagated as an error.

On any copy_to_ram() error, drm_pagemap_evict_to_ram() drops the destination
RAM pages and leaves ZONE_DEVICE pages mapped in user page tables, aborting
ttm_resource_manager_evict_all().  devres_release_group() or PCI unbind then
calls devm_memremap_pages_release() -> memunmap_pages() and blocks
uninterruptibly in wait_for_completion(&pgmap->done) while holding the PCI
device lock; any unevicted BO also causes xe_ttm_vram_mgr_fini() to return
early and leak gpu_buddy state.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_wait_user_fence.c b/drivers/gpu/drm/xe=
/xe_wait_user_fence.c
> index e241f3ec35475..5b429a49694f7 100644
> --- a/drivers/gpu/drm/xe/xe_wait_user_fence.c
> +++ b/drivers/gpu/drm/xe/xe_wait_user_fence.c
> @@ -14,12 +14,17 @@
>  #include "xe_macros.h"
>  #include "xe_exec_queue.h"
> =20
> -static int do_compare(u64 addr, u64 value, u64 mask, u16 op)
> +static int do_compare(struct xe_device *xe, u64 addr, u64 value, u64 mas=
k, u16 op)
>  {
>  	u64 rvalue;
>  	int err;
>  	bool passed;
> =20
> +	if (drm_dev_is_unplugged(&xe->drm))
> +		return -ENODEV;
> +	if (xe_device_io_blocked(xe))
> +		return -ECANCELED;

[Severity: Low]
Does calling drm_dev_is_unplugged() inside do_compare() add unnecessary SRCU
barriers to every user-fence poll and wakeup?

drm_ioctl() already checks drm_dev_is_unplugged() on entry, and
xe_hw_engine_handle_irq() broadcasts wake_up_all(&xe->ufence_wq) on every G=
PU
engine interrupt.  Each wakeup forces every waiting thread through two
out-of-line SRCU calls and two smp_mb() barriers in do_compare() even though
it accesses no device hardware.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_wedge.c b/drivers/gpu/drm/xe/xe_wedge.c
> index 7d58ca3b2f4b4..828321bcc6477 100644
> --- a/drivers/gpu/drm/xe/xe_wedge.c
> +++ b/drivers/gpu/drm/xe/xe_wedge.c

[ ... ]

> @@ -115,6 +116,16 @@ void xe_wedge_put(struct xe_device *xe)
>  static void wedge_work(struct work_struct *work)
>  {
>  	struct xe_device *xe =3D container_of(work, struct xe_device, wedged.wo=
rk);
> +	struct xe_gt *gt;
> +	u8 id;
> +
> +	/* Run GT recovery before draining readers that may be waiting on it. */
> +	for_each_initialized_gt(gt, xe, id)
> +		flush_work(&gt->wedge.worker);
> +
> +	xe_device_io_drain(xe);
> +
> +	xe_bo_revoke_vram_mmaps(xe);
> =20
>  	/* Notify userspace of wedged device */
>  	drm_dev_wedged_event(&xe->drm, xe->wedged.method, NULL);

[Severity: Medium]
Can delayed forcewake release still issue MMIO after wedge_work() notifies
userspace, or during a non-fatal AER RAS reset?

Unlike prepare_device_for_reset(), wedge_work() does not call
xe_force_wake_stop(gt_to_fw(gt)), so an armed fw->delayed_release_work (for
example from query_engine_cycles()) can fire after drm_dev_wedged_event() a=
nd
run domain_sleep() MMIO without checking xe_device_io_blocked().

Independently, the new guard in xe_force_wake_sleep_locked() only checks
pci_channel_offline(), which remains false during permanent wedge and
non-fatal AER RAS resets after pci_disable_device(), allowing
non-io_srcu-gated forcewake holders to spin for 50 ms per domain with IRQs
disabled and trigger xe_gt_WARN().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_wedge.h b/drivers/gpu/drm/xe/xe_wedge.h
> index edb5174c5a75e..8c90a1e964855 100644
> --- a/drivers/gpu/drm/xe/xe_wedge.h
> +++ b/drivers/gpu/drm/xe/xe_wedge.h
> @@ -23,7 +23,13 @@ static inline bool xe_wedged(struct xe_device *xe)
>   */
>  static inline bool xe_wedged_permanent(struct xe_device *xe)
>  {
> -	return atomic_read(&xe->wedged.perm);
> +	return atomic_read(&xe->wedged.state) =3D=3D XE_WEDGE_PERMANENT;
> +}
> +
> +/* The old AER instance cannot resume I/O. FLR reuses the instance. */
> +static inline bool xe_device_io_blocked(struct xe_device *xe)
> +{
> +	return atomic_read(&xe->wedged.state) !=3D XE_WEDGE_ACTIVE;
>  }

[Severity: Medium]
Does treating XE_WEDGE_PERMANENT as I/O-blocked regardless of
xe_wedge_mode_is_no_reset(xe) break wedged_mode=3D2 hang debugging?

On a hang in XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET,
guc_exec_queue_timedout_job() declares XE_WEDGE_PERMANENT before
xe_devcoredump(), so xe_devcoredump_deferred_snap_work() -> xe_bo_read() ->
xe_ttm_access_memory() fails every VRAM BO snapshot with -EIO.  wedge_work()
also revokes VRAM CPU mappings unconditionally, and xe_bo_vm_access() rejec=
ts
debugger ptrace reads with -EIO even for system-memory BOs.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_wedge_types.h b/drivers/gpu/drm/xe/xe_=
wedge_types.h
> index 0ca9f30dbda0e..b715140fcdc48 100644
> --- a/drivers/gpu/drm/xe/xe_wedge_types.h
> +++ b/drivers/gpu/drm/xe/xe_wedge_types.h

[ ... ]

> +	/** @lock: Serializes declaration admission, activation and teardown. */
> +	spinlock_t lock;
> +	/** @ready: Isolation work can be queued after probe or system sleep. */
> +	bool ready;

[Severity: Medium]
Does system suspend/resume ever clear wedged.ready or flush xe->wedged.work
and gt->wedge.worker?

The comment on @ready describes gating isolation work across system sleep,
but xe_wedge_start() is only called from __xe_pci_probe() and nothing pauses
or flushes the wedge workers in __xe_pci_suspend() or xe_pci_resume().
Because xe->wedged.work runs on the non-freezable system_wq, a wedge declar=
ed
during suspend can run gt->wedge.worker and wedge_work() concurrently with
pci_disable_device() and transitioning to PCI_D3cold.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226062501.9634=
74-1-arvind.yadav@intel.com?part=3D1
