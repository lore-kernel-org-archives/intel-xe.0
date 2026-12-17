Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21720606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 17:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNRiRhOW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D915510E56F;
	Thu, 17 Dec 2026 17:06:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F378710E909
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 17:06:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6FC1B4220B;
 Thu, 17 Dec 2026 17:06:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 420981F000D9;
 Thu, 17 Dec 2026 17:06:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797527192;
 bh=AqhofZ6D+Q/35VzOypPQURXY7NzELwjwA037ho/jOXA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=CNRiRhOWpyrAhIlQzNfC90fFFEw7bYXp9kK+fTItlo8Ai+SMRfiF1P+wHm2Dq0C05
 n9/xFTM9B5+m7WWxueC2e/bgggG8UBm4w0IqygROnaDtuO/sUDKCsDd3DU0U9hbWkb
 S4kaN2QtG+Wrh0uShCLdchAyVw0am9WhmQHpFa8gghQEIIRtId36YwgMQOA3lQl80c
 5M+Tn4GHPGKCrXh64oOr8iNFy9NV5cY3SOYYDed78UXFar1j3Rh72+C1o5LiV5fa/K
 XzAUAgyuKKXzKZIqbnKhFeGCylbHY7q0EhP+ZMSzJSv7D8oF/ejHfTBewF6gMZJnk/
 5B537C9DzJ6Yw==
Message-ID: <sashiko-outbox-275732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/9] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261217164428.4126895-8-lukasz.laguna@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-8-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 17:06:31 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/xe/vf: PF2VF_OFFLINE_PAGE worker races
  xe_device_suspend() and FLR
- [Medium] drm/xe/vf: synchronous BO purge blocks relay worker past
  relay timeout
- [Medium] drm/xe/vf: PF2VF_OFFLINE_PAGE worker can run after VRAM BAR2
  unmap
- [Low] drm/xe/vf: data race on xe->sriov.vf.pf_version in
  PF2VF_OFFLINE_PAGE
--

commit cadbf5e0a8fda3027325c7a3ef910d803cabc93d
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE

This patch adds a VF GuC relay service dispatcher and handles
PF2VF_OFFLINE_PAGE requests by reserving the reported bad page and
replying with the retirement status.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_vf_bad_pages.c
> index 8af684caf2fa2..cf8817e8ca2dd 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -138,3 +138,56 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(stru=
ct xe_gt *gt)

[ ... ]

> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32=
 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size)
> +{
> +	struct xe_device *xe =3D gt_to_xe(gt);
> +	u32 status;
> +	u32 pfn;
> +	int err;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
> +		return -EACCES;

[Severity: Low]
Can xe_sriov_vf_is_negotiated() race with vf_connect_pf() or
vf_disconnect_pf() on xe->sriov.vf.pf_version?

During a GT reset, vf_uc_load_hw() enables GuC CT communication before
calling xe_gt_sriov_vf_connect(), which performs plain unlocked stores to
pf_version.major and pf_version.minor while relays_worker_fn() reads both
fields without synchronization:

CPU0 (gt->ordered_wq)        CPU1 (xe->sriov.wq)
gt_reset_worker()
  ...
  vf_uc_load_hw()
    xe_guc_enable_communication()
    xe_gt_sriov_vf_connect()
      vf_disconnect_pf()
        pf_version.major =3D 0;
                             relays_worker_fn()
                               ...
                               xe_sriov_vf_is_negotiated()
                                 read pf_version.major/minor <-- data race
        pf_version.minor =3D 0;

If a handshake fails on one GT of a multi-GT VF and calls
vf_disconnect_pf(), a concurrent PF2VF_OFFLINE_PAGE on another GT can
observe a torn version pair or (0, 0) and spuriously reject the request
with -EACCES.  Using READ_ONCE()/WRITE_ONCE() on a packed version value
(or locking pf_version) would avoid the race.

[ ... ]

> +	pfn =3D FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, msg[1]);
> +
> +	err =3D vf_reserve_bad_page(gt_to_tile(gt), pfn);

[Severity: Medium]
Can vf_reserve_bad_page() run concurrently with xe_device_suspend() or
VF FLR?

xe->sriov.wq is allocated in xe_sriov_init() without WQ_FREEZABLE, and
relay->worker is only disabled in relay_fini_worker() during device
removal.  Neither xe_device_suspend() nor xe_device_shutdown() cancels or
flushes relay->worker:

CPU0 (suspend / FLR)          CPU1 (xe->sriov.wq)
xe_device_suspend()           relays_worker_fn()
  xe_bo_evict_all()             ...
  xe_gt_suspend()               vf_reserve_bad_page()
  xe_irq_suspend()                xe_ttm_vram_purge_page() <-- races suspend
  PCI D3 / FLR                    TLB inval & GuC CT reply

Running BO purging, page-table zapping, TLB invalidation, and GuC CT
replies while GTs and IRQs are being suspended can cause hangs, forcewake
or TLB-invalidation failures, or VRAM state corruption.  Stopping and
flushing relay->worker during suspend, FLR, and shutdown would prevent
this.

[Severity: Medium]
Can vf_reserve_bad_page() write to VRAM BAR2 after it has been unmapped
during VF device removal?

xe_guc_relay_init() registers relay_fini_worker() in xe_gt_init_early()
before xe_vram_probe() maps VRAM BAR2 via devm_ioremap_wc() and registers
vram_fini().  Because devres runs LIFO, vram->mapping is unmapped before
relay_fini_worker() drains relay->worker, and neither relays_worker_fn()
nor xe_gt_sriov_vf_bad_pages_process_request() uses drm_dev_enter():

CPU0 (xe_pci_remove)            CPU1 (xe->sriov.wq)
                                relays_worker_fn()
                                  vf_reserve_bad_page()
                                    xe_ttm_vram_block_owner_get()
drm_dev_unplug()
xe_bo_pci_dev_remove_all()
devres_release_all()
  vram_fini()
  iounmap(vram->mapping)
                                    xe_ttm_vram_purge_page()
                                      ...
                                      xe_pt_zap_ptes_entry()
                                        xe_map_memset()  <-- use-after-unmap
  relay_fini_worker()

With an open DRM fd holding a fault-mode VM, xe_bo_pci_dev_remove_all()
guts the user BO without zapping PTEs while pinned page-table BOs retain
their premapped pointers into vram->mapping.  When the worker reaches
xe_pt_zap_ptes_entry(), memset_io() faults on the unmapped address.

Guarding relays_worker_fn() or PF2VF_OFFLINE_PAGE handling with
drm_dev_enter()/drm_dev_exit() (or tearing down relay->worker before
unmapping VRAM) would prevent this.

[Severity: Medium]
Can calling vf_reserve_bad_page() synchronously from relays_worker_fn()
exceed the PF relay timeout and head-of-line block other relay messages?

Incoming PF2VF requests are drained serially per GT by a single
relays_worker_fn() work item, while the PF waits up to RELAY_TIMEOUT_MSEC
(2500 ms) in relay_send_message_and_wait() before timing out with -ETIME.

When the bad page belongs to a user BO mapped in a fault-mode VM,
vf_reserve_bad_page() -> xe_ttm_vram_purge_page() calls xe_ttm_bo_purge()
with no_wait_gpu =3D=3D false, which enters xe_bo_trigger_rebind() and waits
uninterruptibly with MAX_SCHEDULE_TIMEOUT in dma_resv_wait_timeout() on
all BOOKKEEP fences before synchronously running xe_vm_invalidate_vma().
Since GPU job TDR timeouts are 5-10 seconds, blocking here can time out
the PF request and stall subsequent PF2VF messages on that GT.

Offloading the page reservation from the relay worker (or replying with
BUSY via -EINPROGRESS) would avoid stalling the relay queue.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217164428.4126=
895-1-lukasz.laguna@intel.com?part=3D7
