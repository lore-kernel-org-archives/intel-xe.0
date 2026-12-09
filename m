Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9B6606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BS9oCLte
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1005610EC43;
	Wed,  9 Dec 2026 17:56:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D4AC10EC47;
 Wed,  9 Dec 2026 17:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796838998; x=1828374998;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=Ah92qK8EbNtwWdNJ5ttWBV+rnS/9SidM2oLXXNnyOaw=;
 b=BS9oCLte9p6QQ14E5Ew8Wr929sZKHGZfciuzgrqwweXQCxOiTh2xqUbz
 ClPBjKcRBNZzYzD2SinAszWStTrxvY8jSLdLST92NpmthU+41tWAsXH4q
 a0xkQ6yClchCN5S0hNDtv8RO/qwsFxGHmKZjHJHNapBodXEtqyOjtILtL
 w8ICFiQZufvPKOgm/40TTlJjEf5EcEkxXbTEKUMUENqcDBuIaFx/dtHHf
 FKmkZXfxQ7AX9OKUZb9vT2ngIohjwKm/hxF4GTiUFu1TuTp535E8GrMLm
 k6GS/eAh8WXP5ShFIA+4VcozdKmkPDg6pinyml7o8CNfRjZ2qAvvRaPVr Q==;
X-CSE-ConnectionGUID: 9LrUZ8fgTxu/Wq8XSqrKDQ==
X-CSE-MsgGUID: AWHMqFcdTg+2nlt5vf+59A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5806530"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5806530"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:56:38 -0800
X-CSE-ConnectionGUID: Qr1WvobCQWC0TXMiAXdr4A==
X-CSE-MsgGUID: xexrhCLDROaQtCHEUJLSLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15359743"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.140])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:56:35 -0800
Date: Wed, 9 Dec 2026 19:56:31 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Mika Kahola <mika.kahola@intel.com>
Cc: intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Subject: Re: [PATCH v4 1/4] drm/i915/wm: Recompute the final watermarks for
 pipes added by the ddb code
Message-ID: <axmWT0zF7NrYQaJH@intel.com>
References: <20261207145541.1667401-1-mika.kahola@intel.com>
 <cover.1796827660.git.mika.kahola@intel.com>
 <d42b4ba44c67fe9f1cf2064c319afe5d0dad70a7.1796827660.git.mika.kahola@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d42b4ba44c67fe9f1cf2064c319afe5d0dad70a7.1796827660.git.mika.kahola@intel.com>
X-Patchwork-Hint: comment
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:51:05PM +0000, Mika Kahola wrote:
> The final watermarks are reloaded from the raw ones only for the pipes
> already in the atomic state. A pipe added by the ddb allocation keeps
> its old final watermarks, where the levels that did not fit are zeroed.
> The plane ddb allocation then starts from a zeroed level and skips the
> pruning of the levels below it.
> 
> On Lunar Lake, enabling a third pipe for the second time next to a pipe
> with three planes left two of the planes with 11 blocks of ddb each,
> while their enabled level 0 watermark needs 16.
> 
> Reload the final watermarks after the ddb allocation has added its
> pipes.
> 
> Signed-off-by: Mika Kahola <mika.kahola@intel.com>
> ---
>  drivers/gpu/drm/i915/display/skl_watermark.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/drm/i915/display/skl_watermark.c
> index b8ed1101261c..4351f460cc83 100644
> --- a/drivers/gpu/drm/i915/display/skl_watermark.c
> +++ b/drivers/gpu/drm/i915/display/skl_watermark.c
> @@ -2372,9 +2372,7 @@ static int skl_build_pipe_wm(struct intel_atomic_state *state,
>  			return ret;
>  	}
>  
> -	crtc_state->wm.skl.optimal = crtc_state->wm.skl.raw;
> -
> -	return skl_wm_check_vblank(crtc_state);
> +	return 0;
>  }
>  
>  static bool skl_wm_level_equals(const struct skl_wm_level *l1,
> @@ -2587,6 +2585,13 @@ skl_compute_ddb(struct intel_atomic_state *state)
>  	}
>  
>  	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state) {
> +		/* The crtcs added above still have the old final watermarks */
> +		new_crtc_state->wm.skl.optimal = new_crtc_state->wm.skl.raw;
> +
> +		ret = skl_wm_check_vblank(new_crtc_state);
> +		if (ret)
> +			return ret;

Hmm. I thought I changed this part, but looks like whatever I had is
still sitting on a local branch.

This one looks reasonable, and sashiko is probably right about
where this got busted.

Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

> +
>  		ret = skl_crtc_allocate_plane_ddb(state, crtc);
>  		if (ret)
>  			return ret;
> -- 
> 2.43.0

-- 
Ville Syrjälä
Intel
