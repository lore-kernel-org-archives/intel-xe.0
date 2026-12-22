Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC09606A337
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzGAT1GF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69DFA10E09C;
	Tue, 22 Dec 2026 18:23:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9E8B10E09C
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:23:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5E3FC41204;
 Tue, 22 Dec 2026 18:23:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30A581F000D9;
 Tue, 22 Dec 2026 18:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797963785;
 bh=HTNhC0VgOk8Llq133zcDpz5tWRZJGXEIiZv8Zos1t0o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mzGAT1GF+Y4AWIboSeb4TSyp6+twFqO81gp6v3TiBuObe19X8W+I65kU/U6IPm0T4
 lFno5rNz4UubXqoUCTbgBCGRwzMI6WUZCukR/0nuDp4b22huAwKudnKm+R+ABpW8Ey
 5XQbsSWG7wA2uLomDyJmbXr7LaxqO3PI4vVsE3Z+WQvccNDdbXPJmS9RZcw0eRfO5J
 mUNPVGkO8R461GYf92n5Xx+bR/4jYcKMTYc9CAyB+fMvghFpLWHaKtiymEFD3sFhaz
 lMW54fox9ej2xSiqG/xXWBe4B0dMpVMzTdU9ht9IbWHI0B3dIkT3OtjyF6MjkUOTEj
 SzKG10WlF2SVg==
Message-ID: <sashiko-outbox-284806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/13] drm/xe/guc: Stop the relay worker on device
 teardown
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261222175933.888879-8-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-8-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:23:04 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/guc: relay worker teardown races with devm unwind on
  probe failure
- [Low] drm/xe/guc: missing Fixes trailer and inaccurate PF teardown
  claim
--

commit f85843632a8292d0d26d538a84650354dbf25e8d
Author: Lukasz Laguna <lukasz.laguna@intel.com>

> drm/xe/guc: Stop the relay worker on device teardown
>
> Incoming relay actions are handled by the relay worker, but nothing
> stops it during the device teardown. The worker runs on the SR-IOV
> workqueue, which is drained in fini_sriov(), one of the last drmm
> actions. A queued action may therefore be handled after the drmm cleanup
> already released the relay itself or resources used by the action
> handlers.
>
> So far this was not a problem in practice. On the PF, all VFs are
> disabled before the device teardown, so no new requests can arrive from
> them. On the VF, no requests were sent by the PF. This changes with the
> upcoming support for handling PF2VF_OFFLINE_PAGE on the VF, which
> reserves pages in the VRAM manager.
>
> Register a devm action in xe_guc_relay_init() that disables the worker
> and releases all pending incoming transactions. It's registered before
> the CT's, so it runs after the CT is stopped, when no new incoming
> actions can be queued, and before any drmm cleanup.
>
> The devm actions registered in between may still run while an action is
> handled, so handlers touching device resources must use drm_dev_enter().
>
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>

[Severity: Low]
As reported by Piotr Pi=C3=B3rkowski on v2 [1], this fixes a pre-existing b=
ug
on the PF path as well, so should this drop the claim that PF teardown
was unaffected and add:

  Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IO=
V")

While pf_disable_vfs() stops new VF requests, it does not flush
relay->worker or drain relay->incoming_actions.  Queued transactions can
keep running in relays_worker_fn() after __fini_relay() destroys
relay->pool and before fini_sriov() drains xe->sriov.wq.

> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_gu=
c_relay.c
> index e528d95ba7fee..18165f5ce26c4 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c

[ ... ]

> @@ -366,7 +367,11 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
> =20
>  	relay_debug(relay, "using mempool with %d elements\n", relay->pool.min_=
nr);
> =20
> -	return drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
> +	err =3D drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
> +	if (err)
> +		return err;
> +
> +	return devm_add_action_or_reset(xe->drm.dev, __fini_relay_worker, relay=
);
>  }
>  ALLOW_ERROR_INJECTION(xe_guc_relay_init, ERRNO); /* See xe_pci_probe() */

[Severity: Medium]
Can relay->worker still race with devm teardown on a VF probe failure,
despite handlers using drm_dev_enter()?

On a VF, xe_gt_init() enables GuC CT and connects to the PF via
vf_guc_min_load_for_hwconfig() before drm_dev_register().  If probe fails
between xe_gt_init() and drm_dev_register(), xe_device_probe() unwinds
devres without calling drm_dev_unplug(), so drm_dev_enter() stays true.

Because xe_guc_relay_init() runs in xe_gt_init_early(), __fini_relay_worker=
()
runs after __xe_bo_unpin_map_no_vm() and ggtt_fini().  An in-flight
PF2VF_OFFLINE_PAGE handler can drop the last reference to a GGTT-mapped
BO while ggtt->scratch is being torn down:

CPU0 (probe unwind)                 kworker (relays_worker_fn)
                                    drm_dev_enter() -> true
                                    xe_ttm_vram_reserve_page_at_addr()
                                      xe_ttm_vram_block_owner_get(bo)
devres_release_all()
  guc_action_disable_ct()
  __xe_bo_unpin_map_no_vm(bo)
  ggtt_fini()
    ggtt->scratch =3D NULL
  __xe_bo_unpin_map_no_vm(scratch)
                                    xe_bo_put(bo)
                                      xe_ggtt_remove_bo()
                                        xe_ggtt_clear()  <-- NULL deref / U=
AF
  dev_fini_ggtt()
  __fini_relay_worker()
    disable_work_sync(...)

Since dev_fini_ggtt() has not run yet, XE_GGTT_FLAGS_ONLINE is still set
and xe_ggtt_clear() can dereference a NULL or freed ggtt->scratch.
Stopping the relay worker right after CT teardown, or calling
drm_dev_unplug() before probe-failure unwind, would close this window.

[1] https://lore.kernel.org/r/20261218132501.bkpqgvvb4odip5ki@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222175933.8888=
79-1-lukasz.laguna@intel.com?part=3D7
