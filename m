Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80C4606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTJuWKpE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D21710E28A;
	Mon, 21 Dec 2026 14:19:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AC4C10E06D
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:19:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 79B564029C;
 Mon, 21 Dec 2026 14:19:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AFD21F000D9;
 Mon, 21 Dec 2026 14:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797862741;
 bh=TEyMQax8O//iHt6aygtDrOBBlj9/Fq/uptRbIsx9ry4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jTJuWKpEvBjbwlWn51DVlBgn9kP3qF1c5uSYJPmR0I6wLj9B0Siqk0WX1+851CDud
 AcxBO8OmFlPkjQatTfzEU6Dc3wJvMp88RG6pcc1UMIVBW5oPCg62gXcZD3f7jHHTuW
 gG+YzTrOjoAdmz/mJTZ+1GFzgJ9IDurdCxMwgBd0fFiIuRJKW6ylQqQ9rThnzrWUT0
 cfHnGSu8Iq0hUoCwe3V17an1lW3WpMsdsbAe+RDlci0DwM/X8x2KnNpw1KO9Bt7pDg
 E9VbOWhuDg+8AqJf2bJBf7ZJvNpKCDagLKnIXx4Z3hx2yLDbPTgORdcXdta76gJ/ET
 UG26B2nvB88Ww==
Message-ID: <sashiko-outbox-281790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] drm/xe/ras: Restore USP AER settings on driver unbind
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261221140408.2628349-2-mallesh.koujalagi@intel.com>
References: <20261221140408.2628349-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:19:00 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/ras: unlocked USP AER RMW and pci_save_state() in
  ras_usp_aer_fini()
- [Medium] drm/xe/ras: late AER restore in ras_fini() leaves unmasked
  window on unbind
--

commit a79d05e6a436fe67ff88fdde5504532bd46f3ca1
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/ras: Restore USP AER settings on driver unbind

This commit adds ras_usp_aer_fini() to mask Uncorrectable Internal Errors
and restore their severity to fatal on the upstream switch port, calling it
from ras_fini() during driver unbind.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index e1a25b2c0e00b..d44c98947c6d6 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c

[ ... ]

> @@ -545,6 +546,37 @@ static void ras_usp_aer_init(struct xe_device *xe)
>  	dev_dbg(&usp->dev, "Uncorrectable Internal Errors downgraded and unmask=
ed\n");
>  }
> =20
> +static void ras_usp_aer_fini(struct xe_device *xe)
> +{
> +	struct pci_dev *pdev =3D to_pci_dev(xe->drm.dev);
> +	struct pci_dev *usp;
> +	u16 aer_cap;
> +
> +	usp =3D xe_pci_get_usp_dev(pdev);
> +	if (!usp)
> +		return;
> +
> +	/* Resume the USP if it was runtime suspended during cleanup */
> +	if (pm_runtime_resume_and_get(&usp->dev) < 0) {
> +		dev_warn(&usp->dev, "Failed to resume, AER settings not restored\n");
> +		return;
> +	}
> +
> +	aer_cap =3D pci_find_ext_capability(usp, PCI_EXT_CAP_ID_ERR);
> +	if (!aer_cap)
> +		goto out_put;
> +
> +	/* Mask first to avoid a fatal, unmasked error while restoring severity=
 */
> +	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_MASK, 0, PC=
I_ERR_UNC_INTN);
> +	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_SEVER, 0, P=
CI_ERR_UNC_INTN);
> +
> +	pci_save_state(usp);

[Severity: Medium]
Can these config updates and pci_save_state(usp) race with system suspend
or other writers to usp?

ras_usp_aer_fini() holds only device_lock(&pdev->dev), not
device_lock(&usp->dev) or pci_cfg_access_lock(usp).  Even with
pm_runtime_resume_and_get(&usp->dev), rpm_resume() still returns 1 after
dpm_suspend_late() disables runtime PM on an active usp.

A non-frozen path such as aer_recover_work -> xe_pci_error_slot_reset() ->
ras_fini() can therefore race with pci_pm_suspend_noirq(&usp->dev):

CPU0 (suspend)                    CPU1 (aer_recover_work)
dpm_suspend_late(&usp->dev)
  disable_depth++
                                  xe_pci_error_slot_reset()
                                    ... -> ras_usp_aer_fini()
                                      pm_runtime_resume_and_get(&usp->dev)
                                      pci_save_state(usp)
                                        usp->state_saved =3D true
pci_pm_suspend_noirq(&usp->dev)
  pci_pm_suspend_noirq_common()
    if (!usp->state_saved)        <-- skips suspend state save/sleep
                                        pci_save_aer_state(usp)

This race can cause pci_pm_suspend_noirq_common() to skip pci_save_state()
and pci_prepare_to_sleep(), or let ras_usp_aer_fini() touch extended config
space after usp enters D3 and corrupt its saved state.

The unlocked read-modify-writes in pci_clear_and_set_config_dword() can
also lose updates to other bits against config-space writers using
pci_cfg_access_lock(usp).  Taking device_lock(&usp->dev) or
pci_cfg_access_lock(usp) here would invert __pci_bus_lock()'s lock order.

[ ... ]

> @@ -1462,6 +1494,9 @@ static void ras_fini(void *arg)
>  {
>  	struct xe_device *xe =3D arg;
> =20
> +	if (IS_ENABLED(CONFIG_PCIEAER))
> +		ras_usp_aer_fini(xe);
> +
>  	xa_destroy(&xe->ras.state.offlined_pages);
>  }

[Severity: Medium]
Does restoring the USP AER registers in ras_fini() leave an unmasked
non-fatal window during driver unbind?

ras_fini() is a devres action, so it runs in device_unbind_cleanup() ->
devres_release_all() only after pci_device_remove() has already run
xe_pci_remove(), cleared pdev->driver to NULL, and dropped runtime PM:

CPU0 (unbind)                     CPU1 (aer_isr)
device_release_driver_internal()
  device_lock(&pdev->dev)
  pci_device_remove()
    xe_pci_remove()
    pdev->driver =3D NULL
    pm_runtime_put_sync()
                                  pcie_do_recovery(usp, ...)
                                    report_error_detected(pdev, ...)
                                      device_lock(&pdev->dev)  (waits)
  device_unbind_cleanup()
    ... -> ras_fini()
      ras_usp_aer_fini()
  device_unlock(&pdev->dev)
                                      pdrv =3D pdev->driver  /* NULL */
                                      vote =3D PCI_ERS_RESULT_NO_AER_DRIVER
                                        <-- skips SBR, slot left failed

If an Uncorrectable Internal Error fires during xe_pci_remove(),
pci_device_remove(), or earlier devres teardown such as
xe_device_sanitize(), AER recovery sees pdev->driver =3D=3D NULL once unbind
releases device_lock(&pdev->dev) and skips Secondary Bus Reset.

That leaves the PCIe slot in a failed state, the same failure mode this
patch aims to prevent.  Restoring the USP AER settings early in
xe_pci_remove() before tearing down the device would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221140408.2628=
349-2-mallesh.koujalagi@intel.com?part=3D1
