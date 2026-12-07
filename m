Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DE8606A69D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 12:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmshyVT9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3067D10F317;
	Mon,  7 Dec 2026 12:35:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E6C010F32E
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 12:35:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EBECA62058;
 Mon,  7 Dec 2026 12:35:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9387F1F00A2E;
 Mon,  7 Dec 2026 12:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796646904;
 bh=jSC7vkewFsZQIwotoy3LLzNyMiAjqYjhJVgAvPsjTFo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jmshyVT9qyhhXzFoXLtDrxjXKU0yCIe8fh21iltc1NZ6KWmCdHvOoQWZ5lbn4Kqp5
 /R0+2KDbj+gxcf9Z9/E24RM21iTOlPLD/R+mcz9PtCtBdMyXtbQATpiFgAevFRREu6
 Pya0fVcNx3ZxF0Tgz/eQM3t9wsHu1vF98i5B53k0XsvvSwbOQkN69mWuuAnP35EeT8
 2SDvhTaK4zj0qzu4KdXUjtbtnP4HSmKWf5RE8yQN+LLmkpXUwps+ZqLsO58elmCPv+
 Olc8OIXUvyN/LkISOxgRdqxsfiGeAPefi4Z0n+8H2ufQS3VIHRKcfxKnOA1WOXlP3l
 xwvmOhoHxtbjg==
Message-ID: <sashiko-outbox-254027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207121407.412923-1-krishnaiah.bommu@intel.com>
References: <20261207121407.412923-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:35:04 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/xe: premature wedged exit in
  guc_exec_queue_wait_suspend_unstopped()
- [Medium] drm/xe: unconditional resume() in hw_engine_group can trip
  RESUME slot assert
- [Medium] drm/xe: serial per-queue 30s and banned waits under mode_sem
  cause O(N) stalls
- [Low] drm/xe: wrong slice cap in
  guc_exec_queue_wait_suspend_unstopped()
- [Low] drm/xe: stale bare-metal comment on
  guc_exec_queue_suspend_wait_blocking()
--

commit c37c6016c612859cdaa05eb193785637c0025d21
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

drm/xe/hw_engine_group: Fix resume racing a pending suspend

This commit waits for pending suspends with suspend_wait_blocking() in
hw_engine_group_resume_lr_jobs_func() before resuming each queue, and
changes suspend_wait_blocking() to sit out a stopped GuC during GT resets
instead of returning immediately.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..829cdeb7d6b5e 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -2557,11 +2557,61 @@ static void guc_exec_queue_suspend_timeout_ban(st=
ruct xe_exec_queue *q)
>  	}
>  }
> =20
> +/*
> + * A kill does not clear suspend_pending, the queue may still be running=
 on the
> + * hardware, so exec_queue_killed() is what ends the wait in that case a=
nd the
> + * queue is torn down asynchronously.
> + */
> +#define WAIT_DONE \
> +	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q))
> +#define WAIT_COND (WAIT_DONE || xe_guc_read_stopped(guc))
> +
> +/* Longest a blocking suspend wait sits out a stopped GuC before giving =
up. */
> +#define GUC_SUSPEND_STOPPED_MAX	(HZ * 30)
> +
> +/*
> + * Blocking wait that rides out GT resets. A SUSPEND queued while GuC su=
bmission
> + * is stopped cannot run, so a stop must not count as completion, and th=
e time
> + * spent stopped is not charged against @timeout. Returns early when the=
 device
> + * is wedged, or 0 if the GuC stays stopped for GUC_SUSPEND_STOPPED_MAX.
> + */
> +static long guc_exec_queue_wait_suspend_unstopped(struct xe_exec_queue *=
q,
> +						  long timeout)
> +{
> +	struct xe_guc *guc =3D exec_queue_to_guc(q);
> +	struct xe_device *xe =3D guc_to_xe(guc);
> +	wait_queue_head_t *wq =3D IS_SRIOV_VF(xe) ? &guc->ct.wq : &q->guc->susp=
end_wait;
> +	long stopped_left =3D GUC_SUSPEND_STOPPED_MAX;
> +	long slice, ret;
> +
> +	while (timeout > 0) {
> +		bool stopped =3D xe_guc_read_stopped(guc);
> +
> +		if (stopped && xe_wedged(xe))
> +			return 1;

[Severity: Medium]
Can returning 1 here still trip the !ge->suspend_pending assertion in
__guc_exec_queue_resume()?

guc_exec_queue_wait_suspend_done() treats a positive return as success and
skips banning q.  However, xe_wedge_declare() sets xe_wedged(xe) and stops
GuC submission synchronously, while per-queue wedging is deferred to
gt->wedge.worker:

CPU0                                  CPU1
xe_wedge_declare()
  xe_wedge_get(xe)
  xe_gt_wedge_declare()
    xe_uc_reset_prepare()
      stopped =3D 1
    queue_work(..., &gt->wedge.worker)
                                      hw_engine_group_resume_lr_jobs_func()
                                        suspend_wait_blocking(q)
                                          stopped && xe_wedged(xe) -> 1
                                        q->ops->resume(q)
                                          __guc_exec_queue_resume()
                                            <-- !suspend_pending assert

In this window q still has suspend_pending set and is not yet marked
killed, banned, or wedged, so __guc_exec_queue_resume() trips its
assertion and queues STATIC_MSG_RESUME while STATIC_MSG_SUSPEND is still
pending.

Returning 0 here (so q gets banned) or waiting until
exec_queue_killed_or_banned_or_wedged(q) holds would avoid violating the
resume precondition.

> +		if (stopped && stopped_left <=3D 0)
> +			return 0;
> +
> +		slice =3D min_t(long, timeout, HZ / 4);
> +		ret =3D wait_event_timeout(*wq, WAIT_DONE, slice);
> +		if (ret)
> +			return ret;
> +
> +		if (stopped)
> +			stopped_left -=3D slice;
> +		else
> +			timeout -=3D slice;
> +	}

[Severity: Low]
Should slice be capped against stopped_left when stopped is true instead
of timeout?

If timeout has been decremented down to a small remainder (as little as 1
jiffy) right before a GT reset sets stopped, timeout stops decrementing
and every iteration sleeps for only that remainder until stopped_left
expires, causing up to 1 kHz polling for 30 seconds.

When stopped_left is smaller than slice, this also overshoots
GUC_SUSPEND_STOPPED_MAX.  Using
min_t(long, stopped ? stopped_left : timeout, HZ / 4) avoids both.

[ ... ]

> @@ -2675,7 +2713,8 @@ static int guc_exec_queue_suspend_wait(struct xe_ex=
ec_queue *q)
>   * process (e.g. cleanup/undo paths). An interruptible wait could return
>   * -ERESTARTSYS if the calling task is signalled, leaving that queue sus=
pended
>   * forever (cross-process DoS). VF recovery is deliberately not handled =
(no
> - * -EAGAIN) since a blocking caller cannot retry.
> + * -EAGAIN) since a blocking caller cannot retry. On bare metal it also =
keeps
> + * waiting while the GuC is stopped, as the suspend has not run yet.
>   */
>  static int guc_exec_queue_suspend_wait_blocking(struct xe_exec_queue *q)

[Severity: Low]
The "On bare metal" qualifier here is stale:
guc_exec_queue_wait_suspend_done() calls
guc_exec_queue_wait_suspend_unstopped() for both bare metal and SR-IOV
VFs, matching the kernel-doc in xe_exec_queue_types.h.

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

[Severity: Medium]
Can calling suspend_wait_blocking() serially for every queue under
group->mode_sem stall unrelated tasks past the hung-task timeout?

All queues in group->exec_queue_list share one GT and struct xe_guc, yet
each call gets its own 30-second GUC_SUSPEND_STOPPED_MAX budget and both
this loop and the err_resume loop in
xe_hw_engine_group_suspend_faulting_lr_jobs() keep looping after -ETIME.

With as few as 5 suspended queues on a stuck-stopped GuC, mode_sem stays
held for over 120 seconds, blocking uninterruptible
down_write(&group->mode_sem) in xe_hw_engine_group_del_exec_queue() during
xe_file_close().

In addition, WAIT_DONE does not check exec_queue_banned(q) while
guc_exec_queue_suspend_timeout_ban() leaves suspend_pending set, so if a
multi-queue primary times out here, every secondary in the group sleeps
for another full timeout on the same already-banned primary.

> +
>  		WRITE_ONCE(q->lr.suspended, false);
>  		q->ops->resume(q);
>  	}

[Severity: Medium]
Can this unconditional resume() trip the xe_gt_assert(guc_to_gt(guc),
added) assertion in __guc_exec_queue_resume()?

Although __guc_exec_queue_resume() allows suspend_pending on a killed,
banned, or wedged queue, on the 1->0 suspend_count transition it still
calls guc_exec_queue_try_add_msg() for STATIC_MSG_RESUME and asserts that
the slot was free.

Because xe_sched_submission_stop() cancels work_process_msg without
draining sched->msgs, a prior resume can leave STATIC_MSG_RESUME linked
when a later mode switch queues STATIC_MSG_SUSPEND behind it.

If guc_exec_queue_stop() clears suspend_pending while the scheduler is
stopped (or the 30s timeout bans q without restarting sched),
suspend_wait_blocking() returns with STATIC_MSG_RESUME still on
sched->msgs.

Calling q->ops->resume(q) then hits guc_exec_queue_try_add_msg() =3D=3D fal=
se
and trips the assertion; on a healthy queue it also drops the new RESUME
so STATIC_MSG_SUSPEND executes last after GT restart, leaving the queue
suspended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207121407.4129=
23-1-krishnaiah.bommu@intel.com?part=3D1
