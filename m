Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47FDD606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 11:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLXNo1Si
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CD9010FDB5;
	Tue, 15 Dec 2026 11:13:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B47C010FDC1
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 11:13:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E618A605EC;
 Tue, 15 Dec 2026 11:13:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89C841F00936;
 Tue, 15 Dec 2026 11:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797333196;
 bh=qZZRfcaIoZICmcTzGp+igdT5DbSkbb4Kbr7k6hqLNj4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eLXNo1SikqSFYbd4jxbNMORYw5rfeGBzZf1mfFhUnBJHjtz7BB66/zwZFmhPERzbP
 NId8RgH6w+ICxj+U9z+Wrmf8xbhNd5XBzT+wgNBm8u98psQoIr0kMLiHJJLBT222eF
 RA3KxLMHcsrQSSGppy9DzoHAR7q5qeXpG/uAcZXQM8cS9oGtHslmRXsJ8luX7/Oenc
 f3EzQ/oOqGD5KZDcGuUb/rfOrqjI14E/nwPZJ4SICMnPBE5JlglHF5figN4pNSPuV3
 dgEOLs2BHvHKaGaveeLK5E8sexFYHl4gfamTTpqTpZtcXvwE33+fZcUrfaIAqBb0zs
 AlVNODsQBbTPQ==
Message-ID: <sashiko-outbox-270464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261215110925.1149926-1-krishnaiah.bommu@intel.com>
References: <20261215110925.1149926-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:13:16 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/xe: guc_exec_queue_stop() leaves stale STATIC_MSG_RESUME
  queued
- [High] drm/xe: guc_exec_queue_wait_suspend_done() hangs on no-reset
  wedge or stop
- [Low] drm/xe: stale stopped-GuC comments and inaccurate commit message
--

commit eb94dec8e2c709345d1eee445a357b5661cef306
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

drm/xe/hw_engine_group: Fix resume racing a pending suspend

This commit removes xe_guc_read_stopped(guc) from the wait condition in
guc_exec_queue_wait_suspend_done() and unlinks any queued
STATIC_MSG_SUSPEND message in guc_exec_queue_stop() before signaling
suspend completion.

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358

> Do not treat a stopped GuC as completion in suspend_wait_*(), and have
> the stop remove a SUSPEND message that has not run, so the wait ends
> when the stop clears suspend_pending. A later resume() then finds the
> SUSPEND slot free and queues its RESUME as usual.

[Severity: Low]
Is the last sentence accurate about which message slot resume() uses?
__guc_exec_queue_resume() uses STATIC_MSG_RESUME rather than
STATIC_MSG_SUSPEND, so unlinking STATIC_MSG_SUSPEND in
guc_exec_queue_stop() frees the slot for a later suspend(), not resume().

The block comment above guc_exec_queue_wait_suspend_done() and the
err_resume comment in xe_hw_engine_group_suspend_faulting_lr_jobs() also
still describe the removed GuC-stopped wait condition.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..f013ada107caa 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -2593,8 +2593,7 @@ static int guc_exec_queue_wait_suspend_done(struct =
xe_exec_queue *q, bool blocki
>  	 * case and the queue is torn down asynchronously.
>  	 */
>  #define WAIT_COND \
> -	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
> -	 xe_guc_read_stopped(guc))
> +	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))

[Severity: High]
Can removing xe_guc_read_stopped(guc) from WAIT_COND cause suspend waiters
to hang until timeout when GuC submission is stopped without running
guc_exec_queue_stop() or guc_exec_queue_kill()?

In no-reset wedge mode, xe_gt_wedge_declare() sets stopped via
xe_uc_reset_prepare(), and xe_guc_wedge_declare() stops CT and calls
xe_guc_submit_wedge(), which only sets EXEC_QUEUE_STATE_WEDGED.  Any
in-flight suspend never clears suspend_pending and exec_queue_killed(q)
stays false, so waiters block until -ETIME and ban the queue.

guc_exec_queue_suspend() also does not check xe_guc_read_stopped(guc) or
serialize with guc_exec_queue_stop(), so a suspend arriving after stop
(or on a queue initialized after wedge abort) queues onto a paused
scheduler and times out the same way.

In xe_hw_engine_group_suspend_faulting_lr_jobs(), the err_resume path
calls uninterruptible suspend_wait_blocking() on every suspended queue
under group->mode_sem write lock, compounding the timeout across queues,
and preempt_fence_work_func() stalls the global xe->preempt_fence_wq.

[ ... ]

> @@ -2790,6 +2789,7 @@ static const struct xe_exec_queue_ops guc_exec_queu=
e_ops =3D {
>  static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue=
 *q)
>  {
>  	struct xe_gpu_scheduler *sched =3D &q->guc->sched;
> +	struct xe_sched_msg *msg =3D q->guc->static_msgs + STATIC_MSG_SUSPEND;
>  	bool do_destroy =3D false;
> =20
>  	/* Stop scheduling + flush any DRM scheduler operations */
> @@ -2801,6 +2801,11 @@ static void guc_exec_queue_stop(struct xe_guc *guc=
, struct xe_exec_queue *q)
>  			do_destroy =3D true;
>  	}
>  	xe_sched_msg_lock(sched);
> +	if (!list_empty(&msg->link)) {
> +		list_del_init(&msg->link);
> +		if (msg->opcode & MSG_PM_REF)
> +			xe_pm_runtime_put(guc_to_xe(guc));
> +	}
>  	if (q->guc->suspend_pending) {
>  		set_exec_queue_suspended(q);
>  		suspend_fence_signal(q);

[Severity: High]
Can unlinking only STATIC_MSG_SUSPEND here leave an earlier
STATIC_MSG_RESUME queued on sched->msgs and break FIFO ordering?

CPU0                                  CPU1
guc_exec_queue_resume()
  queue STATIC_MSG_RESUME (cnt 1->0)
guc_exec_queue_suspend()
  queue STATIC_MSG_SUSPEND (cnt 0->1)
  suspend_pending =3D true
                                      guc_exec_queue_stop()
                                        xe_sched_submission_stop()
                                        unlink STATIC_MSG_SUSPEND only
                                        set_exec_queue_suspended()
                                        suspend_fence_signal()
                                      guc_exec_queue_start()
                                        xe_sched_submission_start()
                                        __guc_exec_queue_process_msg_resume=
()
                                          clear_exec_queue_suspended()
                                          enable_scheduling() <-- cnt =3D=
=3D 1

Once guc_exec_queue_start() restarts work_process_msg, the orphaned
STATIC_MSG_RESUME clears EXEC_QUEUE_STATE_SUSPENDED and re-enables the
queue while suspend_count is still 1.

In preempt-fence LR VMs, xe_vma_userptr_do_inval() unmaps userptr pages
without invalidating GPU PTEs and relies on the queue staying suspended,
so this allows GPU DMA use-after-free against unmapped pages or evicted
VRAM.

If the caller also calls guc_exec_queue_resume() after suspend_wait()
wakes and before guc_exec_queue_start() drains the stale
STATIC_MSG_RESUME, guc_exec_queue_try_add_msg() returns false and trips
xe_gt_assert(guc_to_gt(guc), added) in __guc_exec_queue_resume().

Should guc_exec_queue_stop() also unlink a queued STATIC_MSG_RESUME and
drop its PM reference when suspend_pending is set?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215110925.1149=
926-1-krishnaiah.bommu@intel.com?part=3D1
