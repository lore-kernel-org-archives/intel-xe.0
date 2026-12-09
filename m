Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BDF606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kRpLFdsH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BF25112181;
	Wed,  9 Dec 2026 10:52:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37E70112174
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:52:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 34F8260F1B;
 Wed,  9 Dec 2026 10:52:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D08481F0092B;
 Wed,  9 Dec 2026 10:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796813537;
 bh=GBoMlVOcxwWKT+1RTjj+27I9StiyfFZHNYoh5IPo23E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kRpLFdsHGzz/rJ8qq5QYyJPHxnMNUf5OAYB5ynNi5tgvoIIb59VWF4xt38723Te3g
 7q3huJwI7g16qND9OMHMnbTYEpwIV8Y/EyTBdd87hvyZRbmkW5ts1w/6myPmlFGv1a
 sKmL6loFusgQAHjZndoRFQU69SDExU5Q5z2tBd4byomgwucTIGcouv21bwSuQpPBxd
 9aaqXzlYdjkMUxo52H0N4ruDrvRpK3CragVeZ9bOHiSsfsy5ZPSqPSolhwphzcWB2U
 q1dlZyX7dr4LJx6vzEUeV+mb+zywo689dZvTOZ1d4NrVg7AZBKKo2LNF3M5OGdwW0c
 Q3iqH2ESPmjzg==
Message-ID: <sashiko-outbox-258552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209103750.3701714-8-himal.prasad.ghimiray@intel.com>
References: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
 <20261209103750.3701714-8-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:52:17 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] drm/xe: job_held_off_by_preemption() ignores sibling RCS/CCS
  preempt timeout
- [Medium] drm/xe: stale job->held_off_timeouts not reset across
  resubmission
- [Medium] drm/xe: job_held_off_by_preemption() over-waits via
  jiffy-rounded TDR count
- [Medium] drm/xe: infinite TDR livelock in job_held_off_by_preemption()
  when timeout_ms is 0
- [Medium] drm/xe: repeated TDR rearms in job_held_off_by_preemption()
  flood ordered_wq
--

commit 7a1f0d408c6587db829da0bc7d35b909f9ee51ca
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Let the TDR wait out the preempt timeout before escalating

This commit adds a hold-off counter to xe_sched_job so check_timeout()
rearms the TDR instead of escalating while a job has not started or has a
stuck context timestamp, until the engine class preempt timeout has
elapsed.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..a61f2b2d2d361 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -1472,6 +1472,19 @@ static bool guc_submit_hint_wedged(struct xe_guc *=
guc)
> =20
>  #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
> =20
> +/* GuC may keep a context off the engine for up to the preempt timeout o=
f another */
> +static bool job_held_off_by_preemption(struct xe_exec_queue *q,
> +				       struct xe_sched_job *job, u32 timeout_ms)
> +{
> +	u32 preempt_timeout_ms =3D
> +		DIV_ROUND_UP(READ_ONCE(q->hwe->eclass->sched_props.preempt_timeout_us),
> +			     USEC_PER_MSEC);

[Severity: High]
Should job_held_off_by_preemption() also account for the sibling render or
compute engine class preempt_timeout_us?

With GUC_WA_DUAL_QUEUE enabled on GTs that have CCS engines, GuC serializes
RCS and CCS contexts across different address spaces, while
xe_hw_engine_group_add_exec_queue() leaves preempt-fence LR compute queues
active alongside non-LR render jobs.

A render job waiting behind a slow-to-preempt compute context then checks
only render's preempt_timeout_us (640 ms) instead of compute's (7500 ms),
so its TDR at 5000 ms triggers a spurious GT reset and kills the healthy
compute queue.

Taking the maximum preempt_timeout_us across RCS and CCS for either class
would cover these cross-class hold-offs.

> +
> +	job->held_off_timeouts++;
> +
> +	return (u64)job->held_off_timeouts * timeout_ms <=3D preempt_timeout_ms;
> +}

[Severity: Medium]
Can multiplying held_off_timeouts by timeout_ms significantly over-wait
when job_timeout_ms is smaller than a jiffy?

guc_exec_queue_init() passes msecs_to_jiffies(job_timeout_ms) to the
scheduler, rounding a 1 ms sysfs timeout up to 1 jiffy (4 ms at HZ=3D250,
10 ms at HZ=3D100).  Each TDR firing credits only 1 ms of elapsed time,
stretching a 7.5 to 10 s preempt timeout into 30 to 100+ seconds of stall.

Recording a monotonic timestamp on the first stalled TDR instead of
counting expirations would track actual elapsed time.

[Severity: Medium]
Does this check livelock TDR when timeout_ms is 0?

DRM_XE_JOB_TIMEOUT_MIN has no lower bound in Kconfig.profile, so with
CONFIG_DRM_XE_JOB_TIMEOUT_MIN=3D0 root can set job_timeout_ms to 0 via sysf=
s.
Then held_off_timeouts * timeout_ms is always 0 <=3D preempt_timeout_ms,
causing work_tdr to rearm forever at 0 jiffies on gt->ordered_wq.

>  static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *=
job)
>  {
>  	struct xe_gt *gt =3D guc_to_gt(exec_queue_to_guc(q));
> @@ -1481,6 +1494,9 @@ static bool check_timeout(struct xe_exec_queue *q, =
struct xe_sched_job *job)
>  	u64 running_time_ms;
> =20
>  	if (!xe_sched_job_started(job)) {
> +		if (job_held_off_by_preemption(q, job, timeout_ms))
> +			return false;
> +
>  		xe_gt_warn(gt, "Check job timeout: seqno=3D%u, lrc_seqno=3D%u, guc_id=
=3D%d, not started",
>  			   xe_sched_job_seqno(job), xe_sched_job_lrc_seqno(job),
>  			   q->guc->id);
> @@ -1491,6 +1507,9 @@ static bool check_timeout(struct xe_exec_queue *q, =
struct xe_sched_job *job)
> =20
>  	ctx_timestamp =3D lower_32_bits(xe_lrc_timestamp(q->lrc[0]));
>  	if (ctx_timestamp =3D=3D job->sample_timestamp) {
> +		if (job_held_off_by_preemption(q, job, timeout_ms))
> +			return false;

[Severity: Medium]
Will rearming TDR at the fixed job_timeout_ms interval flood
gt->ordered_wq when job_timeout_ms is much smaller than
preempt_timeout_us?

Before check_timeout() runs, guc_exec_queue_timedout_job() stops the queue
scheduler (or up to 64 queues in a multi-queue group), acquires
XE_FORCEWAKE_ALL, and scans GuC capture lists because
xe->devcoredump.captured stays false across rearms.

With job_timeout_ms lowered via sysfs against a multi-second
preempt_timeout_us, waiting queues serialize thousands of stop, forcewake,
and restart cycles on the single-threaded gt->ordered_wq, starving GT
resets and real hang recovery while keeping the GT out of C6.

[ ... ]

> @@ -1503,6 +1522,7 @@ static bool check_timeout(struct xe_exec_queue *q, =
struct xe_sched_job *job)
>  		return xe_sched_invalidate_job(job, 0);
>  	}
> =20
> +	job->held_off_timeouts =3D 0;
>  	job->sample_timestamp =3D ctx_timestamp;

[Severity: Medium]
Is job->held_off_timeouts left stale when a pending job is resubmitted
after a GT reset or SR-IOV VF recovery?

guc_exec_queue_start() and guc_exec_queue_unpause() resubmit surviving jobs
through xe_sched_resubmit_jobs() -> guc_exec_queue_run_job() without
clearing job->held_off_timeouts.

A job that already exhausted its hold-off budget before the reset will then
bypass the preemption hold-off window on its first post-reset TDR,
triggering repeated GT resets or prematurely banning a healthy queue.

Resetting job->held_off_timeouts to 0 in guc_exec_queue_run_job() would
prevent stale counts from carrying across resubmission.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209103750.3701=
714-6-himal.prasad.ghimiray@intel.com?part=3D2
