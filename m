Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86367606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 11:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIubpcPa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E08210E3EA;
	Mon,  7 Dec 2026 11:13:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7734610E3EA
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 11:13:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4040940A8C;
 Mon,  7 Dec 2026 11:13:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1511C1F00936;
 Mon,  7 Dec 2026 11:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796641992;
 bh=JZeWj2e1LUT7FvJJijxplsavyJr7xKTlyFJ+7N1AFIk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OIubpcPaTA3viIrdWM55mbfH0rF9ztzpYRLAgBENeOOvDzF8dw8CRPuRAcZlogZwC
 euRKjSvMlR3NHVmV2fckkMrP5HZDVHgeqT5pj2eebhdxZSi7huCJ/AUO8JDjvZb9hl
 Rf4bgapDmypMbF5zEAec2K9rrkOaX+4n6gRpdFrZ1wQvHv9OjBmJ0apRG4jmGknlmW
 S7G48LCRNjpQXef9Qpy43pfMuCIVmHY0yk/yRABDvWJmg+Rkb2qT3TLT5M0tXubMWR
 u0rWWg1hFY+CpSoqI4h5ridnzJVQCUsfIfBSZIu4VuuHTLyk74mfsWO3myU4ElEjqA
 FA+Vtb5gQid9g==
Message-ID: <sashiko-outbox-253870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 11/12] drm/xe/pf: Allow to select VGPU profile using
 debugfs
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207104626.649886-12-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
 <20261207104626.649886-12-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:13:11 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: AB-BA deadlock in xe_pci_sriov_reconfigure() vs PCI
  removal
- [Medium] drm/xe/pf: xe_sriov_pf_provision_profile() can leave PROFILE
  mode stuck
--

commit 794add12f08359fb1543790e0178b4814a1c56ae
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Allow to select VGPU profile using debugfs

This commit adds the sriov/provisioning_mode debugfs file so userspace can
inspect the active provisioning mode and switch between auto, custom, or a
named VGPU profile.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/x=
e/xe_sriov_pf_debugfs.c
> index 1d59b5826b0ea..43bf7598c30a0 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c

[ ... ]

> +static ssize_t provisioning_mode_write(struct file *file, const char __u=
ser *userbuf,
> +				       size_t count, loff_t *ppos)
> +{

[ ... ]

> +	if (sysfs_streq("", buf))
> +		ret =3D -EINVAL;
> +	else if (sysfs_streq("auto", buf))
> +		ret =3D xe_sriov_pf_provision_set_mode(xe, XE_SRIOV_PROVISIONING_MODE_=
AUTO);
> +	else if (sysfs_streq("custom", buf))
> +		ret =3D xe_sriov_pf_provision_set_custom_mode(xe);
> +	else
> +		ret =3D xe_sriov_pf_reconfigure(xe, buf);

[Severity: Medium]
Can calling xe_sriov_pf_reconfigure() here cause an ABBA deadlock with
concurrent PCI device removal?

xe_pci_sriov_reconfigure() acquires pdev->dev.mutex via device_trylock()
and then blocks on pci_lock_rescan_remove().  PCI removal takes those two
locks in the opposite order:

CPU0                              CPU1
----                              ----
lock(&pdev->dev.mutex)
                                  lock(&pci_rescan_remove_lock)
lock(&pci_rescan_remove_lock)
                                  lock(&pdev->dev.mutex)

 *** DEADLOCK ***

CPU0: provisioning_mode_write() -> xe_pci_sriov_reconfigure()
CPU1: remove_store() -> pci_stop_and_remove_bus_device_locked() ->
      pci_stop_dev() -> device_release_driver()

Both threads hang permanently while holding the global
pci_rescan_remove_lock, blocking all subsequent PCI hotplug, rescan, and
removal operations system-wide.

Moving blocking pci_lock_rescan_remove() before device_trylock() would
still deadlock with xe_pci_remove(), which waits for debugfs_file_get()
under pci_rescan_remove_lock.  Trylocking both in pci_rescan_remove_lock
-> pdev->dev.mutex order with restart, or deferring work, avoids this.

[Severity: Medium]
Can a failed xe_sriov_pf_reconfigure() leave provision.mode stuck in
XE_SRIOV_PROVISIONING_MODE_PROFILE with a stale provision.profile pointer?

xe_sriov_pf_provision_profile() updates provision.mode and
provision.profile before pf_provision_profile() runs, then ignores the
return value of the rollback pf_change_mode() call:

drivers/gpu/drm/xe/xe_sriov_pf_provision.c:xe_sriov_pf_provision_profile() {
    ...
	ret =3D pf_change_mode(xe, XE_SRIOV_PROVISIONING_MODE_PROFILE, __builtin_r=
eturn_address(0));
	if (ret)
		return ret;
	xe->sriov.pf.provision.profile =3D profile;

	ret =3D pf_provision_profile(xe, profile);
	if (ret < 0)
		/* don't leave partially applied profile, VFs are still disabled */
		pf_change_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO, __builtin_return_addr=
ess(0));
    ...
}

When rolling back to auto mode, pf_change_mode() returns early if
pf_reset_provisioning() fails, without clearing provision.mode or
provision.profile.  If a GuC H2G error breaks both calls,
pf_enable_profile() also skips xe_sriov_pf_unprovision_vfs().

This leaves the failed profile reported as active with zero VFs enabled,
keeps pf_profiles_in_use() true (blocking profiles_import with -EBUSY),
and makes later sriov_numvfs writes skip auto-provisioning.

Updating provision.mode and provision.profile only after
pf_provision_profile() succeeds, or clearing them unconditionally on
failure, would prevent this stuck state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207104626.6498=
86-1-piotr.piorkowski@intel.com?part=3D11
