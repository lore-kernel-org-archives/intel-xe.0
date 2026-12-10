Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95BF606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 13:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OrN4xYNQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 71A44112AA3;
	Thu, 10 Dec 2026 13:16:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 815BD112AA3
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 13:16:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 733C0605C4;
 Thu, 10 Dec 2026 13:16:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1850A1F0092B;
 Thu, 10 Dec 2026 13:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796908586;
 bh=QrQtrKsl2XmhU2CIZgpDw27p6wIE/ykGdBcv0XvyVOc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=OrN4xYNQ2ZXeHEKMF0GpgTr7xi9ULCq2xWKTnDr9sfdGiwBIk/DF86IdfB/3oYB2c
 8CZuG3qpuWbRr9UY0wK/ypW1fu9J7HG9szYfwWF035lFZXc6DVOCArz0FtCWXeYibY
 vHCCITfsj8qeEW4erJdSHPOmv3Gw3sUtE5jL+HdPOqBMhESNJQwLjgl4u+AM215d57
 nv6h9bgHEddFoougSh3LuToEjT2XLrsN89bVUi9mGIajU1DHioSMQxOMw+T1gLutk5
 yR6eyRfYRhxdAG7/x9EWbuGwlkhvfAEqvVXh8Q5WE2+2ubc1m5HvFiOQdJsD1lVpoe
 ibOuF3i7NBPWA==
Message-ID: <sashiko-outbox-261128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] drm/xe: Add a Kconfig default preempt timeout
 for compute engines
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210120331.3741808-14-himal.prasad.ghimiray@intel.com>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
 <20261210120331.3741808-14-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:16:25 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: default 7.5s CCS preempt timeout inflates RCS TDR
  hold-off
- [Low] drm/xe: docs omit 5000 ms floor for compute job_timeout_ms
- [Low] drm/xe: 32-bit signed overflow in hw_engine_init_early() timeout
  calc
--

commit c792ce4c6c941ad2a1b90cfa46a5b925c968f99c
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Add a Kconfig default preempt timeout for compute engines

This commit adds CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS (defaulting to 7.5s)
and uses it as the initial preempt timeout for compute engines, and for
render engines on GTs without compute engines, along with a derived
default job timeout.

> diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kcon=
fig.profile
> index dd3985e502b8a..acb10f80c6081 100644
> --- a/drivers/gpu/drm/xe/Kconfig.profile
> +++ b/drivers/gpu/drm/xe/Kconfig.profile

[ ... ]

> @@ -52,6 +53,25 @@ config DRM_XE_PREEMPT_TIMEOUT
> =20
>  	  The range userspace may write via sysfs is bounded by
>  	  DRM_XE_PREEMPT_TIMEOUT_MIN and DRM_XE_PREEMPT_TIMEOUT_MAX.
> +config DRM_XE_PREEMPT_TIMEOUT_CCS
> +	int "Default preempt timeout for compute engines (us, jiffy granularity=
)"
> +	default 7500000 # microseconds
> +	range DRM_XE_PREEMPT_TIMEOUT_MIN DRM_XE_PREEMPT_TIMEOUT_MAX
> +	help
> +	  Initial preemption timeout (in microseconds) for the compute engine
> +	  class, and for the render engine class on GTs without compute
> +	  engines, used instead of DRM_XE_PREEMPT_TIMEOUT.
> +
> +	  Compute contexts using thread-group preemption can only be
> +	  preempted once the dispatched thread groups complete, so a short
> +	  timeout resets well behaved compute work under concurrency.
> +
> +	  The default job timeout of these engine classes is this value plus
> +	  1s, capped at DRM_XE_JOB_TIMEOUT_MAX.

[Severity: Low]
Does this help text (and the commit message) omit the 5000 ms floor
enforced in hw_engine_init_early()?  When DRM_XE_PREEMPT_TIMEOUT_CCS is
set to 4000000 us or less, the initial job_timeout_ms stays at 5000 ms
rather than the preempt timeout plus 1s.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw=
_engine.c
> index 7f304b9fe0e1c..4ac844e9658f1 100644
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
> +				    DIV_ROUND_UP(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC) +
> +				    XE_PREEMPT_TIMEOUT_MARGIN_MS)) :
> +			5 * 1000;

[Severity: Low]
Can DIV_ROUND_UP(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC)
overflow signed 32-bit long on 32-bit builds?

USEC_PER_MSEC is 1000L and DRM_XE_PREEMPT_TIMEOUT_MAX has no upper range
bound in Kconfig.profile.  If DRM_XE_PREEMPT_TIMEOUT_CCS is configured
within 998 of INT_MAX, adding 1000L - 1 overflows at compile time,
breaking CONFIG_WERROR builds or wrapping to a negative value that
saturates job_timeout_ms to XE_HW_ENGINE_JOB_TIMEOUT_MAX.  Using
DIV_ROUND_UP_ULL() avoids the overflow.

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

[Severity: Medium]
Does raising the default CCS preempt_timeout_us to 7.5s inflate RCS TDR
recovery latency on GTs with CCS engines, even when no compute workload
is running?

job_held_off_by_preemption() unconditionally pulls the CCS preempt
timeout into RCS TDR checks:

drivers/gpu/drm/xe/xe_guc_submit.c:job_held_off_by_preemption() {
    ...
	if (q->class =3D=3D XE_ENGINE_CLASS_RENDER ||
	    q->class =3D=3D XE_ENGINE_CLASS_COMPUTE) {
		struct xe_hw_engine_class_intf *eclass =3D q->gt->eclass;

		preempt_timeout_us =3D
			max3(preempt_timeout_us,
			     READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeou=
t_us),
			     READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeo=
ut_us));
	}
    ...
	return ktime_us_delta(now, job->held_off_since) <=3D preempt_timeout_us;
}

With RCS job_timeout_ms still at 5.0s, an unstarted RCS job hits TDR at
5.0s, takes XE_FORCEWAKE_ALL and captures a manual engine snapshot in
guc_exec_queue_timedout_job(), then sees 5.0s <=3D 7.5s and rearms for
another 5.0s, doubling GT reset latency from 5.0s to 10.0s.

On SR-IOV VFs, a hung RCS shader that does not context-switch keeps its
LRC ctx_timestamp stuck, so check_timeout() clears job->held_off_since
at 5.0s and then credits only 5.0s against the 7.5s threshold at 10.0s,
rearming a third time and delaying recovery from 10.0s to 15.0s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210120331.3741=
808-8-himal.prasad.ghimiray@intel.com?part=3D6
