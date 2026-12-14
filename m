Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED1D606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHkvBw+s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5E8C10E582;
	Mon, 14 Dec 2026 11:40:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE7F410F53C
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:40:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B4F641F46;
 Mon, 14 Dec 2026 11:40:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C2F81F01564;
 Mon, 14 Dec 2026 11:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797248420;
 bh=LYy3+xN64lgIdw+4Oj81mx7SW1p986WlNii9wsdNmc0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LHkvBw+scklDZDFVK4yast57UF2Wf+qjikAM4Vc0REjUIDBPwKBZUO11wl6cGFPv0
 Pe5s/FnWqkweJzjYNevwyLrW5haqPIY/iuUnbZj8hqJlKHwIy2cd/auuxl3m+JFf4A
 bQKbAMdB2mTXmVPUwRjW8Vetz6is0xJHzpdOQdfeesQYR4TfPHBfD7VI5tVmLzHlRO
 ActMNO1h+O4UD5dLx/0mELAhwlK+oEYgBVXkdYqfXeCwzEYwDxo8L+STntZHzCw1oQ
 QPPOJlkWk6nWoQLFw3QfaFbk7Q4ax+huQfjdE2WnWF4V7zaSTr0V/bmdw8wXu9sWQb
 UJJSuIeDFxC2w==
Message-ID: <sashiko-outbox-268457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/7] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214112718.4100250-12-himal.prasad.ghimiray@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-12-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:40:18 +0000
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
- [Medium] drm/xe: job_held_off_by_preemption() omits timeslice and GuC
  reset margin
- [Medium] drm/xe: unbounded TDR rearms in job_held_off_by_preemption()
  flood ordered_wq
--

commit 08f9eb700bcd5a2ae1274dcc9b41bb3e9a8146fe
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Let the TDR wait out the preempt timeout before escalating

This commit adds a hold-off check in check_timeout() so that a waiting
job rearms its TDR instead of escalating to a GT reset while the engine
class preempt timeout has not yet elapsed.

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
Can a small non-zero job_timeout_ms flood gt->ordered_wq with TDR rearms?

job_timeout_store() allows setting job_timeout_ms down to 1 ms while
preempt_timeout_us can be 7.5 to 10 s, causing hundreds to thousands of
rearms per waiting queue during a single preemption hold-off.

Before check_timeout() jumps to rearm, each firing stops and restarts the
queue scheduler (or the full multi-queue group), acquires
XE_FORCEWAKE_ALL, and calls xe_engine_snapshot_capture_for_queue().
Multiple waiting queues can saturate gt->ordered_wq and starve GT resets.

Enforcing a minimum timeout_ms floor or capping the hold-off rearm count
in job_held_off_by_preemption() would bound the work on gt->ordered_wq.

[ ... ]

> +	/* The job had already waited timeout_ms when its TDR first fired */
> +	if (!job->held_off_since)
> +		job->held_off_since =3D ktime_sub(now, ms_to_ktime(timeout_ms));
> +
> +	return ktime_us_delta(now, job->held_off_since) <=3D preempt_timeout_us;
> +}

[Severity: Medium]
Should this comparison account for GuC reset slack and timeslice_us?

Between equal-priority contexts, GuC can keep a waiting job off the engine
for timeslice_us plus preempt_timeout_us, plus the engine-reset and
scheduling slack (XE_PREEMPT_TIMEOUT_MARGIN_MS) reserved in commit
"drm/xe: Keep preempt timeout below job timeout for non-LR exec queues".

When preempt_timeout_us is near a multiple of job_timeout_ms (e.g. 10 s
with the 5 s default) or a running context raises timeslice_us via
DRM_XE_EXEC_QUEUE_SET_PROPERTY_TIMESLICE, ktime_us_delta() exceeds
preempt_timeout_us before GuC finishes resetting, causing a GT reset.

Similarly, an LR queue with preempt_timeout_us in
(job_timeout_ms - margin_ms, job_timeout_ms) is left unclamped by
__xe_exec_queue_alloc(), yet the first TDR already sees elapsed time
above preempt_timeout_us and escalates with no hold-off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112718.4100=
250-9-himal.prasad.ghimiray@intel.com?part=3D3
