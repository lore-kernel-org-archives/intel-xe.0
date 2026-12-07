Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59854606A33F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORg8PtNp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2126110F40E;
	Mon,  7 Dec 2026 15:36:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2B5F10F40E
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 15:36:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 232B761DC9;
 Mon,  7 Dec 2026 15:36:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC66E1F0093B;
 Mon,  7 Dec 2026 15:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796657798;
 bh=/hfk679pI5h8fZMOOqN7o8vQWLq+Bs1t/qkR6mZ0/c4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ORg8PtNpZFspBE+ELPimo9dn5rcA4VFuEzcsnCkUoY6IYoNBofLuZzC3N84ah7JeG
 4IqE8mogZFOMf1fLXLHfCa/dgg0KsJOhYHjhehZX5I1baM4l9fRlUDMGlCoSnXb1yu
 nMncSgqsPpjnkVAtU1OFWWQVqbaVbq4NQRAehWJAZy88kjITjGfIT9PiKIFKbpEPSc
 eh2Ahw3sSvZgiq2+Ixy12wluk5NAOc5ib17O9TBtFeFDDM2SMdgTT9ojBHulrCEFxg
 TeMcB0BRVZoRgQIPijh09ZgjSNzet40NWWhgo+qj+BvMxNQne+hZCrBc5IyWZORUa/
 MgT2sYXuKo4qg==
Message-ID: <sashiko-outbox-254368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/8] drm/xe: Define zoned VRAM manager types
To: =?utf-8?b?UGnDs3Jrb3dza2ksIFBpb3Ry?= <piotr.piorkowski@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207143700.833625-3-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
 <20261207143700.833625-3-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:36:38 +0000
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
- [Medium] drm/xe: SZ_2M zone-relative buddy alignment breaks 1G huge
  PTEs
--

commit 8a0949ae0ab0a1dbff962a5c8f1fe761ad44d978
Author: Piotr Pi=C3=B3rkowski <piotr.piorkowski@intel.com>

drm/xe: Define zoned VRAM manager types

This commit adds struct xe_ttm_vram_mgr_zone and zone fields to the VRAM
manager and resource types so a VRAM region can be split into multiple
buddy-backed zones.

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h b/drivers/gpu/drm=
/xe/xe_ttm_vram_mgr_types.h
> index 0a6d8f8c2aa83..73eb05d9ed0df 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h

[ ... ]

> +/**
> + * define XE_TTM_VRAM_MGR_ZONE_ALIGN - Required alignment of a zone offs=
et
> + *
> + * Buddy offsets are relative to the start of the zone, so a block align=
ed
> + * within the zone is only aligned in the region if the zone offset is. =
Align
> + * zone offsets to the largest VRAM page size in regular use (2M).
> + */
> +#define XE_TTM_VRAM_MGR_ZONE_ALIGN	SZ_2M

[Severity: Medium]
Does aligning zone offsets to only SZ_2M break 1 GiB huge PTEs and
XE_BO_FLAG_NEEDS_1G allocations in any shifted zone?

Contrary to the comment, Xe uses 1 GiB leaf PTEs in regular operation
(MAX_HUGEPTE_LEVEL is 2 in drivers/gpu/drm/xe/xe_pt.h), and
xe_pt_hugepte_possible() requires IS_ALIGNED(dma, size) on each buddy
block.

Because each zone's buddy allocator starts at offset 0, every 1 GiB
block in a shifted zone lands at an unaligned region offset.  Carving a
sub-1 GiB kernel zone from the bottom of VRAM therefore silently demotes
every 1 GiB mapping in the general zone to 2 MiB PTEs.

This also breaks XE_BO_FLAG_NEEDS_1G allocations from
xe_bo_init_locked().  In commit "drm/xe/ttm: Back each VRAM zone with
its own buddy allocator", xe_ttm_vram_mgr_new() returns -ENOSPC on a
misaligned zone->offset, so TTM evicts the whole zone before failing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207143700.8336=
25-1-piotr.piorkowski@intel.com?part=3D2
