Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F6E606A33E
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 15:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFcg3B+5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 839F310F336;
	Sat, 19 Dec 2026 15:54:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFB3210F336
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 15:54:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 732706193A;
 Sat, 19 Dec 2026 15:54:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 171DE1F000D9;
 Sat, 19 Dec 2026 15:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695688;
 bh=Pa05O9DvMbPFDivgfpyKVoyZY7kqxuNlbAKNfbjxoQY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iFcg3B+5KqTehzlHNigfBh0WNUVZEev3wuLKH4cEKU1SF1RaSOnhK9bi4DNBARTd9
 xuahdUsI63RmhYsAZhvv+Mc524Kk8Xy69I07PjYLCk2heEPZLEphHl96TI4AAqrXZn
 aLxCsqSJpuyWiy/1GtZ3nnF6/RDeAWr41Nu8Rm/un8gNj5WcqaLnPgD1iRPlL0oWqJ
 6IIylByY6b8ibFu8AQf6kD3pVhhFuCO8LCRDH4A5kKXNlgDF7SxuVkmUVZX6IE6xcb
 3pnRF/i1LvVkkAK+W86lVZi2P0JilqAuFX10vDbUcJ7Y7Mk4sEguSye9Fa6+uf7vGl
 wre+Vq8M5oyxA==
Message-ID: <sashiko-outbox-279628@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/13] drm/xe/vf: Query and reserve bad LMEM pages at
 init
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261219153903.359273-5-lukasz.laguna@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-5-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:54:47 +0000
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
- [Medium] drm/xe/vf: stale bad LMEM page reservations persist after VF
  migration
--

commit 0b1899f9e2c3f31272a351a63d1518d691bd672c
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Query and reserve bad LMEM pages at init

This commit adds a VF2PF_QUERY_BAD_PAGES query during VF GuC
initialization on discrete GPUs and reserves any reported bad LMEM
pages in the VRAM manager.

> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 2201038774138..1e7aab166dc45 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c

[ ... ]

> @@ -1348,6 +1349,8 @@ static int vf_guc_min_load_for_hwconfig(struct xe_g=
uc *guc)
>  	if (ret)
>  		goto err_out;
> =20
> +	xe_gt_sriov_vf_bad_pages_query_and_reserve(gt);
> +
>  	return 0;
> =20
>  err_out:

[Severity: Medium]
As reported by Piotr Pi=C3=B3rkowski on v1 [1], what happens to reserved bad
LMEM pages after a VF is live-migrated to a different physical GPU?

vf_reserve_bad_page() calls xe_ttm_vram_handle_addr_fault() with
permanent =3D true, which marks each page XE_PAGE_OFFLINE_HARD.  Those
entries are skipped by xe_ttm_vram_decay_gc_worker() and stay reserved
until driver teardown unless explicitly restored.

VF migration stays enabled on discrete platforms with VRAM RAS, and
vf_post_migration_recovery() neither clears old reservations nor
re-queries bad pages.  After migration, healthy destination pages at
source bad PFNs stay leaked while destination bad pages stay allocatable.

The commit message defers post-migration re-querying to a follow-up
series, but leaves migration enabled and stale reservations unhandled.
Should migration be disabled until clearing and re-querying are in place?

[1] https://lore.kernel.org/r/20261214130442.vcvzf4pu4utarfd4@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219153903.3592=
73-1-lukasz.laguna@intel.com?part=3D4
