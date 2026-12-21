Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91910606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 12:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CLfWiLuX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 464F110E093;
	Mon, 21 Dec 2026 12:20:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4E3A10E636
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 12:20:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1001B61850;
 Mon, 21 Dec 2026 12:20:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A80B91F000D9;
 Mon, 21 Dec 2026 12:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797855643;
 bh=bhsgZRPdIfYqRO1IzCq5OlGxzTJrHyGGMAYXSuRgZPA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=CLfWiLuX30S5rbrgesg/Sa57P/qblW+ezWvZgeNQe9S7pI9WS8ICzX0lklXD2F2g3
 VdK5ZXI0kgtOc3m/3KYoRWBQw9HjbrLHwkwu9ltr2JdGU/4VTCeylMfkXpGSYgOASh
 ebzeEnRexIduNhAP8Ir1iCofSV41BGK7Tr+pGQXv5gTPv07iGVZZJJlBmuvE2cIUwb
 vdiTvwcyvcKLYYKIXj92N7oLnfJ6UDNV61c9LzeNjbsvh06zbK3+5BWjHCFbq1aMw2
 /6g2echxHqJ49UH5bT/4aAC+ZvYy06AlpjFQaNJiK6WJEvQR6Oaq+FqBD178LnyZ8k
 tpqMIMWBLDhRQ==
Message-ID: <sashiko-outbox-281595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe/vram: Use drm_info for VRAM information
To: "Mallesh Koujalagi" <mallesh.koujalagi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261221115726.2627066-2-mallesh.koujalagi@intel.com>
References: <20261221115726.2627066-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:20:43 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: missing VRAM prefix in print_vram_region_info() and
  xe_vram_probe()
--

commit b49184b53024b7c7bf458725baf3626128d0a6cc
Author: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

drm/xe/vram: Use drm_info for VRAM information

This commit switches informational VRAM size and range log messages in
xe_vram.c from xe_log_info() back to drm_info().

> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index 9469702362081..6645570bb942a 100644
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
> =20
>  static int vram_region_init(struct xe_device *xe, struct xe_vram_region =
*vram,

[ ... ]

> @@ -347,9 +349,8 @@ int xe_vram_probe(struct xe_device *xe)
>  			return err;
> =20
>  		if (total_size > lmem_bar.io_size) {
> -			xe_log_info(xe, VRAM,
> -				    "Total size %#llx is larger than resource %#llx\n",
> -				    total_size, (u64)lmem_bar.io_size);
> +			drm_info(&xe->drm, "Total size %#llx is larger than resource %#llx\n",
> +				 total_size, (u64)lmem_bar.io_size);
>  		}
> =20
>  		remain_io_size -=3D min_t(u64, tile->mem.vram->actual_physical_size, r=
emain_io_size);

[Severity: Low]
Should these drm_info() calls restore the "VRAM" prefix in their format
strings?

Commit 95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured
xe_log API") stripped "VRAM" from both messages in
print_vram_region_info() and the total size message in xe_vram_probe()
because xe_log_info(xe, VRAM, ...) prepends "VRAM: ".

Plain drm_info() does not add that prefix, so these lines are now logged
without identifying what "[%u]:" or "Total size" refers to.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115726.2627=
066-2-mallesh.koujalagi@intel.com?part=3D1
