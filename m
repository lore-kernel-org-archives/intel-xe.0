Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5E4606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 05:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjWSnH1W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F32810FFD6;
	Wed, 16 Dec 2026 05:51:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5705C10FFD6
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 05:51:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EE794435DF;
 Wed, 16 Dec 2026 05:51:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF46B1F00936;
 Wed, 16 Dec 2026 05:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797400271;
 bh=7fys9XnOoIicxbGzRi05Uel//HFUD591iqD4SFTJDJs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KjWSnH1W236eyfZJ9KMsdZUh01Q0ZoXyqqf8S4vMSqDOlC5qFw2/2ZCjvbhqYhycS
 +b1CkQ2HtDVVkT5qU6saiN1o8SC+gjObCGEcLC1pX2DLEiJiC1RhDqLOJWFef6Hi3K
 NhfggZOjZCu8chLTIiXgGKHTYhMVXMpwm9KoieD0tulSUj406SR2oS2P2F9wl5z/MI
 oQau5LkMin+TtZeo0GiCQJgaK1z3+W9V83XDRLQ/J7ASDUdPEVEpEiOjWZQwrJuOpr
 lfieEst8EEEM2mICUsxT3SKYlyDto6q39svq5g0vR9jWxtZ+epFn0w+pQEOQTHiG02
 D9B6QlssSNPkA==
Message-ID: <sashiko-outbox-272215@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261216054436.1406890-1-krishnaiah.bommu@intel.com>
References: <20261216054436.1406890-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 05:51:11 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: suspend_wait() stalls until timeout on wedge race
- [Medium] drm/xe: hw_engine_group_resume_lr_jobs_func() misses
  reset_status() check
--

commit 22ebfeb4bdee09681da7484759c5b283f20a6448
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

drm/xe/hw_engine_group: Fix resume racing a pending suspend

This commit removes xe_guc_read_stopped() from the suspend wait condition
and instead cancels pending suspend and resume messages in
guc_exec_queue_stop(), while waking suspend waiters when queues are wedged
without a reset.

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..49f963f223b01 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -1442,8 +1444,10 @@ void xe_guc_submit_wedge(struct xe_guc *guc)
>  	if (xe_wedge_mode_is_no_reset(xe)) {
>  		mutex_lock(&guc->submission_state.lock);
>  		xa_for_each(&guc->submission_state.exec_queue_lookup, index, q)
> -			if (xe_exec_queue_get_unless_zero(q))
> +			if (xe_exec_queue_get_unless_zero(q)) {
>  				set_exec_queue_wedged(q);
> +				suspend_wait_wake(q);
> +			}
>  		mutex_unlock(&guc->submission_state.lock);
>  	} else {
>  		/* Forcefully kill any remaining exec queues, signal fences */

[Severity: Medium]
Can waking suspend_wait() here trip the xe_gt_assert(guc_to_gt(guc), added)
in __guc_exec_queue_resume() when a prior STATIC_MSG_RESUME is still queued?

In no-reset wedge mode, guc_exec_queue_stop() does not run to cancel queued
static messages.  If a previous STATIC_MSG_RESUME has not been dequeued by
work_process_msg yet, suspend_wait() returns 0 via exec_queue_wedged(q)
while that message is still linked on sched->msgs:

CPU0 (mode switch / resume_work)    CPU1 (gt_wedge_worker)
hw_engine_group_resume_lr_jobs_func()
  q->ops->resume(q)  // queues STATIC_MSG_RESUME
xe_hw_engine_group_suspend_faulting_lr_jobs()
  q->ops->suspend(q)  // queues STATIC_MSG_SUSPEND
  q->ops->suspend_wait(q)
                                    xe_guc_submit_wedge()
                                      set_exec_queue_wedged(q)
                                      suspend_wait_wake(q)
  suspend_wait() returns 0
  queue_work(group->resume_work)
hw_engine_group_resume_lr_jobs_func()
  q->ops->resume(q)  <-- STATIC_MSG_RESUME still linked, asserts

Unlike the err_resume path in xe_hw_engine_group_suspend_faulting_lr_jobs(),
hw_engine_group_resume_lr_jobs_func() calls q->ops->resume(q) without
checking q->ops->reset_status(q), so guc_exec_queue_try_add_msg() returns
false and hits the assertion (the same happens on an in-place kill via
exec_queue_killed(q)).  Skipping resume when q->ops->reset_status(q) is
true in hw_engine_group_resume_lr_jobs_func() would prevent this.

[ ... ]

> @@ -2590,11 +2594,12 @@ static int guc_exec_queue_wait_suspend_done(struc=
t xe_exec_queue *q, bool blocki
>  	/*
>  	 * A kill does not clear suspend_pending, the queue may still be running
>  	 * on the hardware, so exec_queue_killed() is what ends the wait in that
> -	 * case and the queue is torn down asynchronously.
> +	 * case and the queue is torn down asynchronously. Likewise for a queue
> +	 * wedged without a reset, as no stop follows to complete its suspend.
>  	 */
>  #define WAIT_COND \
> -	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
> -	 xe_guc_read_stopped(guc))
> +	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
> +	 exec_queue_wedged(q))
> =20
>  retry:
>  	if (blocking) {

[Severity: Medium]
Does removing xe_guc_read_stopped(guc) from WAIT_COND cause suspend_wait()
to stall until -ETIME if queue creation races with device wedging?

xe_drm_ioctl() checks xe_wedged(xe) without locking against
xe_wedge_declare().  A concurrent exec queue creation can reach
guc_exec_queue_init() after xe_guc_submit_wedge() releases
guc->submission_state.lock, see stopped set, permanently stop its
scheduler, and publish the queue without EXEC_QUEUE_STATE_WEDGED or
EXEC_QUEUE_STATE_KILLED:

CPU0 (exec_queue_create_ioctl)      CPU1 (gt_wedge_worker)
xe_drm_ioctl()
  !xe_wedged(xe)
                                    xe_wedge_declare()
                                      xe_uc_reset_prepare()  // stopped =3D=
 1
                                    xe_guc_submit_wedge()
                                      lock(submission_state.lock)
                                      ...  // marks existing queues
                                      unlock(submission_state.lock)
guc_exec_queue_init()
  lock(submission_state.lock)
  xe_guc_read_stopped()
    xe_sched_stop(sched)
  publish_guc_id(q)
  unlock(submission_state.lock)
xe_hw_engine_group_add_exec_queue()
  q->ops->suspend(q)
  q->ops->suspend_wait(q)  <-- stalls until -ETIME

Because work_process_msg never runs on the stopped scheduler,
suspend_pending is never cleared and WAIT_COND stays false for the full
timeout while holding group->mode_sem for writing (or blocking
xe->preempt_fence_wq), before returning -ETIME and banning the queue.

The same stall occurs if gt_reset_worker() aborts early on xe_wedged()
during xe_pci_reset_prepare() after xe_gt_reset_async() has already set
stopped, leaving suspend_pending set without running xe_uc_stop().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054436.1406=
890-1-krishnaiah.bommu@intel.com?part=3D1
