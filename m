Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E217606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GcSxd/ts
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2576910E31A;
	Wed, 23 Dec 2026 11:42:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0808D10E31A
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:42:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B383F405A6;
 Wed, 23 Dec 2026 11:42:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8361E1F000D9;
 Wed, 23 Dec 2026 11:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798026132;
 bh=TJ1sxpqiGCGQSb0WQYjqwt6964M/DA24/hkNmYJ9xWA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GcSxd/tse4NQ1373AaoaKVYt8/YRPzMEDlGMy+bk8P04h3gkJ35u0Q+Ooa1ViaHXC
 S0EvlYEINZu3dNHmR6yLhQNJ6JYPtVXd4nCS8S4To3QnF8ORyZ0pR9AeLcABKCU3uN
 k5AOHBUzcpgrj1Q+d15M4H4gVRDUKWue98CFrqrpAe5ZTTFm6if0ruZn4YQXondzhd
 g68j6jH8BiuOn0iPK2i26/CptkJrJNxhE7RZu8rlR4EKkn4TR06e/XDUR1+eEqlt7Y
 7GRaI2s723hggDtYf9HHQlFGiBNXYhAe8wJaep2S+nNOmGJKlyAeIj5BxUdGTHQb09
 YzZr2EJlV+Sxw==
Message-ID: <sashiko-outbox-286013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 19/19] drm/xe/pf: Include VF-owned bad pages in the
 retired VRAM pages
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-40-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-40-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:42:12 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: VF guest can indefinitely hold PF master_lock via GuC
  relay replies
- [Medium] drm/xe: race omitting VF bad pages during LMEM release in
  retired-page walks
--

commit a9d1ead149beabf5b25f0852dfa57ecc2f93b865
Author: Tejas Upadhyay <tejas.upadhyay@intel.com>

drm/xe/pf: Include VF-owned bad pages in the retired VRAM pages

This commit adds xe_gt_sriov_pf_bad_pages_walk() to iterate over VF-owned
bad pages tracked by the PF and appends them to the drm-ras retired pages
list and the vram_bad_pages debugfs output after dropping the VRAM manager
locks.

> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/=
drm/xe/xe_gt_sriov_pf_bad_pages.c
> index 0b734bc932ec9..ba9c7f50c5e7e 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c

[ ... ]

> @@ -503,6 +515,40 @@ int xe_gt_sriov_pf_bad_pages_process_done(struct xe_=
gt *gt, u32 origin,
>  	return 0;
>  }
> =20
> +/**
> + * xe_gt_sriov_pf_bad_pages_walk() - Walk the bad pages tracked in VF LM=
EM.
> + * @gt: the primary &xe_gt of the tile
> + * @dpa_base: device physical address of the tile's VRAM region
> + * @fn: callback invoked for each page, with its last known retirement s=
tatus
> + * @arg: argument passed to @fn
> + *
> + * The pages are reported in PAGE_SIZE units, like the pages offlined by=
 the PF.
> + *
> + * This function can only be called on PF, without the VRAM manager lock=
 held.
> + *
> + * Return: 0 on success or the first error returned by @fn.
> + */
> +int xe_gt_sriov_pf_bad_pages_walk(struct xe_gt *gt, u64 dpa_base,
> +				  xe_gt_sriov_pf_bad_page_fn fn, void *arg)
> +{
> +	unsigned int n, totalvfs =3D xe_gt_sriov_pf_get_totalvfs(gt);
> +	struct xe_gt_sriov_pf_bad_page *page;
> +	int err;
> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));

[Severity: High]
Can an untrusted VF cause xe_gt_sriov_pf_bad_pages_walk() to hang
indefinitely on xe_gt_sriov_pf_master_mutex(gt)?

pf_notify_vf() and pf_restore_vf() hold the device-wide PF master mutex
across pf_send_offline_page() -> xe_guc_relay_send_to_vf_sent() ->
relay_send_message_and_wait().  In relay_send_message_and_wait(), a VF
reply of GUC_HXG_TYPE_NO_RESPONSE_BUSY (-EBUSY) or
GUC_HXG_TYPE_NO_RESPONSE_RETRY (-EAGAIN) restarts the wait or resend loop
with no retry limit or overall timeout:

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

Once a bad-page notification or decay restore is sent to a guest VF, the
guest can keep replying BUSY or RETRY before the 2500 ms timeout expires
and hold the PF master mutex forever.  That permanently wedges DRM RAS
retired-page queries, vram_bad_pages debugfs reads, SR-IOV management, and
device removal in an unkillable sleep.

Bounding the retries or total deadline in relay_send_message_and_wait(),
or avoiding holding the master mutex across synchronous VF relay waits,
would prevent a guest from starving the host.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe=
_ttm_vram_mgr.c
> index 1e17cde7c55fa..e5b0b7754b93a 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

[ ... ]

> @@ -772,7 +808,7 @@ int xe_ttm_vram_get_retired_pages(struct xe_device *x=
e, struct drm_ras_retired_p
>  		}
>  	}
> =20
> -	return 0;
> +	return xe_ttm_vram_walk_vf_bad_pages(xe, retired_vf_page_add, list);
>  }

[Severity: Medium]
Can a VF bad page be omitted from the retired-pages snapshot if VF LMEM is
released between the PF and VF walks?

xe_ttm_vram_get_retired_pages() drops mgr->lock at the end of the tile loop
before xe_gt_sriov_pf_bad_pages_walk() acquires master_mutex, and
vram_bad_pages_show() has the same unlocked gap.  If VF LMEM is released or
reprovisioned in that window, xe_gt_sriov_pf_bad_pages_release() moves the
VF's bad pages into the PF lists and frees them from the VF list:

CPU0                              CPU1
xe_ttm_vram_get_retired_pages()
  lock(&mgr->lock)
  walk PF lists (page P absent)
  unlock(&mgr->lock)
                                  xe_gt_sriov_pf_bad_pages_release()
                                    /* holds master_mutex */
                                    xe_ttm_vram_reserve_vf_page()
                                      lock(&mgr->lock)
                                      add P to PF list
                                      unlock(&mgr->lock)
                                    pf_free_bad_pages()  /* removes P */
xe_gt_sriov_pf_bad_pages_walk()
  lock(master_mutex)
  walk VF lists (P already gone)  <-- P omitted from snapshot
  unlock(master_mutex)

Because xe_gt_sriov_pf_bad_pages_release() already nests mgr->lock inside
master_mutex, holding master_mutex across both the PF and VF walks on the
PF would close this window without inverting lock order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D19
