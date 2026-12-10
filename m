Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA70606A325
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 18:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gD6AltNl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3807E10ED8E;
	Thu, 10 Dec 2026 18:33:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B120F10ED8E
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 18:33:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0CF92612EF;
 Thu, 10 Dec 2026 18:33:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B2E1F0092B;
 Thu, 10 Dec 2026 18:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796927614;
 bh=lApi6HydPN4zkxQDYIcpdpuXh+CmIH4RpL8vd27KWaI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gD6AltNlrk5Fh1EPG14dMIk4eCrFmedRUbFpSGmov8tudJd9BWtA9j3igWnUFMWYt
 KwzhHUr6ioxWemU4NzTq2FPCOvgOHFJlVR7S6LWVqmACAE87byBhcwAqB3CmbRykIv
 WEMzsubdX4GJyXj0hflWJXc/YzMSRuXX03j1U32UxnrMgmQWmOBycObx+k1yh1iWLD
 ww75EZ64NFRWisDM3Vg46LeUmj9dAvkLZZWRpI04d6CLGfZherf+hXVI3nBKFi6RqZ
 3HL0cNTtNv/FCIepWKaVb73QUobp7G4Hct0h6kr72xxRAfldWwG/0Zztn1oJjm3KtR
 re4bDth0azAEw==
Message-ID: <sashiko-outbox-261852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] drm/xe: Work around media 52-bit limitation on CRI
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261210181240.97639-4-stuart.summers@intel.com>
References: <20261210181240.97639-3-stuart.summers@intel.com>
 <20261210181240.97639-4-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:33:34 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/xe: device_iommu_iova_backed() misclassifies non-DMA
  IOMMU domains
- [Medium] drm/xe: zeroed MEDIA_VER() triggers pre-Xe_LPM+ IRQ enables
  on primary GT
- [Medium] drm/xe: sysctrl_media_fini() accesses mailbox after SBR with
  reset remapper
- [Medium] drm/xe: unchecked devm_add_action_or_reset() before media
  disable in probe
- [Medium] drm/xe: xe_device_shutdown() leaves defeatured media disabled
  across kexec
- [Medium] drm/xe: read_gmdid() VF media fallback runs noisy GuC
  bootstrap retries
--

commit 4aefdf90935094ddedb4aa22640b95582639d82f
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Work around media 52-bit limitation on CRI

This commit disables the media GT by default on Crescent Island, clamps the
device DMA mask to 46 bits when media is explicitly allowed and addressable,
adds System Controller mailbox commands to defeature media or its address
translation, and allows SR-IOV VFs to continue without media when the media
GuC does not respond.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 9622d7e5ff1c5..27ec9418a9eba 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -637,6 +640,13 @@ static int read_gmdid(struct xe_device *xe, enum xe_=
gmdid_type type, u32 *ver, u
>  	struct xe_reg gmdid_reg =3D GMD_ID;
>  	u32 val;
> =20
> +	/* Don't try to read media ver if media GT is not allowed */
> +	if (type =3D=3D GMDID_MEDIA && !xe_device_media_allowed(xe)) {
> +		drm_info(&xe->drm, "Media GT disabled\n");
> +		*ver =3D *revid =3D 0;
> +		return 0;
> +	}
> +
>  	if (IS_SRIOV_VF(xe)) {

[Severity: Medium]
Does zeroing media_verx100 on native/PF GMD_ID platforms cause
xe_irq_enable_hwe() on primary_gt to take the pre-Xe_LPM+ branch
(xe_gt_is_media_type(gt) || MEDIA_VER(xe) < 13)?

With MEDIA_VER(xe) =3D=3D 0, xe_irq_enable_hwe() writes VCS_VECS_INTR_ENABLE
for the disabled media GT.  On has_pxp platforms with
CONFIG_INTEL_MEI_GSC_PROXY enabled, xe_pxp_is_supported() still returns true
even though xe_pxp_init() skipped setup without tile->media_gt, so
CRYPTO_RSVD_INTR_ENABLE and CRYPTO_RSVD_INTR_MASK are enabled and unmasked
while gt_irq_reset() skips clearing them when tile->media_gt is NULL and
has_heci_gscfi is false.

[ ... ]

> @@ -674,8 +678,24 @@ static int read_gmdid(struct xe_device *xe, enum xe_=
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
Can this fallback path stall VF bringup and emit spurious error logs and CP=
ER
records when the PF has not brought up the media GuC?

xe_gt_sriov_vf_bootstrap() calls vf_reset_guc_state(), which retries up to
10 times on -ETIMEDOUT (at least 500 ms, or 662 ms when MED_VF_SW_FLAG(0)
reads back 0 via MAX_RETRIES_ON_FLR).  During sriov_add_vfs() this stall
scales linearly with num_vfs, and each failing attempt calls xe_log_err(),
which logs kernel errors and emits CPER_SEV_RECOVERABLE records on CRI VFs
since vf_update_device_info() leaves has_driver_cper enabled.

Using a quiet single-attempt probe for optional GMDID_MEDIA detection would
avoid the retry stall and spurious fault telemetry.

[ ... ]

> @@ -789,6 +809,66 @@ static int xe_probe_info_early(struct xe_device *xe,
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
> +	struct iommu_domain *domain;
> +
> +	/* Only dma-iommu allocates DMA addresses from an IOVA space */
> +	if (!IS_ENABLED(CONFIG_IOMMU_DMA))
> +		return false;
> +
> +	domain =3D iommu_get_domain_for_dev(dev);
> +
> +	return domain && domain->type !=3D IOMMU_DOMAIN_IDENTITY;
> +}

[Severity: Medium]
Can device_iommu_iova_backed() return true when dma-iommu is not actually
translating DMA for dev?

Non-DMA-API domains such as IOMMU_DOMAIN_PLATFORM or IOMMU_DOMAIN_UNMANAGED
satisfy domain->type !=3D IOMMU_DOMAIN_IDENTITY, and if iommu_dma_init_doma=
in()
fails in iommu_setup_dma_ops() it calls dev_clear_dma_iommu() and falls back
to platform/direct DMA ops while group->domain stays attached.  In those
cases cri_media_addressable() skips the CC_ATTR_HOST_MEM_ENCRYPT and
iomem_resource.end checks, permitting media to run with untranslated >46-bit
host physical addresses.

Should this use use_dma_iommu(dev) from include/linux/iommu-dma.h instead,
matching dma_go_direct()?

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysc=
trl.c
> index d362e8156fca2..d7975e1a11f18 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c

[ ... ]

> +static void sysctrl_media_fini(void *arg)
> +{
> +	struct xe_device *xe =3D arg;
> +
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	if (!xe_device_media_allowed(xe))
> +		sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABL=
E);
> +}

[Severity: Medium]
Does sysctrl_media_fini() write to the wrong SoC remapper window during PCIe
Secondary Bus Reset recovery?

In xe_pci_error_slot_reset(), devres_release_group() invokes
sysctrl_media_fini() without calling xe_sysctrl_pm_resume() to restore
SG_REMAP_INDEX1 to SYSCTRL_MAILBOX_INDEX after SBR reset it to 0.  On CRI
with media disabled by default, sysctrl_media_defeature_send() then writes
SYSCTRL_MB_DATA0..1 and SYSCTRL_MB_CTRL against remapper window 0 and stalls
recovery for the 500 ms mailbox timeout even though SBR already cleared the
media disable state.

[Severity: Medium]
Does xe_device_shutdown() leave defeatured media disabled across kexec?

sysctrl_media_fini() is only registered as a devm action, which runs on
driver remove or unbind.  During kexec, pci_device_shutdown() invokes
xe_device_shutdown() instead of remove() or devres_release_all(), and
xe_device_shutdown() only triggers a Driver-FLR, leaving media persistently
disabled in System Controller firmware if the kexec kernel enables media via
gt_types_allowed.

[ ... ]

> +void xe_sysctrl_media_probe(struct xe_device *xe)
> +{
> +	bool media_allowed =3D xe_device_media_allowed(xe);
> +	int ret;
> +
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	devm_add_action_or_reset(xe->drm.dev, sysctrl_media_fini, xe);

[Severity: Medium]
Does ignoring the return value of devm_add_action_or_reset() before disabli=
ng
media leave media permanently disabled on -ENOMEM?

When __devm_add_action() fails, devm_add_action_or_reset() invokes
sysctrl_media_fini() immediately and does not register it for teardown.
xe_sysctrl_media_probe() then proceeds to send
XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE with no teardown handler registered, so
media remains disabled across driver unbind until a secondary bus reset.

Registering sysctrl_media_fini() only after
XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE succeeds (and checking its return value)
would let devm_add_action_or_reset() undo the disable on -ENOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210181240.9763=
9-3-stuart.summers@intel.com?part=3D1
