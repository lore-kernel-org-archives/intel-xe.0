Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C586606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 09:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aisTet77
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D66FA10E423;
	Wed,  9 Dec 2026 09:19:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F36810E423
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 09:19:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B2AE560D29;
 Wed,  9 Dec 2026 09:19:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A5041F0092B;
 Wed,  9 Dec 2026 09:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796807965;
 bh=uTkBYrsgqiKFoeymoeDEzX04AeF/ykJecTX/Ur3s4ec=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aisTet7778XSUn1vbUXcQQPS+1R3sZkG0lz6OIGV2BxxiVZ2+2OZNaKKvdCUdTiyL
 G8FH2VboU2aZUWWfhfKWMaazlMW0zU0AGm/mcEm4Okl+Us3XHBd6p2R1HdqRFmfwGr
 BAANuiBz7onYlmQ0IInnrE8cLiNzc+SO5/AxObdVZOFo2D0DOA9SbstOlnd1YBByb8
 MSdlOwgOJ5v/TrslAVBRj/tUQro9HIeC5oEJX6o55eckftu3oG0AfoxiKMngYheiFC
 XYQqbk+oWsgut8Byh/cKe8h9Lm5gS/7hwjCvBgq/mVkNK0jkFrKot1T11LNjw4kDsP
 F3XBUgwQo5TNQ==
Message-ID: <sashiko-outbox-258374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/ras: Record stolen reserved bad pages without
 triggering SBR
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261209084922.293549-2-tejas.upadhyay@intel.com>
References: <20261209084922.293549-2-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:19:24 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] drm/xe: -EEXIST overload in xe_ttm_vram_addr_to_region() breaks
  xe_ras
- [High] drm/xe: xe_tile_stolen_top() misdecodes 16 MiB and 32 MiB WOPCM
  sizes
- [Medium] drm/xe: stolen-reserved recording bypasses
  enable_vram_page_offline policy
- [Medium] drm/xe: double-addition of vr->dpa_base to STOLEN_RESERVED
  and GSMBASE
- [Medium] drm/xe: xe_ttm_vram_record_stolen_reserved() stores full DPA
  in nentry->addr
- [Medium] drm/xe: missing n_offlined_pages increment causes u16
  underflow on teardown
- [Medium] drm/xe: unguarded MMIO reads and overflow in
  xe_tile_stolen_top()
- [Low] drm/xe: dead GSMBASE MMIO read and branch in
  xe_ttm_vram_addr_to_region()
--

commit 304f6bf97ee4971fd0732b2bf1e3825136458137
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/ras: Record stolen reserved bad pages without triggering SBR

This commit identifies faulty VRAM addresses above the active stolen memory
top from STOLEN_RESERVED, records them in vram_bad_pages, and exposes
xe_ttm_vram_stolen_reserved() so RAS can skip buddy offlining and SBR.

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index c3d2bccaa695b..f2158be3758fd 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -967,6 +967,85 @@ static int xe_ttm_vram_reserve_page_at_addr(struct x=
e_device *xe, u64 addr,
>  	return 0;
>  }
> =20
> +static u64 xe_tile_stolen_top(struct xe_tile *tile)
> +{
> +	u64 pavpc =3D xe_mmio_read64_2x32(&tile->mmio, STOLEN_RESERVED);
> +	u64 wopcm_base =3D pavpc & WOPCM_BASE_MASK;
> +	u32 size_bits =3D REG_FIELD_GET(WOPCM_SIZE_MASK, pavpc);
> +	u64 wopcm_size =3D (u64)SZ_1M << size_bits;

[Severity: High]
Does shifting SZ_1M directly by size_bits misdecode 16 MiB and 32 MiB WOPCM
sizes?

WOPCM_SIZE_MASK has a gap at 0x4, so encodings 0x5 and 0x6 require
decrementing the field before shifting, as done in xe_tile_wopcm_init() in
drivers/gpu/drm/xe/xe_tile.c.  Shifting directly computes 32 MiB and 64 MiB
instead, inflating stolen_top so valid stolen-reserved faults fail the
addr >=3D stolen_top check and spuriously trigger an SBR.  It also silently
accepts invalid encodings 0x4 and 0x7; reusing xe_tile_wopcm_size(tile)
would avoid duplicating the decode.

> +
> +	return wopcm_base + wopcm_size;
> +}

[Severity: Medium]
Can this live MMIO read of STOLEN_RESERVED run while the GPU is
runtime-suspended, and can wopcm_base + wopcm_size overflow?

Callers such as inject_mempage_offline_trigger() in
drivers/gpu/drm/xe/xe_debugfs.c and xe_pci_error_mmio_enabled() in
drivers/gpu/drm/xe/xe_pci_error.c reach xe_ttm_vram_handle_addr_fault()
without holding a runtime PM reference, and the newly exported
xe_ttm_vram_stolen_reserved() does not acquire one either.  If BAR0 reads
return all-ones during D3 or a PCIe link error, wopcm_base + wopcm_size
wraps around u64 to 0x7f00000, which is below usable_end and makes
addr >=3D stolen_top true for every address in [usable_end, phys_end),
suppressing mandatory SBR for CCS, GSM, and active DSM faults.  Validating
and caching stolen_top during probe would avoid both the unguarded MMIO
reads and the wraparound.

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
> +	stolen_top =3D vr->dpa_base + xe_tile_stolen_top(tile);
> +	return addr >=3D stolen_top;
> +}

[Severity: Medium]
Does adding vr->dpa_base here double-count the tile offset on multi-tile
devices?

On multi-tile dGPUs, SGUNIT base registers such as DSMBASE, GSMBASE, and
STOLEN_RESERVED already include tile_offset (equal to vr->dpa_base), as
handled by tile_vram_size() in drivers/gpu/drm/xe/xe_vram.c and
detect_lmembar_dgfx() in drivers/gpu/drm/xe/xe_ttm_stolen_mgr.c.  Adding
vr->dpa_base again pushes stolen_top past phys_end on non-root tiles, so
stolen-reserved faults there always fail addr >=3D stolen_top and spuriously
trigger SBR.  The same double-addition appears on the GSMBASE read in
xe_ttm_vram_addr_to_region().

[ ... ]

> +static int xe_ttm_vram_record_stolen_reserved(struct xe_vram_region *vr,=
 u64 addr)
> +{
> +	struct xe_ttm_vram_mgr *vram_mgr =3D &vr->ttm;
> +	struct xe_ttm_vram_offline_resource *nentry;
> +	u64 page_addr =3D ALIGN_DOWN(addr, PAGE_SIZE);
> +
> +	scoped_guard(mutex, &vram_mgr->lock) {
> +		if (xe_ttm_vram_page_already_processed(vram_mgr, page_addr))
> +			return -EEXIST;
> +
> +		nentry =3D kzalloc_obj(*nentry);
> +		if (!nentry)
> +			return -ENOMEM;
> +
> +		INIT_LIST_HEAD(&nentry->blocks);
> +		nentry->addr =3D page_addr;

[Severity: Medium]
Should nentry->addr store the tile-relative offset (addr - vr->dpa_base)
instead of the full DPA?

Normal entries added by xe_ttm_vram_handle_addr_fault() store tile-relative
offsets, and vram_bad_pages_show() adds vr->dpa_base back when formatting
each PFN.  Storing the full DPA here causes vram_bad_pages on non-root
tiles to double-add vr->dpa_base and report corrupted PFNs.

> +		nentry->mode =3D XE_PAGE_OFFLINE_HARD;
> +		nentry->last_seen =3D jiffies;
> +
> +		list_add_tail(&nentry->offlined_link, &vram_mgr->offlined_pages);
> +	}

[Severity: Medium]
Is an increment of vram_mgr->n_offlined_pages missing here?

During teardown, xe_ttm_vram_free_bad_pages() decrements u16
mgr->n_offlined_pages for every entry on mgr->offlined_pages, so omitting
the increment leaves the count inconsistent and causes an unsigned 16-bit
underflow on unbind.

[ ... ]

> @@ -974,23 +1053,36 @@ static struct xe_vram_region *xe_ttm_vram_addr_to_=
region(struct xe_device *xe, u
> =20
>  	for_each_tile(tile, xe, id) {
>  		struct xe_vram_region *vr =3D tile->mem.vram;
> +		u64 usable_end, phys_end, gsm_base;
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
> +				int ret =3D xe_ttm_vram_record_stolen_reserved(vr, addr);
> +
> +				if (ret && ret !=3D -EEXIST)
> +					return ERR_PTR(ret);
> +
> +				return ERR_PTR(-EEXIST);
> +			}

[Severity: High]
Does returning ERR_PTR(-EEXIST) here break handle_page_offline() in
drivers/gpu/drm/xe/xe_ras.c?

xe_ras.c is not updated in this patch and xe_ttm_vram_stolen_reserved() has
no callers in the tree, so the first stolen-reserved ECC fault hits the
existing -EEXIST path:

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

Because state->offlined_pages has no entry for the page, RAS sends
XE_RAS_PAGE_ACTION_OFFLINE to firmware, and if firmware rejects offlining a
stolen-reserved address, handle_device_memory_errors() wedges the device
with DRM_WEDGE_RECOVERY_BUS_RESET.  Overloading -EEXIST also causes
inject_mempage_offline_trigger() to return -EEXIST on the first injection,
and EXPORT_SYMBOL(xe_ttm_vram_stolen_reserved) is unnecessary for in-module
callers.

[Severity: Medium]
Does recording the page inside xe_ttm_vram_addr_to_region() bypass the
enable_vram_page_offline check in xe_ttm_vram_handle_addr_fault()?

xe_ttm_vram_handle_addr_fault() calls xe_ttm_vram_addr_to_region() before
checking xe_ras_get_enable_vram_page_offline(xe), so direct callers such as
inject_mempage_offline_trigger() allocate and record stolen-reserved
entries even when page offlining is disabled.  The IS_ERR(vr) branch in
xe_ttm_vram_handle_addr_fault() also logs -EEXIST and -ENOMEM returns as
out-of-bounds faults.

> +
> +			gsm_base =3D vr->dpa_base + xe_mmio_read64_2x32(&tile->mmio, GSMBASE);
> +			if (addr >=3D gsm_base)
> +				return NULL; /* Within [gsm_base, stolen_top) -> trigger SBR */
> +
> +			/* CCS / lower infrastructure -> trigger SBR */
>  			return NULL;
> +		}

[Severity: Low]
Is this GSMBASE MMIO read and branch dead code?

Both paths return NULL identically without logging or side effects, so the
uncached 64-bit MMIO read is discarded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209084922.2935=
49-2-tejas.upadhyay@intel.com?part=3D1
