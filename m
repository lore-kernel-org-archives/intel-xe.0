Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AFB606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 07:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/iRC81h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EA5810E14C;
	Sat, 19 Dec 2026 07:44:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B20C10E14C
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 07:44:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D2466447D6;
 Sat, 19 Dec 2026 07:44:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7311F000D9;
 Sat, 19 Dec 2026 07:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797666255;
 bh=CT6mfKEJeR5Dq2IfFUeyCDcA9DnUKDR99CYySCykJBg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=B/iRC81hk6oGyBRJ2LVGJIwLIOa1EsEglOvtOfk73HWz8I7eeKuRzu/5yCA2OlqUF
 4OV2+KQBZpej0EqN0UySyaTEA/T+DGy1BpAb+j0mljnHS5aiFW37wXy1/E0ClK9kVj
 uaaDGfpouw3jiNfuBUc1LtaSeHHnmLwkjHH1EVVQMvS9sS4TAgMEyT+STNLCcknukr
 8t0w7slF5dni1ox1risZDQ8sccNIan9nod90MWgL+mIMCcS47DNvqRvjYXiTGfouoH
 Azyv4/JfH6ZskypK7JIw3R4lb+VFWQIxn9CXZ083rwzLWDFENhvwcDY2Abpzh/f1AN
 qRBm+aRVYoi1w==
Message-ID: <sashiko-outbox-279195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [CI ONLY] [PATCH 1/2] drm/xe/ras: Record stolen reserved bad
 pages without triggering SBR
To: "Riana Tauro" <riana.tauro@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261219073053.3005934-5-riana.tauro@intel.com>
References: <20261219073053.3005934-4-riana.tauro@intel.com>
 <20261219073053.3005934-5-riana.tauro@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 07:44:15 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/xe: overloading -EEXIST in xe_ttm_vram_addr_to_region()
  breaks callers
- [Medium] drm/xe: unguarded STOLEN_RESERVED MMIO read in
  xe_tile_stolen_top()
- [Medium] drm/xe: missing wopcm_base and stolen_top bounds check in
  xe_tile_stolen_top()
- [Low] drm/xe: misleading out-of-bounds log for stolen-reserved faults
- [Low] drm/xe: unnecessary global EXPORT_SYMBOL for
  xe_ttm_vram_stolen_reserved()
--

commit 666c31000d473e27239006ab0f74eb65868f9729
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/ras: Record stolen reserved bad pages without triggering SBR

This commit identifies VRAM fault addresses above the active stolen top
(WOPCM base plus WOPCM size from STOLEN_RESERVED) as stolen reserved pages
and records them in offlined_pages without triggering a reset.  It also
exports xe_ttm_vram_stolen_reserved() so the RAS fault path can recognize
these addresses.

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index fb552c60be9bb..9ca86fd6d4708 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

[ ... ]

> @@ -1025,6 +1027,96 @@ static int xe_ttm_vram_reserve_page_at_addr(struct=
 xe_device *xe, u64 addr,
>  	return 0;
>  }
> =20
> +static u64 xe_tile_stolen_top(struct xe_tile *tile)
> +{
> +	u64 pavpc, wopcm_base, stolen_top;
> +
> +	pavpc =3D xe_mmio_read64_2x32(&tile->mmio, STOLEN_RESERVED);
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

[Severity: Medium]
Can xe_tile_stolen_top() read STOLEN_RESERVED while the device is runtime
suspended?

inject_mempage_offline_trigger() in drivers/gpu/drm/xe/xe_debugfs.c calls
xe_ttm_vram_handle_addr_fault() without holding a runtime PM reference, and
the newly exported xe_ttm_vram_stolen_reserved() also reaches this MMIO read
without acquiring runtime PM or documenting a precondition.  If the GPU is =
in
D3, the unguarded BAR0 read returns U64_MAX, causing xe_tile_stolen_top() to
return 0 and misclassify a stolen-reserved address as active stolen/GSM
(-EIO / spurious SBR).

Caching the WOPCM base or stolen top alongside tile->mem.wopcm_size in
xe_tile_wopcm_init(), which already reads STOLEN_RESERVED during probe while
awake, would avoid runtime MMIO here.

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
What happens if STOLEN_RESERVED reads back as 0 (for example, when
!mmio_available(mmio) makes xe_mmio_read32() return 0 instead of U64_MAX)?

Because xe_tile_stolen_top() only rejects U64_MAX and adds the positive
cached xe_tile_wopcm_size(tile), stolen_top evaluates to a small non-zero
value below usable_end.  xe_tile_addr_is_stolen_reserved() then treats every
address in [usable_end, phys_end) as stolen-reserved, silently suppressing
the required SBR reset for Flat CCS, GSM, active DSM, and WOPCM ECC faults.

Validating that wopcm_base is non-zero and stolen_top falls within
[usable_end, phys_end] would fail closed instead.

[ ... ]

> +bool xe_ttm_vram_stolen_reserved(struct xe_device *xe, u64 addr)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +
> +	for_each_tile(tile, xe, id) {
> +		if (xe_tile_addr_is_stolen_reserved(tile, addr))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +EXPORT_SYMBOL(xe_ttm_vram_stolen_reserved);

[Severity: Low]
Does xe_ttm_vram_stolen_reserved() need EXPORT_SYMBOL()?

Its only caller in commit "drm/xe/ras: Ignore errors in reserved stolen
memory" is handle_page_offline() in drivers/gpu/drm/xe/xe_ras.c, which is
linked into the same xe.ko module.  Declaring it in xe_ttm_vram_mgr.h is
sufficient without exposing an internal helper taking struct xe_device * in
the global symbol table.

[ ... ]

> @@ -1032,23 +1124,37 @@ static struct xe_vram_region *xe_ttm_vram_addr_to=
_region(struct xe_device *xe, u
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

[Severity: Low]
Will returning ERR_PTR() for in-bounds stolen-reserved pages cause
xe_ttm_vram_handle_addr_fault() to log a misleading out-of-bounds message?

xe_ttm_vram_handle_addr_fault() treats every IS_ERR(vr) return as out of
bounds and logs "Address %llx is out of bounds, ignoring fault."  That fires
for recorded stolen-reserved pages and even for -ENOMEM allocation failures
that actually trigger a reset in handle_page_offline().  When VRAM page
offlining is disabled, it also returns early instead of reaching the xe_err=
()
corrupted-address log in xe_ttm_vram_handle_addr_fault().

> +
> +				return ERR_PTR(-EEXIST);
> +			}

[Severity: Medium]
Does unconditionally returning ERR_PTR(-EEXIST) for newly recorded
stolen-reserved pages break callers of xe_ttm_vram_handle_addr_fault()?

At this commit, handle_page_offline() in drivers/gpu/drm/xe/xe_ras.c does n=
ot
yet check xe_ttm_vram_stolen_reserved(), so -EEXIST sends
XE_RAS_PAGE_ACTION_OFFLINE on the first hit (and XE_RAS_PAGE_ACTION_REMOVE =
on
repeat hits) to firmware; this RAS path is fixed later in the series by
commit "drm/xe/ras: Ignore errors in reserved stolen memory".

Even after that commit, inject_mempage_offline_trigger() in
drivers/gpu/drm/xe/xe_debugfs.c propagates -EEXIST to userspace write() on
the initial successful recording of a stolen-reserved PFN instead of
returning size, and the kernel-doc for xe_ttm_vram_handle_addr_fault() still
documents -EEXIST strictly as an already-processed address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219073053.3005=
934-4-riana.tauro@intel.com?part=3D1
