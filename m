Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEB6606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrZQS8VX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEDFF10E441;
	Tue,  8 Dec 2026 12:38:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C3A710E441
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:38:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 26B1D40179;
 Tue,  8 Dec 2026 12:38:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBA501F00936;
 Tue,  8 Dec 2026 12:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796733496;
 bh=BUOpqkyyfS6h/ch3PYTwcfc7TILpare+PfnvzbZdAEQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GrZQS8VXaMD4qJq5Nl0x3JtDTjiUEIejadwlH3zoSdhTUo6WfJvzrykvtvuGULqCM
 wD0nR+vL4wYJmU09nwNs6JBifkfiSVQB2z9CfA3vxvJj99/R/228t4Wls7W1pT95Wr
 ZNRl8R4mOKySOBg7esOOXAbP43gH4x9QkhwoXBO+Dh+N6XEE2/EDNlIGv/JT6pdyxW
 sYuW6MJaBrgzK8gkfJHS4lbR8pm5lVo7pl3xXlL/i7lVvfOXiurSZaHC0/RfEV/RUm
 ksdou/IUsTpXwaffrRf3aObidzPuHYXJGiT9P0jEAZA6r8xuMd2XEjKPOWhpPPlP5D
 dsVcDRnke9tuA==
Message-ID: <sashiko-outbox-256480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/8] drm/xe: Define VRAM regions and pools
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208120838.1094716-4-piotr.piorkowski@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
 <20261208120838.1094716-4-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:38:15 +0000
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
- [Low] drm/xe: VRAM zones doc in xe_vram_types.h contradicts
  top-carving policy
--

commit 37976a2aa2244d66ed0a0cae18e78b3bfcf90336
Author: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>

drm/xe: Define VRAM regions and pools

This commit adds struct xe_vram_pool, enum xe_vram_binding, and a
kernel-doc section describing how VRAM regions, zones, and pools relate,
and includes that documentation in xe_mm.rst.

> diff --git a/drivers/gpu/drm/xe/xe_vram_types.h b/drivers/gpu/drm/xe/xe_v=
ram_types.h
> index 646e3c12ae9f7..4e64db4aedd7a 100644
> --- a/drivers/gpu/drm/xe/xe_vram_types.h
> +++ b/drivers/gpu/drm/xe/xe_vram_types.h
> @@ -15,6 +15,141 @@

[ ... ]

> + * By default a tile region has a single zone, zones[0], spanning the wh=
ole
> + * usable range. zones[0] always backs the general pool. Before the mana=
ger
> + * is initialized, a dedicated zone can be carved out of the bottom of t=
he
> + * region. It takes the next free index, and zones[0] is shrunk from the
> + * bottom by the same size.
> + *
> + * The VRAM BAR maps a region from its bottom, so on small BAR only the
> + * bottom of the region is CPU visible. A zone is a single range, and on=
ly
> + * zones[0] may cross the end of the CPU visible range. A dedicated zone
> + * therefore has to fit in the CPU visible range, leaving some of it to
> + * zones[0].
> + *
> + * Example of a region split for a CPU visible kernel pool and of a regi=
on
> + * with the default layout::
> + *
> + *         xe_vram_region "tile0" (VRAM region id 0, binding TILE)
> + *         ,------------------------------------------------------------=
-.
> + *         | ttm: struct xe_ttm_vram_mgr (one manager)                  =
 |
> + *         | .---------------------------------------------------------.=
 |
> + *         | |  zones[1]                 |  zones[0]                   |=
 |
> + *         | |  offset 0                 |  offset zone_size           |=
 |
> + *         | |  size   zone_size         |  size   usable - zone_size  |=
 |
> + *         | |  own buddy allocator      |  own buddy allocator        |=
 |
> + *         | `---------------------------------------------------------'=
 |
> + *         `------------------------------------------------------------=
-'

[Severity: Low]
Does this section contradict the zone-carving rule in
drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h?

The XE_TTM_VRAM_MGR_ZONE_ALIGN doc from commit "drm/xe: Define zoned VRAM
manager types" says a new zone is carved from the top of the region by
default so zones[0] stays at offset 0 for 1G PTE alignment, and is only
carved from the bottom when it must be CPU visible on small BAR.

Here the text unconditionally describes carving from the bottom, and the
diagram shows zones[1] at offset 0 with zones[0] shifted by zone_size
without qualifying it as the small-BAR layout.

Updating this section to describe top-carving as the default and small BAR
as the exception would keep the rendered xe_mm.rst documentation aligned
with xe_ttm_vram_mgr_types.h and the later xe_vram_pool_create().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208120838.1094=
716-1-piotr.piorkowski@intel.com?part=3D3
