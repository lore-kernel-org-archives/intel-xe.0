Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590B7606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfZkinvq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FFC810E9D9;
	Mon, 21 Dec 2026 20:48:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42B0510E9D9
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:48:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 81BA560D3A;
 Mon, 21 Dec 2026 20:48:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260001F000D9;
 Mon, 21 Dec 2026 20:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797886108;
 bh=AoQSs/ZUFRc3nFGxxZXJSKWXtoLeAA2SvMF6AxlT+gM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GfZkinvqTbQ0uYqplP9N0twG6M4vji6DarIha7/F3I42hwWPaIw2bFZeG0ezDQWI0
 fbvdG7qPfV+XctkaJEzd+TqAfmXod9nEOd7MRG/fP8dtlWe964vcyUbCPmOd37ZVUS
 DpBRrsKGTvcaWdEZQ0QTqE0lbMAfF0tn68nIxyahYu+wMiQB3a/VdWTSSfjrTpjMWp
 46NlXjsVcBWuJPn8+3jKvtr3zjA07erK/iXqIanu24VdB7/44p24rcYfKRP/kp2Va3
 KoCBiQeioFVY0UCcWy7FEx4KfNeFaJoCM2gJauceeqTaRqdGyJaIW2a8CfY4kX6k1D
 IqJEzRqxQi8pg==
Message-ID: <sashiko-outbox-283297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 07/13] drm/xe/guc: Stop the relay worker on device
 teardown
To: "Lukasz Laguna" <lukasz.laguna@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221201453.691515-8-lukasz.laguna@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-8-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:48:27 +0000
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: probe failure before xe_sriov_init_late() skips relay
  worker disable
- [Low] drm/xe/guc: missing Fixes trailer and inaccurate commit-message
  claim
--

commit 82c98e5523e749ef5268d1db5763bcb285eedd17
Author: Lukasz Laguna <lukasz.laguna@intel.com>

> drm/xe/guc: Stop the relay worker on device teardown
>
> Incoming relay actions are handled by the relay worker, but nothing
> stops it during the device teardown. The worker runs on the SR-IOV
> workqueue, which is drained in fini_sriov(), one of the last drmm
> actions. A queued action may therefore be handled after resources used
> by the action handlers were already released, either by the devm
> actions tearing down the GuC, GT and VRAM, or by the drmm cleanup.
>
> So far this was not a problem in practice. On the PF, all VFs are
> disabled before the device teardown, so no new requests can arrive from
> them. On the VF, all incoming requests were rejected without touching
> any resources. This changes with the upcoming support for handling
> PF2VF_OFFLINE_PAGE on the VF, which reserves pages in the VRAM manager.
>
> Add xe_guc_relay_disable(), which disables the worker and releases all
> pending incoming transactions, and call it for all GTs from a devm
> action registered in the SR-IOV late init, so it runs early in the
> device teardown, before any of those resources are released. The CT is
> still enabled at this point, so any new incoming actions are dropped.
>
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>

[Severity: Low]
As reported by Piotr Pi=C3=B3rkowski on v2 [1], this fixes a pre-existing
teardown bug on both PF and VF paths, so should the commit message drop
the claim that it was not a problem in practice and include:

  Fixes: 811fe9f556fc ("drm/xe/guc: Introduce Relay Communication for SR-IO=
V")

On the VF, even when relay_action_handler() rejects an incoming request
with -EOPNOTSUPP, relay_process_incoming_action() still calls
relay_send_transaction() (touching GuC CT) and
relay_release_transaction() (calling mempool_free() on relay->pool).

On the PF, pf_disable_vfs() disables VFs without draining relay->worker
or xe->sriov.wq, so already-queued transactions can keep running into
teardown.  Because drmm teardown runs __fini_relay() before fini_sriov(),
mempool_exit(&relay->pool) runs before xe->sriov.wq is drained.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_sriov.c b/drivers/gpu/drm/xe/xe_sriov.c
> index 51b683abdb4a9..0745a2cae0f4e 100644
> --- a/drivers/gpu/drm/xe/xe_sriov.c
> +++ b/drivers/gpu/drm/xe/xe_sriov.c

[ ... ]

> @@ -168,12 +179,20 @@ const char *xe_sriov_function_name(unsigned int n, =
char *buf, size_t size)
>   */
>  int xe_sriov_init_late(struct xe_device *xe)
>  {
> +	int err;
> +
> +	if (!IS_SRIOV(xe))
> +		return 0;
> +
>  	if (IS_SRIOV_PF(xe))
> -		return xe_sriov_pf_init_late(xe);
> -	if (IS_SRIOV_VF(xe))
> -		return xe_sriov_vf_init_late(xe);
> +		err =3D xe_sriov_pf_init_late(xe);
> +	else
> +		err =3D xe_sriov_vf_init_late(xe);
> +	if (err)
> +		return err;
> =20
> -	return 0;
> +	/* Stop handling incoming relay actions before the GuC and GT teardown =
*/
> +	return devm_add_action_or_reset(xe->drm.dev, fini_relays, xe);
>  }

[Severity: Medium]
Can a probe failure before this devm_add_action_or_reset() leave
relay->worker running into teardown and trigger a use-after-free on
relay->pool?

GuC CT and relay handling become active during xe_gt_init() via
xe_guc_enable_communication(), well before xe_sriov_init_late().  If any
step in between fails, including xe_sriov_pf_init_late() or
xe_sriov_vf_init_late(), fini_relays() is never registered.

During probe unwind, devm teardown releases GuC, GT, and VRAM while
relay->worker can still run, and drmm LIFO teardown runs __fini_relay()
before fini_sriov() destroys xe->sriov.wq.  This causes a use-after-free
on relay->pool in relay_release_transaction() and leaks queued messages.

Registering the disable action before GuC communication is enabled would
cover the probe error path as well.

[1] https://lore.kernel.org/r/20261218132501.bkpqgvvb4odip5ki@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221201453.6915=
15-1-lukasz.laguna@intel.com?part=3D7
