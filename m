Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A69606A330
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aTcu2PTM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71B991129B6;
	Thu, 10 Dec 2026 10:10:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DBF31129B6
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:10:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 26890404E9;
 Thu, 10 Dec 2026 10:10:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84121F0092B;
 Thu, 10 Dec 2026 10:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796897400;
 bh=Rh1a8lczAk1nKi1Zy6FCiw6UeJH3/UNTygxvgijPMf0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aTcu2PTMzAKAIG1GYv20bQDy5IpPFqobsk+8o+2g1Af993IxruDu6QVndktwzwq6y
 ljxPD5PnFCqmuydsC4T+9MpcChaDIk/Vj1FfP3lsMWKcm7ywltatDnmabzLpT3bpCa
 ECRT7ZHqnLAOLHd2Zf0BGr/PanL1duFtRrXGbXLU1f4OxOPNRt2IfvpozgoLi/dyxm
 ymWQLwOsmp6yHI+wNH6X0ax7QD6mpZi3dKbmLXl0UJaJ5bGaRvqGP7+Drteg4kPRLz
 W7L9vdcVkJhoIBb7vqw5wmvnBqzPNshG7Hi0prk+aGvfzh2u7D9joA/QdMOlArwvug
 JyqYC+FwtHiWw==
Message-ID: <sashiko-outbox-260754@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2] drm/xe/ras: Record stolen reserved bad pages without
 triggering SBR
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261210095135.313773-2-tejas.upadhyay@intel.com>
References: <20261210095135.313773-2-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:09:59 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe: -EEXIST return for stolen reserved pages breaks xe_ras
- [Medium] drm/xe: xe_tile_stolen_top() fails open on zero WOPCM base
- [Medium] drm/xe: unguarded MMIO and missing bounds check in
  xe_tile_stolen_top()
- [Low] drm/xe: xe_ttm_vram_handle_addr_fault() mislogs stolen-reserved
  errors
--

commit f6c13289e74de407285cd532eedb2dcc5800a2cc
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/ras: Record stolen reserved bad pages without triggering SBR

This commit distinguishes stolen reserved VRAM addresses above the WOPCM top
from active stolen memory and records them in vram_bad_pages while returning
-EEXIST instead of triggering a Secondary Bus Reset.  It also exports
xe_ttm_vram_stolen_reserved() so callers can identify those addresses.

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index c3d2bccaa695b..caacbfb2ab055 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

[ ... ]

> @@ -967,6 +969,96 @@ static int xe_ttm_vram_reserve_page_at_addr(struct x=
e_device *xe, u64 addr,
>  	return 0;
>  }
> =20
> +static u64 xe_tile_stolen_top(struct xe_tile *tile)
> +{
> +	u64 pavpc, wopcm_base, stolen_top;
> +
> +	pavpc =3D xe_mmio_read64_2x32(&tile->mmio, STOLEN_RESERVED);

[Severity: Medium]
Can xe_tile_stolen_top() read STOLEN_RESERVED while the device is runtime
suspended?

inject_mempage_offline_trigger() and xe_pci_error_mmio_enabled() both reach
xe_ttm_vram_handle_addr_fault() without holding runtime PM, and
xe_ttm_vram_stolen_reserved() takes no PM reference either.  An unpowered
BAR0 read can cause PCIe errors or return U64_MAX and trigger a spurious SB=
R.

STOLEN_RESERVED is already read while powered in xe_tile_wopcm_init();
caching the validated stolen_top there would avoid live MMIO reads.

> +	/* All-ones means the read failed (e.g. unpowered tile); don't trust it=
 */
> +	if (pavpc =3D=3D U64_MAX)
> +		return 0;
> +
> +	wopcm_base =3D pavpc & WOPCM_BASE_MASK;
> +
> +	/* Size decode (incl. the non-contiguous 16M/32M encodings) lives in xe=
_tile_wopcm_size() */
> +	if (check_add_overflow(wopcm_base, (u64)xe_tile_wopcm_size(tile), &stol=
en_top))
> +		return 0;
> +
> +	return stolen_top;
> +}
> +
> +static bool xe_tile_addr_is_stolen_reserved(struct xe_tile *tile, u64 ad=
dr)
> +{
> +	struct xe_vram_region *vr =3D tile->mem.vram;
> +	u64 usable_end, phys_end, stolen_top;
> +
> +	if (!vr)
> +		return false;
> +
> +	usable_end =3D vr->dpa_base + vr->usable_size;
> +	phys_end =3D vr->dpa_base + vr->actual_physical_size;
> +
> +	if (addr < usable_end || addr >=3D phys_end)
> +		return false;
> +
> +	/* STOLEN_RESERVED already encodes an absolute device physical address =
*/
> +	stolen_top =3D xe_tile_stolen_top(tile);
> +	return stolen_top && addr >=3D stolen_top;
> +}

[Severity: Medium]
Does xe_tile_stolen_top() fail open when STOLEN_RESERVED reads back 0 or has
a zero WOPCM base?

xe_mmio_read32() returns 0 (not U32_MAX) when mmio_available() is false, so
stolen_top becomes the non-zero tile->mem.wopcm_size.  Without checking
wopcm_base !=3D 0 and stolen_top > usable_end, every address in
[usable_end, phys_end) matches as stolen-reserved.

Faults in Flat CCS, GSM, or active DSM would then be misclassified and
silently suppress the required SBR.

[ ... ]

> @@ -974,23 +1066,37 @@ static struct xe_vram_region *xe_ttm_vram_addr_to_=
region(struct xe_device *xe, u
> =20
>  	for_each_tile(tile, xe, id) {
>  		struct xe_vram_region *vr =3D tile->mem.vram;
> +		u64 usable_end, phys_end;
> =20
>  		if (!vr)
>  			continue;
> =20
> -		if (addr >=3D vr->dpa_base && addr < (vr->dpa_base + vr->usable_size))
> +		usable_end =3D vr->dpa_base + vr->usable_size;
> +		phys_end =3D vr->dpa_base + vr->actual_physical_size;
> +
> +		if (addr >=3D vr->dpa_base && addr < usable_end)
>  			return vr;
> =20
> -		/* CCS, GSM, or DSM =E2=80=94 infrastructure zone, needs reset */
> -		if (addr >=3D (vr->dpa_base + vr->usable_size) &&
> -		    addr < (vr->dpa_base + vr->actual_physical_size))
> +		if (addr >=3D usable_end && addr < phys_end) {
> +			if (xe_tile_addr_is_stolen_reserved(tile, addr)) {
> +				int ret;
> +
> +				/* Recording is itself a form of page-offline bookkeeping */
> +				if (!xe_ras_get_enable_vram_page_offline(xe))
> +					return ERR_PTR(-EOPNOTSUPP);
> +
> +				ret =3D xe_ttm_vram_record_stolen_reserved(vr, addr);
> +				if (ret && ret !=3D -EEXIST)
> +					return ERR_PTR(ret);
> +
> +				return ERR_PTR(-EEXIST);
> +			}

[Severity: High]
Won't returning ERR_PTR(-EEXIST) break handle_page_offline() in xe_ras.c?

drivers/gpu/drm/xe/xe_ras.c is not updated in this commit to call
xe_ttm_vram_stolen_reserved(), so on the first stolen-reserved ECC fault
handle_page_offline() hits case -EEXIST, sees no entry in
state->offlined_pages, and sends XE_RAS_PAGE_ACTION_OFFLINE to firmware:

drivers/gpu/drm/xe/xe_ras.c:handle_page_offline() {
	...
	case -EEXIST:
		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0=
x%llx\n",
		       page_address);
		if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
			action =3D XE_RAS_PAGE_ACTION_REMOVE;
		else
			action =3D XE_RAS_PAGE_ACTION_OFFLINE;
		break;
	...
}

That consumes a non-volatile firmware bad-page slot, or if firmware rejects
the command, handle_device_memory_errors() wedges the device and triggers t=
he
SBR this patch aims to avoid.

Additionally, inject_mempage_offline_trigger() in xe_debugfs.c propagates
-EEXIST as a write failure on the first injection of a stolen-reserved PFN,
and xe_ttm_vram_stolen_reserved() currently has no callers and does not need
EXPORT_SYMBOL() for in-module use.

[Severity: Low]
Will overloading ERR_PTR() returns in xe_ttm_vram_addr_to_region() cause
xe_ttm_vram_handle_addr_fault() to mislog stolen-reserved faults?

xe_ttm_vram_handle_addr_fault() treats every IS_ERR(vr) as out of bounds and
returns before the log-only xe_err() branch.  Recorded pages (-EEXIST) and
allocation failures (-ENOMEM) are then mislogged as out-of-bounds ignored
faults, and disabled page offlining skips the xe_err() corrupted-address lo=
g.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210095135.3137=
73-2-tejas.upadhyay@intel.com?part=3D1
