Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0A0606A683
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZT0KdBwI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1B5310EE31;
	Tue, 22 Dec 2026 18:16:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29DA58995F
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:16:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D991043BA4;
 Tue, 22 Dec 2026 18:16:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB4DF1F000D9;
 Tue, 22 Dec 2026 18:16:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797963407;
 bh=DGWkFCmOuDSiJYMGZNZrAQaSk80iObPbcXGik2KUfW0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZT0KdBwIlg3jnSPozMVKs7ZSc2tedd1NY0LfF0pL/H7k0fRvbBpVW+iqpjQFos9IW
 GrhYG8bDDub0m9G1rdAfnBl+MK8U3dUPLqhRIjw9roFDttm4mHdxkdv51V491ikoS1
 mpZeWLqD0h+1zTK/hxWeYpJXFR2DJgB/aVy5AIGUWOVAbD0ixhzIvAgE+mtS99x56q
 va4etdw1Ddu8qSMciAJV4JO8y51awCTvG0LnbgAwulW0WXa97I+XHzl0NbchcUQQl+
 cVepG+q4ae5oTE2GuzMeYiL2Sy5VDXi9bTUlY6ljoeagu5ZU4amJseXVNCbcXmBncr
 erqsgsPQtfJXg==
Message-ID: <sashiko-outbox-284794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 05/13] drm/xe/vf: Query and reserve bad LMEM pages at
 init
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261222175933.888879-6-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-6-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:16:47 +0000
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
- [Low] drm/xe: u64-to-u32 truncation of start in
  vf_query_and_reserve_bad_pages()
--

commit 6340c010575be8cfc6836c80355e9d88df8a8c44
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Query and reserve bad LMEM pages at init

This commit adds VF support to query bad LMEM pages from the PF via the
VF2PF_QUERY_BAD_PAGES relay action and reserve them in the VRAM manager
during initialization.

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
> +	u32 request[VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN];
> +	u32 response[VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + 32];
> +	u32 limit =3D ARRAY_SIZE(response) - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG=
_MIN_LEN;
> +	u32 *pfns =3D response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 count, remaining, num, i;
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
As reported by Piotr Pi=C3=B3rkowski on v1 [1], can the u64-to-u32 assignme=
nt
to start silently wrap to 0 and cause an infinite loop?

vf_get_lmem_info() stores the 64-bit GUC_KLV_VF_CFG_LMEM_SIZE_KEY value
in tile->mem.vram->usable_size without an upper bound.  If a buggy PF
reports more than 16 TiB of LMEM and replies with pfns[i] =3D=3D U32_MAX and
remaining > 0, next becomes 0x100000000ULL and passes the max_pages check.

Assigning start =3D next then truncates start to 0 and jumps back to repeat,
looping forever during VF probe while holding forcewake.  Rejecting
next > U32_MAX (or capping max_pages to (u64)U32_MAX + 1) would prevent
the wraparound.

[1] https://lore.kernel.org/r/20261214130442.vcvzf4pu4utarfd4@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175933.8888=
79-1-lukasz.laguna@intel.com?part=3D5
