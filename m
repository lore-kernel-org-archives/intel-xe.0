Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDC9606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 11:22:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7h1IBeX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0641210E8CD;
	Fri, 11 Dec 2026 11:22:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2F7D10E8F4
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 11:22:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6183144634;
 Fri, 11 Dec 2026 11:22:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324AC1F00A04;
 Fri, 11 Dec 2026 11:22:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796988131;
 bh=2j6Jw1+HBtzslS68i5od0+cVpaBJs3ZY56viRThespA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=E7h1IBeXkCBcELQHhcuco7zPeQeOTAKLonjHHm1GBCgZ5VoutPaYPof0mLzpfdJQg
 Abfpv6r1sMUu7L4Nc9C4pglw0oPA0M/bn3y+cakjI91w6AsSIdi7QAv4nv/0c2Dd83
 PJEn6AvhKfyesUz+h0YByeyiL2ToBsCTq7DAMjaIaHc8JDrW3RnvtAw8dWR7/pbxOo
 goe/Qp/hewjNVt9NQJ8aAq36BgaC3XY3O69I71Ji4I9ev1gL3f/Y+6Ey2LEbVvCQT3
 gMm5Rer8rmwigB7TuH5k0veO1PqcQ0Gh+ZmdrS9XWWVTcsRhatgRIgAuVNQl+Issfj
 oodkr1oSfGXww==
Message-ID: <sashiko-outbox-263254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261211101318.3556727-6-lukasz.laguna@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-6-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:22:10 +0000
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
- [High] drm/xe/vf: UAF of xe_ttm_vram_mgr from relays_worker_fn() on
  device teardown
- [Medium] drm/xe/vf: relays_worker_fn() PF2VF_OFFLINE_PAGE races
  xe_device_suspend()
- [Medium] drm/xe/vf: synchronous BO purge blocks relay worker past
  relay timeout
- [Low] drm/xe/vf: data race on xe->sriov.vf.pf_version in
  PF2VF_OFFLINE_PAGE
--

commit fbecbe78737e89d3f1e4c675aec27a053389d7ef
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE

This patch adds a VF GuC relay service to handle incoming PF requests and
implements the PF2VF_OFFLINE_PAGE handler to reserve reported bad VRAM
pages and reply with the retirement status.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index dfe925e44ca43..186e35d2c9482 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c

[ ... ]

> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32=
 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size)
> +{
> +	struct xe_device *xe =3D gt_to_xe(gt);
> +	enum guc_relay_offline_page_status status;
> +	u32 tile_id, pfn;
> +	int err;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_gt_sriov_vf_is_negotiated(gt, 1, 1))
> +		return -EACCES;

[Severity: Low]
Can xe_gt_sriov_vf_is_negotiated() race with concurrent updates to
xe->sriov.vf.pf_version?

Before this patch, xe_gt_sriov_vf_is_negotiated() was only called
synchronously during probe.  Now relays_worker_fn() calls it
asynchronously on xe->sriov.wq while vf_connect_pf() and
vf_disconnect_pf() write the separate major and minor fields unlocked:

CPU0 (gt_reset_worker)            CPU1 (relays_worker_fn)
vf_uc_load_hw()
  xe_guc_enable_communication()
  xe_gt_sriov_vf_connect()
    vf_disconnect_pf()
      pf_version.major =3D 0
                                  xe_gt_sriov_vf_is_negotiated()
                                    read pf_version.major / minor
                                      <-- data race / torn read
      pf_version.minor =3D 0

On a multi-GT VF or during GT reset, this is a data race on pf_version
and can cause a concurrent PF2VF_OFFLINE_PAGE request to observe a torn
pair or (0, 0) and spuriously return -EACCES.

[ ... ]

> +	err =3D vf_reserve_bad_page(xe->tiles[tile_id].primary_gt, pfn);

[Severity: High]
Can vf_reserve_bad_page() trigger a use-after-free of xe_ttm_vram_mgr
during device teardown?

In xe_device_probe(), xe_sriov_init() registers fini_sriov() before
xe_tile_init_noalloc() registers xe_ttm_vram_mgr_fini().  Because
drm_managed_release() runs LIFO and nothing flushes relay->worker first,
a queued PF2VF_OFFLINE_PAGE handler can run after VRAM teardown:

CPU0 (device unbind)              CPU1 (relays_worker_fn)
drm_managed_release()
  xe_ttm_vram_mgr_fini()
    xe_ttm_vram_free_bad_pages()
    gpu_buddy_fini(&mgr->mm)
      kfree(mm->roots)
  drmm_mutex_release(&mgr->lock)
                                  vf_reserve_bad_page()
                                    xe_ttm_vram_handle_addr_fault()
                                      xe_ttm_vram_reserve_page_at_addr()
                                        mutex_lock(&mgr->lock)
                                        gpu_buddy_allocated_addr_to_block()
                                          mm->roots[i]  <-- use-after-free
  fini_sriov()
    destroy_workqueue(sriov.wq)

gpu_buddy_fini() frees mm->roots without zeroing mm->n_roots, so the
worker locks a destroyed mutex and dereferences freed buddy memory.
Flushing relay->worker before VRAM manager teardown (or guarding the
handler with drm_dev_enter()) would prevent this.

[Severity: Medium]
What prevents an in-flight PF2VF_OFFLINE_PAGE request from racing with
xe_device_suspend() or VF FLR?

xe->sriov.wq is allocated without WQ_FREEZABLE in xe_sriov_init(), and
xe_device_suspend() never cancels or flushes relay->worker before
evicting BOs and suspending GTs:

CPU0 (xe_device_suspend)          CPU1 (relays_worker_fn)
xe_bo_evict_all()
                                  vf_reserve_bad_page()
                                    xe_ttm_vram_purge_page()
xe_gt_suspend()
  xe_guc_ct_disable()
                                      xe_vm_invalidate_vma()
                                      relay_send_transaction()
                                        <-- races suspend / FLR

An already-queued handler can purge BOs, invalidate VMAs, and send a
relay reply while VRAM is evicted and the GT is suspending, risking
hangs or state corruption.  Flushing relay->worker during suspend would
close this window.

[Severity: Medium]
Should vf_reserve_bad_page() run asynchronously rather than blocking
relays_worker_fn() on GPU fences and TLB invalidations?

relays_worker_fn() drains relay->incoming_actions serially per GT, and
vf_reserve_bad_page() -> xe_ttm_bo_purge() runs with no_wait_gpu =3D=3D
false.  For a user BO in a fault-mode VM, xe_bo_trigger_rebind() waits
uninterruptibly with MAX_SCHEDULE_TIMEOUT on fences and TLB invalidation.

Because GPU job (5-10 s) and TLB invalidation (8.25 s) timeouts exceed
RELAY_TIMEOUT_MSEC (2500 ms), this can time out the PF request (-ETIME)
and head-of-line block later PF2VF relay messages on that GT.
Offloading the purge or returning -EINPROGRESS would avoid the stall.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211101318.3556=
727-1-lukasz.laguna@intel.com?part=3D5
