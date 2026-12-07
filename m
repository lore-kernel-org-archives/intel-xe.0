Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152F8606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 11:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYYe6cNy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE24D10F247;
	Mon,  7 Dec 2026 11:19:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6156B10F247
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 11:19:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 013A340DFD;
 Mon,  7 Dec 2026 11:19:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C48351F0093B;
 Mon,  7 Dec 2026 11:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796642352;
 bh=wu+LYSQMMBa7PIqcSIgUNvveSiOQuhVtJhih3OZ1PD4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nYYe6cNywXXCtK0GgDy6RPfvkO947wAZDfwbTN0Qk5xXXRRBNNcNYAnJJSoke37w6
 4mk713CLBw9+GZh7KX6FVyYHgDFUBdccPbUk1CuZr/BbbJwtulNefvJwzNUu4MO1EC
 mCncYo9UUYxv+19nQWZpx6o4i1iE9/qaAn/oZHyCEPdi2uYMBJzBGW3a6VrLMEvwtW
 FZBoCE5MPowAtA4ZyBrEIc0rU00qBQ9FI1dHwvOx32tJJWikEYhMsVQzl+K4B4desd
 LdKP28RTqakf85VDnS24kuNklY2jYYvll15MB1QxZnBQ3VXZRnEkRqrZcFJO5Mv1Xa
 YkQyfY6Hfp/Wg==
Message-ID: <sashiko-outbox-253883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 06/12] drm/xe/pf: Reconfigure VFs using VGPU profile
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207104626.649886-7-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
 <20261207104626.649886-7-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:19:12 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe/pf: AB-BA deadlock between device_lock and
  pci_rescan_remove_lock
- [Medium] drm/xe/pf: race wiping VF provisioning during
  pf_enable_profile()
- [Medium] drm/xe/pf: failed pf_provision_profile() rollback can leave
  PROFILE mode set
- [Low] drm/xe/pf: mix of goto unwinding and scoped_guard() in
  reconfigure
--

commit 65cee45aae9d877ce6a8049db983f6886efcbcd6
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Reconfigure VFs using VGPU profile

This commit adds xe_pci_sriov_reconfigure() and pf_enable_profile() to
disable existing VFs, provision the PF and VFs from a named VGPU profile,
and re-enable the VFs, while holding the profile list against replacement.

> diff --git a/drivers/gpu/drm/xe/xe_pci_sriov.c b/drivers/gpu/drm/xe/xe_pc=
i_sriov.c
> index b0cfa6e46d8b1..661b00a552b60 100644
> --- a/drivers/gpu/drm/xe/xe_pci_sriov.c
> +++ b/drivers/gpu/drm/xe/xe_pci_sriov.c

[ ... ]

> @@ -221,6 +224,41 @@ static int pf_enable_vfs(struct xe_device *xe, int n=
um_vfs)
>  	return ret;
>  }
> =20
> +static int pf_enable_profile(struct xe_device *xe, const char *profile_n=
ame)
> +{
> +	int name_len =3D strchrnul(profile_name, '\n') - profile_name;
> +	int num_vfs, ret;
> +
> +	xe_sriov_dbg(xe, "enabling VGPU profile %.*s\n", name_len, profile_name=
);
> +
> +	ret =3D pf_enable_vfs_prepare(xe);
> +	if (ret < 0)
> +		goto failed;
> +
> +	ret =3D xe_sriov_pf_provision_profile(xe, profile_name);
> +	if (ret < 0)
> +		goto revert;

[Severity: Medium]
Can a failed xe_sriov_pf_provision_profile() leave provision.mode stuck in
XE_SRIOV_PROVISIONING_MODE_PROFILE with provision.profile still set?

xe_sriov_pf_provision_profile() switches to profile mode and sets
provision.profile before calling pf_provision_profile(), then discards the
return value of pf_change_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO, ...)
on error.

If pf_reset_provisioning() -> pf_reprovision_default() also fails to push
default PF KLVs to GuC, pf_change_mode() returns early without clearing
provision.mode or provision.profile, and the jump to revert here skips
xe_sriov_pf_unprovision_vfs().

Subsequent VF enabling via sriov_numvfs then skips auto-provisioning in
xe_sriov_pf_provision_vfs() and enables unprovisioned VFs.  Setting profile
mode and provision.profile only after pf_provision_profile() succeeds would
avoid leaving stale state on rollback.

> +	num_vfs =3D ret;
> +
> +	ret =3D pf_enable_vfs_commit(xe, num_vfs);

[Severity: Medium]
Can a concurrent debugfs mode change wipe VF provisioning while
pf_enable_vfs_commit() is enabling VFs?

xe_sriov_pf_provision_profile() switches to profile mode and releases
master_lock before pci_enable_sriov() runs.  Inside sriov_enable(),
iov->num_VFs stays 0 across msleep(100) and sriov_add_vfs() until the final
assignment, and pf_reset_provisioning() only checks xe_sriov_pf_num_vfs(xe)
without checking guard_vfs_enabling:

CPU0                                CPU1
pf_enable_profile()
  xe_sriov_pf_provision_profile()
    set profile mode
    pf_provision_profile()
  pf_enable_vfs_commit()
    pci_enable_sriov()
      sriov_enable()
        msleep(100) (num_VFs =3D=3D 0)
                                    xe_sriov_pf_restore_auto_provisioning()
                                      pf_change_mode(auto)
                                        pf_reset_provisioning()
                                          xe_sriov_pf_num_vfs() =3D=3D 0
                                          pf_unprovision_all_vfs() <-- wipes
        iov->num_VFs =3D nr_virtfn

This leaves the newly enabled VFs unprovisioned while pf_enable_profile()
returns 0.  A concurrent switch to custom mode in the same window also
causes the unprovision error path to skip releasing VF resources if
pf_enable_vfs_commit() fails.

[ ... ]

> +int xe_pci_sriov_reconfigure(struct pci_dev *pdev, const char *profile_n=
ame)
> +{
> +	struct xe_device *xe =3D pdev_to_xe_device(pdev);

[ ... ]

> +	if (!device_trylock(&pdev->dev)) {
> +		xe_sriov_pf_profiles_release(xe);
> +		usleep_range(5000, 10000);
> +		return restart_syscall();
> +	}
> +
> +	if (pci_vfs_assigned(pdev)) {
> +		err =3D -EBUSY;
> +		goto out;
> +	}
> +
> +	pci_lock_rescan_remove();

[Severity: High]
Does acquiring device_lock(&pdev->dev) before pci_lock_rescan_remove()
cause an ABBA deadlock with PCI device removal and hot-unplug?

PCI removal paths take pci_rescan_remove_lock first and then acquire
&pdev->dev.mutex in device_release_driver():

CPU0                              CPU1
----                              ----
lock(&pdev->dev.mutex)
                                  lock(&pci_rescan_remove_lock)
lock(&pci_rescan_remove_lock)
                                  lock(&pdev->dev.mutex)

 *** DEADLOCK ***

CPU0: xe_pci_sriov_reconfigure() -> device_trylock() ->
      pci_lock_rescan_remove()
CPU1: pci_stop_and_remove_bus_device_locked() -> pci_lock_rescan_remove()
      -> pci_stop_dev() -> device_release_driver() -> device_lock()

When VFs are enabled, pf_link_vfs() links each VF as a consumer of the PF,
so __device_release_driver() drops and re-acquires &pdev->dev.mutex around
device_links_unbind_consumers() while holding pci_rescan_remove_lock.  Both
threads then hang forever, wedging all PCI hotplug and rescan host-wide.

Lockdep hides this because device_initialize() disables validation on
&dev->mutex.  A blocking pci_lock_rescan_remove() before device_trylock()
would still deadlock with attribute removal on unbind, so non-blocking
acquisition in pci_rescan_remove_lock -> device_lock order is needed.

> +	scoped_guard(xe_pm_runtime, xe) {
> +		err =3D pf_disable_vfs(xe);
> +		if (err)
> +			break;
> +		err =3D pf_enable_profile(xe, profile_name);
> +	}
> +	pci_unlock_rescan_remove();
> +
> +out:
> +	device_unlock(&pdev->dev);
> +	xe_sriov_pf_profiles_release(xe);
> +	return err;
> +}

[Severity: Low]
This isn't a bug, but xe_pci_sriov_reconfigure() mixes goto-based unwinding
(goto out) with scoped_guard(xe_pm_runtime, xe).  Replacing the single
goto out with an if/else branch would keep the function consistent with the
Cleanup API conventions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104626.6498=
86-1-piotr.piorkowski@intel.com?part=3D6
