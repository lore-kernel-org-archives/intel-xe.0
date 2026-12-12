Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60749606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CL3xwt5B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DFDF10E469;
	Sat, 12 Dec 2026 00:27:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B36710EA83
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:27:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EB24B411A6;
 Sat, 12 Dec 2026 00:27:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBDF11F00936;
 Sat, 12 Dec 2026 00:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797035230;
 bh=qKbdTB94y13SLggGMYqqyc22LIEQxfULmpfv3wG7d8M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=CL3xwt5BDD377od7DCn0mD+lgKt9Gyp2X8XAvB3nt10o7DwSPyOy+CMAJxrbscECW
 VzXgryavV+6z7r8Yywi3EEUR386IZN8J83MWZfRugI4XHSx/FGYsGbctOr/jarYhZx
 mnrqTlGj+AouUaky1HXUfynbGs19z954ghnlVjPK6l89KW39cwVZZErLCFdsdskX5X
 4CZDy3l61MAwBvLfG9j6XtEgUh63f3O2jP9S+d+dj+ja/OpbaGK190zp9jU0lC2Hn6
 2tASDuub4zUT7klKMR7OITkJwJjw+yuzY4KekmM+QWSLXba1wptjDa3lxFiMypEHwa
 J67W1qYLRkwEQ==
Message-ID: <sashiko-outbox-264809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/7] drm/xe/uc: Support fetching different FW files
 per-subplatform
To: "Daniele Ceraolo Spurio" <daniele.ceraolospurio@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261212001216.1421928-15-daniele.ceraolospurio@intel.com>
References: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
 <20261212001216.1421928-15-daniele.ceraolospurio@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:27:07 +0000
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
- [Low] drm/xe: uc_fw_request() logs wrong path on -ENOENT for
  overridden FW
--

commit da0c2f847e9a47b0d11e268c7b65f6d7c89dd478
Author: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

drm/xe/uc: Support fetching different FW files per-subplatform

This commit adds a subplatform field to struct uc_fw_entry and matches it
in uc_fw_auto_select(), updating the GSC firmware table to accept a
subplatform parameter.

> diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
> index 272fd01e3d0e5..802b5cd4398db 100644
> --- a/drivers/gpu/drm/xe/xe_uc_fw.c
> +++ b/drivers/gpu/drm/xe/xe_uc_fw.c

[ ... ]

> @@ -269,6 +280,10 @@ uc_fw_auto_select(struct xe_device *xe, struct xe_uc=
_fw *uc_fw)
>  		if (p !=3D entries[i].platform)
>  			continue;
> =20
> +		if (entries[i].subplatform !=3D XE_SUBPLATFORM_ANY &&
> +		    entries[i].subplatform !=3D xe->info.subplatform)
> +			continue;
> +
>  		if (entries[i].gt_type !=3D XE_GT_TYPE_ANY &&
>  		    entries[i].gt_type !=3D gt->info.type)
>  			continue;

[Severity: Low]
Does uc_fw_request() log the wrong firmware path on -ENOENT when the path
is overridden via module parameter?

In commit "drm/xe/uc: Add FW file fallback support" earlier in this series,
uc_fw_override() updates uc_fw->path without updating uc_fw->wanted_path.
When firmware_request_nowarn() returns -ENOENT for an overridden path,
uc_fw_request() jumps to fail: and prints uc_fw->wanted_path:

drivers/gpu/drm/xe/xe_uc_fw.c:uc_fw_request() {
    ...
	err =3D firmware_request_nowarn(&fw, uc_fw->path, dev);
	if (err && (err !=3D -ENOENT || uc_fw->user_overridden))
		goto fail;
    ...
fail:
    ...
	if (err =3D=3D -ENOENT)
		xe_gt_info(gt, "%s firmware %s not found\n",
			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->wanted_path);
    ...
}

This logs either the stale default filename or (null) instead of the
missing user-supplied path.  Since the fallback loop already restores
uc_fw->path to uc_fw->wanted_path when fallbacks are exhausted, logging
uc_fw->path here would report the right path in both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212001216.1421=
928-9-daniele.ceraolospurio@intel.com?part=3D6
