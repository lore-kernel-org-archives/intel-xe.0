Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830A1606A329
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhDoTsb3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 484C310E582;
	Mon, 14 Dec 2026 11:37:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 908B810E582
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:37:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 75B0741A30;
 Mon, 14 Dec 2026 11:37:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 461B91F01565;
 Mon, 14 Dec 2026 11:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797248268;
 bh=YfNLQfaU7kcFeiKBVPUY1M+n2io59M2ESLA5LjQTVyU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZhDoTsb3KSqLza151e5EPRyS24uW0MLDKrSQU4gA/PO55iVi97TnlEcoM7e/z+S6Z
 NjawDCFeXt8bIOAx1IuPC3ITC/eeJgwwAyRwHXBqNVq2BUJ/16sy2VVnk3aVlnCIVr
 3kgubVIl4uB3g+4WiMwBie1C72vhoPsEOnNKlAofcno0NAoNBFKqN4HC1pRlchg1eb
 7R1upu0HIlCIm9AWgdXL5T2LWTi79kjkB/qzLyVpv0YlBbrTf6Yb1fPRQmTHSS+gDg
 2/KpRooAald38EJbKPIUwSrzu3i8seKHz4TFOdf5fl+FdWEQHHvlGj6coGJev3WpLG
 H73vTRRNENbVQ==
Message-ID: <sashiko-outbox-268452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] drm/xe: Keep preempt timeout below job timeout
 for non-LR exec queues
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214112718.4100250-10-himal.prasad.ghimiray@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-10-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:37:47 +0000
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

commit 4fef3bdf5b572eb96aafd859378e469172808927
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Keep preempt timeout below job timeout for non-LR exec queues

This commit clamps preempt_timeout_us below job_timeout_ms minus a margin
when allocating non-LR exec queues and logs a one-time notice when clamping
occurs.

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
job_timeout_ms) pair?

eclass->sched_props has no lock or seqlock, and preempt_timeout_store() and
job_timeout_store() in xe_hw_engine_class_sysfs.c update the two fields with
bare WRITE_ONCE().  Even when root lowers both timeouts in order (for examp=
le
from 8000000 us / 10000 ms to 640000 us / 5000 ms, lowering preempt first):

CPU0                              CPU1
__xe_exec_queue_alloc()
  READ_ONCE(preempt_timeout_us)
    -> 8000000
                                  preempt_timeout_store()
                                    WRITE_ONCE(..., 640000)
                                  job_timeout_store()
                                    WRITE_ONCE(..., 5000)
  READ_ONCE(job_timeout_ms)
    -> 5000
  8000000 > 4000000               <-- synthetic clamp and notice_once

The new exec queue gets a synthetic preempt_timeout_us of 4000000 us from a
pair that never existed, and the global drm_notice_once() is permanently
consumed with a misleading message.  Protecting the timeout pair with a
seqcount or spinlock would keep readers consistent with sysfs updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112718.4100=
250-9-himal.prasad.ghimiray@intel.com?part=3D1
