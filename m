Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C458B606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGMDpE4Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EC8F10E0DE;
	Mon, 14 Dec 2026 08:07:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C43D710E0DE
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:06:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4893260CB6;
 Mon, 14 Dec 2026 08:06:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1001F00936;
 Mon, 14 Dec 2026 08:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797235615;
 bh=Vhlgs/KV29348R3jkhkBFKX4q029AmkJgPGZabkTFaQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OGMDpE4QroDTYr/JMJs1Xn8JL8vux2+29csoEX9BErYMMG8FU8I56QTiJgrXve2Gz
 6CNkQW6fLqvfsTpSAwgf0uuLLKrDkQqlTzSOxCsL7nRVdcIwxj0tDLvR3V1c3iyfTW
 pkqiUXUVYX7hT5iH9b3M2tGGIPd0Dl+PSM7fyqwJWPqXe+66VLjLo0Grjdt60UwAAm
 ZNu0JFM7reU5NcIfNICtLamLdGjL+e1N+ZfoBTK5zVS4Vrth4TE2OMCa0xypPNI3nc
 IrTBiSal2MJLOlgvqii0aJKtstFYGBnv21IMNIgjsu5P7ImhGYbPWO6w+QKS0LCOvr
 eWhsDl/hX7NcQ==
Message-ID: <sashiko-outbox-268060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214075436.4095065-11-himal.prasad.ghimiray@intel.com>
References: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
 <20261214075436.4095065-11-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:06:54 +0000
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
- [Medium] drm/xe: job_held_off_by_preemption() omits GuC reset margin
  and timeslice
- [Medium] drm/xe: repeated TDR rearms in job_held_off_by_preemption()
  flood ordered_wq
--

commit bbb5a15444a939a1ba722afeab4985f33ac3f018
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Let the TDR wait out the preempt timeout before escalating

This commit adds job_held_off_by_preemption() to check_timeout() so that
a GuC TDR rearms instead of escalating to a GT reset while a job has made
no progress and the engine class preempt timeout has not yet elapsed.

> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_g=
uc_submit.c
> index 2eb2e9ca34641..8ebd2485e1686 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c

[ ... ]

> @@ -1472,6 +1473,35 @@ static bool guc_submit_hint_wedged(struct xe_guc *=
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
Can a small non-zero job_timeout_ms flood gt->ordered_wq with repeated TDR
rearms and leak engine snapshots during hold-off?

job_timeout_store() allows setting job_timeout_ms down to 1 ms via sysfs
independently of preempt_timeout_us, so a queue waiting behind a
slow-to-preempt LR compute context can fire hundreds or thousands of
serialized TDRs on gt->ordered_wq (shared with GT resets, wedges, and TLB
invalidation timeouts) over a 7.5 s or 10 s preempt timeout.

On every rearm before check_timeout() runs, guc_exec_queue_timedout_job()
stops submission (or a multi-queue group), takes XE_FORCEWAKE_ALL, and
calls xe_engine_snapshot_capture_for_queue() because
xe->devcoredump.captured stays false and
xe_guc_capture_get_matching_and_lock() ignores manual capture nodes.

When queues on different engines such as RCS0 and CCS0 both rearm,
xe_engine_snapshot_capture_for_queue() also overwrites earlier
coredump->snapshot.hwe[id] entries with NULL without freeing them, leaking
xe_hw_engine_snapshot allocations and stranding locked manual capture
nodes on guc->capture->outlist.

Moving the manual capture after check_timeout() and enforcing a minimum
timeout floor or rearm bound in job_held_off_by_preemption() would avoid
both the repeated capture overhead and the ordered_wq storm.

> +	/* GuC may serialize RCS and CCS, so either class can hold off the othe=
r */
> +	if (q->class =3D=3D XE_ENGINE_CLASS_RENDER ||
> +	    q->class =3D=3D XE_ENGINE_CLASS_COMPUTE) {
> +		struct xe_hw_engine_class_intf *eclass =3D q->gt->eclass;
> +
> +		preempt_timeout_us =3D
> +			max3(preempt_timeout_us,
> +			     READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_tim=
eout_us),
> +			     READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_ti=
meout_us));
> +	}
> +
> +	/* The job had already waited timeout_ms when its TDR first fired */
> +	if (!job->held_off_since)
> +		job->held_off_since =3D ktime_sub(now, ms_to_ktime(timeout_ms));
> +
> +	return ktime_us_delta(now, job->held_off_since) <=3D preempt_timeout_us;
> +}

[Severity: Medium]
Should this hold-off threshold also account for XE_PREEMPT_TIMEOUT_MARGIN_MS
and timeslice_us?

Comparing strictly against raw preempt_timeout_us triggers premature GT
resets when preempt_timeout_us is an exact or near multiple of
job_timeout_ms (for example, 10 s preempt_timeout_us with the default 5 s
job_timeout_ms): the second TDR fires slightly past 10 s due to handler
and ordered_wq latency, so ktime_us_delta() exceeds preempt_timeout_us
before GuC finishes resetting the blocking context and scheduling the
waiting job.

This also leaves zero hold-off for LR queues whose preempt_timeout_us
falls in (job_timeout_ms - margin_ms, job_timeout_ms), which
__xe_exec_queue_alloc() in commit "drm/xe: Keep preempt timeout below job
timeout for non-LR exec queues" intentionally leaves unclamped.

In addition, init_policies() programs both timeslice_us (configurable up
to 10 s via exec_queue_set_timeslice()) and preempt_timeout_us into GuC,
so between equal-priority contexts GuC lets the running context execute
for timeslice_us before starting preempt_timeout_us; holding off for only
preempt_timeout_us still escalates early whenever timeslice_us plus
preempt_timeout_us exceeds job_timeout_ms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214075436.4095=
065-8-himal.prasad.ghimiray@intel.com?part=3D3
