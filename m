Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FA6606A683
	for <intel-xe@archiver.kernel.org>; Fri,  1 Jan 2027 01:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAJJmbrT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE5EF10E2C5;
	Fri,  1 Jan 2027 01:06:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE2E510E2C5
 for <intel-xe@lists.freedesktop.org>; Fri,  1 Jan 2027 01:06:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DB30B601F6;
 Fri,  1 Jan 2027 01:06:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EB9E1F000C4;
 Fri,  1 Jan 2027 01:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798765600;
 bh=ZLlUKU/RlszJwkIXWKbWHCNrIMPzFU4ByQRTtaRbpt4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=PAJJmbrT60IP8m1NPS1fvsqkV18TQdVCADro6Df+Z5LeV6Ekhp5TmvrbH5wIlinzM
 6rX1Liz6tFRZ91KxcyJr3GrSMqITc8PZaNecHZiaNWHFcrzT0hDDINSJmFLP33jwRg
 SbuvOfLUN+P5YfsvDC5/u8rCI+W9VyhGQ0x0SErCQgA3VhNGcIyXsG6nUo9H6/ai/h
 XneZORWHfMQUH590vTwgPKs5JY/aJCR2a9R6248HpgVqLrji/IPIPUTVN2HMckcoqE
 RD/O0JVrvo+9F1A8watrrmV6B6E5Miipn36hxaYBPmWBtVU/i4UfjmH8sx1g+ND3Vv
 jhpE9i8DCPxNQ==
Message-ID: <sashiko-outbox-294409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/xe/ggtt: Defer GGTT node removal across system
 suspend
To: "Zongyao Bai" <zongyao.bai@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20270101004646.1457914-1-zongyao.bai@intel.com>
References: <20270101004646.1457914-1-zongyao.bai@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 01:06:40 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/xe/ggtt: xe_ggtt_resume_early() clears suspended flag
  before GT resume
- [Medium] drm/xe/ggtt: xe_device_resume() error paths strand nodes and
  leave HW active
- [Medium] drm/xe/ggtt: iGPU direct-complete suspend skips
  xe_ggtt_suspend()
- [Medium] drm/xe: xe_ggtt_suspend() called too late after GT suspend
  and FLR prepare
--

commit 7587e408c6eaf9b38cba2342346ce81511bddf06
Author: Zongyao Bai <zongyao.bai@intel.com>

drm/xe/ggtt: Defer GGTT node removal across system suspend

This commit adds a suspended flag and pending-removal list to xe_ggtt so
GGTT node removals during system suspend or FLR are queued without
touching hardware and completed on resume once the GTs are back up.

> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index 30d7f3c28cdcb..8f493555bbd39 100644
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
Is xe_ggtt_suspend() called too late here, after xe_gt_suspend() and
xe_gt_flr_prepare() have already stopped GuC submission and CT?

Runtime PM is still active throughout xe_device_suspend(), so an unfrozen
teardown worker (such as __guc_exec_queue_destroy_async() freeing an LRC
BO) can run between the first GT suspend and xe_ggtt_suspend():

CPU0                              CPU1
xe_device_suspend()
  xe_gt_suspend()
    xe_uc_suspend()
      GuC CT stopped/disabled
                                  xe_ggtt_node_remove()
                                    ggtt_node_remove()
                                      XE_GGTT_FLAGS_SUSPENDED not set
                                      drm_mm_remove_node()
                                      xe_ggtt_invalidate()
                                      xe_ggtt_invalidate_engine()
                                        <-- CT down, inval dropped
  xe_ggtt_suspend()

Because the node bypasses pending_clear, its drm_mm range is freed
immediately while send_tlb_inval() and VF send_tlb_inval_ggtt() return
-ECANCELED, which xe_tlb_inval_issue() squashes to 0.  After a
non-power-loss resume such as s2idle or VF resume, a recycled GGTT range
can hit stale TLB entries.

On native/PF suspend, send_tlb_inval_ggtt() also takes XE_FW_GT forcewake
and writes TLB MMIO registers on an already-suspended GT; on FLR prepare,
concurrent removals still write GSM PTEs and read VF_CAP_REG.  Moving
xe_ggtt_suspend() before xe_gt_flr_prepare() and before the
xe_gt_suspend() loop (unwinding on err_display) would close this window.

[Severity: Medium]
What happens on an integrated GPU that enters s2idle or S3 via PM core
direct-complete while already runtime-suspended?

xe_pm_runtime_init() only sets DPM_FLAG_NO_DIRECT_COMPLETE on DGFX, and
xe_pm_notifier_callback() skips waking a native iGPU on PM_SUSPEND_PREPARE
when xe_pm_needs_bo_evict() is false.  device_suspend() then disables
runtime PM and skips xe_device_suspend() and xe_ggtt_suspend() entirely.

An unfrozen worker calling xe_ggtt_node_remove() then queues work on the
non-freezable ggtt->wq.  ggtt_node_remove_work_func() ignores the -EACCES
from pm_runtime_resume() and runs ggtt_node_remove() with
XE_GGTT_FLAGS_SUSPENDED clear, touching powered-off MMIO and forcewake.

[ ... ]

> @@ -1509,6 +1517,13 @@ int xe_device_resume(struct xe_device *xe, bool fl=
r)
>  	for_each_tile(tile, xe, id)
>  		xe_wa_apply_tile_workarounds(tile);
> =20
> +	/*
> +	 * Once the HW is accessible, before restoring BOs and reinitializing
> +	 * the GTs, stop deferring GGTT node removals.
> +	 */
> +	for_each_tile(tile, xe, id)
> +		xe_ggtt_resume_early(tile->mem.ggtt);
> +
>  	if (flr) {
>  		err =3D xe_bo_restore_map(xe);
>  		if (err)

[Severity: Medium]
Can clearing XE_GGTT_FLAGS_SUSPENDED here race with concurrent
ggtt_node_remove() calls before xe_gt_resume() brings GuC CT back up?

CPU0                              CPU1
xe_device_resume()
  xe_ggtt_resume_early()
    clear XE_GGTT_FLAGS_SUSPENDED
                                  ggtt_node_remove()
                                    drm_mm_remove_node()
                                    xe_ggtt_invalidate()
                                    xe_ggtt_invalidate_engine()
                                      <-- GuC CT disabled or broken
  ...
  xe_gt_resume()

Once XE_GGTT_FLAGS_SUSPENDED is clear, a concurrent removal frees its
drm_mm range immediately without queuing it on pending_clear.  On
multi-queue GTs and SR-IOV VFs, TLB invalidation returns -ECANCELED (which
xe_tlb_inval_issue() squashes to 0), risking stale TLB hits after resume.

During FLR recovery, ct->ctbs.h2g.info.broken is still set until
xe_gt_resume(), triggering -ECONNABORTED and a xe_gt_WARN() in
ggtt_invalidate_gt_engine_tlb().  On native/PF devices,
send_tlb_inval_ggtt() also takes XE_FW_GT forcewake before GT resume.

Keeping XE_GGTT_FLAGS_SUSPENDED set until xe_ggtt_resume_late() clears it
under the same ggtt->lock acquisition that drains pending_clear would
close this window.

[ ... ]

> @@ -1555,6 +1570,12 @@ int xe_device_resume(struct xe_device *xe, bool fl=
r)
>  			break;
>  	}
> =20
> +	/* The GuC is up, complete the GGTT node removals deferred by suspend */
> +	if (!err) {
> +		for_each_tile(tile, xe, id)
> +			xe_ggtt_resume_late(tile->mem.ggtt);
> +	}
> +
>  	if (flr) {
>  		if (err)
>  			return err;

[Severity: Medium]
If xe_bo_restore_map(), xe_gt_reinit(), xe_bo_restore_early(), or
xe_gt_resume() fails, does skipping xe_ggtt_resume_late() strand the
nodes queued on ggtt->pending_clear while leaving XE_GGTT_FLAGS_SUSPENDED
cleared?

Queued xe_ggtt_node allocations and their drm_mm ranges (plus vf_chunks
bits on SR-IOV PF) stay stranded until driver unbind.  On a non-FLR
xe_gt_resume() failure, xe_display_pm_resume() still runs, and on
multi-tile devices one GT failure skips xe_ggtt_resume_late() on all tiles.

Because XE_GGTT_FLAGS_SUSPENDED was already cleared in
xe_ggtt_resume_early() with no error unwind, later ggtt_node_remove()
calls also still perform GSM PTE clears (even on a wedged device after FLR
failure) and MMIO/forcewake TLB invalidations against unresumed GTs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101004646.1457=
914-1-zongyao.bai@intel.com?part=3D1
