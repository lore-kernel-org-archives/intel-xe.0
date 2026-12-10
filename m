Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4066D606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 00:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDB22Jc+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1E7C10ED0E;
	Thu, 10 Dec 2026 00:10:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BA3410ED0E
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 00:10:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4F93340A03;
 Thu, 10 Dec 2026 00:10:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20ACB1F0092B;
 Thu, 10 Dec 2026 00:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796861447;
 bh=PAe1wNfZbHYsM0atrcJECWgaLZtT8l3u/sk/uK9XZyU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iDB22Jc+i0ct4HPGfuZGFallcqQhMTKecsSQoIBnzJMgzl+61kerisB6dN+nGyvdV
 Cuqva8WZDLIZ4KGr/yK6Px5HBtnRx5xgw7mu8X6u+pg+FP0wlfzmeKrNzUty7kTNr0
 rJyvDtmrRLI+b0Lnvj9jH7wvIqKp6rgzCBQ6ognkugOzFrdnXAcYShpoZ1M8Hrb0Cg
 eD5Mw//vvYJBg/k0JokDIJrQYJv64CkNtn2ewxsYZzDTstLIm7gFWfO4/QgoGI0gTr
 YH8ZxpxLc0RaAvHybxFtNC58fgLgD+hwu168/gWmfEsGjVYusuLwjGRuDbcettV7GI
 aGhaY380kQPug==
Message-ID: <sashiko-outbox-259899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/xe/migrate: Identity map each usable VRAM region
To: "David Meriin" <david.meriin@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209235015.638254-2-david.meriin@intel.com>
References: <20261209235015.638254-1-david.meriin@intel.com>
 <20261209235015.638254-2-david.meriin@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:10:46 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe/migrate: u64 overflow in DIV_ROUND_UP_ULL() bypasses
  -E2BIG guard
--

commit 2c8dfeb761f616011d41d64f19e132de76b41758
Author: David Meriin <david.meriin@intel.com>

drm/xe/migrate: Identity map each usable VRAM region

This commit updates the migration VM identity map to map each usable VRAM
region individually at its own DPA, leaving reserved gaps unmapped and
sizing the page-table BO via a dry-run walk.

> diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migr=
ate.c
> index 45096d3db817c..849a985769cfe 100644
> --- a/drivers/gpu/drm/xe/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/xe_migrate.c

[ ... ]

> @@ -367,94 +407,151 @@ static u64 xe_migrate_vram_ofs(struct xe_device *x=
e, u64 addr, bool is_comp_pte)

[ ... ]

> -static u32 xe_migrate_identity_num_l2_pts(struct xe_device *xe)
> +static u32 xe_migrate_identity_num_l2_pts(struct xe_migrate *m)
>  {
> +	struct xe_device *xe =3D tile_to_xe(m->tile);
>  	u64 num_gb;
> =20
>  	if (!IS_DGFX(xe))
>  		return 0;
> =20
> -	num_gb =3D DIV_ROUND_UP_ULL(xe_vram_region_actual_physical_size(xe->mem=
.vram),
> -				  SZ_1G);
> -	if (GRAPHICS_VER(xe) >=3D 20 && xe_device_has_flat_ccs(xe))
> +	num_gb =3D DIV_ROUND_UP_ULL(m->identity.size, SZ_1G);
> +	if (xe_migrate_has_comp_identity(xe))
>  		num_gb *=3D 2;
> =20
>  	return DIV_ROUND_UP_ULL(num_gb, MAX_NUM_PTE);
>  }

[Severity: Low]
Can DIV_ROUND_UP_ULL(m->identity.size, SZ_1G) overflow u64 and bypass the
-E2BIG check in xe_migrate_pt_bo_alloc()?

On an SR-IOV VF, vf_get_lmem_info() can report a 4K-aligned LMEM size in
[0xffffffffc0001000, 0xfffffffffffff000] without an upper bound, which
xe_migrate_identity_init() accepts.  Adding SZ_1G - 1 in DIV_ROUND_UP_ULL()
wraps to less than SZ_1G and returns 0.

With num_identity_pts =3D=3D 0, the dry-run xe_migrate_program_identity() w=
alk
runs and wraps pos_1g +=3D SZ_1G back to 0, hanging probe in an infinite lo=
op.
Bounding identity->size against the maximum identity-map span in
xe_migrate_identity_init() would prevent the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209235015.6382=
54-1-david.meriin@intel.com?part=3D1
