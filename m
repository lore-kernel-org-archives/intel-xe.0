Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC63260C28A1
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 17:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U5EKylP5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9287E10EE4B;
	Mon, 21 Dec 2026 17:42:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5767B10EE4B
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 17:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797874914; x=1829410914;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=NmG69LXUDrTFrDVyR5q0Aa6z7NhwusQTgsT2EWbsXPY=;
 b=U5EKylP5f8pDYvxHoaWoTf1jtAW1Ziu4fo76+usXXc/WGGxxSOCT+Ggg
 vJv91JhupwaYQkEaEYABfdsn6CUUpL7kH+x0z7LWq6RW6BNvKPHW/Kmks
 r48gy0R50Mt6r4Hx8QHyU6jj5V+/aN9a4JkIgUufF1OT1rE9U4SNwMDjY
 rGDDB1b9oe6S23xDMMGKGkR90sOcrouI9GOG+q/QvrawBW3b5973hFlaC
 CsvCz4/FsdRuh6u6BotViQajNEjzDfst+UO1TOr0BUc5Al9pvr+FssdJq
 uxqr3lN2Zl4fodGYqjanR3y47u0RUBjnT8fmksCqIpc1DLYlIr5/A14zw w==;
X-CSE-ConnectionGUID: 79bixv5pS4uZMr+C4RZhcA==
X-CSE-MsgGUID: E6denN3KQMqnznr6RhVfBA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6853488"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6853488"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 09:41:53 -0800
X-CSE-ConnectionGUID: +YtJY6LDTyKSL4C6slaSEw==
X-CSE-MsgGUID: 2C/gVwATQMqHKBZz3qOmVw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18695599"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.245.152])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 09:41:52 -0800
Message-ID: <3459c5ff-5776-4f74-8ba4-6e6063f68099@intel.com>
Date: Mon, 21 Dec 2026 17:41:49 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] drm/xe: Add a Kconfig default preempt timeout for
 compute engines
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-15-himal.prasad.ghimiray@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261214112718.4100250-15-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 11:27, Himal Prasad Ghimiray wrote:
> Compute contexts using thread-group preemption can only be preempted
> once the thread groups already dispatched complete, so preemption
> latency is the remaining run time of those thread groups. With the
> 640ms default, well behaved compute work is reset whenever another
> context needs the engine. The preemption granularity is selected by
> userspace per context, so this is not specific to one platform.
> 
> Add DRM_XE_PREEMPT_TIMEOUT_CCS, defaulting to 7.5s as recommended by
> the compute side and matching i915's DRM_I915_PREEMPT_TIMEOUT_COMPUTE,
> and use it as the initial preempt timeout of the compute engine class
> on all platforms, and of the render engine class on GTs without CCS
> where compute work runs on RCS.
> 
> A compute job can sit unscheduled behind another context for up to
> that preempt timeout, so default the compute job timeout to the preempt
> timeout plus one second, but no less than 5s and no more than
> DRM_XE_JOB_TIMEOUT_MAX, to keep it from being reported as hung (8.5s
> with the defaults).
> 
> Both can still be changed at runtime through the sysfs
> preempt_timeout_us and job_timeout_ms knobs.
> 
> v2:
> - Also apply to RCS on GTs without CCS
> - Add Kconfig range for DRM_XE_PREEMPT_TIMEOUT_CCS (Sashiko)
> - Round up the derived job timeout using the margin define (Sashiko)
> - Update Kconfig help texts (Sashiko)
> - Use DIV_ROUND_UP_ULL() to avoid a 32-bit overflow (Sashiko)
> - Mention the 5s job timeout floor (Sashiko)
> 
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> ---
>   drivers/gpu/drm/xe/Kconfig.profile | 22 +++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_hw_engine.c  | 19 +++++++++++++++++--
>   drivers/gpu/drm/xe/xe_hw_engine.h  |  5 +++++
>   3 files changed, 43 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
> index dd3985e502b8..d4f9d0453333 100644
> --- a/drivers/gpu/drm/xe/Kconfig.profile
> +++ b/drivers/gpu/drm/xe/Kconfig.profile
> @@ -16,7 +16,8 @@ config DRM_XE_JOB_TIMEOUT_MIN
>   	  job_timeout_ms knob, regardless of privileges.
>   
>   	  Note: the job timeout default (5000 ms) is hardcoded in the driver
> -	  and is not configurable here. Use the sysfs job_timeout_ms knob at
> +	  and is not configurable here, except for engine classes using
> +	  DRM_XE_PREEMPT_TIMEOUT_CCS. Use the sysfs job_timeout_ms knob at
>   	  runtime to change the engine-class default.
>   config DRM_XE_TIMESLICE_MAX
>   	int "Hard upper limit for timeslice duration (us)"
> @@ -52,6 +53,25 @@ config DRM_XE_PREEMPT_TIMEOUT
>   
>   	  The range userspace may write via sysfs is bounded by
>   	  DRM_XE_PREEMPT_TIMEOUT_MIN and DRM_XE_PREEMPT_TIMEOUT_MAX.
> +config DRM_XE_PREEMPT_TIMEOUT_CCS
> +	int "Default preempt timeout for compute engines (us, jiffy granularity)"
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
> +	  1s, but no less than 5000 ms and no more than DRM_XE_JOB_TIMEOUT_MAX.
> +
> +	  It can be changed at runtime via the sysfs preempt_timeout_us knob
> +	  and must be within DRM_XE_PREEMPT_TIMEOUT_MIN and
> +	  DRM_XE_PREEMPT_TIMEOUT_MAX.
>   config DRM_XE_PREEMPT_TIMEOUT_MAX
>   	int "Hard upper limit for preempt timeout (us)"
>   	default 10000000 # microseconds
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
> index 7f304b9fe0e1..17c16edbcb48 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> @@ -516,6 +516,7 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
>   				 enum xe_hw_engine_id id)
>   {
>   	const struct engine_info *info;
> +	bool compute;
>   
>   	if (WARN_ON(id >= ARRAY_SIZE(engine_infos) || !engine_infos[id].name))
>   		return;
> @@ -545,14 +546,26 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
>   	hwe->engine_id = id;
>   
>   	hwe->eclass = &gt->eclass[hwe->class];
> +	/* Without CCS, compute workloads run on RCS */
> +	compute = hwe->class == XE_ENGINE_CLASS_COMPUTE ||
> +		  (hwe->class == XE_ENGINE_CLASS_RENDER && !CCS_INSTANCES(gt));
>   	if (!hwe->eclass->sched_props.job_timeout_ms) {
> -		hwe->eclass->sched_props.job_timeout_ms = 5 * 1000;
> +		/* A compute job may wait out another context's preempt timeout before running */
> +		hwe->eclass->sched_props.job_timeout_ms =
> +			compute ?
> +			min_t(u32, XE_HW_ENGINE_JOB_TIMEOUT_MAX,
> +			      max_t(u32, 5 * 1000,
> +				    DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC) +
> +				    XE_PREEMPT_TIMEOUT_MARGIN_MS)) :
> +			5 * 1000;

Maybe split this up a bit? I think easier to read:

u32 job_timeout_ms = 5 * 1000;

if (compute) {
         /*
          * A compute job may wait out another context's preempt
          * timeout before running.
          */
         u32 preempt_ms =
                 DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS,
                                  USEC_PER_MSEC);

         job_timeout_ms = max(job_timeout_ms,
                              preempt_ms + XE_PREEMPT_TIMEOUT_MARGIN_MS);
         job_timeout_ms = min_t(u32, job_timeout_ms,
                                XE_HW_ENGINE_JOB_TIMEOUT_MAX);
}
hwe->eclass->sched_props.job_timeout_ms = job_timeout_ms;



>   		hwe->eclass->sched_props.job_timeout_min = XE_HW_ENGINE_JOB_TIMEOUT_MIN;
>   		hwe->eclass->sched_props.job_timeout_max = XE_HW_ENGINE_JOB_TIMEOUT_MAX;
>   		hwe->eclass->sched_props.timeslice_us = 1 * 1000;
>   		hwe->eclass->sched_props.timeslice_min = XE_HW_ENGINE_TIMESLICE_MIN;
>   		hwe->eclass->sched_props.timeslice_max = XE_HW_ENGINE_TIMESLICE_MAX;
> -		hwe->eclass->sched_props.preempt_timeout_us = XE_HW_ENGINE_PREEMPT_TIMEOUT;
> +		hwe->eclass->sched_props.preempt_timeout_us =
> +			compute ? XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS :
> +			XE_HW_ENGINE_PREEMPT_TIMEOUT;
>   		hwe->eclass->sched_props.preempt_timeout_min = XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN;
>   		hwe->eclass->sched_props.preempt_timeout_max = XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX;
>   
> @@ -1027,6 +1040,8 @@ int xe_hw_engines_init_early(struct xe_gt *gt)
>   
>   	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT < XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN);
>   	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT > XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX);
> +	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS < XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN);
> +	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS > XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX);
>   
>   	for (i = 0; i < ARRAY_SIZE(gt->hw_engines); i++)
>   		hw_engine_init_early(gt, &gt->hw_engines[i], i);
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.h b/drivers/gpu/drm/xe/xe_hw_engine.h
> index 33d787636654..b08194e08006 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.h
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.h
> @@ -38,6 +38,11 @@ struct xe_exec_queue;
>   #else
>   #define XE_HW_ENGINE_PREEMPT_TIMEOUT (640 * 1000)
>   #endif
> +#ifdef CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS
> +#define XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS
> +#else
> +#define XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS (7500 * 1000)
> +#endif
>   /* Slack for GuC to reset a non-yielding context and run the waiting job before its TDR fires */
>   #define XE_PREEMPT_TIMEOUT_MARGIN_MS 1000
>   #ifdef CONFIG_DRM_XE_PREEMPT_TIMEOUT_MIN

