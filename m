Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49180606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 10:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SL/zcgXe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D055112F1E;
	Thu, 17 Dec 2026 10:52:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC43E112F30;
 Thu, 17 Dec 2026 10:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797504751; x=1829040751;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=vPcoVCEw/3YXXp040zCKTg3XajoUbvUaNLzMgyaX8zw=;
 b=SL/zcgXe5IXVVCRF/OL92rwK4uwsdw8Za3F+gnR4RjX9hgosA1pVDeyo
 aiJsldIJIKWaEIsmlMkz5hduN5l1FkHjEtaJfY1RnZGkPNmQi6n+l2XvO
 QUsbQPOG8Dg4X1sPHa8j3cxA3+5s4nrttDd/vkvl0DNgMaoMPbot3Y+sl
 hrKrY6uiYwabjtJg2QiaYnYk0FpougstdIYFKLYaD1UMRR2nVtAtaRz2m
 m+cM7E30JFu1tY81nG7/utdU4ONYYMDgZd7myI1zVnHz39gwu6Zp1qs3C
 a36rNxXQWEdnMZDTEQvvmfAYZWmFzn2eiXB2l79iReClXujzrmA6ILKVF Q==;
X-CSE-ConnectionGUID: o4Vo5FY+TROvZ1pWFRzL2w==
X-CSE-MsgGUID: VWI+Pg3DRLKmMJRu1zNgWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6544159"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6544159"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:52:30 -0800
X-CSE-ConnectionGUID: lymarqlPQIGAEi5fijCDzw==
X-CSE-MsgGUID: fvbstiRfQFWvLGpXAZOfdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19380855"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.180])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:52:28 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: Eriksen Xie <xiaolu.xie@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, Imre Deak
 <imre.deak@intel.com>, =?utf-8?Q?Micha=C5=82?= Grzelak
 <michal.grzelak@intel.com>, Eriksen Xie <xiaolu.xie@intel.com>
Subject: Re: [RFC PATCH] drm/i915/dp_aux: Don't wait the whole software
 timeout for a missing AUX interrupt
In-Reply-To: <20261217103820.1390968-1-xiaolu.xie@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261217103820.1390968-1-xiaolu.xie@intel.com>
Date: Thu, 17 Dec 2026 12:52:26 +0200
Message-ID: <b7473102d743305ae4bd2c1547f5bb6c15b24be9@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026, Eriksen Xie <xiaolu.xie@intel.com> wrote:
> The AUX completion interrupt is not always signalled when a transfer
> fails. commit 40a9f77a28fa ("Revert "drm/i915/dp: change aux_ctl reg read to polling read"")
> already notes that the AUX hardware sometimes seems to forget to signal
> the timeout, in which case wait_event_timeout() only returns once the
> 10 ms software timeout expires.
>
> That is much longer than the hardware needs to give up (the timeout the
> hardware is programmed with is 400 us on most pre-DDI platforms), so
> every failing transfer, e.g. on a DP port with nothing connected, costs
> the full 10 ms. A report from an Ivy Bridge system with three such
> ports describes that adding about 10 s to the boot, and the delay going
> away when the AUX status is polled instead.
>
> Keep waiting for the interrupt, but do it in slices of 200 us with
> wait_event_hrtimeout() and read the status register after every slice.
> If the interrupt is delivered the wait still ends right away. If not, a
> missing interrupt now costs at most one slice instead of the whole
> software timeout. The software timeout itself is unchanged, and so is
> the polling path used when interrupts are not available.
>
> Signed-off-by: Eriksen Xie <xiaolu.xie@intel.com>
> ---
> RFC because this is only build tested and the root cause is not confirmed.
> It is meant for a report on Ivy Bridge (gitlab issue "i915/ivb: DP AUX
> waits full 10 ms timeout during early boot when intel_parent_irq_enabled()
> is true but AUX IRQ not delivered"), where the reporter offered to test a
> patch on the affected machine.
>
> The commit message of 40a9f77a28fa mentions wait_event_hrtimeout() and
> tuning the software timeout as options; this is a small step in that
> direction that leaves the interrupt based wait in place.
>
>  drivers/gpu/drm/i915/display/intel_dp_aux.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux.c b/drivers/gpu/drm/i915/display/intel_dp_aux.c
> index 71bcb26240..a2034aec8f 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_aux.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_aux.c
> @@ -62,10 +62,26 @@ __intel_dp_aux_wait_done(struct intel_dp *intel_dp, unsigned int timeout_ms,
>  	intel_reg_t ch_ctl = intel_dp->aux_ch_ctl_reg(intel_dp);
>  
>  	if (intel_parent_irq_enabled(display)) {
> +		ktime_t end = ktime_add_ms(ktime_get(), timeout_ms);
> +
> +		/*
> +		 * The AUX interrupt is not always signalled when a transfer
> +		 * fails (e.g. when nothing answers on the port), and then
> +		 * nothing wakes us up before the software timeout. The
> +		 * hardware gives up much sooner (400 us on most pre-DDI
> +		 * platforms, a few ms at most elsewhere), so wait for the
> +		 * interrupt in short slices and look at the register after
> +		 * each one: a missing interrupt then costs one slice instead
> +		 * of the whole software timeout.
> +		 */
>  #define C (((*status = intel_de_read(display, ch_ctl)) & DP_AUX_CH_CTL_SEND_BUSY) == 0)
> -		return wait_event_timeout(display->gmbus.wait_queue, C,
> -					  msecs_to_jiffies_timeout(timeout_ms));
> +		do {
> +			if (wait_event_hrtimeout(display->gmbus.wait_queue, C,
> +						 us_to_ktime(200)) == 0)
> +				return true;
> +		} while (ktime_before(ktime_get(), end));

Isn't this effectively just polling at 200 us intervals, with the
wait_event_hrtimeout() only returning early if the irq signals the event
within those 200 us?

BR,
Jani.


>  #undef C
> +		return false;
>  	} else {
>  		return intel_de_wait_ms(display, ch_ctl,
>  					DP_AUX_CH_CTL_SEND_BUSY, 0,

-- 
Jani Nikula, Intel
