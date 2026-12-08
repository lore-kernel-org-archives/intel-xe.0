Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E997606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 20:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2cSZDFG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA60C10FE0F;
	Tue,  8 Dec 2026 20:27:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C013010E128
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 20:27:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EAECE60236;
 Tue,  8 Dec 2026 20:27:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B951F0092B;
 Tue,  8 Dec 2026 20:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796761644;
 bh=1HqhvS873TzJZXyVk/Gj/tQz8Qwhf5rR8FWE3NVJVVU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=A2cSZDFGpFvrUyk2u5DgUOiieUKWhifNirFGOAOZ8tU+ElTmrAHC/kRuimUoS3Ie/
 FPp5sIw7unBGTWf5gj9bzoxfewMpnF/7VgMGPyRDuO5LvcE7vkKfHOnb2Digokm5xj
 Ej/mW0jfANXqMuev4LRyxS0hWlPF3jkznMbI9DA3tojhMtGoVnyCpFanQI+SrLtMyt
 DTzQ8e+lx0V74eURb04qcLF/Z7Pwk96moshDHj37H6SEWaB4fq0QwsN2FfUwW5uAV5
 D69DzbFh2omypzFlM/nS5A9svYfQDAN0lQeyFfcPp6x08V1aTKqYYOOInXvcCtKlJU
 kBz6OGVl/MKIQ==
Message-ID: <sashiko-outbox-257412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/1] drm/xe: Read GMD_ID only once
To: "Pallavi Mishra" <pallavi.mishra@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261208201619.168159-2-pallavi.mishra@intel.com>
References: <20261208201619.168159-1-pallavi.mishra@intel.com>
 <20261208201619.168159-2-pallavi.mishra@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 20:27:24 +0000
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
- [Low] drm/xe: SR-IOV VF still re-queries GMD_ID in
  xe_gt_sriov_vf_query_config()
--

commit 0911a62e7eabad93a51bc511eec428f2ae4daf22
Author: Pallavi Mishra <pallavi.mishra@intel.com>

drm/xe: Read GMD_ID only once

This commit saves the raw GMD_ID register value read during IP probing into
gt->info.gmdid when allocating primary and media GTs, and removes the extra
GMD_ID MMIO reads in gt_init_with_gt_forcewake() and
xe_guc_using_main_gamctrl_queues().

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 9622d7e5ff1c5..3e642a52a90ce 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -631,7 +631,8 @@ enum xe_gmdid_type {
>  	GMDID_MEDIA
>  };
> =20
> -static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32=
 *ver, u32 *revid)
> +static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type,
> +		      u32 *ver, u32 *revid, u32 *raw)
>  {
>  	struct xe_mmio *mmio =3D xe_root_tile_mmio(xe);
>  	struct xe_reg gmdid_reg =3D GMD_ID;

[ ... ]

> @@ -693,6 +694,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_g=
mdid_type type, u32 *ver, u
>  		val =3D xe_mmio_read32(mmio, gmdid_reg);
>  	}
> =20
> +	*raw =3D val;
>  	*ver =3D REG_FIELD_GET(GMD_ID_ARCH_MASK, val) * 100 + REG_FIELD_GET(GMD=
_ID_RELEASE_MASK, val);
>  	*revid =3D REG_FIELD_GET(GMD_ID_REVID, val);

[Severity: Low]
Should SR-IOV VF also stop re-querying GMD_ID in
xe_gt_sriov_vf_query_config()?

On VFs, read_gmdid() already queries GMD_ID via xe_gt_sriov_vf_gmdid(), but
xe_gt_sriov_vf_query_config() (called on VF GT init and post-migration
fixups) still runs vf_cache_gmdid(), issuing a duplicate GuC MMIO query per
GT to populate gt->sriov.vf.runtime.gmdid.

Its only reader is the GMD_ID.addr check in xe_gt_sriov_vf_read32(), which
has no remaining VF callers.  Commit 9081f8ca2713 ("drm/xe/vf: Cache value =
of
the GMDID register") added this cache because GTs were not allocated at pro=
be,
so vf_cache_gmdid() and runtime.gmdid can now be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208201619.1681=
59-1-pallavi.mishra@intel.com?part=3D1
