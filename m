Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F602606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hS3zBTSA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35A4610F092;
	Wed, 23 Dec 2026 11:40:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A382110F092
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:40:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2265B60239;
 Wed, 23 Dec 2026 11:40:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAB901F000D9;
 Wed, 23 Dec 2026 11:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798026027;
 bh=r5pG4KobAmvaQBBC/4tJ3+6dRhX1GqHo43cAtPLHvJo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hS3zBTSAzL6sLECucqJQahmdDKhIT9HKJLC7r9S6IgkTW3z2WC+X2uozBIMsVE4or
 WE+R46VdvsBLOqylcj52X5ft3uLj3Dc2q9ugACL04x4efUyT7V+qT8PASyuSEN/fz8
 lu3UO/vfP4jwjsUNL2flb4BxadXWfiHhxTDbVnpaH23WEZvxjdArxhaF1OjaDlqB+r
 9hwH9SyfsTO9sdyWWboZKXgi6ZBg/kSOZxjn9BUkLIRdo4zqZw99U+j4UeiUvocNuk
 tk8ulswRv9FqXFGJueZHLaBeJk4O6UApba8rA/pK52+/LnoEIMv+AsR3JhrNFogEGN
 5hE0rviDxK8DQ==
Message-ID: <sashiko-outbox-286009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/19] [DO_NOT_MERGE] drm/xe/vf: Query and reserve
 bad LMEM pages at init
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-26-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-26-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:40:27 +0000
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
- [Low] drm/xe/vf: start wrap in vf_query_and_reserve_bad_pages()
  infinite loop
--

commit 99ced99e3f106a4b062bb7a92eacd9076f8c4c52
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Query and reserve bad LMEM pages at init

This commit adds vf_query_and_reserve_bad_pages() to query bad LMEM pages
from the PF over the GuC relay during VF initialization and reserve them in
the VRAM manager.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> new file mode 100644
> index 0000000000000..048ad71ed010c
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -0,0 +1,151 @@

[ ... ]

> +static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
> +{
> +	struct xe_tile *tile =3D gt_to_tile(gt);
> +	u64 max_pages =3D tile->mem.vram->usable_size >> XE_PTE_SHIFT;
> +	u64 next;

[ ... ]

> +	u32 start =3D 0;

[ ... ]

> +	for (i =3D 0, next =3D start; i < num; i++) {
> +		if (unlikely(!vf_is_valid_pfn(tile, pfns[i])))
> +			return -ERANGE;
> +		/* PFNs must be ascending and not lower than START */
> +		if (unlikely(pfns[i] < next))
> +			return -EPROTO;
> +		next =3D (u64)pfns[i] + 1;
> +	}
> +
> +	if (unlikely(next + remaining > max_pages))
> +		return -EPROTO;
> +
> +	for (i =3D 0; i < num; i++)
> +		vf_reserve_bad_page(tile, pfns[i]);
> +
> +	if (remaining) {
> +		/* PF must make progress, otherwise we would loop forever */
> +		if (unlikely(!num))
> +			return -EPROTO;
> +		start =3D next;
> +		goto repeat;
> +	}

[Severity: Low]
Can start =3D next wrap back to 0 and cause an infinite loop here?

max_pages is computed from 64-bit usable_size without capping it to the
32-bit PFN space, while vf_get_lmem_info() accepts a 64-bit LMEM size KLV.
If usable_size exceeds 16 TiB and a PF response has pfns[num - 1] =3D=3D U3=
2_MAX
with remaining >=3D 1, next becomes 0x100000000ULL and passes the bounds ch=
eck.

Assigning start =3D next then truncates start to 0 and jumps to repeat,
defeating the forward-progress guard and hanging VF probe.  Checking
next > U32_MAX before repeating, or capping max_pages to (u64)U32_MAX + 1,
would avoid the wrap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D5
