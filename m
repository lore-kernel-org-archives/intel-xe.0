Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145B2606A68E
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf6p6p4z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC62110E1E6;
	Sun,  6 Dec 2026 10:52:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A15FC10E1E6
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:52:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0716C601F7;
 Sun,  6 Dec 2026 10:52:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8461F0092B;
 Sun,  6 Dec 2026 10:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796554326;
 bh=kK1/LMKxR5qzWNTUgJudcXgAbRWX2+D3sLuo19IkQQw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Bf6p6p4zH75a97hQN2LuTwNSZCo+Vxr6OaFbQp+/ejcn+NIwU/NqOrnsDEdoBXBCs
 FRd+uqzonJVHd4MJmzc90RZQQrTl3ktGBpVPsdqgwI5g1LHF8BiaVQa7NHF5+4pklG
 uHrENORnBbM/S2v0fi1ZlVaqF+aJrx8pZsN55xl8Wth1mjQDZNI3VsBvsEuLTU8Wb1
 KPR2kOD7ZTxDF4UtKFVh2BxykfHCulrGYkbRTLwh11h8G/LEtxTs82jPaWvin6wXxV
 3/hkNISK1sH9R4uZdrZd4JxTvUC8hL7rckY0US6saVAu1dC+N+DIXagFFJTsyg4+6O
 3DPfvOTXLRa2w==
Message-ID: <sashiko-outbox-252371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC 6/6] drm/xe/pf: Notify VFs about new bad pages in their LMEM
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261206102648.274371-14-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
 <20261206102648.274371-14-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 10:52:06 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/xe/pf: untrusted VF can stall pf_bad_pages_notify_func()
  indefinitely
- [Medium] drm/xe/pf: VF can flood PF logs via repeated FAILED
  VF2PF_PAGE_OFFLINE_DONE
- [Medium] drm/xe/pf: stale bad page entries kept after VF LMEM
  release/reprovisioning
- [Medium] drm/xe/pf: pf_bad_pages_fini() frees pages while
  notify_worker can run
- [Low] drm/xe/pf: wrong GT logged in
  xe_gt_sriov_pf_bad_pages_process_done()
--

commit c019dd499c7719254a8050d41ea7e3d8f3f9deef
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/pf: Notify VFs about new bad pages in their LMEM

This commit adds a worker to push newly recorded VF LMEM bad pages to the
owning VF via PF2VF_OFFLINE_PAGE and dispatches VF2PF_PAGE_OFFLINE_DONE
events from VFs to record retirement telemetry.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_pf_bad_pages.c
> index df915fbb6d833..c0d225e54e203 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c

[ ... ]

> @@ -136,10 +153,162 @@ int xe_sriov_pf_handle_vf_bad_page(struct xe_devic=
e *xe, struct xe_bo *bo, u64 a
>  	}
> =20
>  	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pf=
n, addr);
> +	queue_work(xe->sriov.wq, &bp->notify_worker);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can stale entries in bp->list cause a newly provisioned VF to miss bad-page
notifications after VF LMEM is released and reallocated?

xe_ttm_vram_reserve_page_at_addr() does not reserve VF LMEM bad pages in the
PF buddy allocator, and pf_release_vf_config_lmem() frees config->lmem_obj
without clearing or updating gt->sriov.pf.bad_pages.list.  If that physical
page is later allocated to another VF and faults again,
xe_sriov_pf_handle_vf_bad_page() matches page->addr =3D=3D addr against the=
 stale
entry and returns -EEXIST before recording the new owner or queuing
bp->notify_worker, leaving the new VF running on corrupted VRAM.

If the original VF is reprovisioned with a new LMEM BO instead,
xe_gt_sriov_pf_bad_pages_query() also tells it to retire a stale vf_pfn that
now maps to healthy VRAM.

> +/* Return: page status reported by the VF or a negative error code on fa=
ilure. */
> +static int pf_send_offline_page(struct xe_gt *gt, u32 vfid, u32 vf_pfn)
> +{
> +	u32 request[PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN];
> +	u32 response[PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN];
> +	struct xe_device *xe =3D gt_to_xe(gt);
> +	u32 status;
> +	int ret;
> +
> +	/* VF is not running or doesn't support it, it will query us at init */
> +	if (!xe_sriov_pf_service_is_negotiated(xe, vfid, 1, 1))
> +		return -ENODEV;
> +
> +	request[0] =3D FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
> +		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +				GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE) |
> +		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, 0);
> +	request[1] =3D FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_TILE, gt_to_=
tile(gt)->id);
> +	request[2] =3D FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN, vf_p=
fn);
> +
> +	ret =3D xe_guc_relay_send_to_vf(&gt->uc.guc.relay, vfid,
> +				      request, ARRAY_SIZE(request),
> +				      response, ARRAY_SIZE(response));

[ ... ]

> +static void pf_bad_pages_notify_func(struct work_struct *w)
> +{
> +	struct xe_gt *gt =3D container_of(w, typeof(*gt), sriov.pf.bad_pages.no=
tify_worker);
> +	struct xe_gt_sriov_pf_bad_pages *bp =3D &gt->sriov.pf.bad_pages;
> +	struct xe_gt_sriov_pf_bad_page *page;
> +	int ret;
> +
> +	guard(xe_pm_runtime)(gt_to_xe(gt));
> +
> +	/* entries are never removed before the worker is disabled */
> +	while ((page =3D pf_next_to_notify(bp))) {
> +		ret =3D pf_send_offline_page(gt, page->vfid, page->vf_pfn);

[Severity: High]
Can an untrusted VF stall pf_bad_pages_notify_func() indefinitely by
replying BUSY or RETRY to PF2VF_OFFLINE_PAGE?

pf_send_offline_page() is the first production synchronous PF-to-VF
GUC_HXG_TYPE_REQUEST via xe_guc_relay_send_to_vf(), and
relay_send_message_and_wait() has no retry cap or overall deadline:

drivers/gpu/drm/xe/xe_guc_relay.c:relay_send_message_and_wait() {
	...
	if (unlikely(txn->reply)) {
		reinit_completion(&txn->done);
		if (txn->reply =3D=3D -EAGAIN)
			goto resend;
		if (txn->reply =3D=3D -EBUSY) {
			relay_testonly_nop(relay);
			goto wait;
		}
	...
}

A hostile VF that negotiated ABI 1.1 can reply GUC_HXG_TYPE_NO_RESPONSE_BUSY
every couple of seconds or NO_RESPONSE_RETRY continuously once it has a bad
page.  Because pf_bad_pages_notify_func() processes all VFs on the tile
serially under guard(xe_pm_runtime), one stalling VF starves bad-page
notifications for all other VFs on the tile, holds host runtime PM
indefinitely, and hangs PF unbind in xe_gt_sriov_pf_bad_pages_stop().

Even without malicious replies, a paused or hung VF with multiple bad pages
serially delays notifications for other VFs on the tile by 2.5 seconds per
page.  Bounding BUSY/RETRY counts or total wait time in
relay_send_message_and_wait() and avoiding cross-VF serialization on a sing=
le
worker would prevent one VF from stalling the tile.

[ ... ]

> +	bp =3D pf_pick_tile_bad_pages(gt, tile_id);
> +	if (!bp)
> +		return -EINVAL;
> +
> +	guard(mutex)(&bp->lock);
> +	list_for_each_entry(page, &bp->list, link) {
> +		if (page->vfid !=3D origin || page->vf_pfn !=3D vf_pfn)
> +			continue;
> +
> +		/* only a pending page can become retired, any page can fail */
> +		if (status =3D=3D VFPF_PAGE_STATUS_RETIRED &&
> +		    page->status !=3D VFPF_PAGE_STATUS_PENDING)
> +			return 0;
> +
> +		page->status =3D status;
> +		xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
> +				 origin, vf_pfn, status_to_string(status));
> +		return 0;

[Severity: Medium]
Can an untrusted VF flood the host kernel log by sending repeated
VFPF_PAGE_STATUS_FAILED events for an already-failed page?

The transition check only filters VFPF_PAGE_STATUS_RETIRED, so repeated
FAILED events for a tracked bad page bypass it and call unratelimited
xe_gt_sriov_info() while holding bp->lock inside relay->worker, which can
also stall bp->lock waiters and other VFs' relay messages on that GT.
Skipping no-op updates when page->status =3D=3D status and ratelimiting or
logging outside bp->lock would avoid this.

> +	}
> +
> +	xe_gt_sriov_dbg(gt, "VF%u reported unknown bad page %#x\n", origin, vf_=
pfn);
> +	return 0;
> +}

[Severity: Low]
Should xe_gt_sriov_info() and xe_gt_sriov_dbg() here log against the target
tile's primary_gt instead of the relay-receiving gt?

pf_pick_tile_bad_pages() resolves bp from tile_id, so on multi-tile devices
or when the event arrives over a media GT's relay, passing gt attributes the
telemetry message to the wrong tile or GT.

[ ... ]

> @@ -210,6 +379,18 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
>  		return err;
> =20
>  	INIT_LIST_HEAD(&bp->list);
> +	INIT_WORK(&bp->notify_worker, pf_bad_pages_notify_func);
> =20
>  	return drmm_add_action_or_reset(&xe->drm, pf_bad_pages_fini, bp);
>  }
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_stop() - Stop pushing bad pages to VFs.
> + * @gt: the &xe_gt
> + *
> + * This function can only be called on PF.
> + */
> +void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt)
> +{
> +	disable_work_sync(&gt->sriov.pf.bad_pages.notify_worker);
> +}

[Severity: Medium]
Can pf_bad_pages_fini() free bp->list entries and destroy bp->lock while
bp->notify_worker is still running or pending on a failed probe?

xe_gt_sriov_pf_bad_pages_init() registers pf_bad_pages_fini() during early
GT init, whereas xe_gt_sriov_pf_bad_pages_stop() is only registered later in
pf_init_late().  Because xe_debugfs_register() exposes vram_quota and
inject_mempage_offline_trigger before fallible probe steps such as
xe_hwmon_register(), xe_i2c_probe(), and xe_sriov_init_late(), a bad page
can queue bp->notify_worker before pf_fini_action() is registered:

CPU0 (probe fail)                  CPU1 (sriov.wq)
drm_managed_release()
  __fini_relay()
                                   pf_bad_pages_notify_func()
                                     page =3D pf_next_to_notify(bp)
  pf_bad_pages_fini()
    kfree(page)
  drmm_mutex_release(&bp->lock)
                                     pf_send_offline_page(..., page->vf_pfn)
                                       <-- use-after-free
                                     pf_next_to_notify(bp)
                                       mutex_lock(&bp->lock)
                                         <-- destroyed mutex
  fini_sriov()
    destroy_workqueue(xe->sriov.wq)

Because pf_bad_pages_notify_func() holds a raw page pointer outside bp->lock
and acquires bp->lock in pf_next_to_notify(), tearing down without stopping
bp->notify_worker causes a use-after-free on page and locks an already
destroyed mutex.  Disabling bp->notify_worker in pf_bad_pages_fini() before
freeing bp->list would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206102648.2743=
71-8-tejas.upadhyay@intel.com?part=3D6
