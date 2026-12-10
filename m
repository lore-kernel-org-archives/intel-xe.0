Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D532C606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 12:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klzLsuaN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99A31112A3E;
	Thu, 10 Dec 2026 12:13:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07D2B112A3E
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 12:13:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2AC87618F3;
 Thu, 10 Dec 2026 12:13:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19F81F0092B;
 Thu, 10 Dec 2026 12:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796904796;
 bh=VYhYyW7PyKZT+XbC+UyKEo5RzQX38wrJ+yI1zjicsTM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=klzLsuaNfb6Pg+zFOPCFrRpcndb8dTKP8V4kc6hRhxZ4pgLyBGTu5H0X/bQJYqqLv
 xZlOJtSsD1Mjd8XnjUCg4RpO6PiJ/Qll/ESIqz9IQ/mfr1zWkIZ6k58KPVMMKzYLS5
 A1/XH0YFjMK7QfcrDMf1uIATb3v+iAB4P9o2PHufT4lJU8vqnF8VBbI3VmwSnXZJhv
 pCiHkJnIZ7UJflJFQRS+oCjGkE+QNFK2oFZzTgpHjw2lKUHuoRY0Cuc7wCDaXZVizT
 /jzLPhIZtnzqMzpGHkudCYJV8xl2FZje85Q89rVDt8ZYJv06ZnziKfVckPNyo/A6xL
 /cJ1U45blUltQ==
Message-ID: <sashiko-outbox-261000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] drm/xe: Keep preempt timeout below job timeout
 for non-LR exec queues
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210120331.3741808-9-himal.prasad.ghimiray@intel.com>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-9-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 12:13:16 +0000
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
- [Low] drm/xe: clamp math in __xe_exec_queue_alloc() mishandles 0 and 1
  ms timeouts
--

commit f9006c34d2af8cfee72e749aca913ea62f0a8355
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Keep preempt timeout below job timeout for non-LR exec queues

This commit clamps preempt_timeout_us for newly allocated non-LR exec queues
to stay at least min(1s, job_timeout_ms / 2) below job_timeout_ms, logging a
notice once when clamping occurs.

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
Can this clamping math mishandle 0 and 1 ms timeouts?

When job_timeout_ms is 1 ms (the default CONFIG_DRM_XE_JOB_TIMEOUT_MIN),
job_timeout_ms / 2 truncates margin_ms to 0 and leaves max_preempt_us at
1000 us with no margin below job_timeout_ms.

When CONFIG_DRM_XE_JOB_TIMEOUT_MIN is 0 and job_timeout_ms is set to 0,
max_preempt_us becomes 0 and overwrites positive preempt_timeout_us values
with 0, which disables preemption timeout in GuC instead of clamping to 1 u=
s.

When CONFIG_DRM_XE_PREEMPT_TIMEOUT_MIN is 0 and preempt_timeout_us is set to
0 (disabled in GuC), the greater-than check is false and leaves an infinite
preemption timeout unclamped.

Computing the margin in microseconds, treating preempt_timeout_us =3D=3D 0 =
as
exceeding max_preempt_us, and clamping max_preempt_us to at least 1 us would
handle all three cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210120331.3741=
808-8-himal.prasad.ghimiray@intel.com?part=3D1
