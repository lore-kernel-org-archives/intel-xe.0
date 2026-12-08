Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12099606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 05:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFsuoFg9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCCF410E0D4;
	Tue,  8 Dec 2026 05:53:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C96F10E0D4
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 05:53:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1AA914033B;
 Tue,  8 Dec 2026 05:53:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFE101F0092B;
 Tue,  8 Dec 2026 05:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796709228;
 bh=DtmjI9FxkFyVhiWg+DAY2ZkQEcrPF3PsL+CaXTQtTeA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=JFsuoFg9gzwqa/bGRrpqSYsPcYnnSJSq98wFtwv7OccluDdKy9tHHeUgZZicQr6vx
 aVHpgluj3oYIsmteDk32sv0o5B4wqEP6V5zfnIPzm2L5St1wDdJMX5pPHmv72RB297
 g+imCdNUqGrNRuFVIZSO0KNCwc1GtsYOoUfqOeu5zuoX6Qke3SEBmdIGnUsaWUv4cR
 TBobHD8xLtOMfUQuUhsXaMaxASQP7ywhXcamfKMMuAqPQMJ8d6WxLtEUc5RUrXcr6o
 JoYcKjHHA9DyTxD1NB7sv9s+7/dU1h7YMUHbWX5JByjVXu/qwWSV8PHybtEnT94brs
 lfeoAoPDhYDpw==
Message-ID: <sashiko-outbox-255833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208053933.524316-1-krishnaiah.bommu@intel.com>
References: <20261208053933.524316-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:53:47 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: __guc_exec_queue_resume() skips RESUME when cancelling
  SUSPEND
- [Medium] drm/xe: multi-queue ban race trips suspend_pending assert on
  resume()
--

commit d50d3505eb87386001b1674c4d4c2b4b529b7b4a
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

drm/xe/hw_engine_group: Fix resume racing a pending suspend

This commit waits for pending suspends in
hw_engine_group_resume_lr_jobs_func() using a reset-aware blocking wait
and cancels an unexecuted SUSPEND message in __guc_exec_queue_resume()
instead of queueing a RESUME.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..66bb1aa199c31 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -2473,10 +2475,27 @@ static bool __guc_exec_queue_resume(struct xe_exe=
c_queue *q)
>  	xe_gt_assert(guc_to_gt(guc), ge->suspend_count > 0);
>  	last =3D (--ge->suspend_count =3D=3D 0);
>  	if (last) {
> -		bool added =3D guc_exec_queue_try_add_msg(q, msg, RESUME);
> +		struct xe_sched_msg *smsg =3D ge->static_msgs + STATIC_MSG_SUSPEND;
> =20
> -		/* slot must be free at 1->0 */
> -		xe_gt_assert(guc_to_gt(guc), added);
> +		/*
> +		 * A SUSPEND that never ran, as when a GT reset stopped the
> +		 * scheduler, is cancelled rather than followed by a RESUME: that
> +		 * keeps its slot free for the next suspend and the order intact.
> +		 * The stop marked the queue suspended, so clear that here.
> +		 */
> +		if (!list_empty(&smsg->link)) {
> +			list_del_init(&smsg->link);
> +			if (smsg->opcode & MSG_PM_REF)
> +				xe_pm_runtime_put(guc_to_xe(guc));
> +			WRITE_ONCE(ge->suspend_pending, false);
> +			clear_exec_queue_suspended(q);
> +			suspend_wait_wake(q);
> +		} else {
> +			bool added =3D guc_exec_queue_try_add_msg(q, msg, RESUME);
> +
> +			/* slot must be free at 1->0 */
> +			xe_gt_assert(guc_to_gt(guc), added);
> +		}
>  	}
>  	xe_sched_msg_unlock(sched);

[Severity: High]
Can cancelling smsg here without queueing RESUME leave a registered LR
queue permanently disabled in GuC with jobs stranded in its ring?

The check only tests !list_empty(&smsg->link) without checking whether
an earlier RESUME (msg) is still queued.  During GT reset recovery, a
suspended queue can be registered and have jobs emitted before
work_process_msg runs:

GT reset worker                     resume_wq
guc_exec_queue_stop()
  xe_sched_submission_stop()
  set_exec_queue_suspended(q)
  suspend_fence_signal(q)
...
guc_exec_queue_start()
  xe_sched_resubmit_jobs()
    register_exec_queue(q)
    submit_exec_queue(q)
      exec_queue_suspended() -> skip enable
  xe_sched_submission_start()
                                    hw_engine_group_resume_lr_jobs_func()
                                      suspend_wait_blocking() -> 0
                                      __guc_exec_queue_resume(q)
                                        list_del_init(&smsg->link)
                                        clear_exec_queue_suspended(q)
                                        (no RESUME queued)  <-- job stranded

Because submit_exec_queue() skipped GUC_CONTEXT_ENABLE while the queue
was marked suspended and no RESUME message is queued, nothing enables
the context in GuC.  The same can happen if submit_exec_queue() on
submit_wq concurrently observes exec_queue_suspended(q) before
clear_exec_queue_suspended(q) runs under sched->msg_lock.

Since LR queues use MAX_SCHEDULE_TIMEOUT, TDR never fires and the
stranded jobs hang indefinitely.  Should smsg only be cancelled without
queueing RESUME when an earlier RESUME is actually queued?

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_hw_engine_group.c b/drivers/gpu/drm/xe=
/xe_hw_engine_group.c
> index 418ff427ae308..fdbbd80a16e0f 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine_group.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine_group.c
> @@ -44,6 +44,13 @@ hw_engine_group_resume_lr_jobs_func(struct work_struct=
 *w)
>  		if (!READ_ONCE(q->lr.suspended))
>  			continue;
> =20
> +		/*
> +		 * resume() needs the suspend to have completed. A failed wait
> +		 * bans the queue, which resume() tolerates, so ignore the result
> +		 * and always resume to keep the suspend counts balanced.
> +		 */
> +		q->ops->suspend_wait_blocking(q);
> +
>  		WRITE_ONCE(q->lr.suspended, false);
>  		q->ops->resume(q);
>  	}

[Severity: Medium]
Can a multi-queue secondary queue still trip the suspend_pending assert
in __guc_exec_queue_resume() if suspend_wait_blocking() times out?

On timeout, set_exec_queue_group_banned(q) bans primary directly and
walks group->list under group->list_lock, but does not ban q directly.
Concurrently, TDR can move secondaries off group->list onto a local tmp
list while stopping their schedulers:

TDR                                 resume_wq
xe_guc_exec_queue_group_stop()
  lock(&group->list_lock)
  list_move_tail(q, &tmp)
  unlock(&group->list_lock)
  xe_sched_submission_stop(...)
                                    hw_engine_group_resume_lr_jobs_func()
                                      suspend_wait_blocking(q) -> -ETIME
                                        set_exec_queue_group_banned(q)
                                          lock(&group->list_lock)
                                          (q not on group->list)
                                          unlock(&group->list_lock)
                                      q->ops->resume(q)
                                        __guc_exec_queue_resume(q)
                                          xe_gt_assert(...)  <-- WARN

When xe_guc_exec_queue_group_stop() later sees group->banned, it only
triggers cleanup without setting EXEC_QUEUE_STATE_BANNED on the detached
secondaries.  Ignoring -ETIME here then calls __guc_exec_queue_resume()
with suspend_pending still set on an unbanned queue, tripping the assert.

Calling set_exec_queue_banned(q) directly in
set_exec_queue_group_banned() (and banning detached secondaries when
group->banned is seen in xe_guc_exec_queue_group_stop()) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208053933.5243=
16-1-krishnaiah.bommu@intel.com?part=3D1
