Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FDAB606A325
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 12:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCuqiKS0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE8BD10E369;
	Thu, 10 Dec 2026 12:37:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62EE210E369
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:36:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0911E44659;
 Thu, 10 Dec 2026 12:36:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7951F0092B;
 Thu, 10 Dec 2026 12:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796906218;
 bh=YAtUWNO6ww/cuWo1eXvTQttpF5vhUYpivP/H/KMYc6I=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=lCuqiKS0Ui1K2IGloYV1CPVp0OAFAUBm6Mllqn1cmM8fU4XyxVfcN9R9uuFMxatwc
 AzkKCeBrZetz7eZJCD2KVMq1XqmfSVJJijW1oHdGgvtSKhyG+t5IQ08sOGvm1akCJM
 8Rd6SIdIjj8CXsUxp4bNJ/Lzjd8busVEwlH7fJRNg8o1m4humtE0JWQK/GCIZRcGkS
 aRLlCuPB2NTSt/yD3LYkkOqrVGCf/3TU2XxqVaR4ygPxKJy4iGpaSMLdPWfvTAQnzm
 x6WTZv0P7BlPl4GJdEU2Eqwi8NF9LpywKRGyUY2PmP+1bkf9LbfhrdbHe9MsRgl9qd
 xLCvboUSOqRCw==
Message-ID: <sashiko-outbox-261062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210120331.3741808-11-himal.prasad.ghimiray@intel.com>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-11-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:36:57 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: repeated TDR rearms in job_held_off_by_preemption()
  flood ordered_wq
--

commit 35e210f9a77fae648af184ca8eb70574a03d2109
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Let the TDR wait out the preempt timeout before escalating

This commit adds a preemption hold-off check to check_timeout() so the
TDR rearms instead of escalating while an unstarted or timestamp-stuck
job has waited less than the engine class preempt timeout.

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
> +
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
Can small non-zero job_timeout_ms values flood gt->ordered_wq with repeated
TDR rearms here?

job_held_off_by_preemption() only skips hold-off when timeout_ms is zero,
while job_timeout_store() allows values down to 1 ms with preempt_timeout_us
up to 10 s.  Returning false rearms sched->work_tdr at the fixed
sched->timeout interval on the single-threaded gt->ordered_wq.

Each firing in guc_exec_queue_timedout_job() stops the scheduler (or
multi-queue group), takes XE_FORCEWAKE_ALL, and runs
xe_engine_snapshot_capture_for_queue() before check_timeout() rearms.  Small
job_timeout_ms values can thus flood gt->ordered_wq and starve GT resets.

For large job_timeout_ms values (such as a 5000 ms RCS timeout against a
7500 ms CCS preempt timeout), rearming by a full job_timeout_ms also delays
hang escalation by up to an extra job_timeout_ms.  Rearming the TDR for the
remaining hold-off time instead of repeating at sched->timeout avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210120331.3741=
808-8-himal.prasad.ghimiray@intel.com?part=3D3
