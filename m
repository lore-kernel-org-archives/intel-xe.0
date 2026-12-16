Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6F7606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 16:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iB7p8mvI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07596112B07;
	Wed, 16 Dec 2026 16:58:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F135112AED
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 16:58:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C3A0B62E00;
 Wed, 16 Dec 2026 16:58:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661521F00936;
 Wed, 16 Dec 2026 16:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797440280;
 bh=9XJjO/1GcU6JO2HAH8gBrsp3/DJgUePfjj/CikKZDgU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iB7p8mvIvIwSFoLDR6W0alAgs2JsY9mZpAi2xeIOt6Uba8BYuwQCYjKoffh4Nb1dK
 E1TpPkSGTTqPQklpBWQByvdPY+FUNxZZ+O0QFEeXLpSVAu6MCgorFABAQPQEBDgla8
 NC7guuYedg3nRnpbztqSwbsFEVTvlx1eiNPS+vLXS1MHZU2uVBU8ExhcBW71nb7Xux
 g8If85pk380o6v/m7yNAEPJvkL7mVT5OYum3iXhkRK6xBA+gDPyHKQbpOdcuC0lXq1
 x375oo+Wt3J8AevwYB3d3LC+tz0Vszd4GdKCdvNAepkL8tzkWUoDjynN83Ex/06ZNK
 2+s3ypYcAw7DA==
Message-ID: <sashiko-outbox-273553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/xe/guc: Handle context fatal error G2H notification
To: tilak.tirumalesh.tangudu@intel.com, intel-xe@lists.freedesktop.org
In-Reply-To: <20261216163713.685068-1-tilak.tirumalesh.tangudu@intel.com>
References: <20261216163713.685068-1-tilak.tirumalesh.tangudu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:57:59 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe/guc: fatal error handler leaves multi-queue group
  unbanned
- [High] drm/xe/guc: fatal error handler marks running multi-queue reset
  before TDR
- [Low] drm/xe/guc: stale comment in fatal error handler contradicts
  fence behavior
--

commit 60fa875f1bd71437cd7dd8f771fcb0436e3b229e
Author: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

drm/xe/guc: Handle context fatal error G2H notification

This commit opts in to the GuC context fatal error notification KLV on
multi-queue GTs and adds a G2H handler for multi-queue watchdog timeouts
that marks the group as reset and triggers cleanup through TDR.

> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 2201038774138..753fbf6a2ef2a 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -677,6 +677,16 @@ int xe_guc_opt_in_features_enable(struct xe_guc *guc)
>  	    guc_to_gt(guc)->info.has_sem64)
>  		klvs[count++] =3D PREP_GUC_KLV_TAG(OPT_IN_FEATURE_SEMAPHORE_INSTRUCTIO=
N_FIELDS_CHECK);
> =20
> +	/*
> +	 * The context fatal error notification opt-in was added in GuC
> +	 * v70.84.0, which maps to compatibility version v1.47.0. Only
> +	 * multi-queue contexts can report a fatal error, so skip GTs without
> +	 * them.
> +	 */
> +	if (xe_gt_has_multi_queue(guc_to_gt(guc)) &&
> +	    GUC_SUBMIT_VER(guc) >=3D MAKE_GUC_VER(1, 47, 0))
> +		klvs[count++] =3D PREP_GUC_KLV_TAG(OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_=
NOTIFICATION);

[Severity: High]
Does opting into OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION here
introduce a GPU DMA use-after-free regression on long-running preempt-fence
VMs?

With this opt-in enabled, GuC leaves the offending multi-queue context
running on hardware instead of resetting the engine.  When the G2H arrives,
xe_guc_exec_queue_context_fatal_error_handler() immediately calls
xe_guc_exec_queue_reset_trigger_cleanup(), which sets EXEC_QUEUE_STATE_RESET
across the group and wakes xe->ufence_wq before TDR disables scheduling on
hardware.

CPU0 (G2H worker)                 CPU1 (eviction / preempt fence)
..._context_fatal_error_handler()
  ..._reset_trigger_cleanup(q)
    set_exec_queue_reset(primary)
    xe_sched_tdr_queue_imm(...)
                                  preempt_fence_work_func()
                                    q->ops->reset_status(q) !=3D 0
                                    dma_fence_signal(&pfence->base)
                                  xe_bo_move() -> releases pages
                                    <-- GPU still executing DMA

In preempt-fence long-running mode, xe_bo_move() and
xe_vma_userptr_do_inval() wait only on preempt fences without zapping GPU
PTEs, so backing pages can be evicted or unmapped mid-DMA; similarly,
xe_wait_user_fence_ioctl() wakes from ufence_wq and returns -EIO before the
context is off hardware, letting userspace reuse or free buffers while the
GPU is still accessing them.

Should the KLV opt-in wait until preempt-fence and user-fence teardown
ensure the context is disabled on hardware first?

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..1d474f780ceb1 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -3753,6 +3753,56 @@ int xe_guc_exec_queue_cgp_context_error_handler(st=
ruct xe_guc *guc, u32 *msg,
>  	return 0;
>  }
> =20
[ ... ]
> +int xe_guc_exec_queue_context_fatal_error_handler(struct xe_guc *guc, u3=
2 *msg,
> +						  u32 len)
> +{
[ ... ]
> +	/* Still on the HW: the timeout handler takes it off before fences sign=
al */

[Severity: Low]
Is this comment stale after switching back to
xe_guc_exec_queue_reset_trigger_cleanup()?  Setting EXEC_QUEUE_STATE_RESET
and waking ufence_wq lets preempt fences and user-fence waiters complete
before TDR takes the context off hardware, as noted in the commit message.

> +	xe_guc_exec_queue_reset_trigger_cleanup(q);

[Severity: High]
Can calling xe_guc_exec_queue_reset_trigger_cleanup() leave the primary
queue unbanned so it gets re-enabled in GuC after TDR disables it?

xe_guc_exec_queue_reset_trigger_cleanup() sets group->banned and
EXEC_QUEUE_STATE_RESET, but leaves EXEC_QUEUE_STATE_BANNED unset on all
queues and relies on drm_sched_tdr_queue_imm().  When
guc_exec_queue_timedout_job() runs on an active secondary queue, it sets
EXEC_QUEUE_STATE_BANNED only on that secondary, disables primary on GuC, and
restarts the group schedulers via xe_guc_exec_queue_group_start(); if
primary has an empty pending_list, drm_sched_start_timeout() skips work_tdr
for it, so primary stays unbanned.

Because guc_exec_queue_run_job(), guc_exec_queue_allowed_to_change_state(),
and guc_exec_queue_multi_queue_drop_suspend() check only
exec_queue_killed_or_banned_or_wedged() and ignore both
EXEC_QUEUE_STATE_RESET and group->banned, a queued job on primary or an
unbanned sibling=E2=80=94or a suspended secondary closing through
guc_exec_queue_fini() -> guc_exec_queue_multi_queue_drop_suspend() ->
__guc_exec_queue_resume(primary)=E2=80=94can call enable_scheduling(primary=
) and
re-enable the fatally errored group in GuC after preempt fences have already
signaled with -ENOENT, causing GPU DMA use-after-free.

In addition, if all in-flight jobs signal their fences before work_tdr runs,
pending_list is empty or guc_exec_queue_timedout_job() exits early on
DMA_FENCE_FLAG_SIGNALED_BIT with DRM_GPU_SCHED_STAT_NO_HANG, so
disable_scheduling(primary) is never sent and the fatally errored context
remains enabled on hardware.

Finally, guc_exec_queue_init() does not check group->banned or
exec_queue_reset(primary) under group->list_lock when adding a new secondary
to group->list, so a concurrently created secondary can miss
set_exec_queue_reset().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216163713.6850=
68-1-tilak.tirumalesh.tangudu@intel.com?part=3D1
