Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA48A606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 16:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqGCSmGj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEB7C10E474;
	Mon,  7 Dec 2026 16:17:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8D6310E474
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 16:17:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4B18261D7C;
 Mon,  7 Dec 2026 16:17:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58571F00A1A;
 Mon,  7 Dec 2026 16:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796660251;
 bh=CvPRHtEKLprl1ZDxexQk9ileAyqTJav8gk6addwthDc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MqGCSmGjqjEAnsBvy5ck6+WGzQlEkm1EAvO+EjnOfslA1LhUg9CGF7luEH4zwiaqE
 koFUtB9UCTnJJoSLOZ5nz7qVIA5X4KjeND0dP8j43nKSBi3gzl3F/PxJOLZj3R1W+V
 WcczPviyvWblhUhzovLFmsOjj8LL7i3pGYIPrLttWTRkdsmrWUv/0dCONcBHwDU+O+
 r1x+s781V+JJAdAIiw9bwgensyOBTHr9All8/pEx6u/k/ujxoG4QQL5w+JDKOTwJKu
 FFE6mBbrM7i7bXxErAKpAvYgDZtfb1bgK4+ddg0uaNnPPiEWZCdZsrrzI5ob/VwXfo
 JCsC0suQUk5xg==
Message-ID: <sashiko-outbox-254448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/8] drm/xe/ttm: Back each VRAM zone with its own
 buddy allocator
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207143700.833625-6-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
 <20261207143700.833625-6-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:17:31 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/ttm: xe_ttm_vram_mgr_new() returns -ENOSPC on
  impossible zone checks
--

commit ee0ebb176632597b288f1b7c3a07839d30ba5fc6
Author: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>

drm/xe/ttm: Back each VRAM zone with its own buddy allocator

This commit replaces the single region-wide gpu_buddy in xe_ttm_vram_mgr
with one buddy allocator per VRAM zone, making buddy block offsets zone
relative and tracking usage per zone.

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index bc01feb005f29..0c7954eaaa4f2 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

[ ... ]

> @@ -135,13 +184,21 @@ static int xe_ttm_vram_mgr_new(struct ttm_resource_=
manager *man,
> =20
>  	INIT_LIST_HEAD(&vres->blocks);
> =20
> +	zone =3D xe_ttm_vram_mgr_select_zone(mgr, (u64)place->fpfn << PAGE_SHIF=
T,
> +					   (u64)lpfn << PAGE_SHIFT, &exact);
> +	if (!zone) {
> +		err =3D -ENOSPC;
> +		goto error_fini;
> +	}
> +	vres->zone =3D zone;

[ ... ]

> +	/*
> +	 * Buddy offsets are relative to the zone, so an allocation aligned
> +	 * within the zone is only aligned in the region if the zone offset is
> +	 * aligned too.
> +	 */
> +	if (!IS_ALIGNED(zone->offset, min_page_size)) {
> +		err =3D -ENOSPC;
> +		goto error_fini;
> +	}

[Severity: Medium]
Can returning -ENOSPC for these two zone checks trigger a futile eviction
storm in TTM?

Zone boundaries and offsets are fixed at init time, so evicting buffers can
never satisfy a placement that spans zones or an alignment larger than the
zone offset (for example, an XE_BO_FLAG_NEEDS_1G allocation requesting SZ_1G
alignment against a SZ_2M-aligned zone once multiple zones are in use).

In TTM, ttm_bo_alloc_at_place() converts -ENOSPC to -EBUSY when eviction is
allowed, so ttm_lru_walk_for_evict() -> ttm_bo_evict_cb() retries after each
eviction, keeps getting -ENOSPC mapped to -EBUSY, and evicts every evictable
BO in the intersecting zone(s) before failing or falling back.

Returning a non-evicting error such as -E2BIG or -EINVAL, like the
impossible-range check earlier in xe_ttm_vram_mgr_new(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207143700.8336=
25-1-piotr.piorkowski@intel.com?part=3D5
