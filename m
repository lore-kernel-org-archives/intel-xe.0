Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F80606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCBy1Jhk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96EDE10E77E;
	Mon, 21 Dec 2026 09:51:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 203CE10E8C5
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:51:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1BDA860E5D;
 Mon, 21 Dec 2026 09:51:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3C891F000D9;
 Mon, 21 Dec 2026 09:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797846704;
 bh=lKD7oQI4nF9PcRsZaS8GTH9sQgkk67Y6yqVx4QTAkfo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VCBy1JhkIBObME68EQhYMpW5MuyajoZzcqdH2g/ZHW/HuLn7+tkbKu7iRZdui8JOg
 crK5kMxuC3V1Lk/UxMcaVdHG7oKKm1J4keBAMdD8lgVf2/m4gWUdExH4KAgx04sXjG
 TL1y6TGehF+0fg2JHQRpRvmpxeGCz8zV7hQfFLx5smmDc0yRkEvGs923Ibu5arKw/K
 BQMMydPiddCjuFbg8ThbpbWdRkKu/1wINITGChMp1MLAFDHPJwFMJwCk2y+dwAc7yJ
 VwMHNPySmObuk3uGzLQ/CIrBXvZ5O3+CrLWVyvBijo1PY69bSlWGLXYQ45yH/O0CbS
 A3nsicnFZKkeQ==
Message-ID: <sashiko-outbox-281376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/xe: Move SoC remapper initialization to early
 probe
To: "Riana Tauro" <riana.tauro@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221094440.3418509-8-riana.tauro@intel.com>
References: <20261221094440.3418509-6-riana.tauro@intel.com>
 <20261221094440.3418509-8-riana.tauro@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:51:44 +0000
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
- [Low] drm/xe: unused xe_soc_remapper.h include left in
  xe_survivability_mode.c
--

commit 22f25d13d6193e8f00f04c97ac4e56d45d3317b7
Author: Riana Tauro <riana.tauro@intel.com>

drm/xe: Move SoC remapper initialization to early probe

This commit moves xe_soc_remapper_init() from xe_device_probe() to
xe_device_probe_early() and removes the redundant call in
enable_boot_survivability_mode().

> diff --git a/drivers/gpu/drm/xe/xe_survivability_mode.c b/drivers/gpu/drm=
/xe/xe_survivability_mode.c
> index 62849b1731566..30d8cf9b2355d 100644
> --- a/drivers/gpu/drm/xe/xe_survivability_mode.c
> +++ b/drivers/gpu/drm/xe/xe_survivability_mode.c
> @@ -354,7 +354,6 @@ static int enable_boot_survivability_mode(struct pci_=
dev *pdev)
> =20
>  	xe_heci_gsc_init(xe);
> =20
> -	xe_soc_remapper_init(xe);
>  	xe_vsec_init(xe);
> =20
>  	if (survivability->fdo_mode) {

[Severity: Low]
Can the #include "xe_soc_remapper.h" also be removed from
xe_survivability_mode.c?

With this call removed, nothing in xe_survivability_mode.c uses
xe_soc_remapper_init(), which is the only declaration in xe_soc_remapper.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221094440.3418=
509-6-riana.tauro@intel.com?part=3D2
