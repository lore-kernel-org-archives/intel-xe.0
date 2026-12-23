Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF76F606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0AnP16u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9019510E2E5;
	Wed, 23 Dec 2026 11:48:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4B8B10E3AC
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:48:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 594E0403A2;
 Wed, 23 Dec 2026 11:48:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF281F000D9;
 Wed, 23 Dec 2026 11:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798026483;
 bh=pG1ydh8xEh5eUTdmHQK3AIzrlj+03a1f5jaOKY8yj9k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=a0AnP16uaAuVFJrI/Pz5RlgK0nV3yh8HXlZfHxxY5Eb5GTppRqS4/MCC6QvK+76PP
 UNnUIwJg6qC/TKD19pW+ZNAvESmmXF4c8jThWaiQjdjuwoyGmR7AcqnpCkVrFrbQl4
 +UCccuzO+H2fOPafP3I7mAWIBkIdoqa1mmnaNQPclJtNXPfDPkCgUbN1KdGZREa/yn
 HyuT2LydKyaeYISHLLjv0Nhp1xRgE6lE4YuG2fJIQAZsBN45p+DlG/ypDI/FXEqOsF
 yxgb4YVmLPIuNSPjfujM6t4O5Ny8zg9b0C3bOuxkpAHJ/oY1YJvHIJYxW3SAPEHZ2t
 trOJCjIGoH4WQ==
Message-ID: <sashiko-outbox-286022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 18/19] drm/xe/pf: Restore decayed soft-offlined pages
 in VF LMEM
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-39-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-39-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:48:02 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/xe: pf_restore_vf() holds PF master mutex across unbounded
  RPC loop
- [High] drm/xe: unbounded BUSY/RETRY loop in
  relay_send_message_and_wait()
- [Medium] drm/xe: race between bad_pages_query() and pf_restore_vf()
  strands VF pages
- [Medium] drm/xe: pf_notify_vf() ignores sent flag, stranding decayed
  VF pages
- [Medium] drm/xe: stale vf_pbo not reset on retry in
  xe_ttm_vram_reserve_page_at_addr()
- [Low] drm/xe: pf_bad_pages_decay_func() unconditionally resumes
  runtime PM
--

commit 6ecf0c7c8b308a3313a269c3aed21f849a288dd3
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/pf: Restore decayed soft-offlined pages in VF LMEM

This commit adds soft-offline decay tracking for VF-owned bad pages and a
delayed worker that sends PF2VF_OFFLINE_PAGE restore requests once pages
expire.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_pf_bad_pages.c
> index 6b6d953b03fae..0b734bc932ec9 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c

[ ... ]

> @@ -258,20 +307,19 @@ static int pf_send_offline_page(struct xe_gt *gt, u=
nsigned int vfid, u32 vf_pfn)
>  		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
>  		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
>  				GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE) |
> -		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS,
> -				PF2VF_OFFLINE_PAGE_FLAG_RESERVE);
> +		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, flags);
>  	request[1] =3D FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, vf_p=
fn);
> =20
> -	ret =3D xe_guc_relay_send_to_vf(&gt->uc.guc.relay, vfid,
> -				      request, ARRAY_SIZE(request),
> -				      response, ARRAY_SIZE(response));
> +	ret =3D xe_guc_relay_send_to_vf_sent(&gt->uc.guc.relay, vfid,
> +					   request, ARRAY_SIZE(request),
> +					   response, ARRAY_SIZE(response), sent);

[Severity: High]
Can an untrusted VF permanently wedge this call by replying with BUSY or
RETRY?

relay_process_msg() accepts GUC_HXG_TYPE_NO_RESPONSE_BUSY and
GUC_HXG_TYPE_NO_RESPONSE_RETRY directly from a VF and passes -EBUSY or
-EAGAIN to relay_send_message_and_wait(), which loops without a retry
limit or overall deadline:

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

Because pf_send_offline_page() is called under
xe_gt_sriov_pf_master_mutex(gt) and an xe_pm_runtime reference, a
malicious VF can keep the PF worker stuck indefinitely, blocking all
SR-IOV PF provisioning, co-tenant VF relay traffic, and driver teardown
in xe_gt_sriov_pf_bad_pages_stop().  Bounding the total retries or
deadline in relay_send_message_and_wait() would close this.

[ ... ]

> @@ -290,7 +338,8 @@ static bool pf_notify_vf(struct xe_gt *gt, unsigned i=
nt vfid)
>  		if (page->notified)
>  			continue;
> =20
> -		ret =3D pf_send_offline_page(gt, vfid, page->vf_pfn);
> +		ret =3D pf_send_offline_page(gt, vfid, page->vf_pfn, PF2VF_OFFLINE_PAG=
E_FLAG_RESERVE,
> +					   NULL);
>  		if (ret =3D=3D -ENOLINK) {
>  			/* the VF will query the page at its next init */
>  			page->notified =3D true;

[Severity: Medium]
Can ignoring the sent flag here strand a soft-offlined page in the VF?

relay_send_message_and_wait() sets *sent =3D true once the request is
handed to GuC, before waiting for the reply.  If the VF receives the
RESERVE request and retires the page, but the reply times out (-ETIME) or
is malformed (-EPROTO), page->notified stays false.  Once the decay
interval passes, pf_restore_vf() sees !page->notified, skips sending
RESTORE, and drops the PF entry, leaving the page permanently retired in
the VF because VFs do not decay pages locally.

[ ... ]

> @@ -329,6 +378,69 @@ static void pf_bad_pages_notify_func(struct work_str=
uct *w)
>  				   PF_BAD_PAGES_RETRY_DELAY);
>  }
> =20
> +/* Return: true if there are soft-offlined pages left to restore later. =
*/
> +static bool pf_restore_vf(struct xe_gt *gt, unsigned int vfid, unsigned =
long decay)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page, *next;
> +	bool rearm =3D false;
> +	bool sent;
> +	int ret;
> +
> +	/* held while sending, against the notify worker and LMEM reprovisionin=
g */
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	list_for_each_entry_safe(page, next, pf_bad_pages_list(gt, vfid), link)=
 {
> +		if (page->permanent)
> +			continue;
> +		if (time_before(jiffies, page->last_seen + decay)) {
> +			rearm =3D true;
> +			continue;
> +		}
> +
> +		/* only a running VF that knows about the page holds it */
> +		ret =3D -ENOLINK;
> +		sent =3D false;
> +		if (page->notified)
> +			ret =3D pf_send_offline_page(gt, vfid, page->vf_pfn,
> +						   PF2VF_OFFLINE_PAGE_FLAG_RESTORE, &sent);
> +		if (ret !=3D -ENOLINK && !sent) {
> +			xe_gt_sriov_dbg(gt, "Failed to send restore of VF%u bad page %#x (%pe=
)\n",
> +					vfid, page->vf_pfn, ERR_PTR(ret));
> +			rearm =3D true;
> +			continue;
> +		}

[Severity: High]
Does holding xe_gt_sriov_pf_master_mutex(gt) across the whole loop allow
an unresponsive VF to stall the PF and co-tenant VFs for K * 2.5 seconds?

Unlike pf_notify_vf(), which returns on the first error, pf_restore_vf()
never breaks out of the loop.  When a hung or malicious VF drops RESTORE
replies, relay_send_message_and_wait() returns -ETIME with *sent =3D true
after 2.5 seconds, so the loop deletes the page and immediately blocks
for another 2.5 seconds on the next expired page; similarly, send
failures (!sent) continue to the next page instead of bailing out.

While master_mutex is held across these RPCs, any co-tenant VF sending
VF2PF_QUERY_BAD_PAGES or VF2PF_PAGE_OFFLINE_DONE blocks the single
per-GT relays_worker_fn(), stalling relay traffic for all healthy VFs on
that GT and stalling teardown in xe_gt_sriov_pf_bad_pages_stop().

> +
> +		/* the reply, or its absence, doesn't change the PF tracking */
> +		xe_gt_sriov_info(gt, "VF%u bad page %#x decayed, restore %s\n", vfid, =
page->vf_pfn,
> +				 ret =3D=3D -ENOLINK ? "not needed" :
> +				 ret < 0 ? "not acknowledged" : status_to_string(ret));
> +		list_del(&page->link);
> +		kfree(page);
> +	}
> +
> +	return rearm;
> +}

[Severity: Medium]
Can pf_restore_vf() race with xe_gt_sriov_pf_bad_pages_query() and
permanently strand a decayed page in a booting VF?

Because the decay worker polls every decay / 8 (up to 3 hours by
default), expired soft-offlined pages stay on pf_bad_pages_list() until
the next tick.  xe_gt_sriov_pf_bad_pages_query() returns them without
filtering out expired entries, sets page->notified =3D true, and drops
master_mutex before the VF reserves the batch:

PF (relay/decay workers)                 VF (probe / relay worker)
xe_gt_sriov_pf_bad_pages_query()
  lock(master_mutex)
  page->notified =3D true
  return expired vf_pfn
  unlock(master_mutex)
                                         vf_query_and_reserve_bad_pages()
                                           (iterating returned pfns[])
pf_restore_vf()
  lock(master_mutex)
  pf_send_offline_page(..., RESTORE)
                                         relay->worker:
                                           xe_ttm_vram_restore_page()
                                             not found -> returns 0
  list_del(&page->link)
  kfree(page)
  unlock(master_mutex)
                                           vf_reserve_bad_page()
                                             permanent =3D true  <-- strand=
ed

When RESTORE overtakes vf_reserve_bad_page(), xe_ttm_vram_restore_page()
finds no matching entry and returns 0, so the PF deletes its record and
never sends another RESTORE.  The VF probe thread then reserves the page
with permanent =3D true, leaking it until VF reload or LMEM reprovisioning.

> +
> +static void pf_bad_pages_decay_func(struct work_struct *w)
> +{
> +	struct xe_gt *gt =3D container_of(to_delayed_work(w), typeof(*gt),
> +					sriov.pf.workers.bad_pages_decay);
> +	unsigned int n, totalvfs =3D xe_gt_sriov_pf_get_totalvfs(gt);
> +	unsigned long decay =3D pf_decay_interval(gt);
> +	bool rearm =3D false;
> +
> +	if (!decay)
> +		return;
> +
> +	guard(xe_pm_runtime)(gt_to_xe(gt));

[Severity: Low]
Does pf_bad_pages_decay_func() need to resume runtime PM unconditionally
before checking whether any restore request will be sent?

When VF LMEM is pre-provisioned or retained in custom provisioning mode
after pf_disable_vfs(), tracked bad pages remain while num_vfs =3D=3D 0 and
the PF is runtime-suspended.  Each decay tick then wakes the GPU from D3
to D0 only to walk host memory and either skip unexpired entries or drop
expired ones with -ENOLINK.  Deferring the runtime PM reference until a
negotiated VF actually needs a restore request (or using
xe_pm_runtime_get_if_active(), since enabled VFs already hold a ref)
would avoid these wakeups.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index 2326829d16cf3..1e17cde7c55fa 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

[ ... ]

> @@ -1025,7 +1029,8 @@ static int xe_ttm_vram_reserve_page_at_addr(struct =
xe_device *xe, u64 addr,
> =20
>  	/* Deferred put outside lock to avoid recursive deadlock */
>  	if (vf_pbo) {
> -		ret =3D xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo,=
 addr);
> +		ret =3D xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo,=
 addr,
> +						   permanent);
>  		xe_bo_put(vf_pbo);
>  		/* the VF LMEM was released meanwhile, the page is now PF memory */
>  		if (ret =3D=3D -ENOENT) {

[Severity: Medium]
Does jumping to retry here leave vf_pbo pointing to the already-put BO?

vf_pbo, pbo, and pbo_to_put are only initialized to NULL before the
retry label.  If the retry pass finds a non-NULL block, control skips
the VF LMEM check because vf_lmem is now false, takes a new BO reference
in pbo (or pbo_to_put), and then re-enters if (vf_pbo) with the stale
vf_pbo pointer.  That causes a use-after-free on vf_pbo->tile->primary_gt,
a double xe_bo_put(vf_pbo), and leaks the retry-pass BO reference (or
loops indefinitely if the retry pass hit a pinned kernel BO).  Resetting
vf_pbo, pbo, and pbo_to_put to NULL at the retry label avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D18
