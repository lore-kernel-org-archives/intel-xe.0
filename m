Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E55606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 14:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5OeJDXg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD5F010E76C;
	Tue,  8 Dec 2026 14:28:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73ED310E76C
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 14:28:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 83E88621B2;
 Tue,  8 Dec 2026 14:28:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AFD21F00936;
 Tue,  8 Dec 2026 14:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796740132;
 bh=BDTH+NanIinDzyOfajIyNvk5LUgiZquNOlDwtVHgfEM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=U5OeJDXgmP4ILc31Keu7szWABAWmvS4YOd5XsHiTXeGwxz57ulYQWY8KTCyM8onn1
 9mqPUM9lrxxQVgNG5c6sAnK4WLn20nXvEWNb2Bp5ViDnzlO5Y69Z5Nq3V5hXpWo/YL
 i35F5wbHVQIwr6RXiX/A4CbG8ESX/k4BexoIrKErgP0rMlqYNIJPrkKMaBNZwX7IdO
 Ea9OcFp5/4VctKTj34gHMXIWyhcn5ZjVnBO6FnKQ9tIe4pDj6ubEK3XaRP7rAE8T5q
 NXCkDj796aAYENrifxZxgAv5s7SH65Hsduj7iAyErGpPCK3RtCcFpW7bSRCbnoqdZy
 mcqOaa655ovYQ==
Message-ID: <sashiko-outbox-256751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [CI] drm/xe: GPU clflush for non-coherent access (squashed)
To: =?utf-8?b?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208135432.43958-1-thomas.hellstrom@linux.intel.com>
References: <20261208135432.43958-1-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:28:51 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe: missing Signed-off-by trailer in commit message
- [High] drm/xe: xe_ttm_tt_populate() omits needs_clflush on
  ttm_tt_restore()
- [Medium] drm/xe: intel_legacy_cursor_update() skips GPU clflush fence
  wait
- [Medium] drm/xe: xe_migrate_clflush() ignores DMA_RESV_USAGE_WRITE
  fences
--

commit 14c3d900683e5195defe91b8db03a8691c47f6f2
Author: Thomas Hellstr=C3=B6m <thomas.hellstrom@linux.intel.com>

> drm/xe: GPU clflush for non-coherent access (squashed)
>
> Squash of:
>   drm/xe/migrate: Add a GPU clflush using the copy engine
>   drm/xe: GPU clflush imported dma-bufs before non-coherent access
>   drm/xe: Flush CPU-cleared pages of WB bos before display scanout
>
> Developed with the help of the GitHub Copilot CLI (Claude Opus 5.5) AI co=
ding assistant.

[Severity: High]
This commit message is missing a Signed-off-by trailer, which is required
under the Developer Certificate of Origin before upstream merge.

> diff --git a/drivers/gpu/drm/xe/display/xe_fb_pin.c b/drivers/gpu/drm/xe/=
display/xe_fb_pin.c
> index 1bb484254d6e9..5c33c8d62ffe1 100644
> --- a/drivers/gpu/drm/xe/display/xe_fb_pin.c
> +++ b/drivers/gpu/drm/xe/display/xe_fb_pin.c
> @@ -352,6 +352,9 @@ static struct i915_vma *__xe_pin_fb_vma(struct drm_ge=
m_object *obj, bool is_dpt,
>  		else
>  			ret =3D xe_bo_validate(bo, NULL, true, &exec);
>  		drm_exec_retry_on_contention(&exec);
> +		/* Scanout is not coherent with CPU caches. */
> +		if (!ret)
> +			ret =3D xe_bo_noncoh_get(bo, true);
>  		xe_validation_retry_on_oom(&ctx, &ret);
>  		if (!ret)
>  			xe_bo_pin_account(bo);

[Severity: Medium]
Can intel_legacy_cursor_update() start scanning out an imported dma-buf
before the asynchronous GPU clflush completes?

For an imported dma-buf on an integrated GPU, xe_bo_noncoh_get() submits a
copy-engine clflush and records its completion fence on bo->ttm.base.resv
with DMA_RESV_USAGE_KERNEL.  Atomic commits wait on that fence via
drm_gem_plane_helper_prepare_fb(), but the fastpath in
intel_legacy_cursor_update() calls intel_plane_pin_fb() -> __xe_pin_fb_vma()
and proceeds directly to intel_plane_update_noarm() and
intel_plane_update_arm() without waiting on bo->ttm.base.resv fences.  The
cursor plane can then scan out stale DRAM data while the clflush is still in
flight.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe1..59d8d5e4395e0 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c

[ ... ]

> @@ -679,6 +685,15 @@ static int xe_ttm_tt_populate(struct ttm_device *ttm=
_dev, struct ttm_tt *tt,
>  	} else {
>  		ttm_tt_clear_backed_up(tt);
>  		err =3D ttm_pool_alloc(&ttm_dev->pool, tt, ctx);
> +
> +		/*
> +		 * The pages were zeroed through cached CPU writes. Make
> +		 * sure non-coherent GPU readers, like display, don't see
> +		 * stale data from the previous page owner.
> +		 */
> +		if (!err && (tt->page_flags & TTM_TT_FLAG_ZERO_ALLOC) &&
> +		    tt->caching =3D=3D ttm_cached && !IS_DGFX(ttm_to_xe_device(ttm_dev=
)))
> +			xe_tt->needs_clflush =3D true;
>  	}
>  	if (err)
>  		return err;

[Severity: High]
Should xe_tt->needs_clflush also be set when ttm_tt_restore() repopulates a
ttm_cached BO on integrated GPUs?

When an unpinned WB framebuffer BO is shrunk under memory pressure via
xe_bo_shrink() and later re-pinned in __xe_pin_fb_vma(),
xe_ttm_tt_populate() takes the ttm_tt_restore() branch.  ttm_tt_restore()
allocates fresh pages and copies data back through cached CPU writes in
ttm_backup_copy_page() -> copy_highpage(), while ttm_pool_apply_caching()
does no flush for ttm_cached pages.

Because xe_tt->needs_clflush was cleared on the first scanout pin and is not
set again on restore, xe_bo_noncoh_flush() skips drm_clflush_sg().
Non-coherent display scanout then bypasses the dirty CPU cache lines,
causing display corruption and exposing stale DRAM from prior page owners.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migr=
ate.c
> index 23575f9dc651c..c9b1c7ae6a8e2 100644
> --- a/drivers/gpu/drm/xe/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/xe_migrate.c

[ ... ]

> +struct dma_fence *xe_migrate_clflush(struct xe_migrate *m,
> +				     struct xe_bo *bo,
> +				     struct ttm_resource *res,
> +				     bool intr)
> +{

[ ... ]

> +		xe_sched_job_add_migrate_flush(job, MI_INVALIDATE_TLB);
> +		if (!fence) {
> +			err =3D xe_sched_job_add_deps(job, resv,
> +						    DMA_RESV_USAGE_KERNEL);
> +			if (err)
> +				goto err_job;
> +		}

[Severity: Medium]
Does waiting only on DMA_RESV_USAGE_KERNEL allow xe_migrate_clflush() to
overtake pending DMA_RESV_USAGE_WRITE fences on an imported dma-buf?

On an imported dma-buf, resv is shared with the exporter, and dynamic
importers must wait for write fences before accessing the underlying
storage.  During __xe_pin_fb_vma() or xe_vma_create() while an exporter
write fence is still in flight, the clflush job can run early and
xe_bo_noncoh_flush() immediately clears bo->needs_clflush.  Any CPU or LLC
cache lines dirtied before that write fence signals are never flushed, so
subsequent non-coherent reads see stale data.

Using DMA_RESV_USAGE_WRITE (or DMA_RESV_USAGE_BOOKKEEP as in
__xe_migrate_copy()) would order the clflush after pending writers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208135432.4395=
8-1-thomas.hellstrom@linux.intel.com?part=3D1
