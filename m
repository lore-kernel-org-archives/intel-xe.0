Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D8D606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8IL2WlU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F3A010E1E6;
	Sun,  6 Dec 2026 10:47:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E158710E1E6
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:47:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DFECF601F7;
 Sun,  6 Dec 2026 10:47:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 861301F0093B;
 Sun,  6 Dec 2026 10:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796554049;
 bh=AcEbBcKdMIVzgjRt4We4B88XePtFE/LUq2ZVUL3s8DM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=X8IL2WlUXTBOO14VG8BtyYfJQXeA2UU7dqBEaSghlbdr6rduJImGtzmvJsBZRYUuX
 pf7ihMB5DZk6qCKYRLdv0qPoJ8DNUFe0PeMZ5TVprDk2zXJ2kAUaMi8K230aCVeaWh
 9h8gyoFVYxgUP5mugfzNpeHQI4hX8Q5K6fiyDAPVQ4iEoF/Z23UDdTPOba0mZ2UdRi
 +d2k8urOI30TkIj3EMcOhluFQdTKf6pWGCt5r53DakSMdDHMhF/uBgqidNDztwnKht
 4oqyXnPtmurKATcxq6lszG7Et3TkvQWTaxiiQ/2oM8z2Wq7YYbVC1L2TOQUrwNxHKd
 24nA+EiEZij5w==
Message-ID: <sashiko-outbox-252370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 5/6] drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261206102648.274371-13-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
 <20261206102648.274371-13-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:47:29 +0000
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
- [High] drm/xe/pf: missing Signed-off-by trailer in commit message
- [High] drm/xe/pf: stale VF bad pages not purged on LMEM release
- [Medium] drm/xe/pf: unlocked bo->ttm.resource traversal in
  pf_lmem_offset()
- [Medium] drm/xe/pf: UAF race between uncancelled relay->worker and
  bad_pages teardown
- [Low] drm/xe/pf: empty commit message body lacking explanation
- [Low] drm/xe/pf: pf_process_bad_pages_query_msg() skips start check on
  iGPU
--

commit aaf3447c597188b365f895ed5638defecd0c2251
Author: Lukasz Laguna <lukasz.laguna@intel.com>

> drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for
upstream acceptance.

[Severity: Low]
The commit message has no body.  Could it briefly explain why this relay
handler is added and its key behaviors, such as requiring ABI 1.1,
cross-tile lookup via tile->primary_gt, and returning an empty list on
non-DGFX devices?

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/dr=
m/xe/xe_gt_sriov_pf_service.c
> index fba2d5e1e94c8..8df1aade44a4a 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c

[ ... ]

> @@ -356,6 +357,55 @@ static int pf_process_runtime_query_msg(struct xe_gt=
 *gt, u32 origin,
>  	return VF2PF_QUERY_RUNTIME_RESPONSE_MSG_MIN_LEN + ret * hxg_sizeof(stru=
ct reg_data);
>  }
> =20
> +/* Return: length of the response message or a negative error code on fa=
ilure. */
> +static int pf_process_bad_pages_query_msg(struct xe_gt *gt, u32 origin,
> +					  const u32 *msg, u32 msg_len, u32 *response, u32 resp_size)
> +{

[ ... ]

> +	tile =3D &xe->tiles[tile_id];
> +
> +	resp_size =3D min_t(u32, resp_size, VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_=
MAX_LEN);
> +	max_count =3D resp_size - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	limit =3D limit =3D=3D VF2PF_QUERY_BAD_PAGES_NO_LIMIT ? max_count : min=
_t(u32, max_count, limit);
> +
> +	if (IS_DGFX(xe))
> +		ret =3D xe_gt_sriov_pf_config_query_lmem_bad_pages(tile->primary_gt, o=
rigin,
> +								 start, limit, pfns, &remaining);
> +	if (ret < 0)
> +		return ret;

[Severity: High]
Can this return stale vf_pfn offsets after VF LMEM is released or
reprovisioned?

Entries are added to gt->sriov.pf.bad_pages.list by
xe_sriov_pf_handle_vf_bad_page() with offsets relative to the VF's
current config->lmem_obj, and are only freed in pf_bad_pages_fini() on
device teardown.  When pf_release_vf_config_lmem() unpins and releases
config->lmem_obj, those entries remain on the list and the bad physical
pages are not reserved in PF VRAM.

If the same VF slot is reprovisioned with a new LMEM BO, this handler
returns stale PFNs from the destroyed BO, causing the new VF to retire
healthy or out-of-range pages.  If the freed bad physical page is later
allocated to another VF and faults again,
xe_sriov_pf_handle_vf_bad_page() matches page->addr against the stale
entry and returns -EEXIST, hiding the bad page from the new VF owner.

[Severity: Medium]
Can pf_lmem_offset() hit a use-after-free on bo->ttm.resource when
recording the bad pages queried here?

xe_ttm_vram_reserve_page_at_addr() drops vram_mgr->lock and calls
xe_sriov_pf_handle_vf_bad_page() with only a BO kref and without holding
xe_bo_lock(bo).  If pf_release_vf_config_lmem() unpins config->lmem_obj
concurrently, TTM eviction under VRAM pressure can replace and free
bo->ttm.resource while pf_lmem_offset() walks it:

CPU0                              CPU1
xe_ttm_vram_reserve_page_at_addr()
  vf_pbo =3D ...block_owner_get()
  spin_unlock(&vram_mgr->lock)
                                  pf_release_vf_config_lmem()
                                    xe_bo_unpin_map_no_vm(bo)
                                    /* bo unpinned, evictable */
                                  TTM eviction
                                    xe_bo_lock(bo)
                                    free/replace bo->ttm.resource
                                    xe_bo_unlock(bo)
  xe_sriov_pf_handle_vf_bad_page()
    pf_lmem_offset(bo, ...)
      xe_res_first(bo->ttm.resource, ...)  <-- use-after-free

This can cause a kernel oops, memory corruption, or a bogus vf_pfn
recorded into bad_pages.list.  Holding xe_bo_lock(bo) around
pf_lmem_offset() and checking that the resource is still in VRAM would
prevent the race.

[Severity: Low]
Should non-DGFX devices reject a non-zero start index with -ERANGE for
ABI consistency?

On DGFX with zero recorded bad pages, xe_gt_sriov_pf_bad_pages_query()
returns -ERANGE when start > 0, matching pf_service_runtime_query().
Skipping the call on !IS_DGFX(xe) returns success with a zero count for
any start value.  Since xe_gt_sriov_pf_bad_pages_init() already runs on
all PF GTs, calling the query unconditionally (or rejecting start > 0)
would keep the ABI behavior consistent.

[Severity: Medium]
Can an in-flight relay->worker race with bad_pages teardown during PF
driver removal?

In xe_device_probe(), xe_sriov_init() registers fini_sriov() before
xe_gt_sriov_pf_bad_pages_init() registers bp->lock and
pf_bad_pages_fini(), which in turn run before xe_guc_relay_init()
registers __fini_relay().  Because __fini_relay() calls
mempool_exit(&relay->pool) without stopping relay->worker, LIFO
drm_managed_release() teardown runs __fini_relay(), pf_bad_pages_fini()
(which frees bp->list without locking), and mutex_destroy(&bp->lock)
before fini_sriov() drains xe->sriov.wq:

CPU0 (remove)                     kworker (xe->sriov.wq)
drm_managed_release()
  __fini_relay()
    mempool_exit(&relay->pool)
  pf_bad_pages_fini()
    kfree(page) /* unlocked */
  mutex_destroy(&bp->lock)
                                  relays_worker_fn()
                                    pf_process_bad_pages_query_msg()
                                      xe_gt_sriov_pf_bad_pages_query()
                                        mutex_lock(&bp->lock)
                                          <-- destroyed mutex /
                                              use-after-free
  fini_sriov()
    destroy_workqueue(sriov.wq)

Because pf_process_bad_pages_query_msg() also accesses any tile's
primary_gt via tile_id, tile 1's bad_pages teardown can even run before
tile 0's __fini_relay().  Stopping relay->worker (for example with
disable_work_sync()) before destroying relay->pool and bad_pages would
prevent this use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206102648.2743=
71-8-tejas.upadhyay@intel.com?part=3D5
