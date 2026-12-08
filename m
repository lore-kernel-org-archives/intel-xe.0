Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D714606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Crt+ViUd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4BDE10E118;
	Tue,  8 Dec 2026 13:17:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D6D210E118
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 13:16:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D685C43A30;
 Tue,  8 Dec 2026 13:16:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88351F0092B;
 Tue,  8 Dec 2026 13:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796735816;
 bh=Ii1nqfO4iVb8qgPeVzEmZuBKdOYjZ4wEqcBALWS7Mxc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Crt+ViUdjUzogQpwr6e4pSELiSHNxrlQbre+QnJJFXTyx49xovyMR0QFYD+WKoDBs
 9iYvHIx3laKb+n5N6U7k2NUxj0q6QfZ8H3Nv+hzLFCokP0T0cY175NDjm/aq++X3js
 3ff1EHvOeFWZAN7MDqcgO6DA2GLbbU1rmoH8/cydnC85LFkVGkvMWgpIHkiBuFCLxz
 6LvGPsjB1+Iya3FbKTjKTykyATcgAKR/SFZYbnHv7xUJ5s921cofG4VTQd6lO5D6p2
 TQ2RJzHFaoEklDRShbT5E1huEC77N/6OAj8NuO3ZoR0aCoVWThd1gnurYYVmACrzd6
 feydP7jesYoLw==
Message-ID: <sashiko-outbox-256600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 6/8] drm/xe/vram: Allow splitting a region into pools
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208120838.1094716-7-piotr.piorkowski@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-7-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 13:16:56 +0000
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
- [Low] drm/xe: stale VRAM zones kernel-doc contradicts
  xe_vram_pool_create()
--

commit c213fa5fe3de67dc4517ce9892490d78b2760381
Author: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>

drm/xe/vram: Allow splitting a region into pools

This commit adds xe_ttm_vram_mgr_add_zone() and xe_vram_pool_create() to
carve a dedicated zone out of a tile VRAM region before its manager is
initialized, placing it at the top on full BAR and at the bottom on small
BAR.

> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index e6b64faab824f..a74cf941495f9 100644
> --- a/drivers/gpu/drm/xe/xe_vram.c
> +++ b/drivers/gpu/drm/xe/xe_vram.c

[ ... ]

> +struct xe_vram_pool *xe_vram_pool_create(struct xe_vram_region *vram,
> +					 enum xe_vram_pool_purpose purpose, u64 size)
> +{

[ ... ]

> +	/* On small BAR, only the general pool may cross the end of the CPU vis=
ible range */
> +	small_bar =3D vram->io_size < vram->usable_size;
> +	if (small_bar && zone0->offset + size >=3D vram->io_size) {
> +		xe_log_err(xe, VRAM, -ENOSPC,
> +			   "%s[%u]: no room for a %s VRAM pool of 0x%llx bytes in the CPU vis=
ible range\n",
> +			   stringify_vram_binding(vram->binding), vram->id,
> +			   stringify_vram_pool_purpose(purpose), size);
> +		return NULL;
> +	}
> +
> +	pool =3D vram_pool_alloc(vram, purpose, NULL);
> +	if (!pool)
> +		return NULL;
> +
> +	zone =3D xe_ttm_vram_mgr_add_zone(&vram->ttm, size, !small_bar);

[Severity: Low]
Should the "VRAM regions, pools and zones" kernel-doc in
drivers/gpu/drm/xe/xe_vram_types.h be updated to match?

xe_vram_pool_create() carves a dedicated zone from the top on full BAR and
only from the bottom on small BAR.

The Zones section in drivers/gpu/drm/xe/xe_vram_types.h (included in
Documentation/gpu/xe/xe_mm.rst) still states that dedicated zones are
carved from the bottom and shows zones[1] at offset 0 in its diagram
without noting that this layout is specific to small BAR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120838.1094=
716-1-piotr.piorkowski@intel.com?part=3D6
