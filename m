Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3672606A31D
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WA/CYun5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB2B310EAD6;
	Sat, 12 Dec 2026 00:30:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7FEC10EAD6
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:30:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 541D36117F;
 Sat, 12 Dec 2026 00:30:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECB8D1F01562;
 Sat, 12 Dec 2026 00:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797035407;
 bh=OJGXJ94LfobAVX6dw3uhVPkPiCESPfQkkn17iEsSDUA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=WA/CYun542oVu2mQRcY9QhdPZvt9Wbt3N2NwcAqFE3Bfjkx3F2276JIhQXphvMj0Q
 4nEHPxvnx87UZrLOtIr2MFj9HgYSEMRjyZwXza5vY1fz7ym8Vr2NFeHQaQf1y3kF6G
 q0ra6f5YERkmBgCU2FylSgQtMxrSqrfKqAB0WibhWdRmsFgQv3n3SCYLuv4kQNBGC0
 Y0oc7S1xSaF1rUNRsnxnhfxcpEmrGaig+iqSZAZjmtsQj7XGFlNOJQANDbWHpjeJWt
 iasQc2swhn4lgpIWizgIDsVvXV4gOLtAVy6wDPSHqf3VGZZyoLKAXwNo591ogLPMoC
 8H+566QCUbGGg==
Message-ID: <sashiko-outbox-264814@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/7] drm/xe/uc: Add FW file fallback support
To: "Daniele Ceraolo Spurio" <daniele.ceraolospurio@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261212001216.1421928-12-daniele.ceraolospurio@intel.com>
References: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
 <20261212001216.1421928-12-daniele.ceraolospurio@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:30:06 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/xe/uc: uc_fw_request() logs wanted_path instead of path on
  -ENOENT
- [Low] drm/xe/uc: uc_fw_vf_override() leaves stale wanted_path for
  unsupported VF FW
--

commit cf3e1b6bb132fa8fa782b357784cc685256abb65
Author: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

drm/xe/uc: Add FW file fallback support

This commit adds support for falling back to older matching entries in
the uC firmware table when the preferred binary is missing, tracking the
preferred path and comparison version separately.

> diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
> index d0ea059239fa0..f4c8ed782a0a5 100644
> --- a/drivers/gpu/drm/xe/xe_uc_fw.c
> +++ b/drivers/gpu/drm/xe/xe_uc_fw.c

[ ... ]

> @@ -705,6 +736,7 @@ static void uc_fw_vf_override(struct xe_uc_fw *uc_fw)
> =20
>  	/* PF is doing the loading, so we don't need a path on the VF */
>  	uc_fw->path =3D "Loaded by PF";
> +	uc_fw->wanted_path =3D uc_fw->path;
> =20
>  	/* The GuC versions are set up during the VF bootstrap */
>  	if (uc_fw->type =3D=3D XE_UC_FW_TYPE_GUC) {

[Severity: Low]
Does uc_fw_vf_override() leave uc_fw->wanted_path stale for unsupported
VF firmware such as GSC?

uc_fw_auto_select() populates wanted_path before uc_fw_vf_override()
clears uc_fw->path to NULL and returns early.  Reading uc/gsc_info in
debugfs then hits the fallback branch in xe_uc_fw_print() and prints
"GSC firmware: (null) [wanted <path>]".

Clearing uc_fw->wanted_path alongside uc_fw->path avoids this.

[ ... ]

> @@ -804,7 +853,7 @@ static int uc_fw_request(struct xe_uc_fw *uc_fw, cons=
t struct firmware **firmwar
> =20
>  	if (err =3D=3D -ENOENT)
>  		xe_gt_info(gt, "%s firmware %s not found\n",
> -			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->path);
> +			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->wanted_path);
>  	else
>  		xe_gt_notice(gt, "%s firmware %s: fetch failed with error %pe\n",
>  			     xe_uc_fw_type_repr(uc_fw->type), uc_fw->path, ERR_PTR(err));

[Severity: Low]
Will this log the wrong filename when a user-overridden firmware path is
missing?

uc_fw_override() updates uc_fw->path without touching wanted_path, so a
missing override jumps to fail: and reports the platform default (or
"(null)") as not found.  A fallback GSC blob returning -ENOENT from
parse_cpd_header() also logs wanted_path instead of the failing blob.

Since the fallback loop already restores uc_fw->path =3D uc_fw->wanted_path
when all entries are exhausted, keeping uc_fw->path here reports the
right path in all cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212001216.1421=
928-9-daniele.ceraolospurio@intel.com?part=3D3
