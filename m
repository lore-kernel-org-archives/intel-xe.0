Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33A0606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwX8MhQ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 878FC10E53C;
	Tue,  8 Dec 2026 10:26:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4ACD10E53C
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:26:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7F4DD40D88;
 Tue,  8 Dec 2026 10:26:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51CD01F0092B;
 Tue,  8 Dec 2026 10:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796725591;
 bh=eBBlVJDBpEAN1iQ1VrFTBhSD9LfG+M8hlfYz9g6Tpn8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OwX8MhQ5N65CnYj5aBj0Llc/ZmXEguDNI8PlQ5BgsFYH1WusZFjbBzhzHjb2ZtRUe
 ParoW2U3GlNz33HJioN72DAJkkcRhC8rCOQBgkq4bqHVqumGUfgeNBsdOEkuHT3t25
 v87LyBRi4EYFQa9B/3cOGBFnKV28iPFmWiQ6l+QNKWU1eAzB5sO99pa9Kj6VqBxNSy
 d5H7AdmZw+zqRddDppFGekzcInjkMB5PiTWJRvO8Uq7lFyZ48fDXNAa89Zv0WQ+z0E
 7DRLhxGgBKfOlI0/75sFf4Go1KF4TLe/7YdAFd5D9HGGMoIvudbWbP9RYU42DhayNH
 Vgl/SHPjf1cIg==
Message-ID: <sashiko-outbox-256187@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/12] drm/xe/pf: Allow to select VGPU profile using
 debugfs
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208100715.967706-12-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
 <20261208100715.967706-12-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:26:30 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: AB-BA deadlock in xe_pci_sriov_reconfigure() vs PCI
  removal
--

commit 864f0b85d8a80f953706d6d1ff32c727e07200df
Author: Michal Wajdeczko <michal.wajdeczko@intel.com>

drm/xe/pf: Allow to select VGPU profile using debugfs

This commit adds the sriov/provisioning_mode debugfs file to display the
available provisioning modes and VGPU profiles and allow switching between
them.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/x=
e/xe_sriov_pf_debugfs.c
> index f583501e48310..26a4b3d7b7723 100644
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
Can writing a profile name here cause an ABBA deadlock between
pdev->dev.mutex and pci_rescan_remove_lock during concurrent PCI device
removal?

xe_sriov_pf_reconfigure() calls xe_pci_sriov_reconfigure(), which acquires
&pdev->dev.mutex via device_trylock() and then blocks in
pci_lock_rescan_remove().  PCI device removal via sysfs remove takes these
locks in the opposite order:

CPU0                              CPU1
----                              ----
lock(&pdev->dev.mutex)
                                  lock(&pci_rescan_remove_lock)
lock(&pci_rescan_remove_lock)
                                  lock(&pdev->dev.mutex)

 *** DEADLOCK ***

CPU0: provisioning_mode_write() -> xe_sriov_pf_reconfigure() ->
      xe_pci_sriov_reconfigure()
CPU1: remove_store() -> pci_stop_and_remove_bus_device_locked() ->
      pci_stop_dev() -> device_release_driver() -> __device_driver_lock()

Both threads hang permanently while holding pci_rescan_remove_lock,
blocking all subsequent PCI rescan, removal, hotplug, and SR-IOV
operations system-wide.  Because dev->mutex is exempted from lockdep
validation, lockdep will not report this inversion.

Note that simply moving pci_lock_rescan_remove() before
device_trylock(&pdev->dev) would still deadlock against xe_pci_remove(),
which holds pci_rescan_remove_lock while debugfs_remove_recursive() waits
for provisioning_mode_write() to release debugfs_file_get().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208100715.9677=
06-1-piotr.piorkowski@intel.com?part=3D11
