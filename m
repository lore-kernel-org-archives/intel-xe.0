Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424B1606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dx6RFTyU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08B3310FB91;
	Tue, 22 Dec 2026 17:09:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9685510FB91
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:09:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B284618F8;
 Tue, 22 Dec 2026 17:09:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0EFF1F000D9;
 Tue, 22 Dec 2026 17:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797959353;
 bh=XbcBSomyCBHdppmQ5Et8jpGgJMod20da9WNb/HzYAK8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Dx6RFTyU8xXFpwAeRCAHA8/gkpS5l+s4I0OLBm2sJ6tNvodEBT3N6bs95uTwGd2lG
 GE546e5JCE2GJKD+G+S3bRShGgy6UWrZj6w4u6/DSR5h8bQS2Y++KtyxESVkAZJvBA
 6TofqE/Y72fh3T1vlWpBH3bWObIqKKBQfmjhG+FeTL1CIknGMshpYkIZgiNIa3q711
 8khcsw351j0GM9ha6roepijXM++miBU2V7SUerDYURz48b6QQLk8NYH/Kunqf6RHxq
 QQvgD2GK+5oZXjHf3NlTff2HYfsFQhWl9BDt0wuoesUY3Kxm3Wg18PQMJuL0hhUvNV
 T+pL4QU3bdZ5A==
Message-ID: <sashiko-outbox-284683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/8] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222165518.2200388-13-himal.prasad.ghimiray@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-13-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:09:13 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe: xe_exec_queue_preempt_hold_off_us() omits
  timeslice_us
- [Medium] drm/xe: unbounded TDR rearms in job_held_off_by_preemption()
  flood ordered_wq
--

commit 37d5029b3cff4d73d7133bbf19d3660bd0c08615
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Let the TDR wait out the preempt timeout before escalating

This commit adds xe_exec_queue_preempt_hold_off_us() and updates
check_timeout() to rearm the TDR while a job has made no progress until the
engine class preempt timeout plus XE_PREEMPT_TIMEOUT_MARGIN_MS has elapsed.

> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_e=
xec_queue.c
> index 196de68d9d8ef..656b740d90d9d 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> @@ -1599,6 +1599,35 @@ bool xe_exec_queue_is_lr(struct xe_exec_queue *q)
>  		!(q->flags & EXEC_QUEUE_FLAG_VM);
>  }
> =20
> +/**
> + * xe_exec_queue_preempt_hold_off_us() - Longest time GuC may keep a job=
 off the engine
> + * @q: The exec_queue
> + *
> + * GuC may keep a job of @q unscheduled while it preempts another contex=
t, which
> + * takes up to that context's preempt timeout plus the time to reset it =
and run
> + * the job.
> + *
> + * Return: The hold-off bound in microseconds.
> + */
> +u64 xe_exec_queue_preempt_hold_off_us(struct xe_exec_queue *q)
> +{
> +	struct xe_hw_engine_class_intf *eclass =3D q->gt->eclass;
> +	u32 preempt_us =3D READ_ONCE(q->hwe->eclass->sched_props.preempt_timeou=
t_us);
> +
> +	/* GuC may serialize RCS and CCS, so either class can hold off the othe=
r */
> +	if (q->class =3D=3D XE_ENGINE_CLASS_RENDER ||
> +	    q->class =3D=3D XE_ENGINE_CLASS_COMPUTE) {
> +		u32 rcs_us =3D
> +			READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_=
us);
> +		u32 ccs_us =3D
> +			READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout=
_us);
> +
> +		preempt_us =3D max3(preempt_us, rcs_us, ccs_us);
> +	}
> +
> +	return (u64)preempt_us + XE_PREEMPT_TIMEOUT_MARGIN_MS * USEC_PER_MSEC;
> +}

[Severity: Medium]
Should xe_exec_queue_preempt_hold_off_us() also account for timeslice_us?

Between equal-priority contexts, GuC lets the running context run for its
timeslice_us before initiating preemption and the preempt_timeout_us
countdown.  Sysfs and DRM_XE_EXEC_QUEUE_SET_PROPERTY_TIMESLICE allow setting
timeslice_us up to 10 s, which exceeds XE_PREEMPT_TIMEOUT_MARGIN_MS (1 s).

When a holder's timeslice_us exceeds 1 s alongside a long preempt timeout,
job_held_off_by_preemption() expires early and check_timeout() escalates the
waiting job to a GT reset, killing healthy queues.

Including READ_ONCE(eclass->sched_props.timeslice_us) (and the RCS/CCS max
for RCS/CCS) would cover engine-class timeslices with only 1 ms added under
defaults, though per-queue timeslices above 1 s would still exceed it.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..2964701b880d3 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -1472,6 +1473,23 @@ static bool guc_submit_hint_wedged(struct xe_guc *=
guc)
> =20
>  #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
> =20
> +static bool job_held_off_by_preemption(struct xe_exec_queue *q,
> +				       struct xe_sched_job *job, u32 timeout_ms)
> +{
> +	ktime_t now =3D ktime_get();
> +
> +	/* A zero job timeout would rearm the TDR back to back */
> +	if (!timeout_ms)
> +		return false;
> +
> +	/* The job had already waited timeout_ms when its TDR first fired */
> +	if (!job->held_off_since)
> +		job->held_off_since =3D ktime_sub(now, ms_to_ktime(timeout_ms));
> +
> +	return ktime_us_delta(now, job->held_off_since) <
> +	       (s64)xe_exec_queue_preempt_hold_off_us(q);
> +}

[Severity: Medium]
Can a small non-zero job_timeout_ms cause job_held_off_by_preemption() to
flood gt->ordered_wq with TDR rearms?

job_timeout_store() accepts values down to 1 ms independently of
preempt_timeout_us, so a queue waiting through an 8.5 to 11 s hold-off can
rearm thousands of times.

On every firing before check_timeout() runs, guc_exec_queue_timedout_job()
executes on the single-threaded gt->ordered_wq, synchronously stops and
restarts the scheduler (or an entire multi-queue group of up to 64 queues),
toggles XE_FORCEWAKE_ALL, and runs xe_engine_snapshot_capture_for_queue().

Multiple waiting queues can saturate gt->ordered_wq and starve genuine GT
resets and TLB invalidation timeouts.  Enforcing a minimum timeout_ms floor
or capping rearms in job_held_off_by_preemption() would bound that load.

Separately, because drm_sched_job_timedout() rearms at the fixed
sched->timeout, a large job_timeout_ms (such as the 5 s RCS default against
an 8.5 s CCS hold-off) can overshoot hang escalation by up to job_timeout_m=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222165518.2200=
388-10-himal.prasad.ghimiray@intel.com?part=3D3
