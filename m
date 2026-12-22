Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC885606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFP2SC7R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82ED610E9DD;
	Tue, 22 Dec 2026 15:49:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0DDB10EA72
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:49:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E3B3A61D4C;
 Tue, 22 Dec 2026 15:49:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8713F1F000D9;
 Tue, 22 Dec 2026 15:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797954567;
 bh=Y4200xKkMohNykhl0871Ak31gZZpOLu2hdGNBID7anY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nFP2SC7RpcurpUzF5k5RuAnVGUFVu4pZk/sfFmJU/mxXcsiE/WdS/sQcawBm+3iNY
 plO/uaxo0GaY+L781LjD3i4KU5LXF7TfxyCi8+g6LXsdnT6LNS6USeONhDL63i+Skf
 +Lg+vm/P190o2zyIrHXpmzLGkP4kdkddw6mSUuQoZdV0cyV/r0ewM/G9oEr9u96nAT
 61BAcIBLVHLcPAqdU/ZSh+c2li2SprktqyufRudPAhysCUqv6xK1ixJ/obOJvHbHYi
 qGBlfJcU85nEY70RZaX+n1OLAQKrYc+88L8VchKemkadoPD/Qno86euSL/2PoCxNbS
 sLVPrcwHV+oZQ==
Message-ID: <sashiko-outbox-284551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/7] drm/xe: Add a Kconfig default preempt timeout
 for compute engines
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261222153843.2172841-15-himal.prasad.ghimiray@intel.com>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
 <20261222153843.2172841-15-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 15:49:27 +0000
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
- [Medium] drm/xe: xe_oa_stream_drain() times out early on RCS under CCS
  hold-off
--

commit 30d8add897346c00880726c5f6f0b1c01e2c0bd3
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

drm/xe: Add a Kconfig default preempt timeout for compute engines

This commit adds DRM_XE_PREEMPT_TIMEOUT_CCS (defaulting to 7.5s) as the
initial preempt timeout for compute engines, and for render engines on GTs
without CCS, while scaling their default job timeout accordingly.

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

[Severity: Medium]
Can raising the CCS preempt timeout to 7.5s while keeping RCS
job_timeout_ms at 5s cause xe_oa_stream_drain() to time out early on RCS
OA streams?

On GTs with both RCS and CCS, job_held_off_by_preemption() holds off an
unstarted RCS job's TDR for up to CCS preempt_timeout_us + 1s (8.5s by
default).  xe_oa_stream_drain() only waits for q->sched_props.job_timeout_ms
+ HZ (6s on RCS):

drivers/gpu/drm/xe/xe_oa.c:xe_oa_stream_drain() {
	...
	timeout =3D msecs_to_jiffies(q->sched_props.job_timeout_ms) + HZ;
	if (!dma_fence_wait_timeout(stream->last_fence, false, timeout))
		drm_err(&stream->oa->xe->drm, "Timed out waiting for OA batch\n");
}

If an OA stream on RCS (for example an OAG stream defaulting to rcs0 in
xe_oa_assign_hwe()) is torn down while a CCS workload takes between 6s and
7.5s to preempt, xe_oa_stream_drain() logs a timeout error and returns
with stream->last_fence still unsignaled.  xe_oa_stream_destroy() has
already cleared u->exclusive_stream and proceeds to tear down OA state, so
the queued OA batch can run once CCS yields and reprogram OA hardware
after teardown or interfere with a newly opened OA stream.

Should xe_oa_stream_drain() account for the cross-class preemption
hold-off when computing its wait timeout?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222153843.2172=
841-9-himal.prasad.ghimiray@intel.com?part=3D6
