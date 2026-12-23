Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDB0606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 09:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awbKRH2d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94D2E10E17B;
	Wed, 23 Dec 2026 09:53:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F5B510E17B;
 Wed, 23 Dec 2026 09:53:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C7658412A0;
 Wed, 23 Dec 2026 09:53:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F12C1F000D9;
 Wed, 23 Dec 2026 09:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798019591;
 bh=BVo+yy77NO5fmm/I8IubVFPMjwm1PAWNGa7r+bMuCRo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=awbKRH2dz0lszTxYGgSMIj+ECX1cOfLnu1IrYELNp0A/inJveFBm7F2LJrHx7UnEj
 xPfrsBzRIBzFDwQxD4ZscoEjJWlxNKHs7mFx4fMG2N8xRZaeAfYs84rMAazDuhSFza
 41rmC2AvDv4IaB+ZVx00BSoopsIEgbu5CzvGP7T7Umk0vQXVgM5VVNBLtzZqh+RaMH
 ZzP1y6EAAnmaQchFLR9sW2RIqe6NNnlMkfiHnID9WtMpjOy88HBF4jWY68XgiP18Wl
 xbOmON4Fw0ppH8axttLMGcYrJg3MHUpdN3Jp4UBLncjEmDiiyluwHfxfHEzHnKBkwW
 qTiIsnmWqvi+A==
Message-ID: <sashiko-outbox-285882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] drm/xe: Let callers pick the GGTT address of a
 fixed BO
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261223093947.2381297-4-suraj.kandpal@intel.com>
References: <20261223093947.2381297-1-suraj.kandpal@intel.com>
 <20261223093947.2381297-4-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 09:53:11 +0000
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
- [Medium] drm/xe: out-of-BAR2 ioremap for stolen BOs via
  xe_bo_ggtt_insert_at()
--

commit 6b1c2e1aa068e688443a327252fa406ecf036ed4
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/xe: Let callers pick the GGTT address of a fixed BO

This commit adds xe_bo_create_pin_map_at_ggtt_novm() and
xe_bo_ggtt_insert_at() so callers can request a specific GGTT address for
a pinned, mapped BO, falling back to below or above that range if it is
already occupied.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index ac5dacdd51b23..f8ae5252ce1f6 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -2772,10 +2772,25 @@ static int __xe_bo_fixed_placement(struct xe_devi=
ce *xe,
>  	return 0;
>  }
> =20
> +static int xe_bo_ggtt_insert_at(struct xe_ggtt *ggtt, struct xe_bo *bo,
> +				u64 ggtt_offset, struct drm_exec *exec)
> +{
> +	u64 ggtt_end =3D ggtt_offset + xe_bo_size(bo);
> +	int err;
> +
> +	err =3D xe_ggtt_insert_bo_at(ggtt, bo, ggtt_offset, ggtt_end, exec);
> +	if (err =3D=3D -ENOSPC)
> +		err =3D xe_ggtt_insert_bo_at(ggtt, bo, 0, ggtt_offset, exec);
> +	if (err =3D=3D -ENOSPC)
> +		err =3D xe_ggtt_insert_bo_at(ggtt, bo, ggtt_end, U64_MAX, exec);
> +
> +	return err;
> +}

[Severity: Medium]
Can this bind a stolen BO above the PCI BAR2 mappable aperture on pre-MTL
integrated GPUs?

When xe_ttm_stolen_cpu_access_needs_ggtt(xe) is true,
xe_bo_create_pin_map_at_aligned() calls xe_bo_vmap() ->
__xe_ttm_stolen_io_mem_reserve_stolen(), which sets
mem->bus.offset =3D xe_bo_ggtt_addr(bo) + mgr->io_base with no BAR2 check.

If firmware mapped the initial framebuffer above BAR2, or the fallback
[ggtt_end, U64_MAX) lands there, ttm_bo_ioremap() calls ioremap_wc() past
BAR2.  That either fails initial framebuffer takeover or maps physical
space outside BAR2 and exposes it to fbdev.

Should xe_bo_ggtt_insert_at() cap the GGTT placement to the BAR2 length
when XE_BO_FLAG_STOLEN and xe_ttm_stolen_cpu_access_needs_ggtt(xe) apply?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223093947.2381=
297-1-suraj.kandpal@intel.com?part=3D3
