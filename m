Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F49606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 00:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldPINKRC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F045C10E18A;
	Thu, 10 Dec 2026 00:02:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A146210ECD1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 00:02:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5C81542262;
 Thu, 10 Dec 2026 00:02:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BFD81F0092B;
 Thu, 10 Dec 2026 00:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796860932;
 bh=OQp/L2ZzWv42+1kHXfWbMxx2pl0gG29wWaKjrt5nksE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ldPINKRCtrEZ9mkoxjj1NpIFmirS0LjWvAYkzRt1ot4Tb4IqLkpFTm/OYQ1B48mzm
 nTvwb6hCLyLPtNztUB7jRVTzaZZhRstY6xqgp9P9bioHaXTexIYKgWqi3jIKobiHm+
 vWF/2RGX1utMCELvW0SZ1gQAHxAEhk9dBA3sTVIsHhfXk5lfPzAjrRdhV4gwHbys9N
 PIROC26Am7nfibPHrooYfzmOgRwo+2s0pgmiKgwApzY9+F3RrUbldONcfSuRlECP/L
 hBqsF89DLfBKNHnXG8/NFkS4q/AxkhjgpornF9PRQWxPxzxB+nOPkba3O3VsQg1TFR
 9F2ysiWXH4TGA==
Message-ID: <sashiko-outbox-259882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] drm/xe: Track # of media engines per SCMI in IP
 descriptor
To: "Matt Roper" <matthew.d.roper@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209-engines_per_scmi-v1-1-727f612b7bc0@intel.com>
References: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
 <20261209-engines_per_scmi-v1-1-727f612b7bc0@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:02:11 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: media_xe3 omits BIT(XE_HW_ENGINE_GSCCS0) breaking
  Xe3_LPM probe
--

commit b6064386a18563a3ad6803838a715adcb84490ca
Author: Matt Roper <matthew.d.roper@intel.com>

drm/xe: Track # of media engines per SCMI in IP descriptor

This commit adds physical_vd_per_scmi and physical_ve_per_scmi to
struct xe_media_desc and struct xe_gt, splits Xe3_LPM into a new
media_xe3 descriptor, and adds a kunit check for the new fields.

> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 9622d7e5ff1c5..af5f48cfca6c8 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c

[ ... ]

> @@ -159,6 +161,16 @@ static const struct xe_media_desc media_xelpmp =3D {
>  		GENMASK(XE_HW_ENGINE_VCS7, XE_HW_ENGINE_VCS0) |
>  		GENMASK(XE_HW_ENGINE_VECS3, XE_HW_ENGINE_VECS0) |
>  		BIT(XE_HW_ENGINE_GSCCS0),
> +	.physical_vd_per_scmi =3D 2,
> +	.physical_ve_per_scmi =3D 1,
> +};
> +
> +static const struct xe_media_desc media_xe3 =3D {
> +	.hw_engine_mask =3D
> +		GENMASK(XE_HW_ENGINE_VCS7, XE_HW_ENGINE_VCS0) |
> +		GENMASK(XE_HW_ENGINE_VECS3, XE_HW_ENGINE_VECS0),
> +	.physical_vd_per_scmi =3D 2,
> +	.physical_ve_per_scmi =3D 2,
>  };

[Severity: High]
Should media_xe3 include BIT(XE_HW_ENGINE_GSCCS0) in hw_engine_mask?

Xe3_LPM (media IP 3000 and 3002) previously used media_xelpmp, which sets
BIT(XE_HW_ENGINE_GSCCS0).  Without it, GSCCS0 is not initialized on the
media GT, so when Panther Lake GSC firmware is present,
xe_gsc_init_post_hwconfig() returns -ENODEV and fails device probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-engines_pe=
r_scmi-v1-0-727f612b7bc0@intel.com?part=3D1
