Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B385B606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 07:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIL5lnv4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7245D10E40C;
	Sat, 19 Dec 2026 07:46:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56E7910E40C
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 07:46:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 59F0C6014A;
 Sat, 19 Dec 2026 07:46:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F155A1F000D9;
 Sat, 19 Dec 2026 07:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797666395;
 bh=ZjB5wxkvtoYpWBAbCKj+Vxzp1qBf8EZiGLTmbcpKjoo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GIL5lnv47t4XTMv1CQ121yGDR1YWAOk0DPcn+8JP0ECukZMhUGbMZhIpJaq1oShzD
 vxOIqch6yfUWbrFDo4g/GxghzBAiE1DN7D0UX9N2j+w+lSSV5mg5uVj/R7Beeum+DU
 hxuEJiK0G9EACCG4qiYCt3O3WwwuYNXf+vr5c+KbLLNEmUyGypiux8jsXJk966izhT
 Y8GOwfKgvRE8m9ZY31hDTh46ASxxHuglavHSZ7OpcPVgwgEPPQ3BzsW6U8DNQgVTUe
 WW2P68S3Un8v1s4OXIGlfkuwNxjRPV4MugAoHubDi5u7IhBibcP3vRnE2jes15QLxa
 wIXsRKv4tobIA==
Message-ID: <sashiko-outbox-279200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/xe/ras: Ignore errors in reserved stolen memory
To: "Riana Tauro" <riana.tauro@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261219073053.3005934-6-riana.tauro@intel.com>
References: <20261219073053.3005934-4-riana.tauro@intel.com>
 <20261219073053.3005934-6-riana.tauro@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 07:46:34 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: handle_page_offline() skips firmware queue removal
  for stolen pages
- [Medium] drm/xe: xe_tile_stolen_top() fails open when STOLEN_RESERVED
  base is zero
- [Low] drm/xe: inject_mempage_offline_trigger() lacks runtime PM for
  MMIO read
--

commit 47d0657806b4a67caf52db15043be63439ce41a2
Author: Riana Tauro <riana.tauro@intel.com>

drm/xe/ras: Ignore errors in reserved stolen memory

This commit updates handle_page_offline() to return 0 on -EEXIST when the
faulty address falls in reserved stolen memory, skipping firmware offline
requests for those pages.

> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index a5c9879ad9c49..a06e596bc2949 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c

[ ... ]

> @@ -355,6 +355,13 @@ static int handle_page_offline(struct xe_device *xe,=
 u64 page_address, bool noti
>  		xe_err(xe, "[RAS]: Page address 0x%llx belongs to critical BO\n", page=
_address);
>  		return ret;
>  	case -EEXIST:
> +		/* Reserved stolen memory is no longer in use, no action is needed */
> +		if (xe_ttm_vram_stolen_reserved(xe, addr)) {
> +			xe_dbg(xe, "[RAS]: Page address 0x%llx in reserved stolen memory\n",
> +			       page_address);
> +			return 0;
> +		}
> +
>  		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page addres=
s 0x%llx\n",
>  		       page_address);
>  		if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))

[Severity: Medium]
Does returning 0 here leave reserved stolen pages stranded in firmware's
pending offline queue when notify_fw is true?

get_offline_queue() and handle_device_memory_errors() pass notify_fw as
true and rely on the notify: path to send XE_RAS_PAGE_ACTION_REMOVE.
Skipping that command leaks the queue entry and can stall multi-batch
draining in process_offline_pages(), which has no pagination index.

Also, xe_ttm_vram_addr_to_region() returns -EEXIST for any reserved stolen
address without checking state->offlined_pages, so a first-time error in
reserved stolen memory also skips firmware notification.

Setting action =3D XE_RAS_PAGE_ACTION_REMOVE and breaking to notify: would
keep get_offline_list() (notify_fw =3D=3D false) silent while still draining
firmware's queue when notify_fw is true.

[Severity: Medium]
Can xe_ttm_vram_stolen_reserved() fail open and suppress Secondary Bus
Reset for active stolen, GSM, or CCS faults when STOLEN_RESERVED reads
zero?

In commit "drm/xe/ras: Record stolen reserved bad pages without triggering
SBR", xe_tile_stolen_top() only rejects U64_MAX and addition overflow:

drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:xe_tile_stolen_top() {
	pavpc =3D xe_mmio_read64_2x32(&tile->mmio, STOLEN_RESERVED);
	/* All-ones means the read failed (e.g. unpowered tile); don't trust it */
	if (pavpc =3D=3D U64_MAX)
		return 0;

	wopcm_base =3D pavpc & WOPCM_BASE_MASK;

	/* Size decode (incl. the non-contiguous 16M/32M encodings) lives in xe_ti=
le_wopcm_size() */
	if (check_add_overflow(wopcm_base, (u64)xe_tile_wopcm_size(tile), &stolen_=
top))
		return 0;

	return stolen_top;
}

When !mmio_available(mmio), xe_mmio_read32() returns 0 rather than
U32_MAX, and an unprogrammed register also yields wopcm_base =3D=3D 0.  Add=
ing
the non-zero xe_tile_wopcm_size(tile) produces a small stolen_top well
below usable_end.

xe_tile_addr_is_stolen_reserved() then matches every address in
[usable_end, phys_end), so active infrastructure faults are recorded as
reserved stolen memory and ignored here instead of returning -EIO to
trigger SBR.

Returning 0 when !wopcm_base (or checking stolen_top > usable_end) would
fail closed.

[Severity: Low]
Does inject_mempage_offline_trigger() in drivers/gpu/drm/xe/xe_debugfs.c
now need runtime PM protection before calling
xe_ttm_vram_handle_addr_fault()?

Since commit "drm/xe/ras: Record stolen reserved bad pages without
triggering SBR", xe_ttm_vram_addr_to_region() performs a live
STOLEN_RESERVED MMIO read via xe_tile_stolen_top() for addresses in
[usable_end, phys_end).

Writing a PFN in that range while the device is runtime suspended can read
back U64_MAX and misclassify a reserved stolen page as active stolen
memory (-EIO), or trigger PCIe bus errors in D3cold.

Taking guard(xe_pm_runtime)(xe) in inject_mempage_offline_trigger() would
avoid the unguarded MMIO access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219073053.3005=
934-4-riana.tauro@intel.com?part=3D2
