Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ED2606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GnM2I8j9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0393010F6D6;
	Mon, 21 Dec 2026 14:37:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B07410F6D6
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:37:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 25CAF43AD2;
 Mon, 21 Dec 2026 14:37:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBAE01F000DB;
 Mon, 21 Dec 2026 14:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797863833;
 bh=fZ5OrPlnZ4yGAPd7VO2PAE64rY1P7AogDA9tcj7Otlc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GnM2I8j9nxVaS4BKgdVhcEh313NVk9gNBzWbfE3J0pH/PKZSs1zUFZmwHFbOY/GZU
 OsNWHKbMyjxf9C14YoWyDSWIaRmy9xh1QM3K40EtjNytowBIP6EEQNSIaNWXNHqRzx
 0fVJReai+E7Mj+FnoH69akI/dr9TPOPFrhM4G7Ic6ixe9DnrEqr7TIkrpVbcQ4ohaF
 LuqrPKOC3lSHGnUjVAJawXhxzReWGOEZjdBWAaYK1tu5S9Bvu6/PuKGHFZVc7bFaSj
 6s9skyrmW48aXiUizkQxEmYK4Y2e6jGHAMMkXt+6eorRmrA71OJvOYZao2P7smP+ai
 9fu6LOoQ5BYvQ==
Message-ID: <sashiko-outbox-281812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/xe/ras: Trigger SBR on double-bit ECC errors
 for critical BOs
To: "Riana Tauro" <riana.tauro@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221142222.3758317-2-riana.tauro@intel.com>
References: <20261221142222.3758317-2-riana.tauro@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:37:12 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/xe/ras: ras_bus_reset_or_wedge() triggers unprepared SBR
  with active VFs
- [High] drm/xe: pci_reset_bus() leaves critical BO on bad page and
  skips queue drain
- [Medium] drm/xe/ras: ras_bus_reset_or_wedge() triggers SBR in no-reset
  debug mode
- [Medium] drm/xe/ras: xe_ras_process_errors() runs SBR despite
  DISCONNECT or wedged state
- [Medium] drm/xe/ras: ras_bus_reset_or_wedge() resets unvalidated
  parent PCIe bridge
- [Medium] drm/xe: ras_bus_reset_or_wedge() fails trylock under caller
  device_lock
- [Medium] drm/xe: hw_error_work() SBR races with concurrent PCIe AER
  recovery
--

commit 8e8698c4084042bf3c7df86ee89052891503be04
Author: Riana Tauro <riana.tauro@intel.com>

drm/xe/ras: Trigger SBR on double-bit ECC errors for critical BOs

This commit adds ras_bus_reset_or_wedge() to trigger a secondary bus reset
via pci_reset_bus() when a double-bit ECC error cannot be offlined,
falling back to wedging the device if the reset fails.  It also stops
treating misaligned page addresses and non-ENOSPC sysctrl failures as
reset-worthy errors.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index bfbe351bd8dcf..b9e3a5e42d0dc 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c

[ ... ]

> @@ -683,7 +684,23 @@ static u8 handle_soc_internal_errors(struct xe_devic=
e *xe, struct xe_ras_error_a
>  	return XE_RAS_RECOVERY_ACTION_RESET;
>  }
> =20
> -static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ra=
s_error_array *arr)
> +static void ras_bus_reset_or_wedge(struct xe_device *xe)
> +{
> +	struct pci_dev *usp =3D xe_pci_get_usp_dev(to_pci_dev(xe->drm.dev));

[Severity: Medium]
Can pci_reset_bus(usp) reset an unrelated shared PCIe switch and its
sibling devices?

xe_pci_get_usp_dev() climbs two upstream bridges without checking their
vendor ID or PCIe port types.  If the GPU is not behind an internal Intel
switch (for example, under VFIO passthrough behind a virtual PCIe switch
with sibling devices), pci_reset_bus(usp) resets the entire slot or bus
above that bridge.  Validating PCI_VENDOR_ID_INTEL and the downstream and
upstream switch port types before calling pci_reset_bus() would prevent
this.

> +
> +	if (!IS_DGFX(xe) || xe->info.probe_display)
> +		goto wedge;

[Severity: High]
Does this skip the xe_sriov_pf_num_vfs(xe) check when VFs are active on
the PF?

xe_pci_reset_skip() in drivers/gpu/drm/xe/xe_pci_error.c checks
xe_sriov_pf_num_vfs(xe) in addition to IS_DGFX() and probe_display.  When
VFs are enabled, pci_reset_bus(usp) invokes xe_pci_reset_prepare(), which
returns early without calling xe_device_suspend() or setting
xe->flr_prepared.  Because reset_prepare() returns void,
pci_try_reset_bus() still executes pci_bridge_secondary_bus_reset(),
resetting the unsuspended PF and all active VFs before xe_pci_reset_done()
permanently wedges the PF.  Sharing xe_pci_reset_skip(xe) here would fall
back to wedging cleanly.

[Severity: Medium]
Should this also check xe_wedge_mode_is_no_reset(xe) before resetting the
bus?

Previously, handle_device_memory_errors() called xe_wedge_declare(), which
honored wedged_mode=3D2 (XE_WEDGED_MODE_UPON_ANY_HANG_NO_RESET) and wedged
with DRM_WEDGE_RECOVERY_NONE.  Bypassing that check here issues an SBR
that wipes VRAM and hardware state when no-reset debug mode is enabled.

> +
> +	/* Trigger SBR from the root port/switch above USP */
> +	if (usp && !pci_reset_bus(usp))
> +		return;
> +
> +wedge:
> +	xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET);
> +}

[Severity: High]
Does an in-place pci_reset_bus(usp) actually retire the bad VRAM page or
relocate the affected kernel BO?

When a double-bit ECC error hits a pinned kernel BO,
xe_ttm_vram_reserve_page_at_addr() returns -EIO without reserving the
page, and handle_page_offline() returns -EIO without notifying firmware,
leaving the address in firmware's warm-retained SRAM offline queue.
Unlike a full re-probe where xe_ras_init() drains that queue before
xe_tile_init() allocates kernel BOs, pci_reset_bus(usp) resumes via
xe_device_resume(xe, true) -> xe_bo_restore_map(), which remaps the same
pinned kernel BOs at their original physical VRAM addresses and never
calls get_offline_queue().  On a persistent DRAM cell defect, post-SBR
accesses hit the same unretired page and can trigger an unbounded SBR
loop.

[ ... ]

> @@ -988,10 +1004,16 @@ enum xe_ras_recovery_action xe_ras_process_errors(=
struct xe_device *xe)
> =20
>  	} while (response.additional_errors);
> =20
> -	return final_action;
> +	goto out;
> =20
>  err:
> -	return XE_RAS_RECOVERY_ACTION_RESET;
> +	final_action =3D XE_RAS_RECOVERY_ACTION_RESET;
> +out:
> +	/* Reset once, after all pending errors are drained from firmware */
> +	if (reset_required)
> +		ras_bus_reset_or_wedge(xe);
> +
> +	return final_action;
>  }

[Severity: Medium]
Can out: trigger an unprepared SBR when another error in the same batch
already requested XE_RAS_RECOVERY_ACTION_DISCONNECT or wedged the device?

If the drain loop also sees a CSC firmware error (which enables runtime
survivability mode) or a PUNIT error, final_action becomes
XE_RAS_RECOVERY_ACTION_DISCONNECT and xe_wedged(xe) is set.  Calling
ras_bus_reset_or_wedge() anyway causes xe_pci_reset_prepare() to bail out
on xe_wedged(xe) without calling xe_device_suspend(), while
pci_try_reset_bus() still fires a hardware SBR that disrupts survivability
or cold-reset-only recovery.  In addition, jumping to err: unconditionally
overwrites final_action with XE_RAS_RECOVERY_ACTION_RESET, downgrading a
previously latched XE_RAS_RECOVERY_ACTION_DISCONNECT before falling
through to out:.

[Severity: Medium]
Will ras_bus_reset_or_wedge() always fail pci_bus_trylock() when
xe_ras_process_errors() is called under device_lock()?

Both xe_pci_error_mmio_enabled() (via report_mmio_enabled()) and
xe_ras_init() (during PCI probe) hold device_lock(&pdev->dev) when calling
xe_ras_process_errors().  On a non-internal AER error where
xe_ras_is_aer_internal_error(xe) is false, handle_device_memory_errors()
sets reset_required, pci_reset_bus(usp) fails trylock with -EAGAIN, and
the fallback xe_wedge_declare() sets xe->wedged.perm =3D 1.  That causes
ras_action_to_pci_result() to return PCI_ERS_RESULT_DISCONNECT instead of
PCI_ERS_RESULT_NEED_RESET, aborting AER recovery (and during
xe_ras_init(), wedging the device mid-probe).  Triggering SBR in
hw_error_work() based on the returned recovery action would avoid calling
pci_reset_bus() from callers that already hold device_lock().

[Severity: Medium]
Can hw_error_work() racing with PCIe AER recovery wedge the device and
abort AER, or fire an uncoordinated SBR mid-AER?

CPU0 (hw_error_work)              CPU1 (pcie_do_recovery)
xe_ras_process_errors()
  handle_device_memory_errors()
    reset_required =3D true
                                  report_error_detected()
                                    device_lock(&pdev->dev)
                                    xe_pci_error_detected()
                                      aer_internal_error =3D true
                                      disable_work_sync(...)
  ras_bus_reset_or_wedge()
    pci_reset_bus(usp)            <-- -EAGAIN (device_lock held)
    xe_wedge_declare(...)
                                    if (xe_wedged(xe))
                                      return PCI_ERS_RESULT_DISCONNECT

Because out: does not re-check xe_ras_is_aer_internal_error(xe), CPU0
calls pci_reset_bus(usp) while CPU1 holds device_lock(&pdev->dev) inside
disable_work_sync(), fails trylock, and wedges the device so AER gives up.
For non-internal AER errors, hw_error_work is not disabled at all, so
pci_reset_bus(usp) can also run during the unlocked gaps in
pcie_do_recovery() and collide with AER's reset sequence.  Separately,
xe->ras.state.aer_internal_error is read and written across both threads
without READ_ONCE()/WRITE_ONCE() or a lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221142222.3758=
317-2-riana.tauro@intel.com?part=3D1
