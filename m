Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42522606A336
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/YK5wOt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04EBD10EA72;
	Tue, 22 Dec 2026 15:48:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F19B810EA72
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:48:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ABC9A41869;
 Tue, 22 Dec 2026 15:48:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5A41F00AC4;
 Tue, 22 Dec 2026 15:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797954521;
 bh=8h7Zd1AsuU6XnzUe9/f3mNHv1vTfQdp3gOUpzUOG/iM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=e/YK5wOtyT6oGBArfnIDCwJS58854iM4h9sWvGCWJWTXM1NjGNCauVbY23sTMDmIM
 zMPM4ipE8aqDWF/bftmVMyYgqGT6Qwr2Mwa+lJLl+JBRIdzCr2WtxoEtLGk7/KVbOD
 unL1Ssad5pmM+/mZnkP0ABb2hIxSsPJf0huA3uv16pfssLfyRmWM3QM7t2zyDr8By6
 veO7kZ/BVdcKd0k+kLklG+ZvQksKdVWqza0bGjnCY8PCxEelBtItylY7QXbn5a0JL7
 hxs6YT1Xh30T3EomNalOiATcPp9bq5mPRcy2DqD93SEbbqfxJmtxpDO8CS0r9KX308
 z4dhGj2nSRojw==
Message-ID: <sashiko-outbox-284549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/7] drm/xe: Keep preempt timeout below job timeout
 for non-LR exec queues
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222153843.2172841-10-himal.prasad.ghimiray@intel.com>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
 <20261222153843.2172841-10-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 15:48:40 +0000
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

commit 6e3d7a9ba5f144750e8b085c39c85a3cb4c62032
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Keep preempt timeout below job timeout for non-LR exec queues

This commit clamps the preemption timeout of non-LR exec queues in
__xe_exec_queue_alloc() to the job timeout minus a margin of up to 1s,
logging a one-time notice when clamping occurs.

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
Can this clamp overwrite a positive preempt_timeout_us with 0 when
job_timeout_ms is 0?

With CONFIG_DRM_XE_JOB_TIMEOUT_MIN=3D0 and job_timeout_ms set to 0 via sysf=
s,
max_preempt_us is 0, which disables the preemption timeout (infinite) in
GuC.  init_policies() then programs 0 and a non-yielding job stalls schedule
disable in guc_exec_queue_timedout_job() until a GT reset triggers.

Later in the series, commit "drm/xe: Kick timed out jobs off the engine with
the minimum preempt timeout" mitigates the TDR-ban disable path, though
init_policies() still programs 0 into GuC.

Separately, when job_timeout_ms is 1 (the default Kconfig minimum),
job_timeout_ms / 2 truncates margin_ms to 0 and leaves max_preempt_us at
1000 us with no slack below job_timeout_ms.  Computing the margin in
microseconds and clamping max_preempt_us to at least 1 us avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222153843.2172=
841-9-himal.prasad.ghimiray@intel.com?part=3D1
