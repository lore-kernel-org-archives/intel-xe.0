Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C9B606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 13:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGQnW5Vr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D61EF10F39F;
	Mon,  7 Dec 2026 13:48:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E377310F37B
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 13:48:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0A95A6212C;
 Mon,  7 Dec 2026 13:48:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A583D1F0093B;
 Mon,  7 Dec 2026 13:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796651301;
 bh=9ptphckCunLJ9gROxKEzRquGuTGGHOxcGF/4iRjFfuM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=iGQnW5Vrpqe/GVgFMWHe5hARdEpKCpjPGXFc8kYPsaz26fur4Ipb5HVMkR5CbjT9T
 cuXFv4HbuLrmFu+SS5NBPMK34t/84Y79i/2+6Lj37J98/0G1oSg1XSfXE6444qS2qN
 6NqfYLIwFUGsnJKObRrI0UgmvvmYRO2O3EF0VUcsddQXenQ2rlihc5uvsh1kJn0I4k
 IP9lcI23e27qrFboeBmSx9toff5QjqEiYDvwEVgcWfV2kGFoBOSWHAgsr4TggT+2M5
 D10vkMvZFCF1pkV9S/UbXHtsLuoO+4dNKyKZO6OS47wD0lwDZgH8RjDyUvALsQN4CV
 Ip6wt7pY6JAMA==
Message-ID: <sashiko-outbox-254171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261207131740.449202-1-krishnaiah.bommu@intel.com>
References: <20261207131740.449202-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:48:21 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/xe: double jiffies read in
  guc_exec_queue_wait_suspend_unstopped()
- [Medium] drm/xe: missing read barrier before stopped_since load in
  suspend wait
- [Medium] drm/xe: TOCTOU race updating stopped_since in
  guc_submit_reset_prepare()
- [Medium] drm/xe: premature timeout ban in
  guc_exec_queue_wait_suspend_unstopped()
- [Medium] drm/xe: unconditional resume() trips RESUME slot assert and
  inverts msg order
- [Low] drm/xe: WAIT_DONE_BLOCKING macro not undefined after WAIT_DONE
--

commit 0ad6407c58ce2e2241218b090676abcc6ee916f7
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

drm/xe/hw_engine_group: Fix resume racing a pending suspend

This commit drains pending suspends in hw_engine_group_resume_lr_jobs_func()
with suspend_wait_blocking() before resuming each queue, and updates the
blocking wait in the GuC backend to sit out GT resets up to a shared 30s
limit rather than returning early while GuC submission is stopped.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..d3527946bd184 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -2557,11 +2557,72 @@ static void guc_exec_queue_suspend_timeout_ban(st=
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
> +/*
> + * A banned or wedged queue is being torn down and resume() tolerates it=
 with a
> + * pending suspend, so the blocking wait need not sit on it either.
> + */
> +#define WAIT_DONE_BLOCKING \
> +	(WAIT_DONE || exec_queue_banned(q) || exec_queue_wedged(q))
> +
> +/* Longest a blocking suspend wait sits out a GuC stopped for a reset. */
> +#define GUC_SUSPEND_STOPPED_MAX	(HZ * 30)

[ ... ]

> +static long guc_exec_queue_wait_suspend_unstopped(struct xe_exec_queue *=
q,
> +						  long timeout)
> +{
> +	struct xe_guc *guc =3D exec_queue_to_guc(q);
> +	struct xe_device *xe =3D guc_to_xe(guc);
> +	wait_queue_head_t *wq =3D IS_SRIOV_VF(xe) ? &guc->ct.wq : &q->guc->susp=
end_wait;
> +	long slice, ret;
> +
> +	while (timeout > 0) {
> +		bool stopped =3D xe_guc_read_stopped(guc);
> +
> +		slice =3D min_t(long, timeout, HZ / 4);
> +		if (stopped) {
> +			unsigned long deadline =3D
> +				READ_ONCE(guc->submission_state.stopped_since) +
> +				GUC_SUSPEND_STOPPED_MAX;

[Severity: Medium]
Can this read a stale stopped_since on weakly-ordered architectures?

guc_submit_reset_prepare() writes stopped_since before setting stopped
with atomic_fetch_or(), but xe_guc_read_stopped() uses a relaxed
atomic_read() and the control dependency does not order the following
READ_ONCE() of stopped_since.

On a weakly-ordered CPU (such as arm64), a speculative load can pair
stopped =3D=3D 1 with an older stopped_since, making time_after_eq() fire
immediately and spuriously ban healthy queues.  An smp_rmb() after
checking stopped (or atomic_read_acquire()) pairs with the writer.

> +
> +			if (xe_wedged(xe) || time_after_eq(jiffies, deadline))
> +				return 0;

[Severity: Medium]
Should WAIT_DONE_BLOCKING be checked before bailing out on xe_wedged(xe)
or deadline expiry?

Returning 0 here before wait_event_timeout() evaluates WAIT_DONE_BLOCKING
turns into -ETIME in guc_exec_queue_wait_suspend_done(), causing
guc_exec_queue_suspend_wait_common() to ban the queue even if it is
already suspended, killed, banned, or wedged.

During a wedge or slow reset, this falsely bans healthy already-suspended
queues (so err_resume skips resuming them) and can re-trigger TDR cleanup
on already-wedged queues in guc_exec_queue_fini().  Checking
WAIT_DONE_BLOCKING before the stopped bailout avoids this.

> +			slice =3D min_t(long, HZ / 4, (long)(deadline - jiffies));
> +		}
> +
> +		ret =3D wait_event_timeout(*wq, WAIT_DONE_BLOCKING, slice);
> +		if (ret)
> +			return ret;

[Severity: Medium]
Can reading jiffies twice pass a negative slice to wait_event_timeout()?

If jiffies crosses deadline between time_after_eq(jiffies, deadline) and
(long)(deadline - jiffies), slice becomes negative.  When
WAIT_DONE_BLOCKING is false, schedule_timeout() logs a wrong-timeout error
and dumps a stack trace.

When WAIT_DONE_BLOCKING is true, wait_event_timeout() returns that
negative slice verbatim, and guc_exec_queue_wait_suspend_done() propagates
it as a bogus negative errno instead of 0, causing err_resume to skip
resuming a healthy queue.  Caching jiffies in a local variable avoids it.

[ ... ]

> @@ -2621,6 +2669,7 @@ static int guc_exec_queue_wait_suspend_done(struct =
xe_exec_queue *q, bool blocki
>  		goto retry;
> =20
>  #undef WAIT_COND
> +#undef WAIT_DONE

[Severity: Low]
WAIT_DONE_BLOCKING is left defined for the rest of the file with a
dangling reference to the undefined WAIT_DONE.  Should it be undefined
here as well?

[ ... ]

> @@ -2852,6 +2902,8 @@ static int guc_submit_reset_prepare(struct xe_guc *=
guc)
>  	 * Atomic is not ideal, but it works to prevent against concurrent reset
>  	 * and releasing any TDRs waiting on guc->submission_state.stopped.
>  	 */
> +	if (!atomic_read(&guc->submission_state.stopped))
> +		WRITE_ONCE(guc->submission_state.stopped_since, jiffies);
>  	ret =3D atomic_fetch_or(1, &guc->submission_state.stopped);

[Severity: Medium]
Can the non-atomic check-then-write of stopped_since race with
xe_guc_submit_start() and leave a stale timestamp for a new reset?

CPU0                              CPU1
guc_submit_reset_prepare()
  atomic_read(&stopped) -> 1
  (skips stopped_since update)
                                  xe_guc_submit_start()
                                    atomic_dec(&stopped) -> 0
  atomic_fetch_or(1, &stopped)
    -> 0 (starts new reset)       <-- stopped_since stays stale

If that earlier timestamp is more than 30s old,
guc_exec_queue_wait_suspend_unstopped() immediately times out and bans
healthy queues.  Two concurrent guc_submit_reset_prepare() callers can
also both see stopped =3D=3D 0 and overwrite stopped_since mid-reset.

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
Can calling resume() unconditionally here trip the
xe_gt_assert(guc_to_gt(guc), added) assertion in __guc_exec_queue_resume()
and leave a healthy queue permanently suspended?

__guc_exec_queue_resume() relaxes the !ge->suspend_pending check for
killed, banned, or wedged queues, but on the 1->0 suspend_count transition
it still unconditionally asserts that STATIC_MSG_RESUME is not already
queued on sched->msgs.

Because xe_sched_submission_stop() stops the scheduler without draining
sched->msgs, and guc_exec_queue_stop() clears suspend_pending while
stopped, suspend_wait_blocking() can return while an earlier
STATIC_MSG_RESUME is still linked:

CPU0 (mode switch / resume)       CPU1 (GT reset)
resume() -> queues RESUME
suspend() -> queues SUSPEND
                                  guc_exec_queue_stop()
                                    xe_sched_submission_stop()
                                    (msgs stays [RESUME, SUSPEND])
                                    suspend_fence_signal()
                                      -> clears suspend_pending
hw_engine_group_resume_lr_jobs_func()
  suspend_wait_blocking() -> 0
  resume() -> suspend_count 1->0
    try_add_msg(RESUME) -> false  <-- trips xe_gt_assert(..., added)
                                  xe_guc_submit_start()
                                    runs RESUME, then SUSPEND
                                    <-- queue stuck suspended

Without debug asserts, dropping the second RESUME leaves the messages
inverted so STATIC_MSG_SUSPEND runs last, leaving a healthy queue stuck
suspended with suspend_count =3D=3D 0.  The same assert fires if the wait
exits on a killed, banned, or wedged queue with RESUME still queued.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207131740.4492=
02-1-krishnaiah.bommu@intel.com?part=3D1
