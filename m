Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBD1606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 07:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RH3sVT6+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 10A2A11224C;
	Wed, 16 Dec 2026 07:00:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B97EE11224C
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 07:00:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 71CB1419F3;
 Wed, 16 Dec 2026 07:00:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425B11F01562;
 Wed, 16 Dec 2026 07:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797404411;
 bh=7F0xKxjS+e5wVBfqyx77jdVIlKltHV47rixmJT9F6fY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=RH3sVT6+0i4bub36Sj6QVeWWtams14VCzx2Hyj1kxUFCAaphCjUFWRPuMbvzWmwct
 4LmZofXNb2awlarznFMMP4XI6P/HunRZfWqu8JS0QSSwxHhCq0zsZ72zF45xWl7/sK
 7iQ5NvGvnN7Wa9CoBdHt+H/2VVJA3aDCe7t1347bv33309qk6cJvpFG94P196eq2Bx
 E2XRx1dekpiQX0aOWeAdtOcT6TEYfu38ZUllyEAS2279am+Geh7wgg16P76KlJ6DfD
 wsiBtPuLWe9qvWoO8rGnf6Yjy6OMT8RYSHpjIyPfFvLziIZpHtjW8v8gUSDwhXWSHx
 Bwce0ZRoC+gGg==
Message-ID: <sashiko-outbox-272350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe/ras: Use firmware RAS config to downgrade USP
 AER uncorrectable internal error
To: "Riana Tauro" <riana.tauro@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216064452.2313944-2-riana.tauro@intel.com>
References: <20261216064452.2313944-2-riana.tauro@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:00:10 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/xe/ras: dropping direct USP AER setup breaks older
  firmware
- [Medium] drm/xe/ras: ras_usp_aer_init() skips FW config when USP is
  hidden
- [Medium] drm/xe/ras: removing pci_save_state(usp) leaves saved AER
  state stale
- [Medium] drm/xe: firmware USP AER config not re-applied after D3cold
  or S3/S4 resume
--

commit 6766cc7b67f8382932b87f9311a6019833c43700
Author: Riana Tauro <riana.tauro@intel.com>

drm/xe/ras: Use firmware RAS config to downgrade USP AER uncorrectable inte=
rnal error

This commit adds support for the firmware RAS configuration mailbox
command and switches ras_usp_aer_init() from writing USP AER registers
directly to requesting the downgrade and unmask through firmware.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index a5c9879ad9c49..2ffb6c109dbde 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -496,49 +496,78 @@ static void get_offline_list(struct xe_device *xe)
[ ... ]
>  static void ras_usp_aer_init(struct xe_device *xe)
>  {
>  	struct pci_dev *pdev =3D to_pci_dev(xe->drm.dev);
> +	enum xe_ras_config config;
>  	struct pci_dev *usp;
> -	u16 aer_cap;
> -	u32 status;
> +	int ret;
> =20
>  	usp =3D xe_pci_get_usp_dev(pdev);
>  	if (!usp)
>  		return;

[Severity: Medium]
Should ras_usp_aer_init() still return early when xe_pci_get_usp_dev()
returns NULL?

With register programming moved to firmware via ras_config(), usp is only
used for the trailing dev_dbg().  In VFIO PF passthrough topologies where
the GPU endpoint is exposed without the card's internal PCIe switch ports,
has_sysctrl remains enabled (only IS_SRIOV_VF() clears it), so this check
skips the firmware command and leaves USP AER uncorrectable internal errors
fatal and masked even though firmware can configure the USP directly.  If
two unrelated virtual bridges sit above pdev, dev_dbg(&usp->dev, ...) also
logs against the wrong device instead of using xe_dbg(xe, ...).

[ ... ]

> -	/* Downgrade Uncorrectable Internal Error to non-fatal */
> -	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_SEVER, PCI_=
ERR_UNC_INTN, 0);
> +	/* Downgrade and unmask AER uncorrectable internal non-fatal errors of =
USP */
> +	ret =3D ras_config(xe, config, XE_RAS_CONFIG_ACTION_SET);
> +	if (ret)
> +		return;

[Severity: Medium]
Does dropping the direct PCI config space writes break compatibility with
older System Controller firmware?

On platforms with has_sysctrl enabled without require_force_probe, older
firmware that does not implement XE_SYSCTRL_CMD_RAS_CONFIG (0x0E) causes
xe_sysctrl_send_command() to return -EIO (or ras_status_to_errno() to
return -EOPNOTSUPP).  Without falling back to the native USP PCI config
writes, ras_usp_aer_init() aborts and leaves the uncorrectable internal
error bit fatal and masked, so a subsequent error triggers a PCIe
Secondary Bus Reset instead of driver containment and recovery.

> =20
> -	/* Unmask Uncorrectable Internal Error */
> -	pci_clear_and_set_config_dword(usp, aer_cap + PCI_ERR_UNCOR_MASK, PCI_E=
RR_UNC_INTN, 0);
> +	/* Read the configuration */
> +	ret =3D ras_config(xe, config, XE_RAS_CONFIG_ACTION_GET);
> +	if (ret)
> +		return;

[Severity: Medium]
Does XE_RAS_CONFIG_USP_AER_UNCOR_INTERNAL_NONFATAL need to be re-applied
after D3cold or S3/S4 resume?

ras_usp_aer_init() is only called once during probe from xe_ras_init().
Both xe_pm_runtime_resume() and xe_device_resume() call
xe_sysctrl_pm_resume() and reload Ocode firmware after power loss, but
neither re-issues ras_config().  When the OS lacks native AER control,
pci_restore_aer_state() cannot restore firmware-owned AER registers, so
unless firmware persists this setting across power loss, the USP reverts to
its fatal and masked default after resume.

> =20
> -	pci_save_state(usp);

[Severity: Medium]
Does removing pci_save_state(usp) leave the PCI core's saved AER state
stale?

pci_bus_add_device() and pcie_portdrv_probe() save the power-on AER
defaults (PCI_ERR_UNC_INTN fatal and masked) before xe probes.  During
PCIe slot-reset error recovery, pcie_portdrv_slot_reset() calls
pci_restore_state(usp) -> pci_restore_aer_state(usp), which writes those
cached PCI_ERR_UNCOR_MASK and PCI_ERR_UNCOR_SEVER values back without
checking pcie_aer_is_native(), reverting the firmware-applied downgrade.
Keeping pci_save_state(usp) when usp is non-NULL only reads PCI config
space and keeps the saved state synchronized.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216064452.2313=
944-2-riana.tauro@intel.com?part=3D1
