Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC1E606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 02:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyQiAVgT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C879310E324;
	Wed, 23 Dec 2026 02:56:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46FFD10E324
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 02:56:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9F3E56122E;
 Wed, 23 Dec 2026 02:56:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429FB1F000D9;
 Wed, 23 Dec 2026 02:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797994599;
 bh=ASYfTrkzC+Wnf7+pE19mMeSZwKsQ6f1MDLKEMWgh99w=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eyQiAVgT8d3MaYz0si8H1/q8ymg7cbHoQ7BhGN2TeFSO7mJsvBYg7TbMbSkqmtj6f
 Uy2HtmLoRRl291r+S750V0DuhEZz0ToNSLYpBLPLU19WLZ+C5/Efwlmuk/wpJK11Zc
 q6IgnRI3fckS0kzY0NT1nze6VCIjvKJ/r78YrMXqBB3QeSj2z7ijYrQX/2mO2aU3dp
 PImd1YwzKH83u3KX1obYzMu6+DVvqAjJs7KXlj/I2zKJi3K/gfFPC4S04PXcz0MwB3
 Y/KuAgpnBuZ/0ItBIjU67Zh1VJ1HJwzPCaGxd51b6W4Kmwac0QRaGSzM7Jx4eplmqV
 3oEGtlJAsEy+Q==
Message-ID: <sashiko-outbox-285308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/ggtt: Defer GGTT node removal across system suspend
To: "Zongyao Bai" <zongyao.bai@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223024102.3711778-1-zongyao.bai@intel.com>
References: <20261223024102.3711778-1-zongyao.bai@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:56:38 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/ggtt: premature TLB invalidation in
  xe_ggtt_resume_early()
- [Medium] drm/xe/ggtt: direct_complete on iGPU bypasses
  xe_ggtt_suspend()
- [Low] drm/xe/ggtt: unlocked ggtt->flags read in
  __xe_ggtt_insert_bo_at()
--

commit 9ef11b4a57c543c9bf630eb02359c22ca137ed5d
Author: Zongyao Bai <zongyao.bai@intel.com>

drm/xe/ggtt: Defer GGTT node removal across system suspend

This commit defers GGTT node removals requested during system suspend or
FLR until early resume so deferred BO teardown does not access a powered
off device.

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index d1a6ed2d1500c..95922e8c73ba9 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c

[ ... ]

> @@ -1467,6 +1468,13 @@ int xe_device_suspend(struct xe_device *xe, bool h=
ibernate, bool flr)
>  	for_each_gt(gt, xe, id)
>  		xe_force_wake_assert_settled(gt_to_fw(gt));
> =20
> +	/*
> +	 * From here on the HW may be powered off at any time, while deferred
> +	 * teardown work can still run: stop touching the HW from GGTT removals.
> +	 */
> +	for_each_tile(tile, xe, id)
> +		xe_ggtt_suspend(tile->mem.ggtt);
> +
>  	xe_irq_suspend(xe);

[Severity: Medium]
Can an integrated GPU bypass xe_ggtt_suspend() during s2idle or S3 via
direct_complete?

xe_pm_runtime_init() only sets DPM_FLAG_NO_DIRECT_COMPLETE when IS_DGFX(xe)
is true, and xe_pm_ops has no .prepare callback.  When an iGPU is already
runtime-suspended on system suspend, device_suspend() disables runtime PM
and skips xe_device_suspend(), leaving XE_GGTT_FLAGS_SUSPENDED clear.

If an unfrozen work item then calls xe_ggtt_node_remove(),
ggtt_node_remove_work_func() runs xe_pm_runtime_get(), which ignores the
-EACCES from pm_runtime_resume(), and proceeds to clear PTEs and touch MMIO
on the powered-off device.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
> index 065247ed358b6..1ecc999f2b385 100644
> --- a/drivers/gpu/drm/xe/xe_ggtt.c
> +++ b/drivers/gpu/drm/xe/xe_ggtt.c

[ ... ]

> @@ -943,6 +996,47 @@ void xe_ggtt_node_remove(struct xe_ggtt_node *node, =
bool invalidate)
>  	}
>  }
> =20
> +/**
> + * xe_ggtt_suspend - Stop touching the HW on GGTT node removal
> + * @ggtt: the &xe_ggtt
> + *
> + * To be called once the GT is stopped and before the device is powered =
off.
> + * Node removals requested afterwards are deferred until xe_ggtt_resume_=
early().
> + */
> +void xe_ggtt_suspend(struct xe_ggtt *ggtt)
> +{
> +	guard(mutex)(&ggtt->lock);
> +	ggtt->flags |=3D XE_GGTT_FLAGS_SUSPENDED;
> +}

[Severity: Low]
Does modifying ggtt->flags here and in xe_ggtt_resume_early() introduce a
data race with __xe_ggtt_insert_bo_at()?

__xe_ggtt_insert_bo_at() reads ggtt->flags & XE_GGTT_FLAGS_64K before
acquiring ggtt->lock and without READ_ONCE().  Previously ggtt->flags was
only written at init and teardown, so live updates during suspend, resume,
or FLR can race with concurrent BO insertions under KCSAN.

Moving the XE_GGTT_FLAGS_64K check inside the ggtt->lock critical section
in __xe_ggtt_insert_bo_at() avoids the race.

> +
> +/**
> + * xe_ggtt_resume_early - Complete the node removals deferred by suspend
> + * @ggtt: the &xe_ggtt
> + *
> + * To be called once the HW is accessible, before restoring BOs and
> + * reinitializing the GTs, so that a failure in those steps doesn't leave
> + * removals piling up.
> + */
> +void xe_ggtt_resume_early(struct xe_ggtt *ggtt)
> +{
> +	struct xe_ggtt_node *node, *tmp;
> +	bool invalidate =3D false;
> +
> +	guard(mutex)(&ggtt->lock);
> +
> +	ggtt->flags &=3D ~XE_GGTT_FLAGS_SUSPENDED;
> +
> +	list_for_each_entry_safe(node, tmp, &ggtt->pending_clear, pending_link)=
 {
> +		list_del(&node->pending_link);
> +		invalidate |=3D ggtt_node_remove_locked(node);
> +	}
> +
> +	if (invalidate) {
> +		xe_ggtt_invalidate(ggtt);
> +		xe_ggtt_invalidate_engine(ggtt);
> +	}
> +}

[Severity: Medium]
Is it safe to call xe_ggtt_invalidate() and xe_ggtt_invalidate_engine()
here before xe_gt_resume_early() and xe_gt_resume()?

xe_guc_ct_disable() disables GuC CT without clearing h2g.info.broken, which
is only reset in __xe_guc_ct_start() during xe_gt_resume().  On multi-queue
GTs after a broken H2G channel, __guc_ct_send_locked() returns -ECONNABORTED
and triggers xe_gt_WARN() in ggtt_invalidate_gt_engine_tlb().

Even without a broken channel, GuC CT is disabled here and non-VF resume
takes XE_FW_GT forcewake and writes TLB invalidation MMIO before
xe_gt_resume_early().  Clearing XE_GGTT_FLAGS_SUSPENDED early also exposes
concurrent ggtt_node_remove() calls during resume to the same CT state.

As xe_ggtt_resume() notes, TLBs are cold and GuC is not yet running before
xe_gt_resume(), so TLB invalidations can be skipped during early resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223024102.3711=
778-1-zongyao.bai@intel.com?part=3D1
