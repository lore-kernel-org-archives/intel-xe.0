Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD6F8606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LaYMCfEs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9701210E0DE;
	Mon, 14 Dec 2026 08:08:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A68210F32F
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:08:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C459F400E3;
 Mon, 14 Dec 2026 08:08:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938511F00936;
 Mon, 14 Dec 2026 08:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797235705;
 bh=NZ3xNFsO0XrvywCMiUXGEtwfam3KCFap4YxYaYNGBZ8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LaYMCfEsNwsSfaV7KQuLVmCSa/iEVynp2CjkU5JjLqaexFi3DhG5Hcgp5YWZIkvAW
 uM7i8JRlKmHAnx50sSJvpz5lBO3TUYi/YgIFh95Ptapfver1QrzbVM+TA9AV+ygi28
 hSBS6BmUo/9UmG9p/kREKWeh1MrLrQ6cc/pBkED5aWplTil3O8RnCVBZ+VkWG/GfxO
 GCTpqg0Ll9e9VeqLY0Xr4miG7SdQNtcZ981VCL0wEz5CGSs+UaVEmrrS+haAgsPGLG
 oA/B3U5n9K76SjIgz/1QdDcSei1J1TCbeinDqqZQNmxccAA6QOiQMc95pd1OBzNpYF
 deoIoqzdICeJg==
Message-ID: <sashiko-outbox-268063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] drm/xe: Add a Kconfig default preempt timeout
 for compute engines
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261214075436.4095065-14-himal.prasad.ghimiray@intel.com>
References: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
 <20261214075436.4095065-14-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:08:25 +0000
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
- [Medium] drm/xe: 7.5s default CCS preempt timeout inflates RCS TDR
  recovery latency
--

commit b4529634a73fdbe3a96d19ecf01f2387c48a8876
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Add a Kconfig default preempt timeout for compute engines

This commit adds DRM_XE_PREEMPT_TIMEOUT_CCS (defaulting to 7.5s) as the
initial preemption timeout for compute engines, and for render engines on
GTs without compute engines, and derives their default job timeout from it.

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

[Severity: Medium]
Does raising the default CCS preempt_timeout_us to 7.5s while leaving RCS
job_timeout_ms at 5s inflate RCS TDR recovery latency on GTs with CCS
engines, even when no compute workload is running?

Commit "drm/xe: Let the TDR wait out the preempt timeout before escalating"
pulls the CCS preempt timeout into every RCS hold-off check regardless of
CCS activity:

drivers/gpu/drm/xe/xe_guc_submit.c:job_held_off_by_preemption() {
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
	if (!job->held_off_since)
		job->held_off_since =3D ktime_sub(now, ms_to_ktime(timeout_ms));

	return ktime_us_delta(now, job->held_off_since) <=3D preempt_timeout_us;
}

For a hung RCS shader on an SR-IOV VF (where xe_lrc_context_timestamp()
returns the static LRC timestamp), check_timeout() sees ctx_timestamp !=3D
U64_MAX on the first TDR at 5s, clears job->held_off_since to 0, records
sample_timestamp, and rearms.

On the second TDR at 10s, job_held_off_by_preemption() credits only 5s
against the 7.5s CCS preempt timeout and rearms again, extending hang
recovery from 10s to 15s.

Unstarted RCS jobs also double from 5s to 10s before recovery, and
guc_exec_queue_timedout_job() takes XE_FORCEWAKE_ALL and captures a manual
engine snapshot via xe_engine_snapshot_capture_for_queue() at 5s before
check_timeout() rearms.

Neither the commit message nor the DRM_XE_PREEMPT_TIMEOUT_CCS Kconfig help
text notes that raising this default also extends RCS TDR recovery on GTs
with CCS engines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214075436.4095=
065-8-himal.prasad.ghimiray@intel.com?part=3D6
