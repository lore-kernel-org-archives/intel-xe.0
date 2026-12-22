Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE08E606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNGdk5BN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EA0410FBC8;
	Tue, 22 Dec 2026 18:10:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1B4310FBCB
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:10:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7FB5241728;
 Tue, 22 Dec 2026 18:10:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 482361F000D9;
 Tue, 22 Dec 2026 18:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797963048;
 bh=egw5Bgp4ULzKZYKQIvhljzSC8R6ND5kVQvFsqJ34Kl0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lNGdk5BNzd7mdbSnSRKvWCy8TYLnBe7T1mwoKNUGmIDjraLbbl1xQ1QkDMfVtt8pZ
 nktsI3SJXdQX0OB0y2i9K/7tYHv7v2t2EpPPM71nbHODbKYxyp0XZFIBsQbCR3W6yp
 PPdunKaZficLqU7byoPMydXewMk+quRtV0tnmvjZphDSENdquexhljyjofraFTPHRK
 EYBkPA6ueSIa26tuaTmIU135CDVPnbr0rgJJ65+AeETN8ByfeWXPyphcRpwKLr9ICK
 LuzlCMnLLGuP6Qau3BUFuGCep/3PTVmldQ8552AVD7lMJJ57VdvL+N/xA2ahwKhHDf
 vTgKamiNOYQOg==
Message-ID: <sashiko-outbox-284780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/13] drm/xe/vf: Document that page offlining
 configfs is ignored
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261222175933.888879-4-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-4-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:10:47 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: xe_device_has_vram_page_offline() not used in debugfs
  checks
--

commit d8efb9964675202e06c927b60679c2cdd06ae7c9
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Document that page offlining configfs is ignored

This commit documents that enable_vram_page_offline and
bad_page_decay_secs are ignored on VFs, resolves both policies without
reading configfs on VFs, and adds xe_device_has_vram_page_offline() to
centralize the platform check.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_devic=
e.h
> index 6b1e48369bdd5..63efbfb071c2d 100644
> --- a/drivers/gpu/drm/xe/xe_device.h
> +++ b/drivers/gpu/drm/xe/xe_device.h
> @@ -190,6 +190,15 @@ static inline bool xe_device_has_mert(const struct x=
e_device *xe)
>  	return xe->info.has_mert;
>  }
> =20
> +static inline bool xe_device_has_vram_page_offline(const struct xe_devic=
e *xe)
> +{
> +	/*
> +	 * TODO: Replace with xe->info.has_vram_page_offline once the feature f=
lag is
> +	 * plumbed through device info.
> +	 */
> +	return xe->info.platform =3D=3D XE_CRESCENTISLAND;
> +}

[Severity: Low]
Should xe_ttm_vram_debugfs_init() and is_crescent_island_pf() also use
xe_device_has_vram_page_offline()?

xe_ttm_vram_debugfs_init() in drivers/gpu/drm/xe/xe_ttm_vram_mgr.c still
checks xe->info.platform !=3D XE_CRESCENTISLAND before creating
vram_bad_pages, and is_crescent_island_pf() in xe_debugfs.c hardcodes
the same platform check for inject_mempage_offline{,_trigger}.

Leaving those open-coded means future platforms enabled via
xe_device_has_vram_page_offline() will silently miss those debugfs
interfaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175933.8888=
79-1-lukasz.laguna@intel.com?part=3D3
