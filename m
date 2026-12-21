Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CFA606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 06:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hei1VMPT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06F9A10E0DA;
	Mon, 21 Dec 2026 06:20:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B20BC10E0DA
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 06:20:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8133B43BDD;
 Mon, 21 Dec 2026 06:20:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531991F000D9;
 Mon, 21 Dec 2026 06:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797834026;
 bh=MKeH3hFsKLThOL8FdFZq8yA71rnE1X2OJ4sbcOpg2QQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hei1VMPTKVXsbYWicYOO0lpIoT+X1KTI0dTKZnmdusZWCS7oYrZmv37ZHvze8M1vV
 2aniddJ6v1G+8uOz5RZ11tV1sfTjsptWSUor5BrbrrEIu8fPNF/e9bKavHeqDzJ9RZ
 FH3zyfA3cJBujToE+8UA2GSc5xB/9djmgTH8xX9nP3d6EDHF+nNZkUAKp8wQQhcPuP
 +BnFAhHNGIorBjJqfvUiZA+cu6E0I2bUUt5bfJ2lzqr4tt57LaFlW792QcSMSajLXh
 3aFDY3BG2aTX8zXcWnZbdH3vstF3zqD5ImpumlfnCwMYOVSts/fiOjMuhfWjRgxBTg
 PGZhwOrXeex7A==
Message-ID: <sashiko-outbox-281013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] drm/xe/vram: Use drm_info for VRAM information
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
References: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:20:25 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe: missing VRAM prefix in print_vram_region_info()
  drm_info() logs
- [Low] drm/xe: missing Fixes trailer for commit 95ef64e67a23
--

commit 4f9e0eba26fb4bf6f4623b64f3eab533ddf6e04c
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

> drm/xe/vram: Use drm_info for VRAM information
>
> VRAM size and range messages describe the device configuration,
> not errors. Use drm_info() to avoid reporting them with a SIGID.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Badal Nilawar <badal.nilawar@intel.com>
> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

[Severity: Low]
This looks like a bug fix for reporting VRAM configuration messages with
a SIGID.  Should this include:

  Fixes: 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe=
_log API")

> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index 9469702362081..dfaec2d15a506 100644
> --- a/drivers/gpu/drm/xe/xe_vram.c
> +++ b/drivers/gpu/drm/xe/xe_vram.c
> @@ -229,15 +229,17 @@ struct xe_vram_region *xe_vram_region_alloc(struct =
xe_device *xe, u8 id, u32 pla
> =20
>  static void print_vram_region_info(struct xe_device *xe, struct xe_vram_=
region *vram)
>  {
> +	struct drm_device *drm =3D &xe->drm;
> +
>  	if (vram->io_size < vram->usable_size)
> -		xe_log_info(xe, VRAM, "Small BAR device\n");
> -
> -	xe_log_info(xe, VRAM,
> -		    "[%u]: Actual physical size %pa, usable size exclude stolen %pa, C=
PU accessible size %pa\n",
> -		    vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->=
io_size);
> -	xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx=
]\n",
> -		    vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_phys=
ical_size,
> -		    &vram->io_start, vram->io_start + (u64)vram->io_size);
> +		drm_info(drm, "Small BAR device\n");
> +
> +	drm_info(drm,
> +		 "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU =
accessible size %pa\n",
> +		 vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_=
size);
> +	drm_info(drm, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
> +		 vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physica=
l_size,
> +		 &vram->io_start, vram->io_start + (u64)vram->io_size);
>  }

[Severity: Low]
Should these drm_info() format strings restore the "VRAM" prefix?

xe_log_info(xe, VRAM, ...) prepended "VRAM: ", which is why commit
95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe_log
API") dropped it here.  With drm_info(), probe now logs bare "[0]: Actual
physical size ..." and "[0]: DPA range: ..." lines without VRAM context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221061412.2622=
343-2-mallesh.koujalagi@intel.com?part=3D1
