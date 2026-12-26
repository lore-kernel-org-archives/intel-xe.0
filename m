Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0062606A326
	for <intel-xe@archiver.kernel.org>; Sat, 26 Dec 2026 09:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtjBueke
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56EF910E061;
	Sat, 26 Dec 2026 09:49:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44CC010E061
 for <intel-xe@lists.freedesktop.org>; Sat, 26 Dec 2026 09:49:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E196143625;
 Sat, 26 Dec 2026 09:49:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE271F000D9;
 Sat, 26 Dec 2026 09:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798278579;
 bh=SyR8lCnqRS3tsIUu6t07/0SpHiPznTIAQL7j/KTpZY0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VtjBuekeaOEfhgff5X4vccdxtpbsQhDLcp6cod78uMQLaYg3KShiopxWCC8pdVujr
 JA4j3e4EBKq0LI9DK56IxxK11FfzSaAK4Wxl8hKlJwgdDeOL6b2UU7Bd0fqSi9LSpR
 mffRJeyUnhbgtMwtA6PQhIBy16QfQTwjRWvc4Zz9KWV/psUXcebca9xuvSIMEzHAjI
 XsqJa18dYrskXUgsLt+7lZr6NGXyylk/bGhWNaEyZ8MmVh2sXKP5EHI8IdmO2tTCxd
 oOpQZYmfI2fDL2YRKgPR8wKMzxW2NOOc3tJlETCh4BzBpEoE4HtY5p/vw+Duq8yLOP
 dbE+oF1gWZJ5Q==
Message-ID: <sashiko-outbox-288787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] CI_ONLY: Protect SVM and userptr invalidation during
 device removal
To: "Arvind Yadav" <arvind.yadav@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261226093304.1016270-1-arvind.yadav@intel.com>
References: <20261226093304.1016270-1-arvind.yadav@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 09:49:39 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe: TLB invalidation runs unprotected after unplug and on
  non-DGFX
- [Medium] drm/xe: unsynchronized late slot_reset handling in
  xe_vm_notifier_begin()
- [Medium] drm/xe: xe_svm_invalidate() skips range->tile_invalidated on
  early exit
--

commit 1b3c68ecc1b1ac64e17004287a68c443f4dcb5e6
Author: Arvind Yadav <arvind.yadav@intel.com>

CI_ONLY: Protect SVM and userptr invalidation during device removal

This patch guards SVM and userptr MMU notifier page-table invalidations
against device removal and PCI slot reset using drm_dev_enter(),
xe->usm.lock, and a new xe->slot_reset flag.

> diff --git a/drivers/gpu/drm/xe/xe_pci_error.c b/drivers/gpu/drm/xe/xe_pc=
i_error.c
> index 9b54ae2d392f1..3f4af17f94a98 100644
> --- a/drivers/gpu/drm/xe/xe_pci_error.c
> +++ b/drivers/gpu/drm/xe/xe_pci_error.c
> @@ -196,6 +196,10 @@ static pci_ers_result_t xe_pci_error_slot_reset(stru=
ct pci_dev *pdev)
> =20
>  	xe_info(xe, "PCI error: slot reset\n");
> =20
> +	/* Late MMU notifiers check this under usm.lock. */
> +	scoped_guard(rwsem_write, &xe->usm.lock)
> +		WRITE_ONCE(xe->slot_reset, true);
> +
>  	pci_restore_state(pdev);
> =20
>  	err =3D pci_enable_device(pdev);

[Severity: Medium]
Can concurrent MMU notifiers still write VRAM and MMIO during PCI slot
reset recovery?

At this point in xe_pci_error_slot_reset(), pdev->driver->remove() has not
run yet, so drm_dev_unplug() has not been called.  In-flight notifiers take
the bound =3D=3D true branch of xe_vm_notifier_begin(), which reads
xe->slot_reset without acquiring xe->usm.lock, so the rwsem_write guard
cannot drain them before pci_restore_state() and pci_enable_device():

CPU0                              CPU1
xe_svm_invalidate()
  bound =3D drm_dev_enter() =3D=3D true
  xe_vm_notifier_begin(xe, true)
    !READ_ONCE(xe->slot_reset)
                                  xe_pci_error_slot_reset()
                                    down_write(&xe->usm.lock)
                                    xe->slot_reset =3D true
                                    up_write(&xe->usm.lock)
                                    pci_restore_state()
  xe_pt_zap_ptes_range()  <-- VRAM write during PCI restore
  xe_device_wmb()         <-- BAR0 MMIO write

Setting xe->slot_reset here is also too late for the reset itself, because
prepare_device_for_reset() already calls pci_disable_device() before
Secondary Bus Reset while drm_dev_enter() is still true.

In addition, xe_pci_error_detected() on pci_channel_io_perm_failure and
xe_pci_reset_prepare() for FLR never set xe->slot_reset at all, leaving
VRAM and MMIO writes unprotected on those paths as well.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index 0a2e2f847f16b..d3fa247bb8fe8 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -278,20 +280,29 @@ static void xe_svm_invalidate(struct drm_gpusvm *gp=
usvm,
>  				    false, MAX_SCHEDULE_TIMEOUT);
>  	XE_WARN_ON(err <=3D 0);
> =20
> +	bound =3D drm_dev_enter(&xe->drm, &idx);
> +	if (!xe_vm_notifier_begin(xe, bound))
> +		goto out;
> +
>  	r =3D first;
>  	drm_gpusvm_for_each_range(r, notifier, adj_start, adj_end)
>  		tile_mask |=3D xe_svm_range_notifier_event_begin(vm, r, mmu_range,
>  							       &adj_start,
>  							       &adj_end);

[Severity: Medium]
Does jumping to out leave range->tile_invalidated stale after the DMA
pages are unmapped?

When xe_vm_notifier_begin() returns false, goto out skips
xe_svm_range_notifier_event_begin() (the only place that updates
range->tile_invalidated) while still falling through to
range_notifier_event_end to unmap the DMA pages.  By contrast,
xe_vm_invalidate_vma_submit() still updates vma->tile_invalidated on its
out path.

If xe_pci_error_slot_reset() fails in pci_enable_device() or
xe_pcode_ready() and returns PCI_ERS_RESULT_DISCONNECT without calling
remove() or drm_dev_unplug(), the VM stays open with range->tile_present
still set and range->tile_invalidated clear.  Subsequent callers such as
xe_svm_range_validate() then treat the range as valid despite unmapped DMA
pages, tripping xe_assert(vm->xe, valid_pages) in
vm_bind_ioctl_ops_create().

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index 489fc951a81a9..4183b1ee86f1a 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -4619,6 +4620,32 @@ void xe_vm_unlock(struct xe_vm *vm)
>  	dma_resv_unlock(xe_vm_resv(vm));
>  }
> =20
> +/*
> + * Fault-mode jobs can still run after drm_dev_unplug(). Protect late
> + * PTE writes until vram_fini() clears the tile mappings together.
> + * Pair each successful begin with end before submitting a TLB invalidat=
ion.
> + */
> +bool xe_vm_notifier_begin(struct xe_device *xe, bool bound)
> +{
> +	if (bound)
> +		return !READ_ONCE(xe->slot_reset);
> +
> +	down_read(&xe->usm.lock);
> +	if (!xe->slot_reset &&
> +	    (!IS_DGFX(xe) || xe_device_get_root_tile(xe)->mem.vram->mapping))
> +		return true;
> +	up_read(&xe->usm.lock);
> +
> +	return false;
> +}
> +
> +void xe_vm_notifier_end(struct xe_device *xe, bool bound)
> +{
> +	/* The ASID lookup during TLB submission can take usm.lock again. */
> +	if (!bound)
> +		up_read(&xe->usm.lock);
> +}

[Severity: High]
Can late TLB invalidations still access MMIO and runtime PM after
drm_dev_unplug() and devres teardown?

Because xe_vm_notifier_end() has to drop xe->usm.lock before
xe_tlb_inval_range_tilemask_submit(), both xe_svm_invalidate() and
xe_vm_invalidate_vma_submit() submit and wait for TLB invalidations on the
!bound path with neither drm_dev_enter() nor xe->usm.lock held:

CPU0                              CPU1
xe_svm_invalidate()
  bound =3D drm_dev_enter() =3D=3D false
  xe_vm_notifier_begin(xe, false)
  ...
  xe_vm_notifier_end(xe, false)
    up_read(&xe->usm.lock)
                                  xe_pci_remove()
                                    ...
                                    mmio_fini()
                                      xe->mmio.regs =3D NULL
                                    pcim_iomap BAR0 unmap
  xe_tlb_inval_range_tilemask_submit()
    xe_tlb_inval_fence_init()
      xe_pm_runtime_get_noresume()  <-- PM warning without drm_dev_enter()
    send_tlb_inval_ctx_ppgtt()
      send_tlb_inval_ggtt()
        xe_mmio_write32()         <-- warning or unmapped BAR0 fault

On integrated GPUs (!IS_DGFX(xe)), xe_vm_notifier_begin() also
short-circuits the vram->mapping check to true, and xe_vram_probe() never
registers vram_fini().  Any late notifier after normal device removal on
non-DGFX therefore hits this path deterministically even after devres
teardown has finished.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226093304.1016=
270-1-arvind.yadav@intel.com?part=3D1
