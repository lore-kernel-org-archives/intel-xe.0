Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57091606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 20:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ujk6hlZU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 212A910EDBC;
	Tue, 15 Dec 2026 20:19:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3807810EDBA
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 20:19:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E90E142447;
 Tue, 15 Dec 2026 20:19:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA00D1F00936;
 Tue, 15 Dec 2026 20:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797365990;
 bh=d3CVt/SFieLQbKgDQgqyW+S09Q5mfEMRQs5s1GfobaA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ujk6hlZU+0XKGb1Qz0t3jb3DOccVYiOux19mAnWjHezaWv/tb7BBWcUN90Oey855C
 yZ6YTfLPB1wuPLZOqNCIt/4scAXEYTBdZvQp93h9ITRflrSSzvDgv2VRpXtdIfa22z
 3gfhnjwxtXlttmS8jKv3/rOmyU9oIgFSADmxvI2vt03zSvyMqW+qu+EB9WjiQD7Tv8
 fRxH34KitDjWMgjF1cMMzMEB3wEYKaAIZGKX4czikWt2LA5Gzgpm2hqoGdwtUBb88Z
 NjcgIyy+HQmIFJ0JuAuzsWtAkqLphTuYu2AfqdXl3Z3TELdIhP4pydORvmxoGhGsoU
 b/Coo6xEm8QhA==
Message-ID: <sashiko-outbox-271437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/xe: Work around media 52-bit limitation on CRI
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261215195855.43321-6-stuart.summers@intel.com>
References: <20261215195855.43321-4-stuart.summers@intel.com>
 <20261215195855.43321-6-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 20:19:50 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/xe: P2P DMA-BUF imports bypass 46-bit DMA mask on CRI
- [Medium] drm/xe: read_gmdid() VF media fallback runs noisy GuC
  bootstrap retries
- [Low] drm/xe: Fixes trailer targets CRI platform add instead of
  force_probe drop
- [Low] drm/xe: devm_add_action_or_reset() prematurely runs
  sysctrl_media_restore()
--

commit 7892e0726268bbb96f1e4006bfadecb837d7caa4
Author: Stuart Summers <stuart.summers@intel.com>

> drm/xe: Work around media 52-bit limitation on CRI
>
> CRI media only supports 46-bit GPA. With the IOMMU handing out IOVAs
> above 46 bits this shows up as ATS translation errors and a media
> GuC load failure.
>
> The workaround for this is broken into a couple of parts:
> 1) Media is now disabled by default on CRI. It can be enabled by
>    listing it in the gt_types_allowed configfs attribute.
> 2) When media is enabled, implement certain workarounds to
>    ensure compute performance remains optimal and media accesses
>    do not result in the above mentioned translation errors.
>
> The first part of the workaround means for the customers who are
> not interested in using media, they can retain the full 52-bit GPA
> range for a broader PCIe installation without worrying about any
> specific limitation to support the media workloads on this device.
>
> Additionally, to ensure power is not consumed by media in this
> configuration, a new interface is added between the KMD and the GFSP
> firmware to bring media down into a low power state.
>
> The second part of the workaround again is broken down into a few
> parts:
> 1) The whole device is restricted to 46-bit GPA.
> 2) Disable address translation in the media block alone to allow
>    faster translation for compute workloads with PCIe level address
>    translation enabled while ensuring host accesses beyond 46-bits
>    (e.g. coming from another 52-bit supporting device) are still
>    limited to 46-bits for the CRI media.
>
> Media needs every device DMA address to stay within 46 bits. With the
> IOMMU translating device DMA that is guaranteed by the IOVA allocator
> honoring the clamped mask. Without it, DMA addresses are host physical
> addresses, so media stays enabled only when the end of the host
> physical address space (iomem_resource.end) fits in 46 bits. This is
> the CPU physical address width rather than the extent of RAM, since
> MMIO and hot-added memory can sit above it. Host memory encryption
> (SME) adds the C-bit above that width to DMA addresses, so disable
> media in that case too.
>
> In order to disable address translation for media, a certain register
> programming which is not accessible from the host must be engaged. To
> facilitate this, an additional new interface is added between the KMD
> and the GFSP firmware to do this programming.
>
> A VF makes its own media decision but cannot see the PF's, so it may
> want media the PF has not brought up. The media GuC then never replies
> to the VF bootstrap, so treat that as media being absent and continue
> without it rather than failing probe.
>
> Wa_22023247043
>
> Fixes: 5e0de2dfbc1b ("drm/xe/cri: Add CRI platform definition")
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>

[Severity: Low]
As reported by Matt Roper on v1 [1], should this Fixes: tag target commit
0305271b007d ("drm/xe/cri: Drop force_probe requirement") instead?

Commit 5e0de2dfbc1b ("drm/xe/cri: Add CRI platform definition") kept CRI
behind require_force_probe and predates 5ea3f0dc8f9d ("drm/xe/xe_sysctrl:
Add System Controller initialization support"), so targeting it points
backports at kernels where xe_sysctrl does not exist:

  Fixes: 0305271b007d ("drm/xe/cri: Drop force_probe requirement")

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 1c1832f62e598..1b1c354e5bfad 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -673,8 +677,24 @@ static int read_gmdid(struct xe_device *xe, enum xe_=
gmdid_type type, u32 *ver, u
>  		xe_guc_comm_init_early(&gt->uc.guc);
> =20
>  		err =3D xe_gt_sriov_vf_bootstrap(gt);
> -		if (err)
> +		if (err) {
> +			/*
> +			 * The PF may have disabled media independently of this
> +			 * VF's own decision, leaving no media GuC to talk to.
> +			 * That only shows up as no reply at all; any other
> +			 * error means a GuC answered and is a real failure.
> +			 */
> +			if (type =3D=3D GMDID_MEDIA &&
> +			    (err =3D=3D -ETIMEDOUT || err =3D=3D -ENOLINK)) {
> +				drm_info(&xe->drm,
> +					 "media not available from PF (%pe), continuing without media\n",
> +					 ERR_PTR(err));
> +				xe->info.media_allowed =3D false;
> +				*ver =3D *revid =3D 0;
> +				return 0;
> +			}
>  			return err;
> +		}

[Severity: Medium]
Can turning -ETIMEDOUT and -ENOLINK into a normal fallback cause long probe
stalls and spurious error telemetry when the PF disables media?

xe_gt_sriov_vf_bootstrap() calls vf_reset_guc_state(), retrying up to 10
times on -ETIMEDOUT (>=3D 500 ms), or sleeping across FLR retries in
xe_guc_mmio_send_recv() (>=3D 662 ms) before returning -ENOLINK.  Because
sriov_add_vfs() probes VFs sequentially, this scales linearly with num_vfs.

Each failing attempt also calls xe_log_err(gt, GUC, ...), emitting up to 11
error lines and 10 SIGID=3D104 (XE_SIGID_RUNTIME_FW) entries.  On CRI, where
vf_update_device_info() leaves has_driver_cper set, this also emits up to 10
spurious CPER_SEV_RECOVERABLE records during a healthy probe.

Using a quiet single-attempt probe for optional GMDID_MEDIA detection would
avoid both the retry stall and the spurious fault telemetry.

[ ... ]

> @@ -788,6 +808,53 @@ static int xe_probe_info_early(struct xe_device *xe,
>  	return 0;
>  }
> =20
> +/*
> + * Number of address bits media is able to reach on CRI, where it has no
> + * address translation of its own.
> + */
> +#define XE_CRI_MEDIA_ADDR_BITS	46
> +
> +/*
> + * Decide whether media can be used on CRI.  Media there cannot translate
> + * addresses, so it is only usable if device DMA is guaranteed to stay w=
ithin
> + * XE_CRI_MEDIA_ADDR_BITS.  dma-iommu guarantees that by allocating IOVAs
> + * below the device dma mask.  Without it, DMA addresses are host physic=
al
> + * addresses, so media is only usable when the host cannot produce an ad=
dress
> + * wider than media can reach.
> + */
> +static bool cri_media_addressable(struct xe_device *xe)
> +{
> +	/*
> +	 * iomem_resource.end is only narrowed to the CPU physical address
> +	 * width on x86, so without the IOMMU, media is disabled elsewhere
> +	 * (e.g. arm64).
> +	 */
> +	u64 host_max_addr =3D iomem_resource.end;
> +
> +	if (use_dma_iommu(xe->drm.dev))
> +		return true;

[Severity: Medium]
Does returning true whenever use_dma_iommu() is set overlook peer-to-peer
DMA-BUF imports that bypass IOMMU IOVA allocation?

xe_dma_buf_attach_ops unconditionally sets .allow_peer2peer =3D true.  When=
 a
peer behind the same PCIe switch is mapped via PCI_P2PDMA_MAP_BUS_ADDR in
iommu_dma_map_sg() or dma_buf_phys_vec_to_sgt(), raw PCIe bus addresses are
used without IOVA allocation or dma_mask checks.

xe_bo_move_dmabuf() stores that scatterlist directly and
xe_pt_stage_bind_entry() programs the addresses verbatim into GPU PTEs.  If
a peer BAR sits above 46 bits, CRI media truncates the upper bits, causing
translation faults or aliasing onto a lower 46-bit PCIe bus address.

Disallowing peer2peer imports or validating scatterlist DMA addresses
against xe->info.dma_mask_size when CRI media is active would preserve the
46-bit invariant.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysc=
trl.c
> index d362e8156fca2..809995b85252a 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c

[ ... ]

> +	/*
> +	 * Media disable survives a driver unbind, so only request it once the
> +	 * restore is in place.  On any failure, continue without sending media
> +	 * requests again.
> +	 */
> +	ret =3D devm_add_action_or_reset(xe->drm.dev, sysctrl_media_fini, xe);
> +	if (ret) {
> +		xe_err(xe, "sysctrl: failed to register media restore: %pe\n",
> +		       ERR_PTR(ret));
> +		xe->sc.has_media_feature_disable =3D false;
> +	} else if (sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_=
DISABLE)) {
> +		xe->sc.has_media_feature_disable =3D false;
> +	} else {
> +		xe_dbg(xe, "sysctrl: media defeatured\n");
> +	}

[Severity: Low]
Can devm_add_action_or_reset() send an unsolicited media defeature command
when devres allocation fails?

Because devm_add_action_or_reset() runs sysctrl_media_fini() immediately on
-ENOMEM before has_media_feature_disable is cleared, sysctrl_media_restore()
sees media_allowed =3D=3D false (the CRI default) and sends
XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE even though media was never disabled.

Using devm_add_action() instead avoids running the restore action before
XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE has been sent.

[1] https://lore.kernel.org/r/20261210232410.GY6134@mdroper-desk1

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215195855.4332=
1-4-stuart.summers@intel.com?part=3D2
