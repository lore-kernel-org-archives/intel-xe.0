Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1FD606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 15:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aM3SgOWg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28E8210E88F;
	Sat, 19 Dec 2026 15:59:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E66110E88F
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 15:59:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BBDAC412A1;
 Sat, 19 Dec 2026 15:59:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5B51F000D9;
 Sat, 19 Dec 2026 15:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797695977;
 bh=ni8fDgdi2Wmoij5EKQ8vXToandO3cpvyJVbiP/vCo14=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aM3SgOWghsgBEI3a9HS4rWDCYKeqOwF6obrbFRy6Xwf0lY0udxNkGVBQpjV+tnvBn
 YDWybmSvIsstWQbNwLJAeWYKljJ4I2jFqjsUcJkviF3/wA9uJ8gvnTPC4wPyS0g4pM
 /vrS7fJqBL6IVQQWuIJh9PXXCWBiLVqqv9dqFH1JY94HZqeSZs6S1FgKbBwqDY2e4H
 PzAh2LTvYnRHaoodL0yJ4/THLa0VCvTvgp5bK+gcFC2MxLULh+B6HTM8CjsqsRabax
 1K2IWlKLUFR0Xz7tPVAmBAuiNcf4jojmk61YyKlCpz2upwbCiYb5SlsKRRgGhjMCcD
 2XaU4h9xOoF0w==
Message-ID: <sashiko-outbox-279634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261219153903.359273-11-lukasz.laguna@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-11-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:59:37 +0000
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
- [Medium] drm/xe/vf: PF2VF_OFFLINE_PAGE worker can write unmapped VRAM
  BAR2
- [Medium] drm/xe/vf: synchronous BO purge blocks relay worker past
  timeout
- [Medium] drm/xe/vf: PF2VF_OFFLINE_PAGE worker races suspend, shutdown,
  FLR, migration
- [Low] drm/xe/vf: race between initial bad-page query and PF2VF RESTORE
- [Low] drm/xe/vf: data race on pf_version in PF2VF_OFFLINE_PAGE handler
--

commit 8aace21a054c422b1cd41381296ac6d7d9428a7e
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE

This commit adds a VF-side GuC relay service for incoming PF requests and
handles PF2VF_OFFLINE_PAGE to reserve or restore VRAM pages reported by the
PF.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index fadde0fa1eca0..f5ea5b4e42d4a 100644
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
Is xe_sriov_vf_is_negotiated() safe to call from relays_worker_fn() without
synchronizing against vf_connect_pf() and vf_disconnect_pf()?

xe->sriov.vf.pf_version stores major and minor as two plain u16 fields.
During a GT reset, vf_uc_load_hw() enables GuC CT communication before
calling xe_gt_sriov_vf_connect(), so relays_worker_fn() can read both fields
concurrently with plain writes in vf_connect_pf() or vf_disconnect_pf().  A
torn read or transient (0, 0) observation can spuriously reject a valid
PF2VF_OFFLINE_PAGE request with -EACCES.

[ ... ]

> +	if (flags =3D=3D PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
> +		err =3D vf_reserve_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;

[Severity: Medium]
Can vf_reserve_bad_page() write through an unmapped VRAM BAR2 pointer if
the VF is removed while a PF2VF_OFFLINE_PAGE request is in flight?

xe_guc_relay_init() registers relay_fini_worker() via devm during
xe_gt_init_early(), before xe_vram_probe() maps BAR2 with
devm_ioremap_wc().  On removal, LIFO devres teardown runs vram_fini() and
iounmap() before relay_fini_worker() stops relay->worker, and neither the
relay worker nor the bad-pages handler enters drm_dev_enter().

CPU0 (remove)                     CPU1 (relays_worker_fn)
-------------                     -----------------------
                                  xe_ttm_vram_handle_addr_fault()
                                    xe_ttm_vram_block_owner_get()
                                    unlock(vram_mgr->lock)
xe_device_remove()
  drm_dev_unplug()
  xe_bo_pci_dev_remove_all()
devres_release_all()
  vram_fini()
  devm_ioremap_release()
    iounmap(vram->mapping)
                                  xe_ttm_vram_purge_page()
                                    ...
                                      xe_pt_zap_ptes_entry()
                                        xe_map_memset()  <-- unmapped BAR2
  relay_fini_worker()

With an open fault-mode VM holding a user VRAM BO, xe_bo_pci_dev_remove_all=
()
guts the user BO without zapping PTEs or unmapping the pinned page-table
BO's vmap, so the resuming worker faults in xe_pt_zap_ptes_entry() and can
also submit TLB invalidations after CT disable.  Guarding the handler with
drm_dev_enter() or stopping relay->worker before xe_bo_pci_dev_remove_all()
would avoid this.

[Severity: Medium]
Could synchronous BO purging here block relays_worker_fn() past the PF's
relay timeout?

vf_reserve_bad_page() calls xe_ttm_vram_handle_addr_fault() ->
xe_ttm_vram_purge_page() -> xe_ttm_bo_purge() with no_wait_gpu set to false.
For a user BO mapped in a fault-mode VM, xe_bo_trigger_rebind() waits
uninterruptibly with MAX_SCHEDULE_TIMEOUT on DMA_RESV_USAGE_BOOKKEEP fences
and then synchronously calls xe_vm_invalidate_vma().  If that wait exceeds
RELAY_TIMEOUT_MSEC (2500 ms), the PF times out in
relay_send_message_and_wait() with -ETIME and subsequent incoming PF2VF
messages on that GT are head-of-line blocked.

> +	} else {
> +		err =3D vf_restore_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
> +	}

[Severity: Low]
Can a PF2VF_OFFLINE_PAGE restore request race with
vf_query_and_reserve_bad_pages() during probe and leave a restored page
permanently offlined on the VF?

vf_guc_min_load_for_hwconfig() enables GuC CT and negotiates ABI 1.1 before
calling xe_gt_sriov_vf_bad_pages_query_and_reserve(), with nothing
serializing the initial reservation loop against relays_worker_fn().

CPU0 (probe)                      CPU1 (relays_worker_fn)
------------                      -----------------------
vf_query_and_reserve_bad_pages()
  xe_guc_relay_send_to_pf()
    (receives PFN X)
                                  vf_restore_bad_page(X)
                                    xe_ttm_vram_restore_page() -> 0
                                  reply RESTORED to PF
  vf_reserve_bad_page(X)  <-- permanently offlined on VF

Because vf_reserve_bad_page() marks the page with permanent=3Dtrue (no
VF-side decay) and the PF already received RESTORED, that 4 KiB page stays
stranded until VF reload or reset.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_gu=
c_relay.c
> index 6a1be6f8dd578..3bc051d0d6554 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c

[ ... ]

> @@ -698,10 +699,12 @@ static int relay_action_handler(struct xe_guc_relay=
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
>  		else
>  			ret =3D -EOPNOTSUPP;
>  	} else {

[Severity: Medium]
Does dispatching VF requests from relays_worker_fn() race with suspend,
shutdown, FLR, and post-migration recovery?

xe->sriov.wq is allocated without WQ_FREEZABLE, and relay->worker is only
stopped in relay_fini_worker() on device removal; xe_device_suspend(),
xe_device_shutdown(), and vf_post_migration_shutdown() do not flush or
cancel it.

CPU0 (suspend)                CPU1 (relays_worker_fn)
--------------                -----------------------
xe_device_suspend()
  xe_bo_evict_all()
                              xe_gt_sriov_vf_service_process_request()
                                vf_reserve_bad_page()
                                  xe_ttm_vram_purge_page()
  xe_gt_suspend()
  xe_irq_suspend()
                                relay_send_transaction()
                                  <-- runs during/after suspend

Now that VF relay handling purges BOs, kills VMs and exec queues, mutates
VRAM manager state, and sends GuC CT replies, running concurrently with
those lifecycle transitions risks hangs, TLB invalidation failures, or VRAM
state corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219153903.3592=
73-1-lukasz.laguna@intel.com?part=3D10
