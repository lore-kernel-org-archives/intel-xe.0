Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE50606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZS1yNF9L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8006110E3AC;
	Wed, 23 Dec 2026 11:43:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FB1510E540
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:42:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 290394365C;
 Wed, 23 Dec 2026 11:42:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE9CF1F000D9;
 Wed, 23 Dec 2026 11:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798026174;
 bh=/GdDn6LS8LRiv4L5GZITej0i00bd5p5QnbkNgx2eWys=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZS1yNF9LUHE7Bth2UnvuaypEx28YnohtcLNaooDIyVAugxawwPDrtZNrfIDusL8F1
 Z7cFSYoBxC6sC6yJNc3yAvE4Xot5Yd62kMPycLVXg5ldYfr+AszJtAqsmrrHZ1YeKf
 IyWusGZHdNLg/oqdxoDlGPc13Pp9MndBbLVUCEIwT0K82YhzuQjUdoIDAJqXTWBFzD
 MCBWsUVK4nzIOVwiFXEwxEjzNoFC5vFKFLLWLjXo93i8hlPAoF5jr2ABbwgqyiEedR
 dJX3Z62GAZwcSGJaAvrOerlgcl8TR88TNlLrwoa7PA6mm+/PB12L9mSH+P1lfvQ0vZ
 WE/WeUXwZIULQ==
Message-ID: <sashiko-outbox-286015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/19] drm/xe/pf: Track bad pages in VF LMEM
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-35-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-35-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:42:53 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe/pf: VF LMEM released before bad-page reservation exposes
  bad VRAM
- [High] drm/xe: stale vf_pbo across retry in
  xe_ttm_vram_reserve_page_at_addr()
- [High] drm/xe: vf_lmem reset in xe_ttm_vram_reserve_page_at_addr()
  purges VF LMEM
--

commit e9f3c4f79a711e64ef9d081f7a4fd4610127190f
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/pf: Track bad pages in VF LMEM

This commit tracks bad VRAM pages belonging to VF LMEM objects on the PF
instead of purging or reserving them in the PF VRAM manager, and reserves
them in the PF VRAM manager once the VF LMEM object is released.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm=
/xe/xe_gt_sriov_pf_config.c
> index 2841fb96ecfbe..3b2e7f3210ec3 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

[ ... ]

> @@ -1737,6 +1738,7 @@ static int pf_provision_vf_lmem(struct xe_gt *gt, u=
nsigned int vfid, u64 size)
>  		if (xe_device_has_lmtt(xe))
>  			pf_reset_vf_lmtt(xe, vfid);
>  		pf_release_vf_config_lmem(gt, config);
> +		xe_gt_sriov_pf_bad_pages_release(gt, vfid);
>  	}
>  	xe_gt_assert(gt, !config->lmem_obj);

[ ... ]

> @@ -2987,6 +3035,8 @@ static void pf_release_vf_config(struct xe_gt *gt, =
unsigned int vfid)
>  			released =3D pf_release_vf_config_lmem(gt, config);
>  			if (released && xe_device_has_lmtt(xe))
>  				pf_update_vf_lmtt(xe, vfid);
> +			if (released)
> +				xe_gt_sriov_pf_bad_pages_release(gt, vfid);
>  		}
>  	}
>  	pf_release_config_ctxs(gt, config);

[Severity: High]
As reported by Piotr Pi=C3=B3rkowski on v1 [1], shouldn't
xe_gt_sriov_pf_bad_pages_release() hand the VF's bad pages over to the PF
VRAM manager before pf_release_vf_config_lmem() frees config->lmem_obj?

Calling pf_release_vf_config_lmem() first returns the VF LMEM buddy blocks
to the PF allocator before the bad pages are queued.  In
pf_release_vf_config(), pf_update_vf_lmtt() immediately allocates pinned
kernel VRAM BOs for LMTT page tables on multi-tile devices, and concurrent
PF allocations can also claim those freed pages.

If a pinned kernel BO without XE_BO_FLAG_PINNED_LATE_RESTORE claims a bad
page, xe_ttm_vram_reserve_vf_page() returns -EIO;
xe_gt_sriov_pf_bad_pages_release() only logs a notice and frees the list,
leaving the kernel BO on known-bad VRAM and dropping the record.  If an
unrelated PF user BO claims it, xe_ttm_vram_reserve_vf_page() purges that
innocent BO.

Conversely, if VF migration still holds a reference to config->lmem_obj
from xe_gt_sriov_pf_config_get_lmem_obj(), calling
xe_ttm_vram_reserve_vf_page() with vf_lmem =3D false purges lmem_obj instead
of deferring reservation because lmem_obj carries
XE_BO_FLAG_PINNED_LATE_RESTORE.  That sets ttm.resource to NULL and causes
a NULL pointer dereference in xe_migrate_vram_copy_chunk().

Queueing the VF's bad pages onto vram_mgr->queued_pages without purging
lmem_obj before pf_release_vf_config_lmem() allows xe_ttm_vram_mgr_del()
to reserve them under vram_mgr->lock as soon as the buddy blocks are freed.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index 6acd5c5cf13b5..2326829d16cf3 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

[ ... ]

> @@ -934,17 +935,20 @@ static struct xe_bo *xe_ttm_vram_block_owner_get(st=
ruct xe_device *xe,
>  	return xe_bo_get_unless_zero(bo) ? bo : NULL;
>  }
> =20
> +/* @vf_lmem: let the PF track pages of a VF LMEM object instead of purgi=
ng it */
>  static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 ad=
dr,
>  					    struct xe_ttm_vram_mgr *vram_mgr, struct gpu_buddy *mm,
> -					    bool permanent)
> +					    bool permanent, bool vf_lmem)
>  {
>  	struct xe_ttm_vram_offline_resource *nentry;
>  	struct xe_bo *pbo_to_put =3D NULL;
> +	struct xe_bo *vf_pbo =3D NULL;
>  	struct xe_bo *pbo =3D NULL;
>  	struct gpu_buddy_block *block;
>  	u64 size =3D PAGE_SIZE;
>  	int ret =3D 0;
> =20
> +retry:
>  	scoped_guard(mutex, &vram_mgr->lock) {
>  		if (xe_ttm_vram_page_already_processed(vram_mgr, addr))
>  			return -EEXIST;
> @@ -968,6 +972,13 @@ static int xe_ttm_vram_reserve_page_at_addr(struct x=
e_device *xe, u64 addr,
>  		if (block) {
>  			pbo =3D xe_ttm_vram_block_owner_get(xe, block);
> =20
> +			/* VF LMEM is retired by the VF, PF never purges or reserves it */
> +			if (pbo && vf_lmem && (pbo->flags & XE_BO_FLAG_SRIOV_VF_LMEM)) {
> +				kfree(nentry);
> +				vf_pbo =3D pbo;
> +				break;
> +			}
> +
>  			/*
>  			 * Critical kernel BO? Best-effort check without resv lock;
>  			 * worst case a concurrent pin causes reset path unnecessarily.
> @@ -1013,6 +1024,17 @@ static int xe_ttm_vram_reserve_page_at_addr(struct=
 xe_device *xe, u64 addr,
>  	}
> =20
>  	/* Deferred put outside lock to avoid recursive deadlock */
> +	if (vf_pbo) {
> +		ret =3D xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo,=
 addr);
> +		xe_bo_put(vf_pbo);
> +		/* the VF LMEM was released meanwhile, the page is now PF memory */
> +		if (ret =3D=3D -ENOENT) {
> +			vf_lmem =3D false;
> +			goto retry;
> +		}
> +		return ret;
> +	}

[Severity: High]
Can jumping to retry with a stale vf_pbo cause a use-after-free and double
xe_bo_put()?

vf_pbo, pbo, and pbo_to_put are only initialized before the retry label.
When xe_gt_sriov_pf_bad_pages_add() returns -ENOENT, xe_bo_put(vf_pbo)
drops the reference and jumps to retry with vf_pbo still non-NULL.

If the retry pass finds any allocated block at addr, execution exits
scoped_guard and re-enters if (vf_pbo) with the dangling pointer,
dereferencing vf_pbo->tile->primary_gt, calling xe_bo_put(vf_pbo) a second
time, and leaking the retry pass's BO reference in pbo or pbo_to_put.  It
also skips purging pbo and either loops forever if the retry hit a pinned
kernel BO, or returns a spurious -EEXIST on the following pass.

Resetting vf_pbo, pbo, and pbo_to_put to NULL at the retry label avoids
this.

[Severity: High]
Can clearing vf_lmem before goto retry cause
xe_ttm_vram_reserve_page_at_addr() to purge a newly provisioned VF LMEM
BO?

CPU0 (fault handler)              CPU1 (PF provisioning)
xe_ttm_vram_reserve_page_at_addr()
  vf_pbo =3D bo1 (VF1 LMEM)
  unlock(vram_mgr->lock)
                                  pf_release_vf_config_lmem(VF1)
  xe_gt_sriov_pf_bad_pages_add()
    -> -ENOENT
  xe_bo_put(bo1) /* frees blocks */
                                  pf_provision_vf_lmem(VF2)
                                    alloc bo2 at same addr
                                    config->lmem_obj =3D bo2
                                    pf_update_vf_lmtt(VF2)
  vf_lmem =3D false
  goto retry
  lock(vram_mgr->lock)
  pbo =3D bo2 /* skips vf_lmem check */
  xe_ttm_vram_purge_page(bo2)  <-- purges active VF2 LMEM

Because VF LMEM BOs carry XE_BO_FLAG_PINNED_LATE_RESTORE, skipping the
vf_lmem check also bypasses the pinned kernel BO check, so
xe_ttm_vram_purge_page() unpins and purges bo2.  That returns bo2's VRAM
blocks to the PF allocator while config->lmem_obj and VF2's LMTT still map
those pages, breaking VF memory isolation and leaving a NULL
bo2->ttm.resource and a pending double unpin on later release.

[1] https://lore.kernel.org/r/20261222101751.sygflddzrlfc3yrp@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D14
