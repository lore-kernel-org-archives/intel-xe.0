Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F5A606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erpsZMiz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E2AF10E8F4;
	Sun,  6 Dec 2026 10:44:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 090F810E8F4
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:44:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 66F216022A;
 Sun,  6 Dec 2026 10:44:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D9531F0093B;
 Sun,  6 Dec 2026 10:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796553866;
 bh=w8KZtjGT7E2uYyRrlY8ic9g/Q2Rpkc18kFJf73p/b4s=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=erpsZMiz751VGjMi1Wj+c5RE8NKZmM8KxKq1K9YIsqSy4GdOY9ox5lk+8kQPZoBA3
 FaYKYj4KlDO3Xidxw2sSJsE8vErJpKSSmlmeNVyh3Na+10chzgfyl3LrtBGyc7ZveE
 aUvf9uV/Qc+S8uIjY/D53oj8eMbfRuyW/pU92FIoNzLz30z0ZJfRzPtBnn4RYjfqxY
 vxGWRiIF4mW+XPpWWN+K1+rs0QySIkBEsahO1wRFzXHKFWCKN3XETglkHUJbvR1dbP
 dRiQoGNbL6o7IAS6DDpVLsSenOE8xhKo4uMQCpH1ZV05bnABD9fg0MVzvQP9KDIY+6
 lbIz2CWv9jjjw==
Message-ID: <sashiko-outbox-252369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 4/6] drm/xe/pf: Track bad pages in VF LMEM
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261206102648.274371-12-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
 <20261206102648.274371-12-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:44:25 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/xe: Leak and stale VF bad pages in
  pf_release_vf_config_lmem()
- [Medium] drm/xe/pf: unlocked resource walk and release race in
  pf_lmem_offset()
- [Medium] drm/xe/pf: ABA dangling-pointer race in lockless
  pf_lmem_owner()
- [Medium] drm/xe: TOCTOU race drops bad page in
  xe_ttm_vram_reserve_page_at_addr()
- [Medium] drm/xe: Dangling config->lmem_obj ABA race in
  pf_release_vf_config_lmem()
- [Medium] drm/xe: Provisioning race allows VF LMEM BO purge in
  pf_provision_vf_lmem()
--

commit e252b50381000cf220109abd0d75d108761b52ca
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/pf: Track bad pages in VF LMEM

This commit adds per-GT tracking on the PF for bad VRAM pages that belong
to VF LMEM objects so the PF records them instead of purging or reserving
them, and exposes a query helper for reporting VF-relative PFNs to VFs.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_pf_bad_pages.c
> new file mode 100644
> index 0000000000000..df915fbb6d833
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c

[ ... ]

> +/* Lockless: @bo is a referenced BO, only its identity is compared. */
> +static struct xe_gt *pf_lmem_owner(struct xe_device *xe, struct xe_bo *b=
o,
> +				   unsigned int *vfid)
> +{
> +	unsigned int totalvfs =3D xe_sriov_pf_get_totalvfs(xe);
> +	struct xe_tile *tile;
> +	unsigned int n;
> +	u8 id;
> +
> +	for_each_tile(tile, xe, id) {
> +		struct xe_gt *gt =3D tile->primary_gt;
> +
> +		if (!gt || !gt->sriov.pf.vfs)
> +			continue;
> +
> +		for (n =3D 1; n <=3D totalvfs; n++) {
> +			if (READ_ONCE(gt->sriov.pf.vfs[n].config.lmem_obj) =3D=3D bo) {
> +				*vfid =3D n;
> +				return gt;
> +			}
> +		}
> +	}
> +
> +	return NULL;
> +}

[Severity: Medium]
Can this lockless pointer comparison suffer an ABA false match against a
newly allocated BO?

CPU0                                CPU1
pf_release_vf_config_lmem()
  xe_bo_unpin_map_no_vm(lmem_obj)
    xe_bo_put() -> kfree(bo)
                                    alloc new PF/kernel xe_bo at same addr
                                    xe_ttm_vram_reserve_page_at_addr()
                                      pf_lmem_owner()
                                        READ_ONCE(config.lmem_obj) =3D=3D bo
                                          <-- ABA false match
  config->lmem_obj =3D NULL

pf_release_vf_config_lmem() frees the BO via xe_bo_unpin_map_no_vm() before
clearing config->lmem_obj, and pf_provision_vf_lmem() also stores
config->lmem_obj before LMTT and GuC setup succeed and rolls back through
pf_release_vf_config_lmem().  If a newly allocated PF or kernel xe_bo
reuses that slab address in this window, pf_lmem_owner() misclassifies it
as VF LMEM and bypasses PF SBR (-EIO) or PF page offlining.

Clearing config->lmem_obj with WRITE_ONCE(config->lmem_obj, NULL) before
calling xe_bo_unpin_map_no_vm(), paired with WRITE_ONCE() in
pf_provision_vf_lmem(), would close this window.

> +/* @addr is relative to the tile's VRAM region, like the BO's buddy bloc=
ks. */
> +static int pf_lmem_offset(struct xe_bo *bo, u64 addr, u64 *offset)
> +{
> +	struct xe_res_cursor cur;
> +	u64 base =3D 0;
> +
> +	xe_res_first(bo->ttm.resource, 0, xe_bo_size(bo), &cur);
> +	while (cur.remaining) {
> +		u64 start =3D xe_res_dma(&cur);
> +
> +		if (addr >=3D start && addr < start + cur.size) {
> +			*offset =3D base + addr - start;
> +			return 0;
> +		}
> +
> +		base +=3D cur.size;
> +		xe_res_next(&cur, cur.size);
> +	}
> +
> +	return -ENXIO;
> +}

[Severity: Medium]
Is it safe to walk bo->ttm.resource here without holding xe_bo_lock(bo)?

CPU0                                CPU1
xe_ttm_vram_reserve_page_at_addr()
  xe_sriov_pf_handle_vf_bad_page()
    pf_lmem_owner() -> gt, vfid
                                    pf_release_vf_config_lmem()
                                      xe_bo_unpin_map_no_vm(lmem_obj)
                                    TTM eviction under VRAM pressure
                                      xe_ttm_vram_mgr_del() -> kfree(vres)
    pf_lmem_offset()
      xe_res_first(bo->ttm.resource, ...)  <-- use-after-free

xe_sriov_pf_handle_vf_bad_page() runs without vram_mgr->lock,
xe_gt_sriov_pf_master_mutex(), or xe_bo_lock(bo).  Once
pf_release_vf_config_lmem() unpins the BO, TTM eviction can move it out of
VRAM and free bo->ttm.resource and its buddy blocks while pf_lmem_offset()
traverses them, causing a slab use-after-free.

If bo->ttm.resource has already transitioned to NULL or XE_PL_TT,
xe_res_first() silently takes its fallback path (cur.start =3D 0, cur.size =
=3D
xe_bo_size(bo)), causing pf_lmem_offset() to fabricate *offset =3D addr for
any addr < xe_bo_size(bo) instead of returning -ENXIO.

[ ... ]

> +bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo)
> +{
> +	unsigned int vfid;
> +
> +	if (!IS_SRIOV_PF(xe))
> +		return false;
> +
> +	return !!pf_lmem_owner(xe, bo, &vfid);
> +}

[Severity: Medium]
Are the writers of config->lmem_obj synchronized with the lockless
READ_ONCE() path invoked here?

xe_sriov_pf_bo_is_vf_lmem() runs under vram_mgr->lock without
xe_gt_sriov_pf_master_mutex(), while pf_release_vf_config_lmem() and
pf_provision_vf_lmem() update config->lmem_obj with plain stores.  Paired
with pf_release_vf_config_lmem() freeing the BO before setting
config->lmem_obj =3D NULL, this creates both an unmarked data race against
READ_ONCE() and a dangling-pointer window where slab reuse can misclassify
a PF BO as VF LMEM.

[ ... ]

> +	bp =3D &gt->sriov.pf.bad_pages;
> +	scoped_guard(mutex, &bp->lock) {
> +		list_for_each_entry(page, &bp->list, link) {
> +			if (page->addr !=3D addr)
> +				continue;
> +
> +			page->permanent =3D true;
> +			kfree(new);
> +			xe_gt_sriov_notice(gt, "VF%u bad page %#x reported again\n",
> +					   page->vfid, page->vf_pfn);
> +			return -EEXIST;
> +		}
> +		list_add_tail(&new->link, &bp->list);
> +	}

[Severity: High]
What happens to these entries in bp->list and their underlying VRAM pages
when a VF's LMEM is released or resized?

The only place entries are removed from bp->list is pf_bad_pages_fini() at
driver teardown.  When pf_release_vf_config_lmem() frees the VF LMEM BO,
it neither prunes stale entries for that VF nor hands the known-bad
physical pages back to vram_mgr, so those bad pages return to the PF buddy
allocator where PF or other VFs can allocate them again.

A reprovisioned VF with the same vfid will also receive stale vf_pfn
offsets from xe_gt_sriov_pf_bad_pages_query().  In addition, because the
deduplication loop above matches only page->addr, a later fault on the
same physical page owned by a different VF hits the stale entry and
returns -EEXIST without recording the new owner.

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index c3d2bccaa695b..c186a44387835 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

[ ... ]

> @@ -891,6 +893,13 @@ static int xe_ttm_vram_reserve_page_at_addr(struct x=
e_device *xe, u64 addr,
>  		if (block) {
>  			pbo =3D xe_ttm_vram_block_owner_get(xe, block);
> =20
> +			/* VF LMEM is retired by the VF, PF never purges or reserves it */
> +			if (pbo && xe_sriov_pf_bo_is_vf_lmem(xe, pbo)) {
> +				kfree(nentry);
> +				vf_pbo =3D pbo;
> +				break;
> +			}
> +
>  			/*
>  			 * Critical kernel BO? Best-effort check without resv lock;
>  			 * worst case a concurrent pin causes reset path unnecessarily.

[Severity: Medium]
Can a newly allocated VF LMEM BO be purged here before
pf_provision_vf_lmem() assigns config->lmem_obj?

CPU0                                CPU1
pf_provision_vf_lmem()
  bo =3D xe_bo_create_pin_range_novm(...)
                                    xe_ttm_vram_reserve_page_at_addr()
                                      xe_sriov_pf_bo_is_vf_lmem() -> false
                                      xe_ttm_vram_purge_page(xe, bo)
                                        bo->ttm.resource =3D NULL
  config->lmem_obj =3D bo
  pf_update_vf_lmtt()
    lmtt_insert_bo()
      vram_region_gpu_offset(bo->ttm.resource)  <-- NULL dereference

pf_provision_vf_lmem() allocates and pins the BO with
XE_BO_FLAG_PINNED_LATE_RESTORE before storing it in config->lmem_obj.  If
a RAS fault lands in that window, xe_sriov_pf_bo_is_vf_lmem() returns
false and XE_BO_FLAG_PINNED_LATE_RESTORE bypasses the non-purgeable kernel
BO check below, so xe_ttm_vram_purge_page() unpins and purges the BO.
lmtt_insert_bo() then crashes dereferencing the cleared bo->ttm.resource.

> @@ -936,6 +945,12 @@ static int xe_ttm_vram_reserve_page_at_addr(struct x=
e_device *xe, u64 addr,
>  	}
> =20
>  	/* Deferred put outside lock to avoid recursive deadlock */
> +	if (vf_pbo) {
> +		ret =3D xe_sriov_pf_handle_vf_bad_page(xe, vf_pbo, addr);
> +		xe_bo_put(vf_pbo);
> +		return ret;
> +	}
> +
>  	if (pbo_to_put) {
>  		xe_bo_put(pbo_to_put);
>  		/* Hint System controller driver for reset with -EIO  */

[Severity: Medium]
Can a concurrent VF LMEM release between dropping vram_mgr->lock and
calling xe_sriov_pf_handle_vf_bad_page() silently drop the bad page?

CPU0                                CPU1
xe_ttm_vram_reserve_page_at_addr()
  lock(&vram_mgr->lock)
  xe_sriov_pf_bo_is_vf_lmem() -> true
  kfree(nentry)
  unlock(&vram_mgr->lock)
                                    pf_release_vf_config_lmem()
                                      xe_bo_unpin_map_no_vm(lmem_obj)
                                      config->lmem_obj =3D NULL
  xe_sriov_pf_handle_vf_bad_page()
    pf_lmem_owner() -> NULL (-ENOENT)
  xe_bo_put(vf_pbo)  <-- bad page freed back to PF VRAM un-offlined

Because nentry was discarded before releasing vram_mgr->lock, returning
-ENOENT from the second pf_lmem_owner() scan leaves the faulty page
neither tracked for the VF nor queued in PF's vram_mgr.
handle_page_offline() in xe_ras.c treats -ENOENT in its default branch as
non-actionable and returns 0 without retrying reservation or notifying
firmware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206102648.2743=
71-8-tejas.upadhyay@intel.com?part=3D4
