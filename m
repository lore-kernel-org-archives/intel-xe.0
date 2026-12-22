Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53127606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Exl9PzWa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AD0210FBC8;
	Tue, 22 Dec 2026 18:20:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D33B710FBC3
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:20:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9ADF541081;
 Tue, 22 Dec 2026 18:20:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7861F000DC;
 Tue, 22 Dec 2026 18:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797963640;
 bh=i1SR2ROUFDrWreOgxxWYc88Rwu8cH10jYt0z0OmkCj0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Exl9PzWa7psImrMKi9lHMN59tFsSgNHBYQeOMVHtgW0l8YeRTdejjosK2+BZ/yjD7
 e6Wo5vwp5u9aXMdCslR+85N+fZVZZtvAW4ejuOe8R9p1rl7xz+GsvFpk2870zXcYSr
 KfsTnkU3k/UhHwgVl/S/qxMFINYEo5QjLwrNLBOM5YKKydP4rP1QB7aq/bTp5wgTd4
 Nk8WUmHj4HiQTb3KkyW0HTJRP7ZG+I8YNH/AbVY+XE9+5hXKHaoLxjH1SIV1jC3gM+
 oWAapBqTpC/5AnZyF2lYuVjtuAhoCe22G25DrmLxn1ga35p+5P8Xhi+iurFR8OZ801
 EY8LwjoYF6wjA==
Message-ID: <sashiko-outbox-284801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261222175933.888879-11-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-11-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:20:40 +0000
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
- [Medium] drm/xe/vf: drm_dev_enter() misses probe-failure unwind in
  relay worker
- [Medium] drm/xe/vf: relay worker not quiesced on suspend, FLR,
  shutdown, migration
- [Medium] drm/xe/vf: synchronous BO purge in relays_worker_fn() can
  exceed timeout
- [Low] drm/xe/vf: race between bad-page query and PF2VF_OFFLINE_PAGE
  RESTORE
- [Low] drm/xe/vf: unlocked data race on pf_version in
  xe_sriov_vf_is_negotiated()
--

commit 03ba998c38ad1a5d7c2d0e91a87297ccf938d001
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE

This commit adds a VF relay service dispatcher and implements handling
for PF2VF_OFFLINE_PAGE requests to reserve or restore reported bad VRAM
pages.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index 048ad71ed010c..d7bd2b2a41450 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c

[ ... ]

> @@ -149,3 +169,80 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(stru=
ct xe_gt *gt)

[ ... ]

> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32=
 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size)
> +{

[ ... ]

> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
> +		return -EACCES;

[Severity: Low]
Is xe_sriov_vf_is_negotiated() safe to call from relays_worker_fn()
without synchronization against vf_connect_pf() and vf_disconnect_pf()?

xe_sriov_vf_is_negotiated() reads xe->sriov.vf.pf_version.major and
minor as two plain unlocked u16 loads.  Because vf_uc_load_hw() enables
GuC CT before calling xe_gt_sriov_vf_connect() during init, GT reset, or
resume, relays_worker_fn() can race with the plain unlocked stores in
vf_connect_pf() and vf_disconnect_pf(), causing a data race that can
observe a torn or transient zero version and spuriously reply -EACCES.

[ ... ]

> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return -ENODEV;

[Severity: Medium]
Does drm_dev_enter() protect this path when xe_device_probe() fails
before drm_dev_register()?

xe_guc_relay_init() registers __fini_relay_worker() during
xe_gt_init_early(), before xe_driver_flr_fini(), xe_vram_probe()
(vram_fini() and devm_ioremap_wc()), and xe_irq_install().  If probe
fails after xe_gt_init() enables CT and negotiates ABI 1.1,
xe_device_probe() and __xe_pci_probe() return without calling
drm_dev_unplug(&xe->drm).

LIFO devres unwind then unmaps VRAM, tears down IRQs, and runs
Driver-FLR before __fini_relay_worker() disables relay->worker.  With
xe->drm.unplugged still false, drm_dev_enter() returns true and an
already-queued PF2VF_OFFLINE_PAGE worker can run vf_reserve_bad_page()
or vf_restore_bad_page() concurrently with teardown.

> +
> +	if (flags =3D=3D PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
> +		err =3D vf_reserve_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;

[Severity: Medium]
Can running vf_reserve_bad_page() synchronously inside relays_worker_fn()
exceed the PF relay timeout and stall other incoming relays?

vf_reserve_bad_page() calls xe_ttm_vram_purge_page() ->
xe_ttm_bo_purge() with a zero-initialized context (no_wait_gpu =3D=3D false,
interruptible =3D=3D false).  For a user BO mapped in a fault-mode VM
(enabled via has_usm on Crescent Island), xe_bo_trigger_rebind() waits
uninterruptibly with MAX_SCHEDULE_TIMEOUT on DMA_RESV_USAGE_BOOKKEEP
fences and runs xe_vm_invalidate_vma().

If that wait exceeds RELAY_TIMEOUT_MSEC (2500 ms), the PF times out in
relay_send_message_and_wait() with -ETIME, losing the retirement status,
and all subsequent PF2VF relays on that GT are head-of-line blocked on
the single per-GT relay worker.

> +	} else {
> +		err =3D vf_restore_bad_page(gt_to_tile(gt), pfn);
> +		status =3D err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
> +	}

[Severity: Low]
As reported by Piotr Pi=C3=B3rkowski on v3 [1], can a PF2VF_OFFLINE_PAGE
RESTORE race with vf_query_and_reserve_bad_pages() during VF probe?

vf_guc_min_load_for_hwconfig() enables GuC communication and completes
ABI 1.1 negotiation before calling
xe_gt_sriov_vf_bad_pages_query_and_reserve(), and the ABI allows the PF
to send PF2VF_OFFLINE_PAGE while a query is in progress:

Probe thread                      relays_worker_fn()
vf_query_and_reserve_bad_pages()
  xe_guc_relay_send_to_pf(...)
    /* PF replies with PFN X */
                                  xe_gt_sriov_vf_bad_pages_process_request()
                                    vf_restore_bad_page(tile, X)
                                      /* not reserved yet -> returns 0 */
                                    /* replies RESTORED */
  vf_reserve_bad_page(tile, X)    <-- X stays permanently offlined on VF

Because vf_reserve_bad_page() reserves the page as permanent and VF-side
bad-page decay is disabled, PFN X remains offlined on the VF until
reload or reset while the PF considers it restored.  Serializing the
initial query/reserve path with incoming PF2VF_OFFLINE_PAGE requests
would prevent this.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_gu=
c_relay.c
> index 774e43c5b5f94..e5d8619ce3645 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c

[ ... ]

> @@ -696,10 +697,12 @@ static int relay_action_handler(struct xe_guc_relay=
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
As reported by Upadhyay, Tejas on v4 [2], can relay->worker still run
PF2VF_OFFLINE_PAGE during system suspend, PCIe FLR, device shutdown, or
VF post-migration recovery?

xe->sriov.wq is allocated without WQ_FREEZABLE, and relay->worker is
only disabled in __fini_relay_worker() on device removal; none of
xe_device_suspend(), xe_device_shutdown(), or
vf_post_migration_shutdown() quiesce it.  Because drm_dev_unplug() is
not called on those paths, drm_dev_enter() in
xe_gt_sriov_vf_bad_pages_process_request() still returns true.

An in-flight reserve request can therefore run vf_reserve_bad_page() ->
xe_vm_invalidate_vma_submit() (writing VRAM PTEs, issuing MMIO writes,
and waiting on GuC TLB invalidations) concurrently with BO eviction, IRQ
disable, or FLR, risking PCIe errors or hangs.

[1] https://lore.kernel.org/r/20261221144853.onqflaaklvbxaska@intel.com
[2] https://lore.kernel.org/r/DM3PPF4C596432847EFA253880DF7C855B08158A@DM3P=
PF4C5964328.namprd11.prod.outlook.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175933.8888=
79-1-lukasz.laguna@intel.com?part=3D10
