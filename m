Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1A7606A32D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S40V3JLy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C502B10E535;
	Mon, 14 Dec 2026 11:53:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09C9910E535
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:53:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AC4D340F87;
 Mon, 14 Dec 2026 11:53:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E5A41F00936;
 Mon, 14 Dec 2026 11:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797249231;
 bh=Erx8rb4cHPCVlhTby28n61N4E4THTkw1VaursOrBXDs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=S40V3JLynIw8OBc0dj19H7txtQE4qkHRxZ2FEu1FAo/B4oG67wDArFSR+lukkXP/t
 vbNz0qRKU929cVYlp4q+9zOTSkOKb0ajCvno+T2wLYitWkIg6WcMjLvlIyeHRAJ2vO
 jDR0RpMMqffWA+UKB0+TvzvzUDjNo/3ZTMwiz7dAAnbn8skQz8Hd5OJKfXqy2LrTBV
 bwAJ2H3EjFxJWwqwyXVx4+guOaA+0varMsRnHrnC6xsFJkISXr/cxAb+28ET8NJhTz
 kwq4wBC7LCsqYPx2b0zWjTRAWFMMxWrh95JFhbj8ka8MUqaiaTblFm+8A+qRKs9U88
 /wWigtT1mp8zw==
Message-ID: <sashiko-outbox-268489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/xe/guc: Don't end a suspend wait while a GT
 reset is pending
To: "Shuicheng Lin" <shuicheng.lin@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <28e5cbd0346ec8a0ea2f844e3f331aa7349302c5.1797239233.git.shuicheng.lin@intel.com>
References: <cover.1797239233.git.shuicheng.lin@intel.com>
 <28e5cbd0346ec8a0ea2f844e3f331aa7349302c5.1797239233.git.shuicheng.lin@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:53:51 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/xe/guc: busy-spin livelock in
  guc_exec_queue_wait_suspend_done() on VF
- [Medium] drm/xe: wedged error path in xe_exec_queue_create_ioctl()
  leaks queue
- [Medium] drm/xe/guc: per-queue and duplicate wake_up_all() on ct.wq
  under locks
- [Medium] drm/xe/guc: reset_budget fallthrough doubles suspend wait
  timeout
--

commit 7fbe07d1488a7c6baf821f7cd61c18b50060a6f7
Author: Shuicheng Lin <shuicheng.lin@intel.com>

drm/xe/guc: Don't end a suspend wait while a GT reset is pending

This commit drops xe_guc_read_stopped() from the suspend wait condition in
guc_exec_queue_wait_suspend_done(), waits for an in-flight GT reset to
restart submission within a bounded budget, and rejects user exec queue
creation if the device is wedged after publishing the queue.

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358

> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_e=
xec_queue.c
> index b1a8ef66ea474..d222342acb8dd 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c

[ ... ]

> @@ -1483,6 +1484,19 @@ int xe_exec_queue_create_ioctl(struct drm_device *=
dev, void *data,
>  		if (IS_ERR(q))
>  			return PTR_ERR(q);
> =20
> +		/*
> +		 * The device may have been wedged after xe_drm_ioctl() checked,
> +		 * but before the queue was published to the GuC backend, which
> +		 * then neither wedged nor killed it. Its submission would never
> +		 * restart, so a suspend of it would only end at the timeout.
> +		 * Wedging takes the wedge reference before it walks the queues,
> +		 * so checking after the queue was published is enough.
> +		 */
> +		if (xe_wedged(xe)) {
> +			err =3D -ECANCELED;
> +			goto put_exec_queue;
> +		}
> +
>  		if (xe_exec_queue_is_multi_queue_secondary(q)) {
>  			err =3D xe_exec_queue_group_add(xe, q);
>  			if (XE_IOCTL_DBG(xe, err))

[Severity: Medium]
Does this wedged error path leak the exec queue and its runtime PM
reference?

CPU0                              CPU1
xe_exec_queue_create_ioctl()      xe_wedge_declare()
  ...                               xe_wedge_get(xe)
                                    xe_gt_wedge_declare()
                                      stopped =3D 1
                                    xe_guc_submit_wedge()
  guc_exec_queue_init()
    xe_sched_stop(sched)
    publish_guc_id(guc, q)
  if (xe_wedged(xe))
    xe_exec_queue_put(q)
      guc_exec_queue_destroy(q)
        add STATIC_MSG_CLEANUP    <-- stranded on stopped sched

guc_exec_queue_add_msg() takes a runtime PM reference and appends
STATIC_MSG_CLEANUP, but xe_sched_process_msg_queue() skips queueing
work_process_msg while the scheduler is stopped.  With xe_guc_submit_wedge()
already done (or in no-reset wedge mode), nothing restarts the scheduler,
stranding the queue, its LRC BOs, VM reference, and runtime PM reference
until driver unbind.

Checking xe_wedged(xe) under guc->submission_state.lock in
guc_exec_queue_init() before publish_guc_id() would unwind synchronously
without stranding STATIC_MSG_CLEANUP.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index b2188eebe5237..071a668d8821e 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -1993,22 +2000,50 @@ static void suspend_wait_wake(struct xe_exec_queu=
e *q)
>  	 * prevents the VF migration worker from being starved during
>  	 * scheduling.
>  	 */
> -	if (IS_SRIOV_VF(xe))
> +	if (IS_SRIOV_VF(guc_to_xe(guc)))
>  		wake_up_all(&guc->ct.wq);
>  	else
>  		wake_up(&q->guc->suspend_wait);
>  }
> =20
> -static void __suspend_fence_signal(struct xe_exec_queue *q)
> +/*
> + * Wake @q's suspend waiters, also those waiting for a GT reset in
> + * guc_wait_reset_restart(). Callers completing the suspends of all queu=
es
> + * use suspend_wait_wake_queue() instead, and wake ct.wq once at the end.
> + */
> +static void suspend_wait_wake(struct xe_exec_queue *q)
> +{
> +	struct xe_guc *guc =3D exec_queue_to_guc(q);
> +
> +	suspend_wait_wake_queue(q);
> +	if (IS_SRIOV_VF(guc_to_xe(guc)))
> +		return;
> +
> +	/*
> +	 * A waiter may be waiting on ct.wq for a GT reset to complete. Order
> +	 * the caller's update of the queue state before the read of stopped,
> +	 * pairs with the barrier in prepare_to_wait_event() after
> +	 * guc_wait_reset_restart() has seen stopped set. If stopped reads as
> +	 * clear here, xe_guc_submit_start() has cleared it and woken ct.wq.
> +	 */
> +	smp_mb();
> +	if (xe_guc_read_stopped(guc))
> +		wake_up_all(&guc->ct.wq);
> +}

[Severity: Medium]
Can these helpers still cause per-queue wake_up_all(&guc->ct.wq) storms
under locks?

xe_guc_submit_pause_abort() runs while submission_state.stopped is set
(e.g. from xe_guc_submit_wedge()) and calls guc_exec_queue_kill() ->
suspend_wait_wake() for every queue under guc->submission_state.lock.  With
the new stopped check, that broadcasts wake_up_all(&guc->ct.wq) once per
queue while holding the mutex, repeatedly waking all ct.wq waiters such as
GuC CT retry_failure().

On an SR-IOV VF, suspend_wait_wake_queue() also still calls
wake_up_all(&guc->ct.wq), so guc_exec_queue_stop() broadcasts per suspended
queue under guc->submission_state.lock and sched->msg_lock right before
xe_guc_submit_stop() wakes ct.wq again after unlocking.

Similarly, handle_sched_done() passes wake_all =3D true to
suspend_fence_signal() under sched->msg_lock, broadcasting to guc->ct.wq
right before its own unconditional wake_up_all(&guc->ct.wq) after unlocking.

Deferring the ct.wq wakeup in xe_guc_submit_pause_abort() until after
unlocking, skipping ct.wq in suspend_wait_wake_queue() when the caller wakes
it once, and passing wake_all =3D false in handle_sched_done() would avoid =
all
three.

[ ... ]

> @@ -2605,14 +2697,42 @@ static int guc_exec_queue_wait_suspend_done(struc=
t xe_exec_queue *q, bool blocki
>  	if (q->vm)
>  		timeout +=3D msecs_to_jiffies(q->vm->preempt.min_run_period_ms);
> =20
> +	/*
> +	 * A GT reset is expected to take far less than the suspend timeout,
> +	 * also on SR-IOV PF, so give waiting for resets the same budget as the
> +	 * suspend itself.
> +	 */
> +	reset_budget =3D timeout;
> +
>  	/*
>  	 * A kill does not clear suspend_pending, the queue may still be running
>  	 * on the hardware, so exec_queue_killed() is what ends the wait in that
> -	 * case and the queue is torn down asynchronously.
> +	 * case and the queue is torn down asynchronously. Likewise for a queue
> +	 * wedged without a reset, which is kept as is for debugging.
> +	 *
> +	 * Don't end the wait just because submission is stopped: that is set
> +	 * as soon as a GT reset is queued, before guc_exec_queue_stop()
> +	 * completes the pending suspends, and a suspend issued after the stop
> +	 * only completes once submission restarts and its SUSPEND message is
> +	 * processed.
>  	 */
>  #define WAIT_COND \
>  	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
> -	 xe_guc_read_stopped(guc))
> +	 exec_queue_wedged(q))
> +
> +	/*
> +	 * A suspend issued while a GT reset is in flight completes only once
> +	 * the reset has restarted submission, so wait for that first: time
> +	 * spent in the reset is not GuC failing to respond, and must not ban
> +	 * the queue. A suspend issued before the reset is completed by its walk
> +	 * of the queues. Bound the time spent waiting for resets, should a
> +	 * reset get stuck, possibly on something the caller holds up.
> +	 */
> +	if (!WAIT_COND) {
> +		ret =3D guc_wait_reset_restart(q, blocking, &reset_budget);
> +		if (ret < 0)
> +			return ret;
> +	}
> =20
>  retry:

[Severity: Medium]
Does falling through to retry: double the suspend wait timeout when a GT
reset is stuck?

If a GT reset does not finish within reset_budget, guc_wait_reset_restart()
sets reset_budget to 0 and returns 0.  Execution then enters retry: and
sleeps a second full timeout even though xe_guc_read_stopped(guc) is still
set and the stopped scheduler cannot process the suspend.  Across multiple
queues in xe_hw_engine_group_suspend_faulting_lr_jobs() (holding
down_write(&group->mode_sem)) or preempt_fence_work_func(), this doubles the
stall to 2 * timeout per queue.

Returning -ETIME right after guc_wait_reset_restart() when !reset_budget &&
!WAIT_COND && xe_guc_read_stopped(guc) would avoid the redundant second
wait.

[ ... ]

> @@ -2632,11 +2752,36 @@ static int guc_exec_queue_wait_suspend_done(struc=
t xe_exec_queue *q, bool blocki
>  	if (!blocking && vf_recovery(guc) && !xe_wedged(xe))
>  		return -EAGAIN;
> =20
> -	if (!ret)
> +	if (!ret) {
> +		/* Completed right at the timeout, not a timeout */
> +		if (WAIT_COND)
> +			goto retry;
> +
> +		/*
> +		 * Likewise if a GT reset started while waiting: wait for it and
> +		 * restart the timeout. Submission is stopped slightly before the
> +		 * reset worker is queued, so allow one more timeout if it is
> +		 * stopped with no reset to wait for yet, after which a reset
> +		 * queued meanwhile is waited for, but no more: it may be left
> +		 * stopped for good, e.g. after a failed resume. Not if the
> +		 * device is wedged, as then no reset will follow, nor once the
> +		 * budget was used up waiting for a reset.
> +		 */
> +		ret =3D guc_wait_reset_restart(q, blocking, &reset_budget);
> +		if (ret < 0)
> +			return ret;
> +		if (ret)
> +			goto retry;
> +		if (xe_guc_read_stopped(guc) && !stopped_retry &&
> +		    reset_budget > 0 && !xe_wedged(xe)) {
> +			stopped_retry =3D true;
> +			goto retry;
> +		}
>  		return -ETIME;
> -	else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
> +	} else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND) {
>  		/* Corner case on RESFIX DONE where vf_recovery() changes */
>  		goto retry;
> +	}

[Severity: High]
Can a non-blocking suspend wait on an SR-IOV VF busy-spin forever here when
the device is wedged during VF recovery?

If one GT fails vf_post_migration_recovery() and calls xe_wedge_declare()
while another GT is still running vf_post_migration_recovery() on its
gt->ordered_wq, both xe_wedged(xe) and vf_recovery(guc) are true while
gt->wedge.worker is queued behind migration.worker.  Because WAIT_COND no
longer checks xe_guc_read_stopped(guc), WAIT_COND stays false until
wedge.worker runs.

In retry:, wait_event_interruptible_timeout(guc->ct.wq, WAIT_COND ||
vf_recovery(guc), timeout) sees vf_recovery(guc) true and returns timeout
immediately without sleeping or checking signals.  The !xe_wedged(xe) check
suppresses returning -EAGAIN, and the else if branch jumps straight back to
retry: in a tight loop, causing CPU soft lockups and starving gt->ordered_wq
on single-vCPU guests.

Gating vf_recovery(guc) with !xe_wedged(xe) in the wait condition would let
the task sleep until wedge.worker kills the queue or the timeout expires.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797239233.gi=
t.shuicheng.lin@intel.com?part=3D3
