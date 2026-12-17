Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713E0606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEmVK2jr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 366CE10E658;
	Thu, 17 Dec 2026 22:37:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C10510E658;
 Thu, 17 Dec 2026 22:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797547043; x=1829083043;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=pYlRUWZB/74K2MMHrp9o9mwra3JN1g0/H4cKaS/0L/4=;
 b=YEmVK2jrGAQpA5Fg2KiV/rxLl06QYPU9g/bhL8CEmHVVKpJGqVkqgKb2
 UBIwQm64thqZRSxzI4rgOsAriXKvZlPl7IQvH+D3+yFh57xFhHod5AF3g
 796I7GV/4U0vSz9viReoFLbu7aMvnlNKJW1zdVVvs5V+pcTXq0qfx3orj
 NyqQWBN+e7/N3vSmc9HcDU7ctJvjR99lKoBmKEY4U4xk4K0a7gdsDmBxj
 LHHXz42TQnayd6ZABJrc4rOAgg7GOw+zv47E4oEo6NxjPffkUDswION7w
 M3Y98zdXgglgLn2qhcFxASPNIgwEJii37jeSlOJPsUk7atYGJmK5SmeC7 g==;
X-CSE-ConnectionGUID: ui69gB2jSSqtvFG+fpkUpQ==
X-CSE-MsgGUID: ED36SL6qTiGy3mekuWPBzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6698838"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6698838"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:37:23 -0800
X-CSE-ConnectionGUID: PQ/CP1ScSwSY7urh/rxOhA==
X-CSE-MsgGUID: vuW1CH8hTH2y0pNMsixd1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17697540"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.235])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:37:20 -0800
Date: Fri, 18 Dec 2026 00:37:15 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Cc: intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Subject: Re: [PATCH v2 3/5] drm/i915/color: Program the 3D LUT on the plane's
 own pipe with joiner
Message-ID: <ayRkG3w8KAVbs2wr@intel.com>
References: <20261209080642.370926-1-chaitanya.kumar.borah@intel.com>
 <20261209080642.370926-4-chaitanya.kumar.borah@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209080642.370926-4-chaitanya.kumar.borah@intel.com>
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

On Wed, Dec 09, 2026 at 01:36:40PM +0530, Chaitanya Kumar Borah wrote:
> With joiner, a secondary pipe plane gets its hw state from the primary
> pipe's plane, but its own uapi.crtc stays NULL. intel_color_load_3dlut()
> and intel_color_plane_commit_arm() take the CRTC from uapi.crtc, so they
> skip the secondary plane and its pipe's 3D LUT is never loaded or
> enabled, leaving that part of the screen without it.
> 
> Use hw.crtc, the CRTC the plane is actually on. It is always set for a
> visible plane, so drop the crtc NULL checks.
> 
> v2:
> - Correct the commit message (Sashiko)
> 
> v3:
> - Rebase to use intel_color_plane_has_3dlut()
> - Drop the crtc NULL checks (Ville)
> 
> Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

> ---
>  drivers/gpu/drm/i915/display/intel_color.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
> index 3583bef350a0..f1d9b5572049 100644
> --- a/drivers/gpu/drm/i915/display/intel_color.c
> +++ b/drivers/gpu/drm/i915/display/intel_color.c
> @@ -4295,9 +4295,9 @@ void intel_color_plane_commit_arm(struct intel_dsb *dsb,
>  {
>  	struct intel_display *display = to_intel_display(plane_state);
>  	struct intel_plane *plane = to_intel_plane(plane_state->uapi.plane);
> -	struct intel_crtc *crtc = to_intel_crtc(plane_state->uapi.crtc);
> +	struct intel_crtc *crtc = to_intel_crtc(plane_state->hw.crtc);
>  
> -	if (crtc && intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
> +	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
>  		glk_lut_3d_commit(dsb, crtc, !!plane_state->hw.lut_3d);
>  }
>  
> @@ -4342,9 +4342,10 @@ intel_color_load_3dlut(struct intel_dsb *dsb,
>  		       const struct intel_plane_state *plane_state)
>  {
>  	struct intel_display *display = to_intel_display(plane_state);
> -	struct intel_crtc *crtc = to_intel_crtc(plane_state->uapi.crtc);
> +	struct intel_plane *plane = to_intel_plane(plane_state->uapi.plane);
> +	struct intel_crtc *crtc = to_intel_crtc(plane_state->hw.crtc);
>  
> -	if (crtc && intel_color_crtc_has_3dlut(display, crtc->pipe))
> +	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
>  		glk_load_lut_3d(dsb, crtc, plane_state->hw.lut_3d);
>  }
>  
> -- 
> 2.50.1

-- 
Ville Syrjälä
Intel
