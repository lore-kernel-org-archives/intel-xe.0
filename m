Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900F1606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9Y+Djf+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C46710E671;
	Wed,  9 Dec 2026 10:47:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69BD710E671
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:47:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9187A60D4A;
 Wed,  9 Dec 2026 10:47:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386D01F00936;
 Wed,  9 Dec 2026 10:47:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796813235;
 bh=nnEtmvO01vaGNUw8Bi/SRPwajWz/5PlAuzaMHhlpSjM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=g9Y+Djf+GgWmRbqFB0VKmbLMTTULHA0nGAgO3fUUg6o3+l8iHeJv5/mTz72YoA4ZD
 TIy5VFTvEWS9VjoDs1yN5kHesM4frUnQb1PecHk168Q+32l2JicFP2nNeU6kwvdPjr
 ztgg0fKMHxMwqXCV0voo2JiV9UCcqsOFz0wtomMm/WkXfEdZi9iu7Qm6HBm63WhJAX
 TyH4UYfDtI1fwCy4bFhVbD1IPdqY1er1DUzSt/4Rm3TIMZV2brY1w229A0wWaKuYrK
 nLwj/OJboitQzqJaylSazcb21xGAE76WEIYPaVeKUDVUBKWem4HTrORPitkRmUe7p8
 1gqHrOI5NTqrw==
Message-ID: <sashiko-outbox-258543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] drm/xe: Clamp preempt timeout to job timeout for
 non-LR exec queues
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209103750.3701714-7-himal.prasad.ghimiray@intel.com>
References: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
 <20261209103750.3701714-7-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:47:14 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/xe: xe_oa_enable_preempt_timeslice() bypasses non-LR
  preempt clamp
- [Low] drm/xe: __xe_exec_queue_alloc() mishandles zero GuC preempt
  timeout clamp
- [Low] drm/xe: missing READ_ONCE() on timeouts in
  __xe_exec_queue_alloc()
- [Low] drm/xe: commit log omits __xe_exec_queue_alloc() preempt clamp
  margin
--

commit c8b336857cdaeb7a087f0901dc1bd86cb0510705
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Clamp preempt timeout to job timeout for non-LR exec queues

This commit clamps the per-queue preemption timeout of non-LR exec queues
in __xe_exec_queue_alloc() based on job_timeout_ms minus a slack margin,
logging once when clamping occurs.

> A dma-fence job is killed by its TDR once it runs for job_timeout_ms, so
> a longer preempt timeout is never used by such a context. Clamp the
> per-queue preempt timeout of non-LR exec queues to the job timeout and
> notify once when this happens.

[Severity: Low]
Is the commit message accurate about what gets clamped?

__xe_exec_queue_alloc() subtracts min(1000 ms, job_timeout_ms / 2) from
job_timeout_ms before clamping, so preempt_timeout_us values shorter than
job_timeout_ms are also clamped downward on non-LR queues (for example,
values above 4000000 us under the default 5000 ms job_timeout_ms).

> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_e=
xec_queue.c
> index b1a8ef66ea474..2163713beee1c 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c

[ ... ]

> @@ -240,6 +243,20 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(s=
truct xe_device *xe,
>  				hwe->eclass->sched_props.preempt_timeout_us;
>  	q->sched_props.job_timeout_ms =3D
>  				hwe->eclass->sched_props.job_timeout_ms;
> +	if (!(vm && xe_vm_in_lr_mode(vm))) {
> +		u32 job_timeout_ms =3D q->sched_props.job_timeout_ms;
> +		u32 margin_ms =3D min_t(u32, XE_PREEMPT_TIMEOUT_MARGIN_MS,
> +				      job_timeout_ms / 2);
> +		u64 max_preempt_us =3D (u64)(job_timeout_ms - margin_ms) * USEC_PER_MS=
EC;

[Severity: Low]
Can plain reads of hwe->eclass->sched_props.job_timeout_ms and
preempt_timeout_us race with sysfs updates and underflow max_preempt_us?

job_timeout_store() and preempt_timeout_store() update these fields
locklessly with WRITE_ONCE().  Without READ_ONCE(), the compiler can
reload job_timeout_ms across the margin calculation:

CPU0 (__xe_exec_queue_alloc)       CPU1 (job_timeout_store)
read job_timeout_ms -> 5000
margin_ms =3D 1000
                                   WRITE_ONCE(..., 500)
reload job_timeout_ms -> 500
500 - 1000                         <-- u32 underflow, defeats clamp

Using READ_ONCE() when copying both properties from hwe->eclass prevents
the data race and guarantees a single snapshot for the clamp arithmetic.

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
Does this clamp handle a zero timeout safely for GuC?

In GuC, preempt_timeout_us =3D=3D 0 disables the preemption timeout
completely (as used in xe_oa_disable_preempt_timeslice()), while 1 us is
the minimum finite timeout (as in set_min_preemption_timeout()).  Because
DRM_XE_JOB_TIMEOUT_MIN and DRM_XE_PREEMPT_TIMEOUT_MIN have no Kconfig
range directive preventing 0, a job_timeout_ms of 0 yields
max_preempt_us =3D 0 and overwrites a positive preempt_timeout_us with 0,
turning the clamp into an infinite timeout.

Conversely, a configured preempt_timeout_us of 0 fails the >
max_preempt_us check and leaves an infinite preemption timeout unclamped
on non-LR exec queues.

[Severity: Medium]
Can xe_oa_enable_preempt_timeslice() overwrite this clamped timeout with
the unclamped engine-class value?

When an OA stream with DRM_XE_OA_PROPERTY_NO_PREEMPT is opened on a
non-LR render or compute exec queue and later disabled or closed,
xe_oa_enable_preempt_timeslice() restores
stream->hwe->eclass->sched_props.preempt_timeout_us via
q->ops->set_preempt_timeout().  guc_exec_queue_set_preempt_timeout()
writes that unclamped value straight to q->sched_props.preempt_timeout_us
and reprograms GuC, re-exposing waiting non-LR workloads to premature TDR
timeouts.

Either saving and restoring the queue's original preempt_timeout_us in OA
or applying the non-LR clamp in set_preempt_timeout() would preserve the
clamp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209103750.3701=
714-6-himal.prasad.ghimiray@intel.com?part=3D1
