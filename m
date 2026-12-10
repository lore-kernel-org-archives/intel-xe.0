Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE79606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5TwLeTp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2E1D112F6A;
	Thu, 10 Dec 2026 22:25:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98D04112F6A
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:25:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C116861B1B;
 Thu, 10 Dec 2026 22:25:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B2C1F0092B;
 Thu, 10 Dec 2026 22:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796941549;
 bh=oPuD6yyaiJhLeZ8yO8dy1ocd45+eTgxm1METtvlV7zU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=D5TwLeTpRDc/g67RENAhaIK11zNgfJ3EfPDTmVdejKlewBlmPsbW6cgfPOE91Y/NX
 II3o1wuJTjaxcg4my8liRHEjVOlGHEJMGXDRfDFWUpRAamKD1zlEPKio1MGJ8HR+An
 VNWSajiRGwXJGC3TpLWVYodQqg7lhb2ZzM7MMHQNCUWqIg6C4OYDd11t9/GOAmKmgw
 QCI52BH+9b2nPB4CBCdHyeSkqY+q8hzYn8BYD7kTxLp9vSAqNixWk2W34YwK/umZtq
 OnvKsbhxJTUEXb10ElsUKyl0zFXGtBzwqBs83kx59ohdliqtn4KDiKN/ytu59Bvbbj
 jMtglRDouU2rA==
Message-ID: <sashiko-outbox-262147@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] drm/xe: Work around media 52-bit limitation on CRI
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261210220701.134145-4-stuart.summers@intel.com>
References: <20261210220701.134145-3-stuart.summers@intel.com>
 <20261210220701.134145-4-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 22:25:48 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: xe_irq_enable_hwe() enables media and PXP IRQs on
  primary GT
- [Medium] drm/xe: devm_add_action_or_reset() prematurely restores media
  on probe OOM
- [Medium] drm/xe: read_gmdid() VF media fallback runs noisy GuC
  bootstrap retries
--

commit 2f9558666147d0c6a8fc7d2f5e298735c9aafde7
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Work around media 52-bit limitation on CRI

This commit disables the media GT by default on Crescent Island, adds System
Controller mailbox requests to defeature media or its address translation,
clamps the DMA mask to 46 bits when CRI media is enabled, and lets VFs
continue without media when the PF has not brought it up.

> diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
> index 187140965e93f..a2ab185507a38 100644
> --- a/drivers/gpu/drm/xe/xe_irq.c
> +++ b/drivers/gpu/drm/xe/xe_irq.c

[ ... ]

> @@ -211,7 +213,8 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
>  			xe_mmio_write32(mmio, CCS2_CCS3_INTR_MASK, val);
>  	}
> =20
> -	if (xe_gt_is_media_type(gt) || MEDIA_VER(xe) < 13) {
> +	if (xe_gt_is_media_type(gt) ||
> +	    (MEDIA_VER(xe) < 13 && !XE_DEVICE_WA(xe, 14028632488))) {
>  		u32 vcs_fuse_mask =3D xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_=
VIDEO_DECODE);
>  		u32 vecs_fuse_mask =3D xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS=
_VIDEO_ENHANCE);
>  		u32 other_fuse_mask =3D xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLAS=
S_OTHER);

[Severity: Medium]
Can this still enable media and PXP interrupts on primary_gt for other
standalone-media platforms when media is disabled via configfs?

Because read_gmdid() now returns 0 for GMDID_MEDIA on native/PF devices
whenever xe_device_media_allowed() is false, MEDIA_VER(xe) becomes 0 on
platforms like MTL, LNL, and PTL too.  Since WA 14028632488 only matches
Crescent Island, xe_irq_enable_hwe() on primary_gt enters this block, writes
VCS_VECS_INTR_ENABLE, and on has_pxp platforms also enables and unmasks
CRYPTO_RSVD_INTR_ENABLE and CRYPTO_RSVD_INTR_MASK even though tile->media_gt
and xe->pxp are NULL.  gt_irq_reset() then skips clearing those
CRYPTO_RSVD_INTR_* registers when tile->media_gt is NULL and has_heci_gscfi
is false, leaving KCR interrupts unmasked.

Gating the primary-GT fallback on the standalone-media boundary (for example
xe->info.max_gt_per_tile =3D=3D 1) instead of !XE_DEVICE_WA(xe, 14028632488)
would avoid this across all standalone-media platforms.

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 9622d7e5ff1c5..3ad9b31eae678 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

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
> =20
>  		val =3D xe_gt_sriov_vf_gmdid(gt);

[Severity: Medium]
Does falling back after xe_gt_sriov_vf_bootstrap() add a long per-VF probe
stall and spurious error/CPER logging when the PF has media disabled?

xe_gt_sriov_vf_bootstrap() calls vf_reset_guc_state() ->
xe_guc_mmio_send_recv(), which retries up to 10 times on -ETIMEDOUT (at lea=
st
500 ms) or sleeps 256 ms twice across three 50 ms waits on -ENOLINK (at lea=
st
662 ms).  Because sriov_add_vfs() probes VFs sequentially, this stall
multiplies across all enabled VFs.

Each failing attempt also calls xe_log_err(gt, GUC, ...), emitting up to 10
SIGID=3D104 dmesg errors before the benign fallback message, and on CRI VFs
(where vf_update_device_info() does not clear has_driver_cper) emits spurio=
us
CPER_SEV_RECOVERABLE records via xe_cper_emit().  A quiet single-attempt
probe for optional GMDID_MEDIA detection would avoid both the retry latency
and the false fault telemetry.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysc=
trl.c
> index d362e8156fca2..bdd46313a267a 100644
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

[Severity: Medium]
Can devm_add_action_or_reset() send an unintended
XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE request on allocation failure?

If devm_add_action_or_reset() fails with -ENOMEM when media is disabled, it
immediately invokes sysctrl_media_fini() -> sysctrl_media_restore() before
has_media_feature_disable is cleared to false.  Both guards in
sysctrl_media_restore() pass, so it updates the SoC remapper and sends
XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE even though
XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE was never sent.

Since the action is registered before the state change it undoes,
devm_add_action() should be used here instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210220701.1341=
45-3-stuart.summers@intel.com?part=3D1
