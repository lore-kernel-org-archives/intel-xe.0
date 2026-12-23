Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A17606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcPTUwWg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6E0210E0D7;
	Wed, 23 Dec 2026 11:51:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01DC610E2E5
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:51:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F2304600B9;
 Wed, 23 Dec 2026 11:51:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9703B1F000E8;
 Wed, 23 Dec 2026 11:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798026710;
 bh=PpNzg8Lr5faJzIToHRNAvN68MVRbu8yeITSj9NUtbQw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=YcPTUwWgRIMHNC3bnmMhREpibUbRwcwN4GdJOVq3NMRStqltjfl9leutKHSvfV9X7
 /9UFM/3IX3le8Wyx1GKGkBqulWCPvRgcBnkUlbO1qouxm0gFQL0QusTGNhe6HXvF6k
 kMC4MsqRlge3ZWryTOmSdC/WJg7H4UUHhYYy4VQOkUWv4CIddWvz1esx3V4xEPcSoL
 I6ODVHtxQzGuQIL/1VVcX/ben/XGip/dBxi1EopJ0vBkGVBlg3EhF/d+IUHnu//FYH
 Lob/p4jApai8tvNncQ0JGJxb9tSW/Nm9/wuy153mgr6GKi+QOUv6itz5/6y9z4oYVn
 AffRPRxSOmTCg==
Message-ID: <sashiko-outbox-286027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/19] drm/xe/pf: Notify VFs about new bad pages in
 their LMEM
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-37-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-37-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:51:50 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/xe: PF master mutex held across blocking VF relay RPC in
  pf_notify_vf()
- [Medium] drm/xe: bad_pages worker not canceled on suspend, FLR,
  shutdown, or wedge
- [Medium] drm/xe: permanent VF errors cause head-of-line blocking in
  pf_notify_vf()
- [Medium] drm/xe/pf: unbounded 1s retry loop in
  pf_bad_pages_notify_func()
- [Medium] drm/xe/pf: pf_notify_vf() drops bad pages recorded during VF
  FLR
- [Medium] drm/xe/pf: data race on vfs[vfid].version in bad-page
  handlers
- [Medium] drm/xe/pf: VF can flood host dmesg via repeated FAILED events
--

commit dea58e788746e5e8ac04721b0633f14b483b62bc
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/pf: Notify VFs about new bad pages in their LMEM

This commit adds a delayed worker on the PF to push newly recorded bad
pages to the owning VF via PF2VF_OFFLINE_PAGE and adds relay event
handling for VF2PF_PAGE_OFFLINE_DONE status updates.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c b/drivers/gpu/drm/xe/xe_=
gt_sriov_pf.c
> index 4652cb51d8df3..ba5b00cb21763 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> @@ -63,6 +63,8 @@ static void pf_fini_workers(struct xe_gt *gt)
>  		/* release an rpm reference taken on the worker's behalf */
>  		xe_pm_runtime_put(gt_to_xe(gt));
>  	}
> +
> +	xe_gt_sriov_pf_bad_pages_stop(gt);
>  }

[Severity: Medium]
As reported by Piotr Pi=C3=B3rkowski on v1 [1], shouldn't the bad_pages wor=
ker
also be stopped or paused during suspend, FLR prepare, shutdown, and
permanent wedge?

gt->sriov.pf.workers.bad_pages runs on xe->sriov.wq, which is not
WQ_FREEZABLE, and xe_gt_sriov_pf_bad_pages_stop() is only called on driver
unbind and drmm release.  During xe_device_shutdown(), xe_gt_shutdown()
resets the GT and stops forcewake without disabling GuC CT, so a firing
worker can issue H2G commands and MMIO writes against a shut-down or FLR'd
GPU.

During system suspend, VFs suspend before the PF, so in-flight
notifications time out and arm 1-second retries that continue firing across
suspend; similarly, a permanently wedged device returns -ENOTRECOVERABLE,
which pf_notify_vf() retries indefinitely.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_pf_bad_pages.c
> index f04e4fd798e34..6b6d953b03fae 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c

[ ... ]

> +/* Return: page status reported by the VF or a negative error code on fa=
ilure. */
> +static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32=
 vf_pfn)
> +{
> +	u32 request[PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN];
> +	u32 response[PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN];
> +	u32 status;
> +	int ret;
> +
> +	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	/* VF is not running or doesn't support it, it will query us at init */
> +	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), vfid, 1, 1))
> +		return -ENOLINK;

[Severity: Medium]
Is xe_sriov_pf_service_is_negotiated() safe to call here and in
xe_gt_sriov_pf_bad_pages_process_done() without synchronizing against
pf_connect() and pf_disconnect()?

bad_pages worker                  relay.worker
pf_send_offline_page()            pf_connect(xe, vfid, 1, 1)
  xe_sriov_pf_service_is_negotiated()
                                    version.major =3D 1
    reads version.major (1)
    reads version.minor (0)  <-- torn read, returns -ENOLINK
                                    version.minor =3D 1
pf_notify_vf()
  page->notified =3D true

pf_connect() and pf_disconnect() in xe_sriov_pf_service.c update
version.major and version.minor as separate plain u16 stores without
locking, while xe_sriov_pf_service_is_negotiated() reads them as separate
plain u16 loads.  Because bad_pages, relay.worker, and control.worker run
concurrently on xe->sriov.wq, this is a data race that can produce torn
reads and make pf_notify_vf() permanently mark a page as notified.

[ ... ]

> +/* Return: true if the VF has to be notified again later. */
> +static bool pf_notify_vf(struct xe_gt *gt, unsigned int vfid)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +	int ret;
> +
> +	/* held while sending, so the VF LMEM can't be reprovisioned meanwhile =
*/
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
> +		if (page->notified)
> +			continue;
> +
> +		ret =3D pf_send_offline_page(gt, vfid, page->vf_pfn);

[Severity: High]
Can an untrusted VF hold xe_gt_sriov_pf_master_mutex(gt) indefinitely while
pf_notify_vf() waits in pf_send_offline_page()?

pf_send_offline_page() calls xe_guc_relay_send_to_vf() ->
relay_send_message_and_wait(), which waits up to 2500 ms per attempt and
loops without a retry cap or total deadline whenever the VF replies
GUC_HXG_TYPE_NO_RESPONSE_BUSY or GUC_HXG_TYPE_NO_RESPONSE_RETRY.

By replying BUSY or RETRY before each timeout, a guest VF can keep the
device-wide master_lock, the runtime PM reference, and the bad_pages worker
held indefinitely.  That stalls PF provisioning, blocks
xe_gt_sriov_pf_config_sanitize() so the PF cannot even FLR the offending
VF, head-of-line blocks relays_worker_fn() for healthy VFs, and hangs
driver removal in xe_gt_sriov_pf_bad_pages_stop().

Snapshotting the VF PFN and LMEM generation under master_lock, dropping the
lock across a bounded relay RPC, and re-acquiring it afterward to update
state if LMEM was not reprovisioned would avoid holding the lock across the
RPC.

> +		if (ret =3D=3D -ENOLINK) {
> +			/* the VF will query the page at its next init */
> +			page->notified =3D true;
> +			continue;
> +		}

[Severity: Medium]
Does marking page->notified =3D true on -ENOLINK drop bad pages recorded
during a VF FLR?

During VF FLR, pf_exit_vf_flr_reset_data() calls
xe_sriov_pf_service_reset_vf() and clears the negotiated ABI version to
0.0, so a bad page recorded before the VF reconnects hits -ENOLINK here.
When the VF finishes FLR recovery with its driver still bound
(xe_pci_reset_done() -> ... -> vf_uc_load_hw()), it re-negotiates ABI 1.1
via xe_gt_sriov_vf_connect() without calling
xe_gt_sriov_vf_bad_pages_query_and_reserve(), which only runs during
initial probe in vf_guc_min_load_for_hwconfig().

Because page->notified is already true, neither push nor pull delivers the
bad page, leaving the faulty VRAM page unretired in the VF until a full
driver re-probe.

> +		if (ret < 0) {
> +			xe_gt_sriov_dbg(gt, "Failed to notify VF%u about bad page %#x (%pe)\n=
",
> +					vfid, page->vf_pfn, ERR_PTR(ret));
> +			return true;
> +		}

[Severity: Medium]
Can a permanent VF rejection or protocol error head-of-line block all later
bad pages for that VF?

pf_notify_vf() walks the sorted list from the head and returns true on any
negative error other than -ENOLINK without marking the entry or advancing.
Permanent errors such as -ERANGE, -EPROTO, or -ENODEV (when a VF unbinds
without FLR while ABI 1.1 remains negotiated) are retried forever at the
head of the list, starving every subsequent bad page with a higher PFN for
that VF.

[ ... ]

> +static void pf_bad_pages_notify_func(struct work_struct *w)
> +{
> +	struct xe_gt *gt =3D container_of(to_delayed_work(w), typeof(*gt),
> +					sriov.pf.workers.bad_pages);
> +	unsigned int n, totalvfs =3D xe_gt_sriov_pf_get_totalvfs(gt);
> +	bool retry =3D false;
> +
> +	guard(xe_pm_runtime)(gt_to_xe(gt));
> +
> +	for (n =3D 1; n <=3D totalvfs; n++)
> +		retry |=3D pf_notify_vf(gt, n);
> +
> +	/* e.g. the VF didn't reply in time or the GuC is being reset */
> +	if (retry)
> +		queue_delayed_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_p=
ages,
> +				   PF_BAD_PAGES_RETRY_DELAY);
> +}

[Severity: Medium]
Does this unconditional 1-second retry loop prevent GPU runtime suspend and
stall teardown when a VF is unresponsive?

Because xe_sriov_pf_service_reset_vf() only runs on FLR, a paused, stopped,
or hung VF keeps ABI 1.1 negotiated.  pf_bad_pages_notify_func() then
acquires guard(xe_pm_runtime) and re-arms every PF_BAD_PAGES_RETRY_DELAY
with no backoff, retry cap, or early-stop check, preventing runtime suspend
indefinitely and holding up xe_gt_sriov_pf_bad_pages_stop() while active
2.5-second relay timeouts drain.

[ ... ]

> +	if (status =3D=3D GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED &&
> +	    page->status !=3D GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING)
> +		return 0;
> +
> +	page->status =3D status;
> +	xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
> +			 origin, vf_pfn, status_to_string(status));

[Severity: Medium]
Can an untrusted VF flood the host kernel log by repeatedly sending
GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED for a known bad page?

The guard only returns early for GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED, so
repeated FAILED events for the same vf_pfn fall through and emit an
unratelimited xe_gt_sriov_info() message every time.  Returning early when
page->status =3D=3D status would prevent redundant log messages.

[1] https://lore.kernel.org/r/20261222123951.irj2wnmwjh4bvzmg@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D16
