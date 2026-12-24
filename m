Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A164D606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 00:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5MRoHAX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5676710E392;
	Thu, 24 Dec 2026 00:58:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4A6F10E392
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 00:58:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 81BEE412EA;
 Thu, 24 Dec 2026 00:58:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F8F41F000D9;
 Thu, 24 Dec 2026 00:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798073880;
 bh=BdE5mkEQ09PenbzFVdG+aLGHBN6WgxX+TKwRR+fwId4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=k5MRoHAXz14/Zm2gYc+aY4e5Zsh/aGnku4U0gd0pU5HGOG3nd8hjEit72n/67CK3M
 g9LzwxltmxWeCfIpMaLeApKgbuGbM/E48sBOT21Sq9S8skO1LlpfCeF9Bly/dsia3G
 NmC99QKm886JkabzLS9hZHtDGJtUApB/dtfqGxCe+4yKd7Yef2eUUQbmVMYOtPnIYQ
 M3nMGrRa6yn9+on1yeTvT4NDMd3ZcyyosBUOOe9qSzIrO3/T29OfNZwlUWp2sL3geG
 sVcRMz/K7h2SIkfMxoLe+mxLDy23bMQA2jCar2we+ow134K6vs+p1evD/N7ABsczCZ
 lsn5gIDfFpqFA==
Message-ID: <sashiko-outbox-286679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/xe/ggtt: Defer GGTT node removal across system
 suspend
To: "Zongyao Bai" <zongyao.bai@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261224003719.143798-1-zongyao.bai@intel.com>
References: <20261224003719.143798-1-zongyao.bai@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 00:57:59 +0000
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
- [High] drm/xe/ggtt: xe_ggtt_resume_early() skips required GGTT/engine
  TLB invalidation
- [Medium] drm/xe/ggtt: direct-complete suspend on iGPU skips
  xe_ggtt_suspend()
--

commit 67c61621dc747bc14d4ab193f93f13a0507a43f4
Author: Zongyao Bai <zongyao.bai@intel.com>

drm/xe/ggtt: Defer GGTT node removal across system suspend

This commit marks the GGTT suspended in xe_device_suspend() so that
deferred GGTT node removals are queued without touching the hardware and
completed on resume in xe_ggtt_resume_early() or dropped at teardown.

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
> =20
>  	if (flr) {

[Severity: Medium]
Can direct-complete system suspend on an integrated GPU bypass
xe_ggtt_suspend() and still let deferred GGTT node removals hit
powered-off hardware?

On native integrated GPUs, xe_pm_runtime_init() does not set
DPM_FLAG_NO_DIRECT_COMPLETE, and xe_pm_notifier_callback() does not wake
a runtime-suspended device on PM_SUSPEND_PREPARE because
xe_pm_needs_bo_evict() is false.

When the device is already runtime-suspended entering s2idle or S3,
device_suspend() disables runtime PM and skips xe_device_suspend(),
leaving XE_GGTT_FLAGS_SUSPENDED clear.

If an unfrozen work item then frees a GGTT-mapped BO,
ggtt_node_remove_work_func() ignores the -EACCES from pm_runtime_resume()
in xe_pm_runtime_get() and runs xe_ggtt_clear() and xe_ggtt_invalidate()
on the powered-off device, causing MMIO errors and forcewake warnings.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
> index 065247ed358b6..a65de95644068 100644
> --- a/drivers/gpu/drm/xe/xe_ggtt.c
> +++ b/drivers/gpu/drm/xe/xe_ggtt.c

[ ... ]

> +void xe_ggtt_resume_early(struct xe_ggtt *ggtt)
> +{
> +	struct xe_ggtt_node *node, *tmp;
> +
> +	guard(mutex)(&ggtt->lock);
> +
> +	ggtt->flags &=3D ~XE_GGTT_FLAGS_SUSPENDED;
> +
> +	/*
> +	 * No TLB invalidation needed: as for xe_ggtt_resume(), TLBs are cold
> +	 * and GuC is reset and reloaded in xe_gt_resume().
> +	 */
> +	list_for_each_entry_safe(node, tmp, &ggtt->pending_clear, pending_link)=
 {
> +		list_del(&node->pending_link);
> +		ggtt_node_remove_locked(node);
> +	}
> +}

[Severity: High]
Does skipping TLB invalidation here leave stale GGTT and engine TLB
entries pointing to freed physical pages after a non-power-loss resume?

When a BO with XE_BO_FLAG_GGTT_INVALIDATE is freed during suspend, its
backing pages are returned to the allocator while its node waits on
pending_clear.  Here ggtt_node_remove_locked() discards its invalidate
return value and frees the drm_mm range for reuse without invalidation.

On SR-IOV VFs, the physical GPU stays in D0 across guest suspend/resume
and vf_gt_restart() does not reset the physical GT/GuC or flush GGTT
TLBs.  On native or PF resumes without power loss, xe_guc_reset() only
writes GRDOM_GUC rather than GRDOM_FULL, leaving engine GGTT TLBs intact.

If the freed GGTT range is recycled, GPU DMA can hit a stale translation
and read or corrupt reallocated memory.  Since GuC CT is not yet active
here, the pending GGTT and engine TLB invalidations would need to run
once GuC is up, before those ranges can be reused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224003719.1437=
98-1-zongyao.bai@intel.com?part=3D1
