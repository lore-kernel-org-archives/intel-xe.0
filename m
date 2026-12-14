Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717D6606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=luGdVZpd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CAEB10F0E0;
	Mon, 14 Dec 2026 08:05:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0EDB10E108
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:05:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A9D8E438B0;
 Mon, 14 Dec 2026 08:05:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D591F00936;
 Mon, 14 Dec 2026 08:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797235537;
 bh=RANUrdu4mtpGDvij3yCydJLEhNz/dFN3CPpTbaXHcv8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=luGdVZpdG2cIn31jAsoov5a20PWu33d9RKi0SZMnB+2ljbhg6L+H8x3iicesGpG+9
 HeDepau1YEJYHMM+Jpwur57ZtmtGG8N3FRHCtl6pKJuy2e2i26P/l14+ntLO3HnN5y
 n14J0mvvNyWyybgQlgRD3Kyej3glDm5j+ue7qFNNv0Zmag7MfYYRt4L6aj7VY/pkGY
 Fnhm8DPu9wQbzCLOkuzwXOSRTfhfaaVSxzi0XxzLw6fOI4vOB293H9H5YqF6czG9bi
 BYhsG7kdSOjpfKm+9v05bW140Xs/ruU4j2Q5HVB02yXo0nKWT5Qy1BNkB5lK2oEQZ3
 m5YUIgNtCsjkA==
Message-ID: <sashiko-outbox-268056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] drm/xe: Keep preempt timeout below job timeout
 for non-LR exec queues
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214075436.4095065-9-himal.prasad.ghimiray@intel.com>
References: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
 <20261214075436.4095065-9-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:05:37 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: unsynchronized timeout reads in __xe_exec_queue_alloc()
  can tear
--

commit b1446a317bba51b3bdcea4ab93027e4b9b1baafa
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Keep preempt timeout below job timeout for non-LR exec queues

This commit clamps preempt_timeout_us below job_timeout_ms minus a margin
for non-LR exec queues in __xe_exec_queue_alloc() and logs a one-time
notice when clamping occurs.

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
Can these two READ_ONCE() loads observe a torn (preempt_timeout_us,
job_timeout_ms) pair when sysfs updates both values?

preempt_timeout_store() and job_timeout_store() update eclass->sched_props
independently with WRITE_ONCE() and no shared lock or seqlock.  Even when
timeouts are lowered in the safe order (8000000us/10000ms ->
640000us/5000ms), a concurrent allocation can see a nonexistent pair:

CPU0                                  CPU1
__xe_exec_queue_alloc()               sysfs (lowering timeouts)
  READ_ONCE(preempt_timeout_us) =3D 8s
                                      preempt_timeout_store()
                                        WRITE_ONCE(..., 640000)
                                      job_timeout_store()
                                        WRITE_ONCE(..., 5000)
  READ_ONCE(job_timeout_ms) =3D 5000    <-- torn (8000000us, 5000ms) pair

The new queue is then clamped to a synthetic 4000000us preempt timeout and
permanently consumes the global drm_notice_once() with a misleading message.
Protecting the sched_props fields with a seqlock or lock would keep the
clamping check consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214075436.4095=
065-8-himal.prasad.ghimiray@intel.com?part=3D1
