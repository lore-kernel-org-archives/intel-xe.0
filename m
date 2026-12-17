Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A77A606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 10:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPr1LWhZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B857210E321;
	Thu, 17 Dec 2026 10:23:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EFD310E197
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 10:22:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1115660619;
 Thu, 17 Dec 2026 10:22:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05541F00936;
 Thu, 17 Dec 2026 10:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797502973;
 bh=qZEFuQ2o5F0QAXBlo3GppylZ/sPojBldUDbBOmqKpgc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JPr1LWhZm8jQvGDQfjIwFrHpFiPUgQVPCx2Ln/b7BFvUc3V54qqURkXbWOn6BSikY
 Pa0TH8SFmHFVpB3OSfbccmYn+YQoLQKJSJiFIRf4ytnAkzLz8pAvUN78Piifg2gB8j
 Y2gSS4COQOMUu1fwZQL27NTDh4bMQTH7sLYT8w63LosJ5u8qPQdskWryU9KYF/qpPj
 DO+mKU/VodGy8QGi+ToiovbF1OWSOlFhMj994b48S98UWgEgRMAVN9o5NDHVUMHSMT
 Yt4DvAX3DLhQ4GVQMQkJznT5W22cs9Vm0V5bqDhcCB6AllNLfxSiSIIyKOxdOlwoV3
 Oq81pIDXH6hcA==
Message-ID: <sashiko-outbox-275016@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] CI_ONLY: wedge support
To: "Arvind Yadav" <arvind.yadav@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261217100015.1950110-1-arvind.yadav@intel.com>
References: <20261217100015.1950110-1-arvind.yadav@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:22:53 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 21 potential
issues to consider:
- [High] drm/xe: PCIe FLR callbacks race with wedge_work() hardware
  isolation
- [High] drm/xe: synchronous CPU PT updates and workers bypass
  xe_device_io_drain()
- [High] drm/xe: wedge_work() wakes display before D3cold and stops MEI
  with IRQs off
- [High] drm/xe: wedge_work() tears down HECI, IRQs, and bus mastering
  in survivability
- [High] drm/xe: runtime PM omits wedge coordination, racing with
  wedge_work()
- [Medium] drm/xe: xe_guc_submit_wedge() skips softreset for partially
  resumed GuC
- [Medium] drm/xe: __xe_bo_cpu_fault() nests redundant drm_dev_enter()
  per fault
- [Medium] drm/xe: xe_bo_vm_dummy_page() drops prefaulting under global
  rwsem
- [Medium] drm/xe: io_srcu and ufence_wq share cacheline in struct
  xe_device
- [Medium] drm/xe: ggtt_node_remove() ignores runtime PM resume failures
- [Medium] drm/xe: guc_exec_queue_timedout_job() misses XE_WEDGE_AER
  state
- [Medium] drm/xe: xe_irq_resume() allows IRQ MMIO writes during
  XE_WEDGE_AER
- [Medium] drm/xe: per-fault drm_dev_is_unplugged() adds SRCU barriers
  under lock
- [Medium] drm/xe: xe_pci_resume() err_pci skips MEI detach and leaves
  display suspended
- [Medium] drm/xe: xe_pci_resume() enters XE_WEDGE_PM_PCI_ONLY before
  PCODE/IRQ resume
- [Medium] drm/xe: skipped wedged resume strands evicted BOs and skips
  DMA unmap
- [Medium] drm/xe: xe_svm_copy() adds redundant drm_dev_get/put on
  cacheline 0
- [Medium] drm/xe: wedge_work() and xe_device_io_blocked() break
  no-reset debug mode
- [Medium] drm/xe: xe_ttm_vram_mgr_new() allows VRAM allocations during
  XE_WEDGE_AER
- [Low] drm/xe: placeholder CI_ONLY/NAK commit message omits functional
  changes
- [Low] drm/xe: do_compare() runs drm_dev_is_unplugged() SRCU barriers
  on every wakeup
--

commit a4d799197808161f8d9f3a2cad804f69ef57e227
Author: Arvind Yadav <arvind.yadav@intel.com>

> CI_ONLY: wedge support
>
> NAK
>
> Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>

[Severity: Low]
This commit is marked CI_ONLY and NAK and leaves the functional and
userspace-visible changes across 31 files undocumented (such as the
io_srcu reader domain, hardware isolation in wedge_work(), the per-BO
wedged_dummy_page fault handler, and new -ECANCELED/-ENODEV/-EIO error
returns).  Before merge, the placeholder message should be replaced with a
proper description of these behavioral changes.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe1..3fb96474f93a8 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -2216,8 +2230,13 @@ static int xe_bo_fault_migrate(struct xe_bo *bo, s=
truct ttm_operation_ctx *ctx,
>  /* Call into TTM to populate PTEs, and register bo for PTE removal on ru=
ntime suspend. */
>  static vm_fault_t __xe_bo_cpu_fault(struct vm_fault *vmf, struct xe_devi=
ce *xe, struct xe_bo *bo)
>  {
> +	struct xe_device_io io;
>  	vm_fault_t ret;
> =20
> +	/* Retry through the dummy path if reset started during the wait. */
> +	if (xe_wedged(xe) || xe_device_io_get(xe, &io))
> +		return VM_FAULT_NOPAGE;

[Severity: Medium]
Does __xe_bo_cpu_fault() need to call xe_device_io_get() when its only
callers (xe_bo_cpu_fault_fastpath() and xe_bo_cpu_fault()) already run
inside drm_dev_enter()?

xe_device_io_get() unconditionally calls drm_dev_enter() and
srcu_read_lock(&xe->io_srcu), tripling the SRCU memory barriers on every
CPU BO page fault from 2 to 6 and adding two out-of-line cross-module
calls.  Taking xe->io_srcu directly here (or via an inner helper) would
avoid the redundant drm_dev_enter()/drm_dev_exit() pair on the fault hot
path.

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
> @@ -2337,8 +2377,21 @@ static vm_fault_t xe_bo_cpu_fault(struct vm_fault =
*vmf)
>  	int err =3D 0;
>  	int idx;
> =20
> -	if (xe_wedged(xe) || !drm_dev_enter(&xe->drm, &idx))
> -		return ttm_bo_vm_dummy_page(vmf, vmf->vma->vm_page_prot);
> +	if (xe_wedged(xe)) {
> +		struct address_space *mapping =3D ddev->anon_inode->i_mapping;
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
Does replacing ttm_bo_vm_dummy_page() with a single-page vmf_insert_pfn()
under filemap_invalidate_lock_shared() regress fault latency on wedged or
unplugged mappings?

ttm_bo_vm_dummy_page() previously prefaulted the entire VMA in one trap
without taking any device-global rwsem.  Here, every 4 KiB fault takes the
single device-global anon_inode->i_mapping->invalidate_lock rwsem (even
under a permanent wedge where xe_pci_reset_done() never runs), turning a
single 64 MiB mapping into up to 16,384 traps with cross-core rwsem
contention.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index d1a6ed2d1500c..5974a7266275a 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c

[ ... ]

> @@ -1547,18 +1572,32 @@ int xe_device_resume(struct xe_device *xe, bool f=
lr)
> =20
>  	xe_sysctrl_pm_resume(xe);
> =20
> -	xe_irq_resume(xe);
> +	/* GT and display resume both require interrupts. */
> +	err =3D xe_irq_resume(xe);
> +	if (err)
> +		return err;
> =20
>  	for_each_gt(gt, xe, id) {
>  		err =3D xe_gt_resume(gt);
>  		if (err)
>  			break;
> +		resumed_gt_mask |=3D BIT(id);
>  	}
> =20
>  	if (flr) {
>  		if (err)
>  			return err;
>  	} else {
> +		/*
> +		 * Release deferred recovery before late BO restore can wait
> +		 * on a migration fence. Only reset GuCs on GTs that
> +		 * completed resume.
> +		 */
> +		xe_wedge_resume(xe, err ? XE_WEDGE_PM_PCI_ONLY : XE_WEDGE_PM_ACTIVE,
> +				resumed_gt_mask);
> +		if (xe_wedged_permanent(xe))
> +			return err ?: -ECANCELED;

[Severity: High]
Can PCIe FLR callbacks race with wedge_work() hardware isolation?

Unlike __xe_pci_suspend() and xe_pci_resume(), xe_pci_reset_prepare() and
xe_pci_reset_done() do not hold xe_device_io_get() or pause wedge_work()
via xe_wedge_suspend()/xe_wedge_resume(), and the flr branch here skips
xe_wedge_resume() and the xe_wedged_permanent() check:

CPU0 (FLR)                        CPU1 (wedge)
xe_pci_reset_prepare()
  xe_wedge_get(xe)
  xe_device_suspend(..., true)
                                  xe_wedge_declare()
                                    schedule_work(&xe->wedged.work)
<hardware FLR>
xe_pci_reset_done()
  xe_device_resume(xe, true)
    xe_irq_resume(xe)
                                  wedge_work()
                                    xe_device_io_drain(xe) (no FLR reader)
                                    xe_heci_gsc_remove_device()
                                    xe_irq_suspend(xe)  <-- races with FLR
                                    pci_clear_master()

Because wedge_work() now actively tears down hardware (GuC softreset,
HECI, IRQs, forcewake, and PCI bus mastering), an asynchronous wedge
before or during FLR can issue MMIO during reset or disable IRQs and bus
mastering mid-resume while xe_pci_reset_done() still completes and lifts
its wedge ref.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe=
_device_types.h
> index b1674a9e6c8c2..e67f7473de4aa 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h

[ ... ]

> @@ -376,6 +391,9 @@ struct xe_device {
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
Can placing io_srcu right before ufence_wq cause cacheline false sharing
with GPU engine interrupts?

Without CONFIG_LOCKDEP, struct srcu_struct is 32 bytes and
wait_queue_head_t is 24 bytes, so io_srcu.srcu_ctrp and ufence_wq.lock can
land in the same 64-byte cacheline.  xe_hw_engine_handle_irq() calls
wake_up_all(&xe->ufence_wq) on every GPU engine interrupt, which will
repeatedly invalidate io_srcu for concurrent xe_device_io_get() readers.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
> index 065247ed358b6..60114c0588ecc 100644
> --- a/drivers/gpu/drm/xe/xe_ggtt.c
> +++ b/drivers/gpu/drm/xe/xe_ggtt.c

[ ... ]

> @@ -907,14 +908,31 @@ static void ggtt_node_remove(struct xe_ggtt_node *n=
ode)
>  	ggtt_node_fini(node);
>  }
> =20
> +static void ggtt_node_remove(struct xe_ggtt_node *node, bool resume)
> +{
> +	struct xe_device *xe =3D tile_to_xe(node->ggtt->tile);
> +	struct xe_device_io io;
> +
> +	if (xe_device_io_get(xe, &io)) {
> +		__ggtt_node_remove(node, false);
> +		return;
> +	}
> +
> +	if (resume) {
> +		scoped_guard(xe_pm_runtime, xe)
> +			__ggtt_node_remove(node, true);
> +	} else {
> +		__ggtt_node_remove(node, true);
> +	}
> +	xe_device_io_put(&io);
> +}

[Severity: Medium]
Can ggtt_node_remove() still write GGTT PTEs and MMIO when runtime resume
fails?

scoped_guard(xe_pm_runtime, xe) calls xe_pm_runtime_get(), which discards
the return value of pm_runtime_resume().  If a permanent wedge is declared
after xe_device_io_get() succeeds, xe_pm_runtime_resume() aborts with
-ECANCELED in xe_irq_resume(), yet __ggtt_node_remove() still runs with
clear_hw =3D true against the unresumed device.  xe_pm_notifier_callback()
has the same unchecked xe_pm_runtime_get() inside xe_device_io_get().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index a92d990261917..6f5c1c0ee8714 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -1439,6 +1447,16 @@ void xe_guc_submit_wedge(struct xe_guc *guc)
>  	if (!guc->submission_state.initialized)
>  		return;
> =20
> +	/*
> +	 * System suspend stopped submission. Do not reset a GuC that
> +	 * failed to resume or whose restart was skipped.
> +	 */
> +	if (xe_wedged_permanent(xe) && xe->wedged.pm_state !=3D XE_WEDGE_PM_ACT=
IVE &&
> +	    !(xe->wedged.resumed_gt_mask & BIT(guc_to_gt(guc)->info.id))) {
> +		xe_guc_submit_pause_abort(guc);
> +		return;
> +	}

[Severity: Medium]
Does gating on resumed_gt_mask skip xe_guc_softreset() for a GT that
failed xe_gt_resume() after GuC was already uploaded?

In xe_device_resume(), resumed_gt_mask only records GTs whose
xe_gt_resume() returned 0.  If do_gt_restart() fails after
xe_guc_upload() (for instance in xe_guc_enable_communication() or
xe_uc_start()), GuC firmware is already running on hardware, but this
early return skips xe_guc_softreset() and xe_uc_fw_sanitize() while
wedge_work() proceeds to suspend IRQs and clear bus mastering.  Since
xe_guc_softreset() already checks xe_uc_fw_is_running(&guc->fw), checking
whether GuC was actually started would avoid leaving it running.

[ ... ]

> @@ -1765,7 +1783,7 @@ guc_exec_queue_timedout_job(struct drm_sched_job *d=
rm_job)
>  			       xe_sched_job_seqno(job), xe_sched_job_lrc_seqno(job),
>  			       q->guc->id, q->flags);
> =20
> -	if (!wedged) {
> +	if (!wedged && !xe_wedged_permanent(xe)) {
>  		if (timeout_needs_gt_reset(q, job, skip_timeout_check)) {
>  			if (!xe_sched_invalidate_job(job, 2)) {
>  				clear_exec_queue_banned(q);

[Severity: Medium]
Should this check !xe_device_io_blocked(xe) instead of
!xe_wedged_permanent(xe)?

prepare_device_for_reset() sets xe->wedged.state to XE_WEDGE_AER rather
than XE_WEDGE_PERMANENT, then queues gt->wedge.worker on gt->ordered_wq.
A TDR work item already queued ahead of it on gt->ordered_wq sees
wedged =3D=3D false and xe_wedged_permanent(xe) =3D=3D false, so it can unb=
an the
queue and restart scheduler submission via goto rearm on the retiring AER
device (or trigger spurious xe_gt_WARN() warnings for kernel/VM queues).

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
> index 187140965e93f..4363e48ee9382 100644
> --- a/drivers/gpu/drm/xe/xe_irq.c
> +++ b/drivers/gpu/drm/xe/xe_irq.c

[ ... ]

> @@ -860,15 +871,19 @@ void xe_irq_suspend(struct xe_device *xe)
>  	xe_irq_reset(xe); /* turn irqs off */
>  }
> =20
> -void xe_irq_resume(struct xe_device *xe)
> +int xe_irq_resume(struct xe_device *xe)
>  {
>  	struct xe_gt *gt;
>  	int id;
> =20
> +	guard(mutex)(&xe->irq.state_lock);
> +
> +	if (xe_wedged_permanent(xe))
> +		return -ECANCELED;

[Severity: Medium]
Can xe_irq_resume() re-enable interrupts and write IRQ registers during
XE_WEDGE_AER?

Because this checks xe_wedged_permanent(xe) instead of
xe_device_io_blocked(xe), callers that do not hold xe_device_io_get()
(such as xe_pm_runtime_resume() or vf_post_migration_rearm()) can pass
this check while prepare_device_for_reset() is retiring the device in
XE_WEDGE_AER, setting xe->irq.enabled =3D 1 and issuing IRQ MMIO writes
against a frozen or disabled PCI device.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pa=
gefault.c
> index fdc20ddfac27f..d9052c8f457aa 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -517,6 +517,10 @@ static bool xe_pagefault_queue_pop(struct xe_pagefau=
lt_queue *pf_queue,
> =20
>  	guard(spinlock_irq)(&pf_queue->lock);
> =20
> +	/* AER and permanent wedge retire this queue. FLR keeps it live. */
> +	if (xe_device_io_blocked(xe) || drm_dev_is_unplugged(&xe->drm))
> +		return false;

[Severity: Medium]
Does calling drm_dev_is_unplugged() inside pf_queue->lock add unnecessary
SRCU barriers to the GPU pagefault hot path?

drm_dev_is_unplugged() calls drm_dev_enter()/drm_dev_exit(), which execute
two full smp_mb() barriers on drm_unplug_srcu.  Running this inside the
device-global IRQ-disabling pf_queue->lock on every popped fault (and
again after xe_pagefault_service()) extends lock hold time and increases
contention between xe_pagefault_handler() and up to 8 parallel pagefault
workers.

[ ... ]

> @@ -677,6 +698,9 @@ static void xe_pagefault_queue_work(struct work_struc=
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
> @@ -702,6 +726,10 @@ static void xe_pagefault_queue_work(struct work_stru=
ct *w)
>  		}
> =20
>  		err =3D xe_pagefault_service(pf);
> +		if (xe_device_io_blocked(xe) || drm_dev_is_unplugged(&xe->drm)) {
> +			xe_pagefault_drop_chain(pf_work, pf);
> +			break;
> +		}

[Severity: High]
Can synchronous CPU page-table updates in this worker bypass
xe_device_io_drain() and write VRAM/MMIO after PCI isolation?

Unlike the async run_pt_job() path in guc_exec_queue_run_job(),
xe_cpu_bind_update_pgtables_no_job() does not hold xe_device_io_get(), and
xe_pagefault_queue_work() only performs unlocked xe_device_io_blocked()
and racy drm_dev_is_unplugged() checks:

CPU0 (pf_worker)                  CPU1 (AER / wedge_work)
xe_pagefault_queue_work()
  xe_device_io_blocked(xe) =3D=3D 0
                                  xe->wedged.state =3D XE_WEDGE_AER
                                  xe_device_io_drain(xe) (no reader)
                                  pci_disable_device(pdev)
  xe_pagefault_service(pf)
    ... -> xe_cpu_bind_update_pgtables_no_job()
      xe_cpu_bind_update_pgtables_execute()  <-- VRAM + VF_CAP_REG MMIO

The same TOCTOU pattern exists in preempt_rebind_work_func(),
xe_svm_garbage_collector_work_func(), and xe_drm_pagemap_populate_mm().
Holding xe_device_io_get() around synchronous CPU PT updates (or the
worker hardware-access scope) would keep xe_device_io_drain() effective.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 74295da1537de..3db9c4c2859b8 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -1378,22 +1386,33 @@ static int __xe_pci_suspend(struct device *dev, b=
ool hibernate)
>  {
>  	struct pci_dev *pdev =3D to_pci_dev(dev);
>  	struct xe_device *xe =3D pdev_to_xe_device(pdev);
> +	struct xe_device_io io;
>  	int err;
> =20
>  	if (xe_survivability_mode_is_boot_enabled(xe))
>  		return -EBUSY;
> =20
> -	err =3D xe_pm_suspend(xe, hibernate);
> -	if (err)
> +	err =3D xe_device_io_get(xe, &io);
> +	if (!err) {
> +		err =3D xe_pm_suspend(xe, hibernate);
> +		xe_device_io_put(&io);
> +		if (err)
> +			return err;
> +	} else if (err !=3D -ECANCELED || !xe_wedged_permanent(xe)) {
>  		return err;
> +	}
> =20
>  	/*
> -	 * Enabling D3Cold is needed for S2Idle/S0ix.
> -	 * It is save to allow here since xe_pm_suspend has evicted
> -	 * the local memory and the direct complete optimization is disabled.
> +	 * A permanent wedge stops submission and revokes VRAM mappings.
> +	 * GPU eviction is no longer possible. Treat VRAM as lost across
> +	 * D3cold and finish isolation before cutting power.
>  	 */
> +	xe_wedge_suspend(xe);

[Severity: High]
If a permanent wedge is declared during xe_pm_suspend(), can wedge_work()
power display domains back on right before PCI_D3cold and tear down MEI
with IRQs already off?

xe_pm_suspend() runs while wedged.pm_state is still XE_WEDGE_PM_ACTIVE,
suspending GTs, disabling IRQs, and suspending late display power domains:

CPU0 (__xe_pci_suspend)         CPU1 (wedge)
xe_device_io_get(xe, &io)
xe_pm_suspend(xe, hibernate)
  xe_display_pm_suspend()
  xe_gt_suspend()
                                xe_wedge_declare()
                                  deferred_gt =3D false
                                  schedule_work(&xe->wedged.work)
  xe_irq_suspend(xe)
  xe_display_pm_suspend_late()
xe_device_io_put(&io)
xe_wedge_suspend(xe)
  xe_wedge_wait(xe)
                                wedge_work()
                                  xe_display_unregister()
                                    display_power_resume_early() <-- wakes
                                  xe_heci_gsc_remove_device()    <-- no IRQ
pci_disable_device(pdev)
pci_set_power_state(PCI_D3cold)

Because xe_wedge_suspend() does not update pm_state when already wedged,
wedge_work() runs display_power_resume_early() immediately before D3cold
and removes the MEI child after xe_irq_suspend() already disabled GSC
interrupts (while gt->wedge.worker can also race with xe_gt_suspend()).

[ ... ]

> @@ -1421,21 +1442,43 @@ static int xe_pci_resume(struct device *dev)
> =20
>  	err =3D pci_set_power_state(pdev, PCI_D0);
>  	if (err)
> -		return err;
> +		goto err_pci;
> =20
>  	pci_restore_state(pdev);
> =20
>  	err =3D pci_enable_device(pdev);
>  	if (err)
> -		return err;
> +		goto err_pci;
> =20
> -	pci_set_master(pdev);
> +	err =3D xe_device_io_get(xe, &io);
> +	if (!err) {
> +		if (!xe_wedged_permanent(xe)) {
> +			pci_set_master(pdev);
> +			err =3D xe_pm_resume(xe);
> +		}
> +		xe_device_io_put(&io);
> +	} else {
> +		pci_clear_master(pdev);
> +		if (err =3D=3D -ECANCELED && xe_wedged_permanent(xe))
> +			err =3D 0;
> +	}

[Severity: Medium]
Does skipping xe_pm_resume() here (or returning early before
xe_bo_restore_late() in xe_device_resume()) strand evicted pinned kernel
BOs on xe->pinned.{early,late}.evicted?

Both xe_bo_notifier_unprepare_all_pinned() on PM_POST_SUSPEND and
xe_bo_pinned_fini() on device removal only walk the kernel_bo_present
lists, omitting the evicted lists.  As a result, pinned backup_obj
allocations remain unfreed after resume, and any surviving evicted pinned
BO (such as an LRC or OA buffer) is not DMA-unmapped before PCI teardown.

> +	/* Release isolation if we skipped GT restart or failed before it. */
> +	xe_wedge_resume(xe, XE_WEDGE_PM_PCI_ONLY, 0);
> +	if (xe_wedged_permanent(xe)) {
> +		xe_wedge_wait(xe);
> +		pci_clear_master(pdev);
> +	}

[Severity: Medium]
Is it safe to pass XE_WEDGE_PM_PCI_ONLY here when xe_pm_resume() was
skipped or failed before xe_pcode_ready() and xe_irq_resume()?

With pm_state set to XE_WEDGE_PM_PCI_ONLY, wedge_work() enters its active
teardown block, calling xe_display_unregister() ->
display_power_resume_early() without PCODE ready (and after
pci_clear_master()) and xe_heci_gsc_remove_device() while GSC interrupts
are still disabled, violating wedge_work()'s own requirement that MEI
needs the GSC interrupt to stop cleanly.

> +err_pci:
> +	/* A deferred wedge must detach the suspended MEI child before we retur=
n. */
> +	xe_wedge_resume(xe, XE_WEDGE_PM_SUSPENDED, 0);
> +	if (xe_wedged_permanent(xe))
> +		xe_wedge_wait(xe);
> +
> +	return err;

[Severity: Medium]
Does passing XE_WEDGE_PM_SUSPENDED on err_pci actually detach the MEI
child?

In wedge_work(), xe_heci_gsc_remove_device() and xe_display_unregister()
are skipped whenever pm_state =3D=3D XE_WEDGE_PM_SUSPENDED, so the MEI child
stays attached and display remains in XE_DISPLAY_SUSPENDED with
display_pm_suspended_late set.  A later xe_pci_remove() ->
xe_display_unregister() will then call display_power_resume_early() on the
unpowered PCI device, and xe_display_shutdown_late() still calls
intel_display_driver_shutdown_late() without checking display_state.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57b..33dd3fe0fa3ac 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c

[ ... ]

> @@ -743,12 +751,25 @@ static int xe_svm_copy(struct page **pages,
>  	}
> =20
>  err_out:
> -	/* Wait for all copies to complete */
> +	/* Only the GT statistics need to remain live across the wait. */
> +	if (gt) {
> +		drm_dev_get(&xe->drm);
> +		xe_device_io_put(&io);
> +	}

[Severity: Medium]
Is drm_dev_get()/drm_dev_put() needed on every xe_svm_copy() call?

Each active drm_pagemap backing the migrated pages already holds a
drm_dev_get() reference via drm_pagemap_dev_hold() until migration
finishes.  Taking and dropping xe->drm.ref on every SVM copy bounces
cacheline 0 of struct xe_device (shared with hot read-mostly drm.dev,
drm.dma_dev, and drm.driver pointers) across cores under concurrent SVM
migrations, and xe_device_io_get() also nests a redundant drm_dev_enter()
when called from xe_drm_pagemap_populate_mm().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index fb552c60be9bb..6b2921fbc13dd 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

[ ... ]

> @@ -114,6 +116,9 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_ma=
nager *man,
>  	unsigned long lpfn;
>  	int err;
> =20
> +	if (xe_wedged_permanent(xe))
> +		return -ENODEV;

[Severity: Medium]
Should this check xe_device_io_blocked(xe) rather than
xe_wedged_permanent(xe)?

During PCIe AER (XE_WEDGE_AER), an in-flight BO creation or validation
that already passed xe_drm_ioctl() will bypass this check, allocate VRAM,
and proceed into xe_bo_move() on the retiring device instead of failing
immediately with -ENODEV.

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
Does calling drm_dev_is_unplugged() in do_compare() add unnecessary SRCU
barriers on every user-fence wakeup?

drm_dev_is_unplugged() runs drm_dev_enter()/drm_dev_exit() (two full
smp_mb() barriers) on every initial ioctl call and every spurious
wake_up_all(&xe->ufence_wq) from xe_hw_engine_handle_irq(), even though
do_compare() only performs copy_from_user() and xe_device_remove() already
runs drm_dev_unplug() before waking ufence_wq.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_wedge.c b/drivers/gpu/drm/xe/xe_wedge.c
> index 7d58ca3b2f4b4..4d0c486f02b08 100644
> --- a/drivers/gpu/drm/xe/xe_wedge.c
> +++ b/drivers/gpu/drm/xe/xe_wedge.c

[ ... ]

> @@ -112,9 +117,45 @@ void xe_wedge_put(struct xe_device *xe)
>  	xe_pm_runtime_put(xe);
>  }
> =20
> +static void wedge_declare_gts(struct xe_device *xe)
> +{
> +	struct xe_gt *gt;
> +	u8 id;
> +
> +	for_each_initialized_gt(gt, xe, id)
> +		xe_gt_wedge_declare(gt);
> +}
> +
>  static void wedge_work(struct work_struct *work)
>  {
>  	struct xe_device *xe =3D container_of(work, struct xe_device, wedged.wo=
rk);
> +	struct xe_gt *gt;
> +	u8 id;
> +
> +	if (xe->wedged.deferred_gt)
> +		wedge_declare_gts(xe);
> +
> +	/* Run GT recovery before draining readers that may be waiting on it. */
> +	for_each_initialized_gt(gt, xe, id)
> +		flush_work(&gt->wedge.worker);
> +
> +	xe_device_io_drain(xe);
> +
> +	if (xe->wedged.pm_state !=3D XE_WEDGE_PM_SUSPENDED) {
> +		/* A failed GT restart can still leave display and IRQs live. */
> +		xe_display_shutdown(xe);
> +		xe_display_unregister(xe);

[Severity: High]
Can wedge_work() race with runtime PM suspend/resume or issue MMIO while
the device is in runtime D3hot/D3cold?

Unlike system sleep, xe_pci_runtime_suspend() and xe_pci_runtime_resume()
do not hold xe_device_io_get() or coordinate via xe_wedge_suspend(), and
xe_wedge_get() only calls xe_pm_runtime_get_noresume(), which neither
waits for an in-flight transition nor wakes a runtime-suspended device:

CPU0 (runtime suspend)          CPU1 (wedge_work)
xe_pm_runtime_suspend()
  xe_display_pm_runtime_suspend()
    display_state =3D D3COLD
  xe_bo_evict_all()
    -> GPU hang -> xe_wedge_declare()
                                wedge_work()
                                  xe_device_io_drain() (no RPM reader)
                                  xe_display_unregister()
                                    display_power_resume_early() <-- race
  xe_display_pm_runtime_suspend_late()
pci_disable_device(pdev)
pci_set_power_state(PCI_D3cold)

This also causes unsynchronized data races on xe->display_state and
xe->display_pm_suspended_late, lets wedge_work() touch display/HECI/PCI
hardware while already in D3hot/D3cold, and allows xe_pci_runtime_resume()
to re-enable PCI bus mastering and run partial resume (including
xe_display_pm_runtime_resume_early() without xe_device_io_get()) on a
permanently wedged device.

> +
> +		/* MEI needs the GSC interrupt to stop cleanly. */
> +		xe_heci_gsc_remove_device(&xe->heci_gsc);
> +
> +		xe_irq_suspend(xe);
> +		for_each_initialized_gt(gt, xe, id)
> +			xe_force_wake_stop(gt_to_fw(gt));
> +		pci_clear_master(to_pci_dev(xe->drm.dev));
> +	}

[Severity: High]
Does tearing down the MEI GSC auxiliary device, IRQs, and PCI bus
mastering here break Runtime Survivability firmware flashing?

xe_survivability_mode_runtime_enable() enters Runtime Survivability by
calling xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_VENDOR), expecting
userspace (such as fwupd) to flash firmware over the mei-gscfi auxiliary
device.  Unconditionally calling xe_heci_gsc_remove_device(),
xe_irq_suspend(), and pci_clear_master() destroys the MEI transport needed
to recover the card.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_wedge.h b/drivers/gpu/drm/xe/xe_wedge.h
> index edb5174c5a75e..b566b9280ebdc 100644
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
Do wedge_work() and xe_device_io_blocked() break
XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET (wedged_mode=3D2)?

That mode is documented to leave the device un-reset and accessible for
debugging with DRM_WEDGE_RECOVERY_NONE.  However, wedge_work() still tears
down display, HECI, IRQs, forcewake, bus mastering, and VRAM mmaps without
checking xe_wedge_mode_is_no_reset(xe), and xe_device_io_blocked() causes
xe_ttm_access_memory() and xe_bo_vm_access() to fail with -EIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217100015.1950=
110-1-arvind.yadav@intel.com?part=3D1
