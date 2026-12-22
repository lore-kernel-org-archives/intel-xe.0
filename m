Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D7E606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kg0f3hly
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BA1C10FB88;
	Tue, 22 Dec 2026 17:09:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E46410FB88
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:09:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5DFC561B4D;
 Tue, 22 Dec 2026 17:09:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33421F000D9;
 Tue, 22 Dec 2026 17:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797959342;
 bh=kCW6yEmzNHRy1+8IzVeIehYkRANHtjXXzNc5F0VSkRM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Kg0f3hlyqk1/2/O/u2EvsxzSP63ZRTBs210Upfz5SBqw4MqpGTAVYI95Ni22A3+na
 VLJfVwUSHJnWmEgzDcsi8Bb0gSeYuYpCJt/g/80Khum+WTE4v3jicdadZ1aysKxoCb
 dTg5Zw6Qk3wHwoKtZIt7XC+aOR2N21MU0ZIJJTX1C9uAz99+WLQdkUE3EQA/f2vGEi
 ueecq9w1nFwcL/swMv7wA3EQPr9nogQJFTi/H23r835AAfI4EzOjqornB1rj9r859J
 S/IGr+GK4CMo1Ij6W3anr2B93l+Oz3UiSJhqqkHnnpNcxDD/WWpr5wyg9qvVsqrcO3
 4xRzVnXrU2+tg==
Message-ID: <sashiko-outbox-284680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/8] drm/xe: Keep preempt timeout below job timeout
 for non-LR exec queues
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222165518.2200388-11-himal.prasad.ghimiray@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-11-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:09:01 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: __xe_exec_queue_alloc() clamps preempt timeout to 0
  (infinite)
--

commit 63ca5f9268476e8976e4e73118830f2ec3ded9ed
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Keep preempt timeout below job timeout for non-LR exec queues

This commit clamps the preemption timeout of non-LR exec queues in
__xe_exec_queue_alloc() to the job timeout minus min(1s, job_timeout_ms / 2=
),
and logs a notice once when clamping occurs.

> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_e=
xec_queue.c
> index b1a8ef66ea474..196de68d9d8ef 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c

[ ... ]

> @@ -237,9 +238,24 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(s=
truct xe_device *xe,
> =20
>  	q->sched_props.timeslice_us =3D hwe->eclass->sched_props.timeslice_us;
>  	q->sched_props.preempt_timeout_us =3D
> -				hwe->eclass->sched_props.preempt_timeout_us;
> +				READ_ONCE(hwe->eclass->sched_props.preempt_timeout_us);
>  	q->sched_props.job_timeout_ms =3D
> -				hwe->eclass->sched_props.job_timeout_ms;
> +				READ_ONCE(hwe->eclass->sched_props.job_timeout_ms);
> +	if (!(vm && xe_vm_in_lr_mode(vm))) {
> +		u32 job_timeout_ms =3D q->sched_props.job_timeout_ms;
> +		u32 margin_ms =3D min_t(u32, XE_PREEMPT_TIMEOUT_MARGIN_MS,
> +				      job_timeout_ms / 2);
> +		u64 max_preempt_us =3D (u64)(job_timeout_ms - margin_ms) *
> +				     USEC_PER_MSEC;
> +
> +		if (q->sched_props.preempt_timeout_us > max_preempt_us) {
> +			drm_notice_once(&xe->drm,
> +					"%s: preempt_timeout_us %u too close to job_timeout_ms %u, clamping=
 to %llu for non-LR exec queues\n",
> +					hwe->name, q->sched_props.preempt_timeout_us,
> +					job_timeout_ms, max_preempt_us);
> +			q->sched_props.preempt_timeout_us =3D max_preempt_us;
> +		}
> +	}

[Severity: Low]
Can this clamp q->sched_props.preempt_timeout_us to 0, disabling preemption
timeout in GuC?

When built with CONFIG_DRM_XE_JOB_TIMEOUT_MIN=3D0 and job_timeout_ms is set=
 to 0
via sysfs, max_preempt_us evaluates to 0 and overwrites any positive
preempt_timeout_us.  init_policies() programs that 0 into GuC, where 0 means
infinite (1 us is the minimum finite timeout), preventing GuC preempt-reset=
s.

Separately, when job_timeout_ms is 1 ms (the default minimum), integer
division truncates margin_ms to 0 and leaves max_preempt_us equal to
job_timeout_ms with no slack.

Computing the margin in microseconds and clamping max_preempt_us to at least
1 us (or XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN) avoids both edge cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222165518.2200=
388-10-himal.prasad.ghimiray@intel.com?part=3D1
