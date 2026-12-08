Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461C9606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 20:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpWmzF0h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C4A210FE40;
	Tue,  8 Dec 2026 20:59:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 985DF10E343
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 20:59:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E9CC3612B8;
 Tue,  8 Dec 2026 20:59:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909481F0092B;
 Tue,  8 Dec 2026 20:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796763565;
 bh=ZQndFQtFP6yCl8F9sAkGrQ6e/JM+uKjwuBk+KzraIyI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EpWmzF0h8/8qZhFT3j4RXG5qqclbURixP4++FxgCyv7901kG2C5OuGOSmkfQd2VFi
 bD3o6AyEMQh+zj0CJeKbbFvPUNilkgYLySOjkCvMOz/wlQZ0nblXZ2lTPeggMrkQcs
 8vCvTvh7MswHGK4EdxB2JmipsbNd3gP3rvfJk4SixRxQYZaVVTUyj6OR5eoJx7B366
 G4R0RuFr8Ge4vBPYXX6LYguHVwGp2nYBvL6p6IWt+l+mEwXMFqVoZVw5GDOttZWu/R
 N/BXtEaRCpL+jT9PRf26MFUbSt/GYiRUIXJuANNo6G+lJWLtXBDaraCVqNuWGLKcSe
 nVMeYujAUqdSA==
Message-ID: <sashiko-outbox-257462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/xe: Add enable_media module parameter
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261208203850.236315-5-stuart.summers@intel.com>
References: <20261208203850.236315-4-stuart.summers@intel.com>
 <20261208203850.236315-5-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 20:59:25 +0000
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
- [High] drm/xe: enable_media=3D0 causes primary GT GSC init crash or
  -ENODEV failure
- [Medium] drm/xe: read_gmdid() swallows all VF media bootstrap errors
  and stalls probe
- [Low] drm/xe: alloc_media_gt() check order skips VF Media GT disabled
  log
--

commit ad02215e4b3214c4ccf75be6bdbffcbf208e52ca
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Add enable_media module parameter

This commit adds a tri-state enable_media module parameter to allow
disabling the standalone media GT, overriding configfs, and falls back to
disabling media on SR-IOV VFs when media GuC bootstrap fails.

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 9622d7e5ff1c5..0fca25b653c40 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -674,8 +674,21 @@ static int read_gmdid(struct xe_device *xe, enum xe_=
gmdid_type type, u32 *ver, u
>  		xe_guc_comm_init_early(&gt->uc.guc);
> =20
>  		err =3D xe_gt_sriov_vf_bootstrap(gt);
> -		if (err)
> +		if (err) {
> +			/*
> +			 * The PF may have disabled media independently of this
> +			 * VF's own decision, leaving no media GuC to talk to.
> +			 */
> +			if (type =3D=3D GMDID_MEDIA) {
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
Should read_gmdid() treat every error from xe_gt_sriov_vf_bootstrap() as
media being unavailable from the PF?

An active media GuC on the PF can fail bootstrap with ABI or protocol
errors such as -EPROTO, -ENOPKG, or -ENOKEY from vf_handshake_with_guc(),
or -EREMCHG and -ENXIO from xe_guc_mmio_send_recv().  Catching every error
masks those failures and silently brings the VF up without media, even
when enable_media=3D1 was requested.

When the PF actually disables media, relying on xe_gt_sriov_vf_bootstrap()
to fail runs vf_reset_guc_state()'s full timeout retry loop (at least
500 ms per VF, scaling with num_vfs during sequential sriov_add_vfs()
bringup) and logs error-level GuC MMIO timeouts before the drm_info().

This new SR-IOV VF fallback behavior is also not mentioned in the commit
message.

[ ... ]

> @@ -963,13 +991,13 @@ static struct xe_gt *alloc_media_gt(struct xe_tile =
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

[Severity: High]
Does disabling the media GT here cause GSC initialization to run on the
primary GT and crash or fail probe on GSC-capable platforms?

When alloc_media_gt() returns NULL, tile->media_gt stays NULL and the guard
in xe_gsc_init() evaluates to false on tile->primary_gt:

drivers/gpu/drm/xe/xe_gsc.c:xe_gsc_init() {
    ...
	/* The GSC uC is only available on the media GT */
	if (tile->media_gt && (gt !=3D tile->media_gt)) {
		xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_NOT_SUPPORTED);
		return 0;
	}
    ...
}

Because XE_GSC_FIRMWARE_DEFS entries use GT_TYPE_ANY, xe_gsc_init() loads
GSC firmware on primary_gt and registers the MEI GSC proxy component.
When xe_gsc_proxy_component_bind() runs, it dereferences
xe->tiles[0].media_gt (NULL) and hits a NULL pointer dereference.

Even without MEI proxy binding, xe_gsc_init_post_hwconfig() returns
-ENODEV because primary_gt has no GSCCS engine.  Checking
!xe_gt_is_media_type(gt) in xe_gsc_init() would avoid this.

[Severity: Low]
Does moving the MEDIA_VER(xe) < 13 || !media_desc check ahead of
!xe_device_media_allowed(xe) suppress the "Media GT disabled" log on
SR-IOV VFs?

When a VF disables media locally via enable_media=3D0 or configfs,
read_gmdid() returns early with ver =3D 0 without logging, leaving
MEDIA_VER(xe) =3D=3D 0 and media_desc =3D=3D NULL.

alloc_media_gt() then returns NULL on the first check and never prints the
info message, so VF logs cannot distinguish policy-disabled media from
absent media hardware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208203850.2363=
15-4-stuart.summers@intel.com?part=3D1
