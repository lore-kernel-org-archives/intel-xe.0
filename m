Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1724D606A33F
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5vMCcDY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1EAC10F52B;
	Mon, 14 Dec 2026 11:35:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5566A10F52E
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:35:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 82D43620F4;
 Mon, 14 Dec 2026 11:34:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296E11F00936;
 Mon, 14 Dec 2026 11:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797248099;
 bh=65cVGQDkv2XXgHTxWFvAN7PEX2LCOfingHFAaN8rK7E=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=R5vMCcDYhoxupodFEqqIsk7By+muP21L5hmoSq1WBNbqX+f+sE7rUJplT9fkaFY8X
 I5+INU066LE/wFvMnP0hNdCUBEZELbSSkJlJwbYejhuZ3ypjGu1PY6Og+7f1Zkwm9X
 jnsLwH+VJ7d/MIWCjZ5/hYO2Yk7H7DK2hrAc78zQyn1R/PjU1j/xNc6Zd8dnjBmfXv
 zcbOaLceLTAsRN16nbhEQdueP+0lU42iAkiJvzwj0NxfXBOmQT2AVx9dI1GSdHX/r+
 bFO0HtdLel0inOkW7MnYrlSpByDkVU28E/gYTFLCm6WefsFVEcaSuRT2Olu7PF0FST
 /I97shOwIaX9w==
Message-ID: <sashiko-outbox-268445@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/7] drm/xe: Add a Kconfig default preempt timeout
 for compute engines
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214112718.4100250-15-himal.prasad.ghimiray@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-15-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 11:34:58 +0000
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
- [Medium] drm/xe: 7.5s CCS preempt timeout inflates RCS TDR and leaks
  snapshots
--

commit b095fbc9015053b25abe663de7648324cdd54c7b
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Add a Kconfig default preempt timeout for compute engines

This commit adds CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS (defaulting to 7.5s)
for the compute engine class, and for the render engine class on GTs
without CCS, and scales their default job_timeout_ms to match.

> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw=
_engine.c
> index 7f304b9fe0e1c..17c16edbcb48e 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
[ ... ]
> @@ -545,14 +546,26 @@ static void hw_engine_init_early(struct xe_gt *gt, =
struct xe_hw_engine *hwe,
>  	hwe->engine_id =3D id;
> =20
>  	hwe->eclass =3D &gt->eclass[hwe->class];
> +	/* Without CCS, compute workloads run on RCS */
> +	compute =3D hwe->class =3D=3D XE_ENGINE_CLASS_COMPUTE ||
> +		  (hwe->class =3D=3D XE_ENGINE_CLASS_RENDER && !CCS_INSTANCES(gt));
>  	if (!hwe->eclass->sched_props.job_timeout_ms) {
> -		hwe->eclass->sched_props.job_timeout_ms =3D 5 * 1000;
> +		/* A compute job may wait out another context's preempt timeout before=
 running */
> +		hwe->eclass->sched_props.job_timeout_ms =3D
> +			compute ?
> +			min_t(u32, XE_HW_ENGINE_JOB_TIMEOUT_MAX,
> +			      max_t(u32, 5 * 1000,
> +				    DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC=
) +
> +				    XE_PREEMPT_TIMEOUT_MARGIN_MS)) :
> +			5 * 1000;
>  		hwe->eclass->sched_props.job_timeout_min =3D XE_HW_ENGINE_JOB_TIMEOUT_=
MIN;
>  		hwe->eclass->sched_props.job_timeout_max =3D XE_HW_ENGINE_JOB_TIMEOUT_=
MAX;
>  		hwe->eclass->sched_props.timeslice_us =3D 1 * 1000;
>  		hwe->eclass->sched_props.timeslice_min =3D XE_HW_ENGINE_TIMESLICE_MIN;
>  		hwe->eclass->sched_props.timeslice_max =3D XE_HW_ENGINE_TIMESLICE_MAX;
> -		hwe->eclass->sched_props.preempt_timeout_us =3D XE_HW_ENGINE_PREEMPT_T=
IMEOUT;
> +		hwe->eclass->sched_props.preempt_timeout_us =3D
> +			compute ? XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS :
> +			XE_HW_ENGINE_PREEMPT_TIMEOUT;
>  		hwe->eclass->sched_props.preempt_timeout_min =3D XE_HW_ENGINE_PREEMPT_=
TIMEOUT_MIN;
>  		hwe->eclass->sched_props.preempt_timeout_max =3D XE_HW_ENGINE_PREEMPT_=
TIMEOUT_MAX;

[Severity: Medium]
Does raising the default CCS preempt_timeout_us to 7.5s while keeping RCS
job_timeout_ms at 5s leak devcoredump snapshots and inflate RCS hang
recovery on GTs with CCS engines?

Because job_held_off_by_preemption() unconditionally pulls CCS's
preempt_timeout_us into RCS TDR checks, an RCS job waiting on a CCS
preemption at 5s is now held off by default.  Before check_timeout()
rearms, guc_exec_queue_timedout_job() captures a snapshot:

drivers/gpu/drm/xe/xe_guc_submit.c:guc_exec_queue_timedout_job() {
	...
	if (!xe_device_is_in_reset(xe) && !exec_queue_killed(q) && !xe->devcoredum=
p.captured &&
	    !xe_guc_capture_get_matching_and_lock(q)) {
		...
		xe_engine_snapshot_capture_for_queue(q);
	}

	if (!skip_timeout_check && !check_timeout(q, job))
		goto rearm;
	...
}

If the held-off job then finishes cleanly, xe_devcoredump() never runs and
snapshot.hwe[id] and matched_node stay populated while captured stays
false.  A later TDR on another engine class overwrites snapshot.hwe[id]
with NULL without freeing it and overwrites matched_node, leaking both.

On SR-IOV VFs, a hung non-context-switching RCS shader also sees recovery
grow from 10s to 15s: check_timeout() clears job->held_off_since at 5s
when sample_timestamp is U64_MAX, so at 10s job_held_off_by_preemption()
credits only 5s against the 7.5s timeout and rearms for a third cycle.

Unstarted RCS hang recovery also doubles from 5s to 10s even with no CCS
activity, and neither Kconfig.profile nor the commit message mentions
that DRM_XE_PREEMPT_TIMEOUT_CCS affects RCS TDR on GTs with CCS engines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214112718.4100=
250-9-himal.prasad.ghimiray@intel.com?part=3D6
