Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795F1606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 00:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ap6lUesU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3778910E95B;
	Thu, 10 Dec 2026 00:48:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C11F410E95B
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 00:47:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DF1DC605D0;
 Thu, 10 Dec 2026 00:47:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868131F00936;
 Thu, 10 Dec 2026 00:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796863675;
 bh=VST4B6PvWE06IsQWENLgVjnr0X/vVD2uagq+lnNnQY4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ap6lUesUkQNfFzFRMzBQ5ha4Fgp7OL/8s5pCJTWkaqJYj/IKo8iKjw5CQkL1eU0rS
 ekHHqfoYPP3D6oeWhcST4zyA+d/aAd4zeIp6Tdar+Q072L03Qb5vRq9REHENKUx8pb
 E5Aq00lfkYG2Gse5BZsRjg8ktTSEuIu/PspASH62vTQ0H5/qZKZDzGC3ETbi8scMoq
 hVPbwClF0MsxCnvIIv1Qq29yFWGnp28if9559vKVwA9AxtRzaNEBITEyMHQYlSkbUD
 R/1OfnnkLsWUujyZCW519EV8PLAaKkkqebf3eWOn8fi4HpCRgPHnisRER7WP780wrp
 jK8BzNd8S/rqg==
Message-ID: <sashiko-outbox-259949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] drm/xe: Work around media 52-bit limitation on CRI
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261210002317.118415-4-stuart.summers@intel.com>
References: <20261210002317.118415-3-stuart.summers@intel.com>
 <20261210002317.118415-4-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:47:55 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/xe: native read_gmdid() reads media GMD_ID when media is
  disallowed
- [Medium] drm/xe: sticky media defeature in xe_sysctrl_media_probe()
  breaks CRI rebind
- [Medium] drm/xe: xe_sysctrl_media_resume() skips media disable on
  power-loss resume
- [Medium] drm/xe: read_gmdid() VF media fallback relies on noisy GuC
  bootstrap retries
- [Low] drm/xe: alloc_media_gt() check order skips Media GT disabled log
  on VFs
--

commit 868bd51a73b943d1569f50a222c9f6aed8f46ef9
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Work around media 52-bit limitation on CRI

This commit disables the media GT by default on Crescent Island via configfs
defaults, clamps the DMA mask to 46 bits when media is explicitly enabled a=
nd
addressable, adds System Controller mailbox commands to defeature media or
media ATS, and allows SR-IOV VFs to continue without media if the PF has not
brought up the media GuC.

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 9622d7e5ff1c5..4bfcd190b2ac9 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -652,7 +655,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_g=
mdid_type type, u32 *ver, u
>  		int err;
> =20
>  		/* Don't try to read media ver if media GT is not allowed */
> -		if (type =3D=3D GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_de=
v(xe->drm.dev))) {
> +		if (type =3D=3D GMDID_MEDIA && !xe_device_media_allowed(xe)) {
>  			*ver =3D *revid =3D 0;
>  			return 0;
>  		}

[Severity: Medium]
Should this !xe_device_media_allowed(xe) check be hoisted above
if (IS_SRIOV_VF(xe)) so native and PF devices skip the media GMD_ID MMIO
read too?

Because the check sits inside the VF branch, native and PF devices still re=
ad
GMD_ID + MEDIA_GT_GSI_OFFSET when media is disabled by default on CRI,
leaving xe->info.media_verx100 and media_name populated while tile->media_gt
is NULL.  That contradicts sysctrl_media_drop() and the comment in
xe_sysctrl_media_probe() stating that media GMD_ID is not read when media is
disallowed.

On a driver unbind/rebind after XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE has
powered down media, reading the defeatured media GMD_ID register can also
trigger an unknown media version error in handle_gmdid() if it returns
0xffffffff.  On SKUs where media is fused off, xe_sysctrl_media_probe() also
skips its fused-off early return because it gates !xe->info.media_verx100 on
media_allowed, unnecessarily sending XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE.

> @@ -674,8 +677,24 @@ static int read_gmdid(struct xe_device *xe, enum xe_=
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
>  	} else {

[Severity: Medium]
Can relying on xe_gt_sriov_vf_bootstrap() for this media-absent fallback
stall VF probe and emit spurious error and CPER logs?

When a VF has media allowed while the PF disabled it, vf_reset_guc_state()
retries guc_action_vf_reset() up to 10 times with 50 ms waits (at least
500 ms per VF, or 662 ms if MED_VF_SW_FLAG(0) reads back 0), multiplying
linearly across num_vfs during sequential sriov_add_vfs() bringup.

Each failed attempt also calls xe_log_err(), emitting up to 11 *ERROR* dmesg
lines and, on CRI where has_driver_cper stays set on VFs, spurious
CPER_SEV_RECOVERABLE records during a healthy probe.  A quiet single-attempt
probe for optional media detection would avoid both the stall and the error
logging.

[ ... ]

> @@ -963,13 +1046,13 @@ static struct xe_gt *alloc_media_gt(struct xe_tile=
 *tile,
>  	struct xe_device *xe =3D tile_to_xe(tile);
>  	struct xe_gt *gt;
> =20
> -	if (!xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> -		xe_tile_info(tile, "Media GT disabled via configfs\n");
> +	if (MEDIA_VER(xe) < 13 || !media_desc)
>  		return NULL;
> -	}
> =20
> -	if (MEDIA_VER(xe) < 13 || !media_desc)
> +	if (!xe_device_media_allowed(xe)) {
> +		xe_tile_info(tile, "Media GT disabled\n");
>  		return NULL;
> +	}
> =20
>  	gt =3D xe_gt_alloc(tile);
>  	if (IS_ERR(gt))

[Severity: Low]
Does reordering these checks make the "Media GT disabled" log unreachable on
SR-IOV VFs when media is disabled locally?

When !xe_device_media_allowed(xe) on a VF, read_gmdid() returns early with
*ver =3D 0 and no log message, so MEDIA_VER(xe) is 0 and media_desc is NULL=
 by
the time alloc_media_gt() runs.  VF dmesg then gives no indication that med=
ia
was disabled by policy rather than absent in hardware.

> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysc=
trl.c
> index d362e8156fca2..df3b927baf450 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c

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

[Severity: Medium]
As reported by Rodrigo Vivi on v1 [1], can skipping
XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE when reset is false leave unused media
powered on after S4 hibernation restore?

Because media disable does not survive a secondary bus reset, it is volatile
state and will not survive a full S4 power-off and cold boot (or S3/D3cold
if PCIe PERST# clears it).  Both xe_pm_ops.restore and xe_pm_ops.resume call
xe_device_resume(xe, false), and xe_pm_runtime_resume() passes reset=3Dfals=
e,
so nothing re-sends XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE on power-loss resume.

[ ... ]

> +void xe_sysctrl_media_probe(struct xe_device *xe)
> +{
> +	bool media_allowed =3D xe_device_media_allowed(xe);
> +	int ret;

[ ... ]

> +	ret =3D sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_DIS=
ABLE);
> +	if (ret)
> +		xe->sc.has_media_feature_disable =3D false;
> +	else
> +		xe_dbg(xe, "sysctrl: media defeatured\n");

[Severity: Medium]
As reported by Rodrigo Vivi on v1 [1], does sending sticky
XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE on a default CRI probe break enabling
media later via configfs gt_types_allowed?

Neither xe_pci_remove() nor xe_driver_flr_fini() performs a PCIe secondary
bus reset and there is no re-enable command, so media remains defeatured
after unbinding and rebinding with gt_types_allowed=3Dprimary,media.  On
rebind, handle_gmdid() silently skips media if GMD_ID reads 0, or
xe_gt_init_early() fails the entire GPU probe with -ETIMEDOUT on XE_FW_GT
forcewake if GMD_ID still reports a version; the updated gt_types_allowed
documentation in xe_configfs.c also omits any mention of needing a bus rese=
t.

[1] https://lore.kernel.org/r/axLSDIQjgXhLMb79@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210002317.1184=
15-3-stuart.summers@intel.com?part=3D1
