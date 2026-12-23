Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD73D606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHfMsUKP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55B3310E0D7;
	Wed, 23 Dec 2026 11:34:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 584C010E84D
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:34:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F0B3E42DB4;
 Wed, 23 Dec 2026 11:34:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17D31F000D9;
 Wed, 23 Dec 2026 11:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798025653;
 bh=5puOZnjEkRU/cvdyvrbieA8v0JVN5Hzz1C7OWbgKCeE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nHfMsUKPjWfN/f0IpvkR6V04AKKXOpxcg+1CPrNa75KKIq591mDZeu+/9mLEE5wvf
 MsJ297gAOBTwU77iEunfP5EgyNQlLQC9Ihw5pKZJ3uUOTU4Q1laKFEXj6lxDfD8n8s
 59cxdRvCAqf7r/pzKvJh1ekgYElaLQKcrBSVAti9P+W7SWoKPVM9G3Y2nHULjQbr8l
 98WfBCy25B/NgH2W0f77phXLwrMK4oBw0eqrEl54XFTZZACVm9QanllmuB73ucUyyD
 MwfikdCCH7w1GTL4Np8bmuFtBE5HgsseHlc1WH0JLfk6pb+1sMxk+oowOLHaoqRLcW
 GRXuLknQYWXow==
Message-ID: <sashiko-outbox-285998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 03/19] [DO_NOT_MERGE] drm/xe/vf: Document that page
 offlining configfs is ignored
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-24-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-24-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:34:13 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: xe_device_has_vram_page_offline() misses open-coded
  debugfs checks
--

commit c908ec42f8eedf77e863556dd65f2111e6de9c19
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Document that page offlining configfs is ignored

This commit documents that the VRAM page offlining configfs attributes are
ignored on VFs, resolves the page offlining and bad page decay policies in
dedicated helpers, and adds xe_device_has_vram_page_offline() to check for
page offlining support in a single place.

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
> +
>  static inline bool xe_device_is_in_reset(struct xe_device *xe)
>  {
>  	return atomic_read(&xe->in_reset);

[Severity: Low]
Should xe_ttm_vram_debugfs_init() and is_crescent_island_pf() also use
xe_device_has_vram_page_offline()?

xe_ttm_vram_debugfs_init() in drivers/gpu/drm/xe/xe_ttm_vram_mgr.c still
open-codes the XE_CRESCENTISLAND check before creating vram_bad_pages, and
is_crescent_island_pf() in drivers/gpu/drm/xe/xe_debugfs.c does the same
to gate inject_mempage_offline and inject_mempage_offline_trigger.

Enabling page offlining for a future platform in
xe_device_has_vram_page_offline() would silently leave those debugfs
interfaces disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D3
