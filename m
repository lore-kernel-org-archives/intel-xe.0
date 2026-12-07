Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3182A606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 16:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ls/ZuXWK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EABD610F4A5;
	Mon,  7 Dec 2026 16:39:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B80810F4A5
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 16:39:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E15CC4246F;
 Mon,  7 Dec 2026 16:39:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2F011F00A07;
 Mon,  7 Dec 2026 16:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796661587;
 bh=gbV78i/PzmF1mIvh0ja0jfAZqTXye70U7SwRjWTEEAA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ls/ZuXWKbAeehnC8EU7d1aGv12nucShxwqWQya0+IsVo+nWx2vfPTzn45380I+Q57
 fmxIwRC4WBM+50SqqZwPzVw4Q67ms3wubZ0kV1MY76TV/Evm8u280RXE/mXwjHW9qX
 bCsycDvJJIG68q7FQT0JMmv2D3GW6tP1BIsiL8EVyyLoauL5Dh2l2HzQVfCltu2rOi
 JPuyTkcK8+194xuwwTC1ab0cgJkjP7lCRiIoLV7nY/Uy3nMWPN4TJ1HP5yDzdttmMI
 h+rs3Q12QgS2XvoaSLNEd/uKpAhOqBAFwcy+CNapSOOFp3SpajPVhgsCj9S0oXIuji
 KMW6mEW3L4OHQ==
Message-ID: <sashiko-outbox-254498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/8] drm/xe/vram: Allow splitting a region into pools
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207143700.833625-7-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
 <20261207143700.833625-7-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:39:47 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: bottom zone split in xe_ttm_vram_mgr_add_zone()
  breaks 1G alignment
- [Medium] drm/xe: -ENOSPC on immutable zone checks triggers full-zone
  TTM eviction
--

commit 60528f98fb032ab0de3b66f706a760c6b9126997
Author: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>

drm/xe/vram: Allow splitting a region into pools

This commit adds xe_ttm_vram_mgr_add_zone() and xe_vram_pool_create() to
carve a dedicated kernel VRAM zone out of the bottom of zones[0] before
the VRAM manager is initialized.

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index 0c7954eaaa4f2..e9824eae1f5b1 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -625,6 +625,47 @@ void xe_ttm_vram_mgr_setup_zones(struct xe_ttm_vram_=
mgr *mgr, u64 size)
>  	mgr->num_zones =3D 1;
>  }

[ ... ]

> +struct xe_ttm_vram_mgr_zone *
> +xe_ttm_vram_mgr_add_zone(struct xe_ttm_vram_mgr *mgr, u64 size)
> +{
> +	struct xe_ttm_vram_mgr_zone *zone0 =3D &mgr->zones[0];
> +	struct xe_ttm_vram_mgr_zone *zone;

[ ... ]

> +	if (!size || !IS_ALIGNED(size, XE_TTM_VRAM_MGR_ZONE_ALIGN) ||
> +	    size >=3D zone0->size)
> +		return NULL;
> +
> +	zone =3D &mgr->zones[mgr->num_zones++];
> +	*zone =3D (struct xe_ttm_vram_mgr_zone) {
> +		.offset =3D zone0->offset,
> +		.size =3D size,
> +	};
> +	zone0->offset +=3D size;
> +	zone0->size -=3D size;

[Severity: Medium]
Does carving a new zone from the bottom of zones[0] at SZ_2M alignment
break 1 GiB alignment for the entire general VRAM pool?

Because xe_ttm_vram_mgr_init_zones() initializes zones[0]'s buddy
allocator at zone-relative offset 0, every 1 GiB buddy block lands at
region offset zone0->offset + N * SZ_1G.  Whenever a sub-1 GiB kernel
pool is created (which xe_vram_pool_create() requires on small-BAR
devices where size must fit below vram->io_size), zone0->offset is no
longer 1 GiB aligned.

This causes xe_pt_hugepte_possible() to silently demote all Level-2
(1 GiB) huge-page GPU PTEs in zones[0] to 2 MiB PTEs, increasing TLB
pressure and page-table memory overhead.  It also causes
xe_ttm_vram_mgr_new() to reject explicit XE_BO_FLAG_NEEDS_1G allocations
in zones[0].

On full-BAR devices, carving the dedicated zone from the top of zones[0]
instead of the bottom would keep zones[0].offset at 0 while keeping the
kernel zone CPU visible.

[Severity: Medium]
Can shifting zone0->offset and splitting into multiple zones trigger
futile full-zone TTM eviction via the -ENOSPC returns in
xe_ttm_vram_mgr_new()?

With a single zone at offset 0, the !zone and
!IS_ALIGNED(zone->offset, min_page_size) checks in xe_ttm_vram_mgr_new()
were unreachable.  Once zone0->offset is shifted to a 2 MiB boundary, an
allocation with XE_BO_FLAG_NEEDS_1G (or a placement range straddling a
zone boundary) hits one of those checks and returns -ENOSPC.

Because try_add_system() marks XE_PL_TT with TTM_PL_FLAG_FALLBACK,
ttm_bo_mem_space() enters pass 2 with eviction enabled, where
ttm_bo_alloc_at_place() and ttm_bo_evict_cb() convert -ENOSPC into
-EBUSY.  TTM then evicts every unpinned BO in the intersecting zone to
system memory even though eviction cannot change zone boundaries or
zone->offset alignment.

Returning -E2BIG avoids eviction but also aborts fallback to subsequent
placements in ttm_bo_alloc_resource(), so avoiding misaligned zone
offsets or using a non-evicting fallback path would be needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207143700.8336=
25-1-piotr.piorkowski@intel.com?part=3D6
