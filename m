Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF42E606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7ie9YoV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7006210E689;
	Wed,  9 Dec 2026 10:47:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1BE810E689
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:47:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2601960E03;
 Wed,  9 Dec 2026 10:47:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C083C1F0092B;
 Wed,  9 Dec 2026 10:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796813250;
 bh=2s7iuETB63V/SibKitCR3hWQpNrSnPfz2rz+k4I0rwA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=d7ie9YoVbNLiDcAxMrQCty9nJIIyx6hozDYutNgZM4oR8dgNvzN1J0koeRDgKWxgn
 ax9FtITkXcjDfLZb8iar/5jWQ8gDGlIFDu+OLrsoaupweJBPMP2z2gxtZ4kLvj1eIj
 iNqpqwMySGFLpMa9I+K46C4wyB19o9Eq3JktZaylxnE5/5qV/xh2eTaCefu3AcHMP1
 y5flxT2xk2bfFexEoKQELmlGIV3qBtOwLTOqIpsYIC7tKW9hK8fx+httKLDwGMINSo
 OoPLF+HxPgEeRsJVgvd/XGAEhndvMgN/nAYmHw0Zct12rapJraS7NcBOiecCquKd+w
 NjRl9tELJri4Q==
Message-ID: <sashiko-outbox-258545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/xe: Add a Kconfig default preempt timeout for
 compute engines
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261209103750.3701714-10-himal.prasad.ghimiray@intel.com>
References: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
 <20261209103750.3701714-10-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 10:47:30 +0000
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
- [High] drm/xe: 7.5s CCS preempt timeout exceeds 5s TDR wait causing GT
  resets
- [Medium] drm/xe: missing Kconfig range on DRM_XE_PREEMPT_TIMEOUT_CCS
  breaks build
- [Low] drm/xe: Kconfig.profile job timeout help text contradicts CCS
  default
- [Low] drm/xe: truncating division in hw_engine_init_early() clamps CCS
  queues
--

commit 009bc30ab2fbfb22b761563692d7f9935bab8a79
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Add a Kconfig default preempt timeout for compute engines

This commit adds a Kconfig option DRM_XE_PREEMPT_TIMEOUT_CCS defaulting to
7.5 seconds for the compute engine class on all platforms, and scales the
default compute job timeout to the preempt timeout plus one second capped at
DRM_XE_JOB_TIMEOUT_MAX.

> diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kcon=
fig.profile
> index dd3985e502b8a..4e3c27a37085a 100644
> --- a/drivers/gpu/drm/xe/Kconfig.profile
> +++ b/drivers/gpu/drm/xe/Kconfig.profile
> @@ -52,6 +52,20 @@ config DRM_XE_PREEMPT_TIMEOUT
> =20
>  	  The range userspace may write via sysfs is bounded by
>  	  DRM_XE_PREEMPT_TIMEOUT_MIN and DRM_XE_PREEMPT_TIMEOUT_MAX.
> +config DRM_XE_PREEMPT_TIMEOUT_CCS
> +	int "Default preempt timeout for compute engines (us, jiffy granularity=
)"
> +	default 7500000 # microseconds

[Severity: Medium]
Does omitting a Kconfig range directive here break builds for existing
configs?

If a CONFIG_EXPERT=3Dy config already sets DRM_XE_PREEMPT_TIMEOUT_MAX below
7500000 (for example 1000000), make olddefconfig assigns the 7500000 default
unclamped and compilation fails at the new BUILD_BUG_ON() in
xe_hw_engines_init_early().

Adding "range DRM_XE_PREEMPT_TIMEOUT_MIN DRM_XE_PREEMPT_TIMEOUT_MAX" lets
Kconfig clamp out-of-range defaults automatically and reject invalid
interactive input.

> +	help
> +	  Initial preemption timeout (in microseconds) for the compute engine
> +	  class, used instead of DRM_XE_PREEMPT_TIMEOUT.
> +
> +	  Compute contexts using thread-group preemption can only be
> +	  preempted once the dispatched thread groups complete, so a short
> +	  timeout resets well behaved compute work under concurrency.
> +
> +	  It can be changed at runtime via the sysfs preempt_timeout_us knob
> +	  and must be within DRM_XE_PREEMPT_TIMEOUT_MIN and
> +	  DRM_XE_PREEMPT_TIMEOUT_MAX.

[Severity: Low]
Should this help text and the DRM_XE_JOB_TIMEOUT_MIN help text above be
updated to stay consistent?

DRM_XE_JOB_TIMEOUT_MIN still states that the job timeout default (5000 ms)
is hardcoded in the driver and not configurable via Kconfig, while this
commit derives the compute default job_timeout_ms (8500 ms with defaults)
from DRM_XE_PREEMPT_TIMEOUT_CCS without mentioning that effect here.

> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw=
_engine.c
> index 7f304b9fe0e1c..5cff35a47e704 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> @@ -546,13 +546,21 @@ static void hw_engine_init_early(struct xe_gt *gt, =
struct xe_hw_engine *hwe,
> =20
>  	hwe->eclass =3D &gt->eclass[hwe->class];
>  	if (!hwe->eclass->sched_props.job_timeout_ms) {
> -		hwe->eclass->sched_props.job_timeout_ms =3D 5 * 1000;
> +		/* A CCS job may wait out another context's preempt timeout before run=
ning */
> +		hwe->eclass->sched_props.job_timeout_ms =3D
> +			hwe->class =3D=3D XE_ENGINE_CLASS_COMPUTE ?
> +			min_t(u32, XE_HW_ENGINE_JOB_TIMEOUT_MAX,
> +			      max_t(u32, 5 * 1000,
> +				    XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS / USEC_PER_MSEC + 1000)) :
> +			5 * 1000;

[Severity: Low]
Can truncating division by USEC_PER_MSEC cause __xe_exec_queue_alloc() to
warn and clamp non-LR compute queues?

If CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS is a non-multiple of 1000 us above
4000000 us (for example 7500500), integer division drops the remainder and
leaves less than the 1000 ms margin checked in __xe_exec_queue_alloc(),
triggering drm_notice_once() and clamping preempt_timeout_us down.

Using DIV_ROUND_UP(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC) +
XE_PREEMPT_TIMEOUT_MARGIN_MS (matching job_held_off_by_preemption()) avoids
the truncation and keeps the margin constant in one place.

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
> +			hwe->class =3D=3D XE_ENGINE_CLASS_COMPUTE ?
> +			XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS : XE_HW_ENGINE_PREEMPT_TIMEOUT;

[Severity: High]
Does raising the default CCS preempt_timeout_us to 7.5 seconds alongside an
8.5 second job_timeout_ms cause every hung non-LR compute job to escalate
into a full GT reset?

With job_timeout_ms at 8500 ms, __xe_exec_queue_alloc() no longer clamps
non-LR CCS queues below 7.5s, so GuC uses the full 7.5s preemption timeout.
When a non-preemptible compute job hits its job timeout,
guc_exec_queue_timedout_job() enters with skip_timeout_check set to false:

drivers/gpu/drm/xe/xe_guc_submit.c:guc_exec_queue_timedout_job() {
	...
			disable_scheduling(primary, skip_timeout_check);
		}
	...
		ret =3D wait_event_timeout(guc->ct.wq,
					 !xe_uc_fw_is_running(&guc->fw) ||
					 !exec_queue_pending_disable(primary) ||
					 xe_guc_read_stopped(guc) ||
					 vf_recovery(guc), HZ * 5);
		if (vf_recovery(guc))
			goto handle_vf_resume;
		if (!ret || xe_guc_read_stopped(guc)) {
trigger_reset:
			...
			xe_gt_reset_async(primary->gt);
	...
}

Because disable_scheduling() only calls set_min_preemption_timeout() when
immediate is true, GuC keeps the 7.5s preemption timeout.  The HZ * 5 wait
expires first, so every hung CCS job stalls for 5 extra seconds and triggers
xe_gt_reset_async(), disrupting all other workloads on the GT.

The earlier HZ * 5 wait in guc_exec_queue_timedout_job() and the HZ * 5
wait in disable_scheduling_deregister() can also expire early if a
non-immediate disable is already pending with the 7.5s timeout.

Passing immediate =3D true to disable_scheduling() on timeout and scaling
pending-disable waits with preempt_timeout_us (as
guc_exec_queue_wait_suspend_done() does) would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209103750.3701=
714-6-himal.prasad.ghimiray@intel.com?part=3D4
