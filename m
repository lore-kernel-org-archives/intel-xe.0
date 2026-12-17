Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8637606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDgSsyA/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC955113462;
	Thu, 17 Dec 2026 22:39:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21F36113477;
 Thu, 17 Dec 2026 22:39:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797547179; x=1829083179;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=gT7HAnBmJvHnuWpqzWOIITjzTQ8t+gZjQC2b/MpmJH4=;
 b=GDgSsyA/hgN9YOefZfdLZoZZ0Cf50ZI/h52EcvvkRUDDcWRhqZon9j6q
 /6UGOVS1cFdk0oBCE5L2oHPPhxGoWc2x3dwz4DNmXWC395aiyLXw5a2dR
 dwptvSdCUoOxi16EbfQtpO1+UEGWD1yK7gineeg/lkcoqExigRTQXNlL+
 9ra3pzPpO92wFKf8OTDdFr+FuooPVrHtc2LWeTe6bdNJie7DTnOmyGbdo
 LVYt9NhiGDGFapxMO/hu9hkEu+v44MZTbD8OpqrW3bspp6B3WhQswQLoJ
 1/UmndNJE1c8HyGp/y879xXyWDvhOpAT+6UgpeltLHgZWisuvEUBpOq7J A==;
X-CSE-ConnectionGUID: LsGYTQJsTsKVrjL6/W5H7w==
X-CSE-MsgGUID: rUwhkm8qQdSmVQGtGVwO9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6696976"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6696976"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:39:38 -0800
X-CSE-ConnectionGUID: YIw9PDOuS+q/Enz7cQWvBQ==
X-CSE-MsgGUID: qsBSpya+RJinTxlpbT1/zw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17571883"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.235])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:39:37 -0800
Date: Fri, 18 Dec 2026 00:39:32 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Cc: intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Subject: Re: [PATCH v2 4/5] drm/i915/color: Don't skip 3D LUT programming on
 a stale READY bit
Message-ID: <ayRkpPTKTH4yYoGc@intel.com>
References: <20261209080642.370926-1-chaitanya.kumar.borah@intel.com>
 <20261209080642.370926-5-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209080642.370926-5-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 01:36:41PM +0530, Chaitanya Kumar Borah wrote:
> The MMIO path skips loading the 3D LUT values and writing LUT_3D_CTL
> while LUT_3D_READY is set, whereas the DSB path programs the LUT
> regardless. READY is only cleared by hardware, so if the load from the
> previous commit has not completed, the MMIO path would carry that over
> and skip programming the LUT until hardware clears it.
> 
> Log an error but program the LUT anyway, as the DSB path does, so that
> a problem with the previous commit's load does not stop the current
> commit from programming the LUT. If that load is still copying, a frame
> can use a mix of the previous and current commit's LUT values until the
> next load completes. Vblank evasion should avoid this situation by
> keeping a commit's writes within one frame.
> 
> Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_color.c | 12 ++++--------
>  1 file changed, 4 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
> index f1d9b5572049..4c4bf595d7c4 100644
> --- a/drivers/gpu/drm/i915/display/intel_color.c
> +++ b/drivers/gpu/drm/i915/display/intel_color.c
> @@ -4119,11 +4119,9 @@ static void glk_load_lut_3d(struct intel_dsb *dsb,
>  			LUT_3D_SIZE * LUT_3D_SIZE * LUT_3D_SIZE))
>  		return;
>  
> -	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
> -		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not loading LUTs\n",
> +	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
> +		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, loading LUTs anyway\n",
>  			crtc->base.base.id, crtc->base.name);

This isn't a great place for these. But where to move them might 
depend on how the hardware actually behaves. Does the hardware
really take a measurable amount of time to load the 3D LUT?

> -		return;
> -	}
>  
>  	/*
>  	 * The hardware walks the table with blue as the fastest axis, the
> @@ -4149,11 +4147,9 @@ static void glk_lut_3d_commit(struct intel_dsb *dsb, struct intel_crtc *crtc, bo
>  	enum pipe pipe = crtc->pipe;
>  	u32 val = 0;
>  
> -	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
> -		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not committing change\n",
> +	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
> +		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, committing change anyway\n",
>  			crtc->base.base.id, crtc->base.name);
> -		return;
> -	}
>  
>  	if (enable)
>  		val = LUT_3D_ENABLE | LUT_3D_READY | LUT_3D_BIND_PLANE_1;
> -- 
> 2.50.1

-- 
Ville Syrjälä
Intel
