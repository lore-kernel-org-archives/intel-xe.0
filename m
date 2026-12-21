Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F18606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 06:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3d5otVI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 816DE10E060;
	Mon, 21 Dec 2026 06:33:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A06A410E060
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 06:33:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 402AE41E74;
 Mon, 21 Dec 2026 06:33:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1064C1F000D9;
 Mon, 21 Dec 2026 06:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797834817;
 bh=0m5PFdrGM+OUXL3Ofe2enX7TfW5kvAgn2HLUCkqhyME=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=g3d5otVIzqlX6a6Oiaqnc1/TnHBkPSF0gd3uhHlHq0eur/9DaWK9CcLFG8UD4IDc0
 aoSNqdQWelBJHsMdE2rsvaiV3OgL4EUMeAo35/igZer1mFVnGPWRVydTZBIDPUHaY3
 ONoFaUJS2yxjklCihzfdJolbN+KNwl/jEVZS6UxwMDf+e2I2vgodkp6AYN/zLKMwti
 0MycYWm2r1Nmtg7ONnnlQJgpqi4ovlp99B7rL8rjMdprk0ExgJr1qVEN0XNb8oDulL
 dYxGBzjMkDLcrA8xSlHmfJFbvnYdPgLZ9aoJs0lygnMk2r52t+ryo1ShjPZiTAJhIY
 dWo+VKWyf5s1Q==
Message-ID: <sashiko-outbox-281025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] drm/xe/drm_client: Protect against wedged device
To: "Raag Jadav" <raag.jadav@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221062031.2624494-1-raag.jadav@intel.com>
References: <20261221062031.2624494-1-raag.jadav@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 06:33:36 +0000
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
- [Low] drm/xe: xe_drm_client_fdinfo() accesses private file->minor->dev
--

commit f8c79115c4c8a105378abfa7f99ba676ca7c2db7
Author: Raag Jadav <raag.jadav@intel.com>

drm/xe/drm_client: Protect against wedged device

This commit returns early from xe_drm_client_fdinfo() when the device is
wedged.

> diff --git a/drivers/gpu/drm/xe/xe_drm_client.c b/drivers/gpu/drm/xe/xe_d=
rm_client.c
> index 4c424d1c6721f..8c54bcb04a909 100644
> --- a/drivers/gpu/drm/xe/xe_drm_client.c
> +++ b/drivers/gpu/drm/xe/xe_drm_client.c

[ ... ]

> @@ -404,6 +406,11 @@ static void show_run_ticks(struct drm_printer *p, st=
ruct drm_file *file)
>   */
>  void xe_drm_client_fdinfo(struct drm_printer *p, struct drm_file *file)
>  {
> +	struct drm_device *dev =3D file->minor->dev;
> +
> +	if (xe_wedged(xe_any_to_xe(dev)))
> +		return;
> +
>  	show_meminfo(p, file);
>  	show_run_ticks(p, file);
>  }

[Severity: Low]
Can xe_drm_client_fdinfo() get struct xe_device from file->driver_priv
instead of dereferencing file->minor->dev?

struct drm_minor is documented in include/drm/drm_file.h as opaque to
drivers, with dev marked private.  show_meminfo() and show_run_ticks()
already read xef->xe via file->driver_priv, which also avoids needing
xe_any.h and xe_any_to_xe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221062031.2624=
494-1-raag.jadav@intel.com?part=3D1
