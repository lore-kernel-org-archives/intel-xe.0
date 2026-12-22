Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC4E606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsKjCW/g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83FAC10E5ED;
	Tue, 22 Dec 2026 15:53:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08DB410E9CC
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:53:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B807844139;
 Tue, 22 Dec 2026 15:53:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A73B1F000D9;
 Tue, 22 Dec 2026 15:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797954783;
 bh=x+NGTk3CCphDdkNB/KNq/rnvUwG+/y3BIwgXaBFJaKo=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nsKjCW/g60LNpWCLVoAQcBD2xHc00blofyyna1/9N/zQJAVxBSsSzrg0PXMOl2tQY
 t9gzCmOmvK0YETU/IwfQhgP36DMr9r4Cl7rPUTydjBD+lK+5hFahH2O7KHWiXvP2Mm
 cnGaEHZpGLzTWvTYK8lRoofriOemnTEqKWcq7z7A/4oUPVveU/L+hhREWF9ZU7MuSJ
 +ji3R/FokMpBFIqyhmrIeU27OER53xCc70eQBiZHcyroi++Csdydy2NHS7k4ihm8uU
 LWEIvLi4wrwHi0etSIHc0DEBvb86CVdwWUGJD1z3pyc7rWiV/MOGSudj7L01QoWeR5
 U5aDoC6PDoQwg==
Message-ID: <sashiko-outbox-284560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/7] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222153843.2172841-12-himal.prasad.ghimiray@intel.com>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
 <20261222153843.2172841-12-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 15:53:03 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: off-by-one <=3D in job_held_off_by_preemption() doubles
  timeout
- [Medium] drm/xe: unbounded TDR rearms in job_held_off_by_preemption()
  flood ordered_wq
- [Medium] drm/xe: job_held_off_by_preemption() omits timeslice_us from
  hold-off bound
--

commit a83397dd8ae5053c09ec60ab0cb7c168af280a50
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Let the TDR wait out the preempt timeout before escalating

This commit adds job_held_off_by_preemption() so check_timeout() rearms the
TDR for unstarted or timestamp-stuck jobs until the engine class preemption
timeout plus XE_PREEMPT_TIMEOUT_MARGIN_MS has elapsed.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..2772616fed360 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -1472,6 +1473,37 @@ static bool guc_submit_hint_wedged(struct xe_guc *=
guc)
> =20
>  #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
> =20
> +/* GuC may keep a context off the engine for up to the preempt timeout o=
f another */
> +static bool job_held_off_by_preemption(struct xe_exec_queue *q,
> +				       struct xe_sched_job *job, u32 timeout_ms)
> +{
> +	u32 preempt_timeout_us =3D READ_ONCE(q->hwe->eclass->sched_props.preemp=
t_timeout_us);
> +	ktime_t now =3D ktime_get();
> +
> +	/* A zero job timeout would rearm the TDR back to back */
> +	if (!timeout_ms)
> +		return false;

[Severity: Medium]
Can a small non-zero timeout_ms flood gt->ordered_wq with TDR rearms?

job_timeout_store() accepts values down to 1 ms while preempt_timeout_us can
be up to 10 s, allowing thousands of rearms per waiting queue over the
hold-off window.  Before check_timeout() jumps to rearm, each firing in
guc_exec_queue_timedout_job() synchronously stops and restarts the queue
scheduler (or the entire multi-queue group via xe_guc_exec_queue_group_stop=
()
and xe_guc_exec_queue_group_start()), cycles XE_FORCEWAKE_ALL, and calls
xe_engine_snapshot_capture_for_queue() on the single-threaded gt->ordered_w=
q,
which can starve GT resets and TLB invalidation timeouts.

Also, because drm_sched_job_timedout() always rearms at the full
sched->timeout, a large job_timeout_ms such as the 5000 ms RCS default
overshoots escalation by up to a full job_timeout_ms.  Enforcing a minimum
timeout_ms floor or capping the hold-off rearm count in
job_held_off_by_preemption() would bound the work on gt->ordered_wq.

[ ... ]

> +	/* The job had already waited timeout_ms when its TDR first fired */
> +	if (!job->held_off_since)
> +		job->held_off_since =3D ktime_sub(now, ms_to_ktime(timeout_ms));
> +
> +	/* Leave GuC time to reset the holder and run this job */
> +	return ktime_us_delta(now, job->held_off_since) <=3D
> +	       (s64)preempt_timeout_us + XE_PREEMPT_TIMEOUT_MARGIN_MS * USEC_PE=
R_MSEC;
> +}

[Severity: Medium]
Does the <=3D comparison here cause an extra full job_timeout_ms TDR rearm =
at
the boundary?

On the first TDR firing, held_off_since is set to now - timeout_ms, so
ktime_us_delta(now, job->held_off_since) equals timeout_ms * USEC_PER_MSEC.
When preempt_timeout_us equals (timeout_ms - XE_PREEMPT_TIMEOUT_MARGIN_MS) *
USEC_PER_MSEC -- the non-LR clamp ceiling in __xe_exec_queue_alloc()
(4000000 us at 5000 ms), as well as a 7500000 us / 8500 ms pair -- the <=3D
check returns true even though the full preempt timeout and margin have
already elapsed, doubling hang-detection latency.

Changing <=3D to < avoids the extra rearm and matches the >=3D check at the=
 end
of check_timeout().

[Severity: Medium]
Should the hold-off bound also account for timeslice_us?

init_policies() programs both timeslice_us and preempt_timeout_us into GuC,
and between equal-priority contexts GuC lets the active context run for its
timeslice_us before starting preemption.  Because timeslice_duration_store()
and exec_queue_set_timeslice() allow raising timeslice_us up to 10 s -- well
above the 1000 ms XE_PREEMPT_TIMEOUT_MARGIN_MS slack -- a waiting
equal-priority non-LR job can still be legitimately unstarted when
job_held_off_by_preemption() returns false, triggering a premature GT reset
via xe_gt_reset_async() that kills healthy queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222153843.2172=
841-9-himal.prasad.ghimiray@intel.com?part=3D3
