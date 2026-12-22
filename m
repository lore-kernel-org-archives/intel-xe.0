Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2269606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXQVpn12
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B42A910E077;
	Tue, 22 Dec 2026 17:17:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D43FF10E077
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:17:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A541F42EAC;
 Tue, 22 Dec 2026 17:17:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771E81F000D9;
 Tue, 22 Dec 2026 17:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797959871;
 bh=4Of1qBNnO9KLE/gLHWIIZTMHJUIkPGiJROT30WAFP2M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QXQVpn12co8f/fvJKCKUXBgFT8jptZ3XIWxf8KWg20eomz6H6p63erZD4xnpQP4hM
 6/po43Ptb8dvmmPG3I9L4DSTKve0IdAJqqAjD3nkTyKzGNI9io7fPjrS8nVJ14E7bg
 U/zwdZ2N8LYmA3v1crEk2xWV9BP/Y4RiS6YnbjXUAyuMLn/BQgDaXRkINyjYH5j73g
 uJhpXBLO959q2V9jKbjP3p3LMgFixww7UgA8aYWBEeVe19NRGMDccGDrzuAs6mU/8W
 6wzKXvSLykmAnA/TxTPabPgVpBX7jeZ+WTUhjali042KLZAXPPeL7NHlNdOhR1vAfC
 GgBIfHCNrmf0Q==
Message-ID: <sashiko-outbox-284702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/8] drm/xe: Add a Kconfig default preempt timeout
 for compute engines
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222165518.2200388-17-himal.prasad.ghimiray@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-17-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:17:51 +0000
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
- [Medium] drm/xe: CCS preempt timeout inflates RCS hang recovery in
  check_timeout()
--

commit 8bf00826d23c334a2688d7f250f75605ce806fcf
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Add a Kconfig default preempt timeout for compute engines

This commit adds the DRM_XE_PREEMPT_TIMEOUT_CCS Kconfig option (defaulting
to 7.5s) as the initial preemption timeout for compute engines, and for
render engines on GTs without compute engines.  It also scales the default
job timeout of those engine classes to the preempt timeout plus 1s,
clamped between 5s and DRM_XE_JOB_TIMEOUT_MAX.

> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw=
_engine.c
> index 7f304b9fe0e1c..2056a5f1e3544 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c

[ ... ]

> @@ -545,14 +546,35 @@ static void hw_engine_init_early(struct xe_gt *gt, =
struct xe_hw_engine *hwe,
>  	hwe->engine_id =3D id;
> =20
>  	hwe->eclass =3D &gt->eclass[hwe->class];
> +	/* Without CCS, compute workloads run on RCS */
> +	compute =3D hwe->class =3D=3D XE_ENGINE_CLASS_COMPUTE ||
> +		  (hwe->class =3D=3D XE_ENGINE_CLASS_RENDER && !CCS_INSTANCES(gt));
>  	if (!hwe->eclass->sched_props.job_timeout_ms) {
> -		hwe->eclass->sched_props.job_timeout_ms =3D 5 * 1000;
> +		u32 job_timeout_ms =3D 5 * 1000;
> +
> +		if (compute) {
> +			/*
> +			 * A compute job may wait out another context's preempt
> +			 * timeout before running.
> +			 */
> +			u32 preempt_ms =3D DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS,
> +							  USEC_PER_MSEC);
> +
> +			job_timeout_ms =3D max(job_timeout_ms,
> +					     preempt_ms + XE_PREEMPT_TIMEOUT_MARGIN_MS);
> +			job_timeout_ms =3D min_t(u32, job_timeout_ms,
> +					       XE_HW_ENGINE_JOB_TIMEOUT_MAX);
> +		}
> +
> +		hwe->eclass->sched_props.job_timeout_ms =3D job_timeout_ms;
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
Does raising the default CCS preempt_timeout_us to 7.5s while leaving RCS
job_timeout_ms at 5s inflate render hang recovery on GTs with both RCS and
CCS?

xe_exec_queue_preempt_hold_off_us() unconditionally uses max3(preempt_us,
rcs_us, ccs_us) plus the 1s margin (8.5s) for every render queue, even
when no compute workload is active.

When an unstarted RCS job hits TDR at 5s, check_timeout() ->
job_held_off_by_preemption() holds it off and returns
DRM_GPU_SCHED_STAT_NO_HANG, so drm_sched_job_timedout() rearms work_tdr
for a full 5s sched->timeout, doubling unstarted RCS recovery to 10s.

Started RCS jobs that hang with a stuck context timestamp also hit
job_held_off_by_preemption() on the second TDR at 10s (after the first TDR
samples ctx_timestamp and clears held_off_since), rearming for a third 5s
cycle and pushing recovery from 10s to 15s.

The commit message and the DRM_XE_PREEMPT_TIMEOUT_CCS Kconfig help text
also understate this by saying the 7.5s value bounds how long the render
TDR waits for an unstarted job, omitting both the 10s rearm quantization
and the extra 5s delay on stuck-timestamp started jobs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222165518.2200=
388-10-himal.prasad.ghimiray@intel.com?part=3D7
