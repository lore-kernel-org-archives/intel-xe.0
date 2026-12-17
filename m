Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE216606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 05:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QC/oLTya
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 802DF10E49B;
	Thu, 17 Dec 2026 05:42:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 120D410E39A
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 05:42:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C200445A78;
 Thu, 17 Dec 2026 05:42:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 926161F00936;
 Thu, 17 Dec 2026 05:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797486159;
 bh=JSdBMs68A6MPCrC2wlvb9g2KPf9pOAmzHWtSI0uS4oY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QC/oLTyaILHa5gEBlUoEpF4+FxNMNz+oiWqlCRvHsvWKDTfvF2f4uFL4XDY7aZOBQ
 WRJEI2SAEKiYxh9ti4Nfkmwbf0l51lliNrhW1zBef0quLfZc+jM1/HZYiOPPIwCupb
 lRhOQjJKNAUFjVF4mnUtauPYgiaYExbCpaWja2rRXrF/fnVa6NuRdeYh7KqiQTIjIE
 Aqqa++T6kP913LEiFiTTVk/NEmAPS9NJVFiE+QGdz9ws/nKQp62/b92SVsYhJidcU/
 sHcXyS4qYDJwzKJXmlSgz/QpYGBqQmN+OpYMy1+pbidT7BKJuLHOiqEpSirFfUmtxa
 rgOACre7wuAvg==
Message-ID: <sashiko-outbox-274523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261217053116.1659702-1-krishnaiah.bommu@intel.com>
References: <20261217053116.1659702-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:42:39 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: concurrent reuse of STATIC_MSG_RESUME leaks PM ref
- [Medium] drm/xe: guc_exec_queue_init() races wedge leaving
  suspend_wait() to time out
--

commit fe06080118f4dd8bc020bdeaa8e2ba5a6fb900ae
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

drm/xe/hw_engine_group: Fix resume racing a pending suspend

This commit removes xe_guc_read_stopped() from the suspend wait condition
in favor of cancelling pending SUSPEND and RESUME messages during
guc_exec_queue_stop(). It also wakes and completes suspend waits when a
queue is wedged without a reset, and relaxes the resume message assertion
for killed, banned, or wedged queues.

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..2efc350d3c31b 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -2475,8 +2479,9 @@ static bool __guc_exec_queue_resume(struct xe_exec_=
queue *q)
>  	if (last) {
>  		bool added =3D guc_exec_queue_try_add_msg(q, msg, RESUME);
> =20
> -		/* slot must be free at 1->0 */
> -		xe_gt_assert(guc_to_gt(guc), added);
> +		/* slot must be free at 1->0, unless the queue is torn down */
> +		xe_gt_assert(guc_to_gt(guc), added ||
> +			     exec_queue_killed_or_banned_or_wedged(q));
>  	}
>  	xe_sched_msg_unlock(sched);
> =20

[Severity: Medium]
Can concurrent reuse of static_msgs[STATIC_MSG_RESUME] leak a runtime PM
reference on a wedged queue?

In no-reset wedge mode, xe_guc_submit_wedge() sets EXEC_QUEUE_STATE_WEDGED
and wakes suspend_wait without stopping q->guc->sched. Because WAIT_COND
now returns immediately on exec_queue_wedged(q), a suspend/resume cycle
from xe_hw_engine_group_suspend_faulting_lr_jobs() ->
hw_engine_group_resume_lr_jobs_func() can reach __guc_exec_queue_resume()
while an earlier RESUME message is already dequeued and executing.

xe_sched_get_msg() unlinks msg->link and drops sched->msg_lock before
calling guc_exec_queue_process_msg(), so list_empty(&msg->link) is already
true while msg->opcode is still being read:

CPU0                                CPU1
xe_sched_process_msg_work()
  xe_sched_get_msg()
    list_del_init(&msg->link)
    xe_sched_msg_unlock(sched)
                                    ... -> __guc_exec_queue_resume()
                                      guc_exec_queue_try_add_msg(..., RESUM=
E)
                                        list_empty(&msg->link) =3D=3D true
                                        guc_exec_queue_add_msg()
                                          msg->opcode =3D opcode & OPCODE_M=
ASK;
  guc_exec_queue_process_msg(msg)
    pm_ref =3D !!(msg->opcode & MSG_PM_REF)  <-- reads false, skips put
                                          xe_pm_runtime_get_noresume(xe);
                                          msg->opcode |=3D MSG_PM_REF;

When CPU0 observes MSG_PM_REF cleared, it skips xe_pm_runtime_put(xe) and
permanently leaks a runtime PM reference, preventing the GPU from runtime
suspending. Skipping queueing the RESUME message when
exec_queue_killed_or_banned_or_wedged(q) is true would avoid reusing the
static message slot while an earlier RESUME is still in flight.

[ ... ]

> @@ -2590,11 +2595,12 @@ static int guc_exec_queue_wait_suspend_done(struc=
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
Can removing xe_guc_read_stopped(guc) from WAIT_COND cause a newly created
queue racing with device wedging to stall until the full suspend timeout?

xe_drm_ioctl() checks xe_wedged(xe) only at ioctl entry, so an in-flight
xe_exec_queue_create_ioctl() can reach guc_exec_queue_init() after
xe_wedge_declare() has set guc->submission_state.stopped and
xe_guc_submit_wedge() has finished scanning exec_queue_lookup:

CPU0                                CPU1
xe_drm_ioctl()
  !xe_wedged(xe)
  xe_exec_queue_create_ioctl()
  ...
                                    xe_wedge_declare()
                                      xe_gt_wedge_declare()
                                        guc->submission_state.stopped =3D 1
                                      xe_guc_submit_wedge()
                                        /* scans exec_queue_lookup */
  guc_exec_queue_init()
    xe_guc_read_stopped(guc) =3D=3D 1
    xe_sched_stop(sched)
    publish_guc_id(guc, q)
  xe_hw_engine_group_add_exec_queue()
    q->ops->suspend(q)
    q->ops->suspend_wait(q)         <-- blocks until -ETIME

guc_exec_queue_init() stops the new queue's scheduler without setting
EXEC_QUEUE_STATE_WEDGED or EXEC_QUEUE_STATE_KILLED. Because the scheduler
is permanently stopped and xe_guc_submit_wedge() has already run,
STATIC_MSG_SUSPEND never executes and WAIT_COND never becomes true,
stalling for the full suspend timeout (5s plus preempt_timeout_us and
min_run_period_ms) while holding group->mode_sem for write before failing
with -ETIME and logging a spurious suspend-timeout ban warning.

Checking xe_wedged(xe) under guc->submission_state.lock in
guc_exec_queue_init() to either fail creation or mark the queue wedged
would prevent publishing an un-wedged queue onto a permanently stopped GuC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217053116.1659=
702-1-krishnaiah.bommu@intel.com?part=3D1
