Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A18606A333
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 15:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Or5vyPqI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C43510E751;
	Tue,  8 Dec 2026 15:15:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8196F10FB59
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 15:14:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 713AB620E0;
 Tue,  8 Dec 2026 15:14:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17B301F0092B;
 Tue,  8 Dec 2026 15:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796742894;
 bh=DuAQ4Zw/TNCAWj+ErD6DX9kNIeULeIVcsrxRQA7ogUw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Or5vyPqIG6ijKg2rcbvzVMOXjnwaSfiNA49uJn/rpbdaKuyFlhTfu2nCOfIl2oumk
 GNBw/gSJnmdXsSdYMX8NoOwOC9PN4Mt2b9CifLbzUfBJzsBmSnUymmbWKnxNYDymoY
 4ASuwturYoKrBF4ruXtsmh0xW93yODhFmqb1RaE+3UdwGf3fPQCw4iP7dMTmp7epj2
 j0Hgj+PzdWtLfHIFCecWPBsmXqGFfDBdjSdN9iOmW8UZctTAggBvoVRKNz2LDzDb4Z
 P0dZtMKLbB0mMv3OpAj3JlaadcIY4DO1idwU3kapiI1KbW+/vlN9gGWjQGesZO4Svj
 v4T7LmLG9oGCA==
Message-ID: <sashiko-outbox-256859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
To: "Riana Tauro" <riana.tauro@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261208144830.970531-2-riana.tauro@intel.com>
References: <20261208144830.970531-2-riana.tauro@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:14:53 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: nested xe_pm_runtime_resume() from nvm aux add/del
  during FLR
- [Medium] drm/xe: post-probe devm registration in xe_nvm_init() races
  component bind
--

commit c190abedb5046f7c0337e26117ebeafadbfdf9cf
Author: Riana Tauro <riana.tauro@intel.com>

drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR

This commit tears down the NVM auxiliary device during FLR prepare and
re-initializes it at the end of FLR resume so the aux device is not left
bound across a PCIe FLR.

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index 0f3309c7a3f1a..769b3f35fe218 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c

[ ... ]

> @@ -1432,6 +1443,9 @@ int xe_device_suspend(struct xe_device *xe, bool hi=
bernate, bool flr)
>  	u8 id;
>  	int err;
> =20
> +	if (flr)
> +		aux_devices_flr_prepare(xe);
> +
>  	err =3D xe_pxp_pm_suspend(xe->pxp);
>  	if (err)
>  		return err;

[ ... ]

> @@ -1579,5 +1593,8 @@ int xe_device_resume(struct xe_device *xe, bool flr)
>  	xe_late_bind_pm_resume(&xe->late_bind);
>  	xe_hwmon_resume(xe, false);
> =20
> +	if (flr)
> +		aux_devices_flr_done(xe);
> +
>  	return 0;
>  }

[Severity: High]
Can aux_devices_flr_done() trigger a nested xe_pm_runtime_resume() on top
of already-resumed hardware?

When a bus or bridge reset runs (for example via reset_subordinate_store()
or pci_reset_bus()), PCI does not runtime-resume subordinate devices first,
and xe_pci_reset_prepare() only calls xe_pm_runtime_get_noresume() via
xe_wedge_get().  That leaves pdev in RPM_SUSPENDED across reset_done:

xe_pci_reset_done()                      [pdev is RPM_SUSPENDED]
  xe_device_resume(xe, true)
    ... (GGTT, IRQs, GuC CT, PXP resumed)
    aux_devices_flr_done(xe)
      xe_nvm_init(xe)
        auxiliary_device_add()
          __device_attach()
            pm_runtime_get_sync(&pdev->dev)
              xe_pci_runtime_resume()    <-- nested resume
                xe_pm_runtime_resume()
                  __xe_guc_ct_start()    <-- hits !xe_guc_ct_enabled()

When !d3cold.allowed, the nested resume hits the !xe_guc_ct_enabled(ct)
assertion and zeroes the active H2G ring buffer; when d3cold.allowed, it
re-runs xe_bo_restore_early(), xe_gt_resume(), and xe_bo_restore_late(),
and in both cases xe_pxp_pm_resume() hits the XE_PXP_SUSPENDED assertion.

Similarly, in xe_device_suspend(), aux_devices_flr_prepare() calls
auxiliary_device_delete() -> __device_release_driver() ->
pm_runtime_get_sync() when mtd_intel_dg is bound, which propagates to the
parent and runs xe_pm_runtime_resume() on a wedged device before reset.

> diff --git a/drivers/gpu/drm/xe/xe_nvm.c b/drivers/gpu/drm/xe/xe_nvm.c
> index 783c3103a8a4a..6d0ccda7fa069 100644
> --- a/drivers/gpu/drm/xe/xe_nvm.c
> +++ b/drivers/gpu/drm/xe/xe_nvm.c
> @@ -128,6 +128,16 @@ static void xe_nvm_fini(void *arg)
>  	xe->nvm =3D NULL;
>  }
> =20
> +/**
> + * xe_nvm_flr_prepare() - Remove the nvm aux device before FLR
> + * @xe: xe device instance
> + */
> +void xe_nvm_flr_prepare(struct xe_device *xe)
> +{
> +	if (xe->nvm)
> +		devm_release_action(xe->drm.dev, xe_nvm_fini, xe);
> +}
> +
>  int xe_nvm_init(struct xe_device *xe)
>  {
>  	struct pci_dev *pdev =3D to_pci_dev(xe->drm.dev);

[Severity: Medium]
Can releasing and re-adding the xe_nvm_fini devres action across FLR race
with component_bind() on xe->drm.dev?

Unlike initial probe, FLR resume runs after components such as
xe_late_bind_component_ops are registered on xe->drm.dev.  Because
component_bind() opens a devres group on xe->drm.dev without holding
device_lock(), xe_nvm_init() can register xe_nvm_fini inside that group:

CPU0 (FLR resume)                 CPU1 (MEI component bind/unbind)
                                  component_bind()
                                    devres_open_group(xe->drm.dev, ...)
aux_devices_flr_done()
  xe_nvm_init()
    devm_add_action_or_reset()    <-- captured in component group
                                    devres_close_group(...)
                                  ...
                                  component_unbind()
                                    devres_release_group(...)
                                      xe_nvm_fini()  <-- premature teardown

When the component later unbinds, devres_release_group() prematurely tears
down the live NVM aux device while xe is still bound, the same devres
capture hazard fixed at probe time by ce5a25e4e36e ("drm/xe: Register
display as the last step of probe").

If that unbind races with a subsequent xe_nvm_flr_prepare(),
devm_release_action() also hits WARN_ON(IS_ERR(dr)) and returns before
auxiliary_device_delete() finishes, letting FLR reset the hardware while
intel_dg_mtd_remove() is still running.

Registering the devm cleanup action once during probe (with xe_nvm_fini()
handling !xe->nvm) and directly removing and recreating the aux device in
FLR prepare/done would avoid post-probe devres mutations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144830.9705=
31-2-riana.tauro@intel.com?part=3D1
