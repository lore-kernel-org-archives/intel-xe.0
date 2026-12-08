Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADACA606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZN35R0Ng
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B6E810E118;
	Tue,  8 Dec 2026 13:07:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA5BB10E716
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 13:07:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9A05B404BE;
 Tue,  8 Dec 2026 13:07:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264571F00936;
 Tue,  8 Dec 2026 13:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796735243;
 bh=z4/MKEXBp9gDbsl/mf19pQyGwPl5FhNbt95NJCyty5Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZN35R0Ng7Rcgzydm/dDPB5vw9DGr+G7ExXI2WiYCkmKTqA8iamvqKwMg+ehKa1NsA
 o5RJIJ1QNEqK4fVcu9a/CCPiobjslT1fVP0s9wYtLlIrHq75yinodvFN1y9r80sbBo
 zCYfqlspYokKtKVxjPHvBGASwe9PCpE8Q5NC/zl2JcZOvIH68g5cMubdblRMOH/XoF
 J6Dlt2CUVOskgrXk+2wk8YLFHHmAhHrgYC+i3cM9oLjcslH8/ataevhb/9hPUQu7QB
 aCRN3o72+Au2tj8QzPbpwj0ir/DmDRB/W85biAkBIPB+7OntYFPT77ccnjRidP3T6F
 QgOLb6tJabvWw==
Message-ID: <sashiko-outbox-256574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/8] drm/xe/ttm: Back each VRAM zone with its own
 buddy allocator
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208120838.1094716-6-piotr.piorkowski@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-6-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:07:21 +0000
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
- [Medium] drm/xe: xe_ttm_vram_mgr_new() returns -ENOSPC before zone
  -E2BIG checks
--

commit 744f111ed4979c8f939a02061015039fd5075f8f
Author: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>

drm/xe/ttm: Back each VRAM zone with its own buddy allocator

This commit replaces the region-wide VRAM buddy allocator with one
gpu_buddy per zone and updates the VRAM manager, resource cursor, SVM,
and RAS paths to use zone-relative offsets and per-zone CPU visible
accounting.

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index bc01feb005f29..0efc0a9e8d1d5 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

[ ... ]

> @@ -135,13 +184,22 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_=
manager *man,
> =20
>  	INIT_LIST_HEAD(&vres->blocks);
> =20
> +	/* don't trigger eviction for the impossible, zones are fixed */
> +	zone =3D xe_ttm_vram_mgr_select_zone(mgr, (u64)place->fpfn << PAGE_SHIF=
T,
> +					   (u64)lpfn << PAGE_SHIFT, &exact);
> +	if (WARN_ON_ONCE(!zone)) {
> +		err =3D -E2BIG;
> +		goto error_fini;
> +	}
> +	vres->zone =3D zone;

[ ... ]

> @@ -154,23 +212,35 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_=
manager *man,
>  	if (tbo->page_alignment)
>  		min_page_size =3D (u64)tbo->page_alignment << PAGE_SHIFT;
> =20
> -	if (WARN_ON(min_page_size < mm->chunk_size)) {
> +	if (WARN_ON(min_page_size < zone->mm.chunk_size)) {
>  		err =3D -EINVAL;
>  		goto error_fini;
>  	}
> =20
> +	/*
> +	 * Buddy offsets are relative to the zone, so an allocation aligned
> +	 * within the zone is only aligned in the region if the zone offset is
> +	 * aligned too. Evicting can't change the zone offset.
> +	 */
> +	if (!IS_ALIGNED(zone->offset, min_page_size)) {
> +		err =3D -E2BIG;
> +		goto error_fini;
> +	}

[Severity: Medium]
Can these -E2BIG checks still trigger eviction when VRAM is nearly full?

Earlier in xe_ttm_vram_mgr_new(), ttm_resource_init() adds tbo->base.size
to man->usage, and the ttm_resource_manager_usage(man) > man->size check
returns -ENOSPC before either zone check runs.

When an allocation needs a larger alignment than zone->offset provides
while VRAM usage plus tbo->base.size exceeds man->size, TTM converts
-ENOSPC to -EBUSY in ttm_bo_alloc_at_place() and evicts resident BOs until
man->usage <=3D man->size before failing with -E2BIG.

Moving xe_ttm_vram_mgr_select_zone() and the zone->offset alignment check
before kzalloc_obj(*vres) and ttm_resource_init() would reject impossible
placements with -E2BIG immediately without triggering eviction.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120838.1094=
716-1-piotr.piorkowski@intel.com?part=3D5
