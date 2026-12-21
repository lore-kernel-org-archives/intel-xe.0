Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA09F606A338
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 16:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ezRUwGDi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B091D10ED9B;
	Mon, 21 Dec 2026 16:35:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C2DA10ED9B
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 16:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797870900; x=1829406900;
 h=message-id:date:mime-version:subject:to:cc:references:
 from:in-reply-to:content-transfer-encoding;
 bh=MPKdpw/xjlJVJbWHZsuS8b9vcc4pho27g1AdkUi7e4Q=;
 b=ezRUwGDiVgH824T0KT7ckOmUNnazO1CZ062lohe3vjjORK4qUgdVD1cq
 EuruBbe2zx1cHjZYsad/uJbylzUALr/AyRt4/uuKpEJGH7WAT1CggQVbm
 AAF079pmsLrdjvP2jtQfuAeplUbUtfk0owBjbYtZPXUhUAgxzgFBCWzjK
 qQ7yyPLWfHCIGVC/4cOzKNVgurF5j3OTzY6P2cxl2iUclRmd+ryGG6kth
 /MHzZcysgK8JrJwvm6OworoPgtNYnsWLaR5x+KLD1abheh98bQ2isXMEx
 T79yiiLz1+RLrx93omgWJMWRvUssEi3tkGt9XFeDuydvBDLEaAe8ZR/Iw A==;
X-CSE-ConnectionGUID: F+/06Lx9Q1isWiuzbKJsag==
X-CSE-MsgGUID: 0AcdRnMgQZOJFG5v9hhmeg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6844140"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6844140"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:34:58 -0800
X-CSE-ConnectionGUID: NJk6XH5ATJWLsgOg3Z2ICA==
X-CSE-MsgGUID: eS4ZiWY5TumgpYCD09UteQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19019930"
Received: from slindbla-desk.ger.corp.intel.com (HELO [10.245.245.152])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:34:57 -0800
Message-ID: <9fc3b309-4cdc-4c24-a419-1f77c34eba48@intel.com>
Date: Mon, 21 Dec 2026 16:34:54 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/7] drm/xe/oa: Restore the exec queue's own preempt
 timeout and timeslice
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 intel-xe@lists.freedesktop.org
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-11-himal.prasad.ghimiray@intel.com>
Content-Language: en-GB
From: Matthew Auld <matthew.auld@intel.com>
In-Reply-To: <20261214112718.4100250-11-himal.prasad.ghimiray@intel.com>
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
> When an OA stream with DRM_XE_OA_PROPERTY_NO_PREEMPT is disabled, the
> exec queue's timeslice and preempt timeout are restored from the engine
> class. A non-LR exec queue has its preempt timeout clamped below its job
> timeout at creation, so this overwrites the clamped value and lets the
> context hold off other queues' jobs until their TDR fires.
> 
> Save the exec queue's own values when the stream is opened and restore
> those instead.
> 
> v2:
> - Save the values once at stream init, so a failed restore can't make a
>    later enable save 0 over them (Sashiko)
> - Add Fixes tag (Sashiko)
> 
> Fixes: 406d058dc323 ("drm/xe/oa/uapi: Allow preemption to be disabled on the stream exec queue")
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_oa.c       | 10 ++++++++--
>   drivers/gpu/drm/xe/xe_oa_types.h |  6 ++++++
>   2 files changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_oa.c b/drivers/gpu/drm/xe/xe_oa.c
> index 2b88f3fa210d..081ff077ab45 100644
> --- a/drivers/gpu/drm/xe/xe_oa.c
> +++ b/drivers/gpu/drm/xe/xe_oa.c
> @@ -1599,8 +1599,8 @@ static int xe_oa_enable_preempt_timeslice(struct xe_oa_stream *stream)
>   	int ret1, ret2;
>   
>   	/* Best effort recovery: try to revert both to original, irrespective of error */
> -	ret1 = q->ops->set_timeslice(q, stream->hwe->eclass->sched_props.timeslice_us);
> -	ret2 = q->ops->set_preempt_timeout(q, stream->hwe->eclass->sched_props.preempt_timeout_us);
> +	ret1 = q->ops->set_timeslice(q, stream->saved_timeslice_us);
> +	ret2 = q->ops->set_preempt_timeout(q, stream->saved_preempt_timeout_us);
>   	if (ret1 || ret2)
>   		goto err;
>   	return 0;
> @@ -1956,6 +1956,12 @@ static int xe_oa_stream_init(struct xe_oa_stream *stream,
>   	stream->periodic = param->period_exponent >= 0;
>   	stream->period_exponent = param->period_exponent;
>   	stream->no_preempt = param->no_preempt;
> +	if (stream->no_preempt) {
> +		/* Restored on disable, the queue's values may differ from the engine class */
> +		stream->saved_timeslice_us = stream->exec_q->sched_props.timeslice_us;
> +		stream->saved_preempt_timeout_us =
> +			stream->exec_q->sched_props.preempt_timeout_us;
> +	}
>   	stream->wait_num_reports = param->wait_num_reports;
>   
>   	stream->xef = xe_file_get(param->xef);
> diff --git a/drivers/gpu/drm/xe/xe_oa_types.h b/drivers/gpu/drm/xe/xe_oa_types.h
> index e60a90bae1c6..66cad72e278e 100644
> --- a/drivers/gpu/drm/xe/xe_oa_types.h
> +++ b/drivers/gpu/drm/xe/xe_oa_types.h
> @@ -253,6 +253,12 @@ struct xe_oa_stream {
>   	/** @no_preempt: Whether preemption and timeslicing is disabled for stream exec_q */
>   	u32 no_preempt;

Odd that this is not a bool.

Reviewed-by: Matthew Auld <matthew.auld@intel.com>

>   
> +	/** @saved_timeslice_us: exec_q timeslice restored when no_preempt is lifted */
> +	u32 saved_timeslice_us;
> +
> +	/** @saved_preempt_timeout_us: exec_q preempt timeout restored when no_preempt is lifted */
> +	u32 saved_preempt_timeout_us;
> +
>   	/** @xef: xe_file with which the stream was opened */
>   	struct xe_file *xef;
>   

