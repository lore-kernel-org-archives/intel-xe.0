Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348CA606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSkwsnPx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB13A10EE93;
	Mon, 21 Dec 2026 20:53:01 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB2B910EE93
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:52:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 771E443711;
 Mon, 21 Dec 2026 20:52:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4945E1F000D9;
 Mon, 21 Dec 2026 20:52:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797886375;
 bh=qymQSK9LH46nj54dm18OzuSRp4ugTeFSGccHP0rIIm4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=MSkwsnPxiENxc0hxdBv3I2vhaSZ1i1WKf9jWJ45dXpgZW8npE4vc+deOQF4IsFuCo
 att8C03gJNu+xsMOUmtgxjjUWuTY35HrMa6M9iRBcBp7uZRkFp4SUME5d9Koc/CdPX
 J2/Vs45VF7Qega9dIFhzZdxvFztX9vtlIFBd57woPg5GMFoqVgI36R1E+V6JN9ZOV7
 hdi86En2U3lDeVKMUju/XBGoQNY/WAYQprXoUYppz0/3uzL9yWv4Z7YZ6AvQQfcNZ4
 Q5S1jz8kDwV3JPOg42qEzyfd3r0egQYlDuT+JjQNpzxvaZaa2EM2oAx9hzHsPh6Fbk
 +AfKnXctnp9Mw==
Message-ID: <sashiko-outbox-283307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221201453.691515-11-lukasz.laguna@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-11-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:52:54 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/xe/vf: relay worker not quiesced on suspend, FLR,
  shutdown, remove
- [Medium] drm/xe/vf: synchronous BO purge in relays_worker_fn() can
  exceed relay timeout
- [Medium] drm/xe/vf: relay worker UAF on probe failure before
  xe_sriov_init_late()
- [Medium] drm/xe/vf: relay worker races with device remove, suspend,
  and shutdown
- [Low] drm/xe/vf: race between bad-page query and PF2VF_OFFLINE_PAGE
  RESTORE
- [Low] drm/xe/vf: unlocked data race on pf_version in
  xe_sriov_vf_is_negotiated()
--

commit bf5d1056a93138742a62efd0f6ef056a5a08d204
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE

This commit adds a VF GuC relay service to process incoming PF requests
and implements PF2VF_OFFLINE_PAGE to reserve or restore reported bad VRAM
pages.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index fadde0fa1eca0..87e41977580d3 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c

[ ... ]

> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32=
 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size)
> +{
> +	struct xe_device *xe =3D gt_to_xe(gt);
> +	u32 status;
> +	u32 flags;
> +	u32 pfn;
> +	int err;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
> +		return -EACCES;

[Severity: Low]
Can this check race with vf_connect_pf() and vf_disconnect_pf() updating
xe->sriov.vf.pf_version?

xe_sriov_vf_is_negotiated() does two plain unlocked u16 loads of
pf_version.major and pf_version.minor.  With relays_worker_fn() calling it
asynchronously, it can race with vf_connect_pf() during GT reset in
vf_uc_load_hw(), which enables GuC CT before xe_gt_sriov_vf_connect().

That data race can expose a torn read or a transient (0, 0) from
vf_disconnect_pf(), causing a valid PF2VF_OFFLINE_PAGE request to be
rejected with -EACCES.

[ ... ]

> +	if (flags =3D=3D PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
> +		err =3D vf_reserve_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;

[Severity: Medium]
Can running vf_reserve_bad_page() synchronously inside relays_worker_fn()
exceed the 2500 ms relay timeout?

vf_reserve_bad_page() calls xe_ttm_vram_purge_page() -> xe_ttm_bo_purge()
with a zero-initialized ctx.  For a user BO mapped in a fault-mode VM,
xe_bo_trigger_rebind() waits uninterruptibly with MAX_SCHEDULE_TIMEOUT on
DMA_RESV_USAGE_BOOKKEEP fences and runs xe_vm_invalidate_vma().

Because relays_worker_fn() drains relay->incoming_actions serially per GT,
a slow GPU fence or TLB invalidation can cause relay_send_message_and_wait()
on the PF to time out with -ETIME while head-of-line blocking subsequent
PF2VF relay messages on that GT.

> +	} else {
> +		err =3D vf_restore_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
> +	}

[Severity: Low]
As reported by Piotr Pi=C3=B3rkowski on v3 [1], can a PF2VF_OFFLINE_PAGE
RESTORE request race with the initial bad-page reservation during VF
probe?

vf_guc_min_load_for_hwconfig() enables GuC CT and completes ABI 1.1
negotiation before calling vf_query_and_reserve_bad_pages(), with no lock
or barrier serializing it against relays_worker_fn():

CPU0 (probe)                       CPU1 (relays_worker_fn)
vf_guc_min_load_for_hwconfig()
  xe_gt_sriov_vf_connect()
  vf_query_and_reserve_bad_pages()
    gets PFN X from PF
                                   xe_gt_sriov_vf_bad_pages_process_request=
()
                                     vf_restore_bad_page(tile, X)
                                       not tracked yet -> returns 0
                                     replies RESTORED
    vf_reserve_bad_page(tile, X)   <-- permanently offlined

If the PF restores a soft-offlined page X in this window, the VF replies
RESTORED and then permanently offlines X as XE_PAGE_OFFLINE_HARD, leaving
PF and VF page-offline state desynchronized until VF reset or reload.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_gu=
c_relay.c
> index 742db99c7dc51..145bbb30b41ba 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c

[ ... ]

> @@ -691,10 +692,12 @@ static int relay_action_handler(struct xe_guc_relay=
 *relay, u32 origin,
>  	type =3D FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>  	relay_assert(relay, guc_hxg_type_is_action(type));
> =20
> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
> -		if (type =3D=3D GUC_HXG_TYPE_REQUEST)
> +	if (type =3D=3D GUC_HXG_TYPE_REQUEST) {
> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>  			ret =3D xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
>  								     response, size);
> +		else if (IS_SRIOV_VF(relay_to_xe(relay)))
> +			ret =3D xe_gt_sriov_vf_service_process_request(gt, msg, len, response=
, size);

[Severity: Medium]
As reported by Piotr Pi=C3=B3rkowski on v1 [2], can a probe failure before
xe_sriov_init_late() cause a use-after-free in relays_worker_fn()?

xe_guc_relay_disable() is only called from fini_relays(), which is not
registered until xe_sriov_init_late().  If probe fails after xe_gt_init()
negotiates ABI 1.1 and before xe_sriov_init_late(), fini_relays() never
runs and __fini_relay() exits relay->pool without stopping relay->worker:

CPU0 (probe failure)               CPU1 (relays_worker_fn)
xe_device_probe()
  xe_gt_init()
    ABI 1.1 negotiated
  ... later step fails ...
  devres_release_all()
    vram_fini() / unmap BAR2
  drmm LIFO teardown
    xe_ttm_vram_mgr_fini()
      gpu_buddy_fini(&mgr->mm)
    __fini_relay()
      mempool_exit(&relay->pool)
                                   xe_gt_sriov_vf_bad_pages_process_request=
()
                                     vf_reserve_bad_page() <-- use-after-fr=
ee
                                   relay_release_transaction()
                                     mempool_free()        <-- use-after-fr=
ee
  fini_sriov()
    destroy_workqueue(sriov.wq)

An in-flight PF2VF_OFFLINE_PAGE worker can then access the destroyed
gpu_buddy allocator, touch unmapped VRAM BAR2 in xe_pt_zap_ptes_entry(),
or free transactions into the exited relay->pool.  Any still-queued
incoming_actions entries are also leaked.

[Severity: Medium]
Is guc->relay.worker quiesced before system suspend, FLR, device shutdown,
or VF post-migration recovery?

xe->sriov.wq is allocated without WQ_FREEZABLE, and none of
xe_device_suspend(), xe_device_shutdown(), or vf_post_migration_shutdown()
disable or flush guc->relay.worker.

With VF requests now purging BOs, killing VMs and exec queues, and
mutating VRAM manager lists, an in-flight PF2VF_OFFLINE_PAGE worker can
race with xe_bo_evict_all(), GT suspend or shutdown, FLR, or
post-migration reset, risking hangs or VRAM state corruption.

[Severity: Medium]
Even after a successful probe, can relays_worker_fn() outlive device
unplug and teardown during xe_pci_remove()?

xe_pci_remove() runs xe_device_remove() (unplugging the device, stopping
forcewake, and removing BOs), xe_destroy_wq_flush(), xe_pm_fini(), and
devres xe_device_sanitize() before fini_relays() calls
xe_guc_relay_disable().

Because neither relays_worker_fn() nor the bad-page handler guards
execution with drm_dev_enter()/drm_dev_exit(), an in-flight worker can
purge BOs, queue xe_bo_put() after xe_destroy_wq_flush(), and send GuC CT
replies after unplug and GuC submission disable.

[1] https://lore.kernel.org/r/20261221144853.onqflaaklvbxaska@intel.com
[2] https://lore.kernel.org/r/20261214134657.qds7biitpnyb6y4d@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221201453.6915=
15-1-lukasz.laguna@intel.com?part=3D10
