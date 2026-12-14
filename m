Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D9E606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DN0HLCsm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D8CB10E108;
	Mon, 14 Dec 2026 08:06:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA06510E108
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:06:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 85552434A3;
 Mon, 14 Dec 2026 08:06:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 549201F00936;
 Mon, 14 Dec 2026 08:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797235604;
 bh=qR6JlAl9z752z+KEsauBjLEnskI+yElYWx3Dj+pTxq8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=DN0HLCsmTnPnkuSgX6UrHs00WnOrkZNwhfUIFz4pTzm3gHDsmv0tqKUFZo2XeKJe+
 mxwwvVZg3o3kgh6E/Z7+YUdguMlJreFZ4b9nFSpSzue/Ua1kJU2PQikcsldoAoaKKL
 9yaPls7l7SClAciPUyJJjjC/y2+wGXXx0bzXkl0ABbppGwYWcuIWusfY/PkAF3FXzV
 aXqwRWFsirHMFI/jaIfvg7h6o78tiRbuM/3KRVBtxujDC56OEiS4dIp0Ar89aqu9nu
 kY4jX9VsG7Icq8nUIHQ7LUQ1WiKLbPwYffyBbphpRxGPqcmxgDuhDGpb8/l5GNv1P4
 NWBnmBMvpdqIQ==
Message-ID: <sashiko-outbox-268059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/xe/guc: Don't end a suspend wait while a GT
 reset is pending
To: "Shuicheng Lin" <shuicheng.lin@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <572871c7c8a8bc9a56d97677b839ea8c4b08e698.1797228394.git.shuicheng.lin@intel.com>
References: <cover.1797228394.git.shuicheng.lin@intel.com>
 <572871c7c8a8bc9a56d97677b839ea8c4b08e698.1797228394.git.shuicheng.lin@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:06:43 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe/guc: guc_exec_queue_init() races with wedging,
  stalling suspend_wait()
- [Medium] drm/xe/guc: unguarded stopped_retry and budget fallthrough
  amplify stalls
- [Medium] drm/xe/guc: per-queue wake_up_all() thundering herd on ct.wq
  while stopped
--

commit ca703434d94d15d0f99f5796892eec18ba8f0165
Author: Shuicheng Lin <shuicheng.lin@intel.com>

drm/xe/guc: Don't end a suspend wait while a GT reset is pending

This patch removes xe_guc_read_stopped() from the suspend wait condition in
guc_exec_queue_wait_suspend_done() and instead waits up to a bounded budget
for an in-flight GT reset to restart submission.  It also wakes ct.wq from
suspend_wait_wake() when submission is stopped, wakes waiters when a queue
is wedged without a reset, and skips already-reset queues during hw engine
group err_resume cleanup.

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index b384948d842ff..3df84cdaf4f82 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -1993,10 +1998,23 @@ static void suspend_wait_wake(struct xe_exec_queu=
e *q)
>  	 * prevents the VF migration worker from being starved during
>  	 * scheduling.
>  	 */
> -	if (IS_SRIOV_VF(xe))
> +	if (IS_SRIOV_VF(xe)) {
> +		wake_up_all(&guc->ct.wq);
> +		return;
> +	}
> +
> +	wake_up(&q->guc->suspend_wait);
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
>  		wake_up_all(&guc->ct.wq);
> -	else
> -		wake_up(&q->guc->suspend_wait);
>  }

[Severity: Medium]
Can calling wake_up_all(&guc->ct.wq) per queue here cause a thundering herd
during GT resets and wedging?

In xe_guc_submit_stop(), guc_exec_queue_stop() invokes suspend_wait_wake()
for every suspended queue while holding both guc->submission_state.lock and
sched->msg_lock, with stopped set.  Each call wakes all remaining
guc_wait_reset_restart() and xe_guc_submit_reset_wait() waiters on ct.wq,
creating O(K * (K + M)) wakeups and spinlock contention on guc->ct.wq.lock.

xe_guc_submit_wedge() similarly calls suspend_wait_wake() on every slot in
exec_queue_lookup (including non-suspended queues and parallel-queue
duplicates) under guc->submission_state.lock, and handle_sched_done()
follows suspend_fence_signal() with a second unconditional
wake_up_all(&guc->ct.wq).  A single wake_up_all(&guc->ct.wq) after the
xa_for_each loops and outside the locks, as xe_guc_submit_start() does,
would avoid this.

[ ... ]

> @@ -2605,14 +2679,42 @@ static int guc_exec_queue_wait_suspend_done(struc=
t xe_exec_queue *q, bool blocki

[ ... ]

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

[Severity: Medium]
Can removing xe_guc_read_stopped(guc) from WAIT_COND stall suspend_wait()
on a queue published concurrently with device wedging?

xe_drm_ioctl() checks xe_wedged(xe) unlocked at entry, so queue creation
can race with xe_wedge_declare():

CPU0                              CPU1
xe_drm_ioctl()
  xe_wedged(xe) -> false
  guc_exec_queue_init()
    alloc_guc_id()
                                  xe_wedge_declare()
                                    xe_uc_reset_prepare() (stopped =3D 1)
                                    xe_guc_submit_wedge()
                                      lock(&submission_state.lock)
                                      xa_for_each() (skips NULL slot)
                                      unlock(&submission_state.lock)
    lock(&submission_state.lock)
    xe_sched_stop(sched)
    publish_guc_id(guc, q)        <-- neither wedged nor killed
    unlock(&submission_state.lock)
  xe_hw_engine_group_add_exec_queue()
    q->ops->suspend(q)
    q->ops->suspend_wait(q)       <-- stalls until timeout

Because submission will never restart on a wedged device, q's scheduler
stays stopped permanently and WAIT_COND remains false.  The wait then
stalls for two full suspend timeouts under down_write(&group->mode_sem)
before returning -ETIME and logging a spurious ban warning.  Checking
xe_wedged(xe) under guc->submission_state.lock in guc_exec_queue_init()
and marking the queue wedged/killed (or failing init) would close this
race.

[ ... ]

> @@ -2632,11 +2734,33 @@ static int guc_exec_queue_wait_suspend_done(struc=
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
> +		 * stopped with no reset to wait for yet, but no more: it may be
> +		 * left stopped for good, e.g. after a failed resume.
> +		 */
> +		ret =3D guc_wait_reset_restart(q, blocking, &reset_budget);
> +		if (ret < 0)
> +			return ret;
> +		if (ret)
> +			goto retry;
> +		if (xe_guc_read_stopped(guc) && !stopped_retry &&
> +		    !xe_gt_reset_in_flight(guc_to_gt(guc))) {
> +			stopped_retry =3D true;
> +			goto retry;
> +		}
>  		return -ETIME;
> -	else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
> +	} else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND) {
>  		/* Corner case on RESFIX DONE where vf_recovery() changes */
>  		goto retry;
> +	}

[Severity: Medium]
Should the stopped_retry fallback check !xe_wedged(xe) and whether
reset_budget has already been exhausted?

Unlike guc_wait_reset_restart(), this check omits !xe_wedged(xe).  Since
xe_gt_wedge_declare() and xe_uc_flr_prepare() set stopped without queuing
gt->reset.worker, a timed-out waiter unconditionally sleeps a second full
timeout even though no GT reset can start.

Separately, when the initial guc_wait_reset_restart() exhausts
reset_budget on a stuck reset and returns 0, execution falls directly into
retry: and sleeps another full timeout while submission is still stopped
(and a third if gt->reset.worker exits with stopped still set).  In
xe_hw_engine_group_suspend_faulting_lr_jobs() err_resume, where N queues
are waited on sequentially via uninterruptible suspend_wait_blocking()
under down_write(&group->mode_sem), this 2x-3x amplification per queue can
accumulate into long uninterruptible stalls and hung-task warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797228394.gi=
t.shuicheng.lin@intel.com?part=3D3
