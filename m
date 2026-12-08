Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21BE606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHKI+Nig
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9777310F939;
	Tue,  8 Dec 2026 10:28:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7FAF10F918
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:28:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AD570404FD;
 Tue,  8 Dec 2026 10:28:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D29F1F0092B;
 Tue,  8 Dec 2026 10:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725703;
 bh=GEG6nXXvilfFnYfyW8PwfFukQOV6Ewdj5nMXbYBkHio=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kHKI+NigkVCMHMw5zkrHuO9zyQvmhWNaJcm+BqEEysPnWfmn/gASArUG02UOUvM40
 bsU1zLFInB3a6cAzIhjGihHap9MHAFtkibvcs+KJ5ZGokFRp8caxoVNVsRinp/HZb5
 7qLV6O5R4nbYkYk8nLnbH7T8owwquCj6vtPR8Yjt4pL4SEqwARrfuW9v8qK1p+WTnU
 aPrhFw2BFVZDY7DgJkKbZK8coviWgysCS37GZjmgCUCeqd1iGT/drWDspYVy8DGcfS
 M5zuTfk4nL1sdxog7cX3F9ZYUrk7cSwqF3gGPBJyYhMNxEuY/aV9FF6OqDaxc/yOZs
 Ko3eh+lQ5wKcA==
Message-ID: <sashiko-outbox-256190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/12] drm/xe/pf: Reconfigure VFs using VGPU profile
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208100715.967706-7-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-7-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:28:23 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe/pf: AB-BA lock inversion in xe_pci_sriov_reconfigure()
- [Medium] drm/xe: pci_vfs_assigned() in xe_pci_sriov_reconfigure()
  misses VFIO VFs
- [Low] drm/xe/pf: xe_sriov_pf_provision_set_mode() fails idempotent
  AUTO with VFs
--

commit c9532567994a4466a64a989b13c8c0a07224a0fa
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Reconfigure VFs using VGPU profile

This commit adds xe_pci_sriov_reconfigure() to disable existing VFs and
reprovision and re-enable VFs using a named VGPU profile.  It also adds
profile hold tracking and locks down VF enabling when switching
provisioning mode to auto.

> diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.c b/drivers/gpu/drm/xe/xe_pc=
i_sriov.c
> index b0cfa6e46d8b1..dd5dd89dfbd95 100644
> --- a/drivers/gpu/drm/xe/xe_pci_sriov.c
> +++ b/drivers/gpu/drm/xe/xe_pci_sriov.c

[ ... ]

> @@ -286,6 +324,70 @@ int xe_pci_sriov_configure(struct pci_dev *pdev, int=
 num_vfs)
>  		return pf_disable_vfs(xe);
>  }
> =20

[ ... ]

> +	if (!device_trylock(&pdev->dev)) {
> +		xe_sriov_pf_profiles_release(xe);
> +		usleep_range(5000, 10000);
> +		return restart_syscall();
> +	}
> +
> +	if (pci_vfs_assigned(pdev)) {
> +		err =3D -EBUSY;

[Severity: Medium]
Does pci_vfs_assigned() catch VFs passed through via VFIO?

pci_vfs_assigned() only counts VFs with PCI_DEV_FLAGS_ASSIGNED set, which
only xen-pciback sets and neither vfio-pci nor xe-vfio-pci does.  When a VF
is open in VFIO, pci_vfs_assigned() returns 0 and pf_disable_vfs() calls
pci_disable_sriov().

Removing an active VFIO VF blocks indefinitely in vfio_unregister_group_dev=
()
until userspace releases the device, while holding &pdev->dev.mutex and
pci_rescan_remove_lock.  Even for xen-pciback, nothing prevents a VF from
being assigned between pci_vfs_assigned() and pci_disable_sriov().

> +	} else {
> +		/*
> +		 * Same locking as in sriov_numvfs_store(): the device lock first,
> +		 * then the PCI rescan/remove lock around the VFs (re)configuration.
> +		 */
> +		pci_lock_rescan_remove();

[Severity: High]
Can taking &pdev->dev.mutex before pci_rescan_remove_lock cause an ABBA
deadlock with PCI removal or hot-unplug?

PCI removal paths acquire pci_rescan_remove_lock first and then
&pdev->dev.mutex when unbinding the PF driver:

CPU0                              CPU1
----                              ----
lock(&pdev->dev.mutex)
                                  lock(pci_rescan_remove_lock)
lock(pci_rescan_remove_lock)
                                  lock(&pdev->dev.mutex)

 *** DEADLOCK ***

CPU0: xe_pci_sriov_reconfigure() -> device_trylock() ->
      pci_lock_rescan_remove()
CPU1: pci_stop_and_remove_bus_device_locked() -> pci_stop_dev() ->
      device_release_driver() -> __device_driver_lock()

When VFs are enabled, pf_link_vfs() adds each VF as a managed consumer of t=
he
PF, so __device_release_driver() drops and re-acquires &pdev->dev.mutex aro=
und
device_links_unbind_consumers() while holding pci_rescan_remove_lock.  Both
threads then hang with the global pci_rescan_remove_lock held.

sriov_numvfs_store() has the same inversion, which lockdep misses because
device_initialize() calls lockdep_set_novalidate_class(&dev->mutex).
Acquiring pci_rescan_remove_lock before device_lock without blocking under
the attribute active reference (e.g. via a trylock helper) would avoid it.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm=
/xe/xe_sriov_pf_provision.c
> index 03e62f6b10500..9aff4ca5401e6 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c

[ ... ]

> @@ -254,12 +255,25 @@ static int pf_change_mode(struct xe_device *xe, enu=
m xe_sriov_provisioning_mode
>   */
>  int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_p=
rovisioning_mode mode)
>  {
> +	int err;
> +
>  	xe_assert(xe, IS_SRIOV_PF(xe));
>  	xe_assert(xe, mode !=3D XE_SRIOV_PROVISIONING_MODE_PROFILE);
> =20
> -	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +	/* switching to auto releases VFs resources, don't race with VFs enabli=
ng */
> +	if (mode =3D=3D XE_SRIOV_PROVISIONING_MODE_AUTO) {
> +		err =3D xe_sriov_pf_lockdown(xe);
> +		if (err)
> +			return err;
> +	}

[Severity: Low]
Does calling xe_sriov_pf_lockdown() here regress selecting auto mode when
the PF is already in auto mode with VFs enabled?

Previously, pf_change_mode() returned 0 early when mode matched
xe->sriov.pf.provision.mode.  Now xe_sriov_pf_lockdown() runs first and
returns -EBUSY whenever VFs are enabled, even though no mode change or VF
resource release is needed.

Arming lockdown inside pf_change_mode() after the mode check would keep
idempotent auto requests working while still preventing the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208100715.9677=
06-1-piotr.piorkowski@intel.com?part=3D6
