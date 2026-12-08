Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146A4606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 21:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PU4iOHlM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CD86A10E7E1;
	Tue,  8 Dec 2026 21:06:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF13410FE2C
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 21:06:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E21B9612B8;
 Tue,  8 Dec 2026 21:06:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838D61F00936;
 Tue,  8 Dec 2026 21:06:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796763961;
 bh=inebgAUYtN8DUiVppQ6dbr8wT+FFUC0LNP+vrXdcRD0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PU4iOHlM8gWPEXawZ652OYl4t0y5Hdw5cr8YD8IlExNXJo5GqORDCFhAsH+ILko9A
 lfjpx+147VYXE/zGzd22zkYjcdoRTml0UA7/s6/1PqD+5VGgDjRHF5nXXO3vHD/tVj
 pNAk0CmM6pGA94bJdhbplrGp5T+Pm2S7cLb4DkKsGCX3/QWOd4FqhNrCBIqsjop748
 FfDeb4YlellzfJcgLTWS6BI70nFopls7mPuGi8uytGZIKf2aOAV0HOYsFuMEjJrzd2
 APo3A0aWQ3OJEPLGgARpBNr44xQqwjDFvU9DUiPzDqlHQ2+iz4LnAmQhpVrDjD1/MJ
 v8pucDnKzuwJg==
Message-ID: <sashiko-outbox-257473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/xe: Work around media 52-bit limitation on CRI
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261208203850.236315-6-stuart.summers@intel.com>
References: <20261208203850.236315-4-stuart.summers@intel.com>
 <20261208203850.236315-6-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:06:01 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/xe: device_iommu_iova_backed() misclassifies non-DMA
  IOMMU domains
- [Medium] drm/xe: xe_sysctrl_media_probe() skips media ATS disable for
  SR-IOV VFs
- [Medium] drm/xe: sticky media defeature in xe_sysctrl_media_probe()
  breaks CRI reload
- [Medium] drm/xe: xe_sysctrl_media_resume() skips media disable on
  power-loss resume
- [Low] drm/xe: xe_sysctrl_media_probe() misassumes native read_gmdid()
  skips media
- [Low] drm/xe: cri_media_addressable() assumes x86-specific
  iomem_resource.end
--

commit 5bd4271004b2a026cf26dd7b645f84da2a66ecd7
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Work around media 52-bit limitation on CRI

This commit works around the 46-bit GPA limitation in CRI media by
disabling media by default, clamping the DMA mask to 46 bits when media
is enabled, and adding System Controller mailbox commands to defeature
media or media ATS.

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 0fca25b653c40..2e0e1e1584058 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -802,6 +805,55 @@ static int xe_probe_info_early(struct xe_device *xe,
>  	return 0;
>  }
> =20
> +/*
> + * Number of address bits media is able to reach on CRI, where it has no
> + * address translation of its own.
> + */
> +#define XE_CRI_MEDIA_ADDR_BITS	46
> +
> +static bool device_iommu_iova_backed(struct device *dev)
> +{
> +	struct iommu_domain *domain =3D iommu_get_domain_for_dev(dev);
> +
> +	return domain && domain->type !=3D IOMMU_DOMAIN_IDENTITY;
> +}

[Severity: Medium]
Can device_iommu_iova_backed() misclassify devices that are not using
the dma-iommu IOVA allocator?

Checking domain->type !=3D IOMMU_DOMAIN_IDENTITY returns true for
non-DMA-API domains (such as IOMMU_DOMAIN_PLATFORM or
IOMMU_DOMAIN_UNMANAGED), when CONFIG_IOMMU_DMA is disabled, and after
iommu_setup_dma_ops() fails iommu_dma_init_domain() and falls back to
direct DMA while leaving group->domain attached.  In those cases
cri_media_addressable() skips the 46-bit host physical address and SME
checks even though DMA addresses are not bounded by an IOVA allocator.

Could this use use_dma_iommu(dev) from include/linux/iommu-dma.h
instead?

> +static bool cri_media_addressable(struct xe_device *xe)
> +{
> +	u64 host_max_addr =3D iomem_resource.end;
> +
> +	if (device_iommu_iova_backed(xe->drm.dev))
> +		return true;
> +
> +	/*
> +	 * With SME, DMA addresses carry the encryption bit, which sits above
> +	 * the CPU physical address width.
> +	 */
> +	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT)) {
> +		drm_info(&xe->drm,
> +			 "IOMMU is not translating device DMA and host memory encryption is a=
ctive, media is limited to %u bits\n",
> +			 XE_CRI_MEDIA_ADDR_BITS);
> +		return false;
> +	}
> +
> +	if (host_max_addr <=3D DMA_BIT_MASK(XE_CRI_MEDIA_ADDR_BITS))
> +		return true;
> +
> +	drm_info(&xe->drm,
> +		 "IOMMU is not translating device DMA and the host can produce %u bit =
physical addresses, media is limited to %u\n",
> +		 fls64(host_max_addr), XE_CRI_MEDIA_ADDR_BITS);
> +
> +	return false;
> +}

[Severity: Low]
Is iomem_resource.end reliable as the CPU physical address width on
non-x86 hosts?

DRM_XE is not restricted to x86, and architectures such as arm64, riscv,
and powerpc leave iomem_resource.end at its default -1 (~0ULL).  On
those hosts without IOMMU translation, cri_media_addressable() always
rejects media even if the physical address space fits in 46 bits, and
logs a misleading 64-bit physical address width.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysc=
trl.c
> index d362e8156fca2..bd2e15efcc4c0 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c

[ ... ]

> +/* Check whether the ATS Enable bit is set in the PCI ATS Control regist=
er */
> +static bool sysctrl_ats_enabled(struct xe_device *xe)
> +{
> +	struct pci_dev *pdev =3D to_pci_dev(xe->drm.dev);
> +	int ats_cap;
> +	u16 ctrl;
> +
> +	ats_cap =3D pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_ATS);
> +	if (!ats_cap)
> +		return false;
> +
> +	if (pci_read_config_word(pdev, ats_cap + PCI_ATS_CTRL, &ctrl))
> +		return false;
> +
> +	return ctrl & PCI_ATS_CTRL_ENABLE;
> +}

[Severity: Medium]
Does checking PCI_ATS_CTRL_ENABLE on the PF miss SR-IOV VFs that enable
ATS later?

When the PF uses an identity IOMMU domain (for example iommu=3Dpt under
Intel VT-d legacy mode), intel_iommu_probe_device() calls
pci_prepare_ats() on the PF, which sets ats_stu while leaving
PCI_ATS_CTRL_ENABLE clear.  xe_sysctrl_media_probe() and
xe_sysctrl_media_resume() then skip
XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE.

When SR-IOV VFs are later attached to translating IOMMU domains,
pci_enable_ats() enables ATS on the VF because it only checks
pci_physfn(dev)->ats_stu.  Since xe_info_init() clears has_sysctrl on
VFs, VFs cannot issue the defeature command themselves and run with
media address translation still active, exposing VF media workloads to
ATS translation errors and media GuC load failures.

[ ... ]

> +int xe_sysctrl_media_resume(struct xe_device *xe, bool reset)
> +{
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return 0;
> +
> +	if (!xe_device_media_allowed(xe)) {
> +		/* Failure only costs power, so don't fail the reset over it */
> +		if (reset)
> +			sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE);
> +		return 0;
> +	}
> +
> +	if (!xe->info.media_verx100 || !sysctrl_ats_enabled(xe))
> +		return 0;
> +
> +	return sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_=
DISABLE);
> +}

[Severity: Medium]
As reported by Rodrigo Vivi on v1 [1], can skipping
XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE when reset is false leave media
powered on after S4 hibernation, S3 suspend, or runtime D3cold?

Only xe_pci_reset_done() passes flr=3Dtrue to xe_device_resume(); S4
hibernation restore (xe_pm_ops.restore -> xe_device_resume(xe, false)),
S3 resume, and xe_pm_runtime_resume() all pass reset=3Dfalse.  Volatile
defeature state that does not survive a secondary bus reset will be lost
across a full S4 power-off and cold boot (or PCIe D3cold PERST#),
defeating the power-saving half of the workaround on the default CRI
configuration.

Since XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE is already safe to re-send
after an FLR, could it be sent unconditionally here when
!xe_device_media_allowed(xe)?

[ ... ]

> +void xe_sysctrl_media_probe(struct xe_device *xe)
> +{
> +	bool media_allowed =3D xe_device_media_allowed(xe);
> +	int ret;
> +
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	/*
> +	 * The media GMD_ID is not read when media is not allowed, so
> +	 * media_verx100 only tells whether media is fused off when it is.
> +	 */
> +	if (media_allowed && !xe->info.media_verx100)
> +		return;

[Severity: Low]
Does this comment and check match read_gmdid() on native/PF devices?

xe_sysctrl_media_probe() only runs on native/PF because xe_info_init()
clears has_sysctrl on VFs.  In drivers/gpu/drm/xe/xe_pci.c:read_gmdid(),
the !xe_device_media_allowed(xe) guard is only inside the
IS_SRIOV_VF(xe) branch; native/PF still reads GMD_ID +
MEDIA_GT_GSI_OFFSET unconditionally.

As a result, gating !xe->info.media_verx100 on media_allowed sends
XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE even on SKUs with fused-off media.
Conversely, if the intent is to avoid touching defeatured/powered-down
media on reload, native read_gmdid() still performs that MMIO read and
can trigger an unknown media version error in handle_gmdid().

[ ... ]

> +	ret =3D sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_DIS=
ABLE);
> +	if (ret)
> +		xe->sc.has_media_feature_disable =3D false;
> +	else
> +		xe_dbg(xe, "sysctrl: media defeatured\n");

[Severity: Medium]
As reported by Rodrigo Vivi on v1 [1], does sending sticky
XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE by default break reloading xe with
enable_media=3D1 or rebinding via configfs with media enabled?

Neither xe_pci_remove() nor xe_driver_flr_fini() issues a secondary bus
reset, and there is no re-enable command.  On reload with enable_media=3D1
without a manual SBR, if media GMD_ID still reports a version on
defeatured hardware, xe_gt_init_early() fails probe of the entire GPU in
XE_FW_GT forcewake before xe_sysctrl_media_probe() runs; if read_gmdid()
returns 0, probe silently skips allocating tile->media_gt with no
warning or SBR hint (and neither enable_media nor gt_types_allowed
documents the SBR requirement).

In addition, xe_info_init_early() clamps xe->info.dma_mask_size to 46
bits before xe_probe_info() discovers whether media is present, fused
off, defeatured, or unavailable from the PF on an SR-IOV VF, even though
xe_set_dma_info() does not consume dma_mask_size until
xe_device_probe().  That leaves the device restricted to a 46-bit DMA
mask even when no media GT exists.

[1] https://lore.kernel.org/r/axLSDIQjgXhLMb79@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208203850.2363=
15-4-stuart.summers@intel.com?part=3D2
