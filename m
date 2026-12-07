Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D367F606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KPlyU+Hv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AAC510EAA6;
	Mon,  7 Dec 2026 10:04:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C43810E4E9;
 Mon,  7 Dec 2026 10:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796637888; x=1828173888;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=XaEMagg+m80AWholnDmrNwJxwKJ/VgPLY/fl+ZoHDkk=;
 b=KPlyU+HvJfaHiq/wwk7YDNq7XxHCqg4unUz5ONBKXOpfjseZjDWwRJDu
 EEdiW07hVjxit2tdkGrQ46qfBV94bvEpstvKFRQM19NE3ui36G8uvV22W
 KKRgTx9kz2pt2ggD1wgICz9bwtQIoLiVxuMB254OGrRA+96BhIKu3DraY
 YWEFz8jFOOXv7uIsA8HZ4e0J0Mxg9vYAG9MHmdcojmeu7gofc1kP9ih6S
 z4fACXqh+ZxidSSmnBeUrlo5oMpUlI92JVRigJd69yYMYemdFwj5OlX+2
 Lt9ScZBDBfjAOylKnyN6qSVH55oSQJAaw+Zm/4qkXMs7H5olAHPhPRXWF Q==;
X-CSE-ConnectionGUID: QzCEnOrbT3yPCLNV8pocDA==
X-CSE-MsgGUID: rK6NzRzcTcmWUYO4+EW0vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5448160"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5448160"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:03:58 -0800
X-CSE-ConnectionGUID: HXGUbHnGRYinDkF09oMtfQ==
X-CSE-MsgGUID: nqI9IcDpTUqAoGnv2V4EbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16670283"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost)
 ([10.245.245.253])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:03:56 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 intel-xe@lists.freedesktop.org, intel-gfx@lists.freedesktop.org
Cc: Swati Sharma <swati2.sharma@intel.com>, Chaitanya Kumar Borah
 <chaitanya.kumar.borah@intel.com>
Subject: Re: [PATCH 5/5] drm/i915/color: Disable 3D LUT when its plane is
 disabled
In-Reply-To: <20261202143225.3049308-6-chaitanya.kumar.borah@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
 <20261202143225.3049308-6-chaitanya.kumar.borah@intel.com>
Date: Mon, 07 Dec 2026 12:03:54 +0200
Message-ID: <cde61d0daa6181e98c57f393d50ef85e1daa721e@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026, Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com> wrote:
> From: Swati Sharma <swati2.sharma@intel.com>
>
> LUT_3D_CTL is only written from the update path of the plane bound to
> the 3D LUT, so disabling that plane leaves the LUT enabled. That has no
> visible effect, since the LUT only applies to that plane's pixels and
> the next update of the plane rewrites LUT_3D_CTL from its new state,
> but it leaves the LUT enabled with no plane to drive it.
>
> Clear the 3D LUT control register when the plane bound to it is
> disabled.
>
> Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
> Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_color.c         | 12 ++++++++++++
>  drivers/gpu/drm/i915/display/intel_color.h         |  4 ++++
>  drivers/gpu/drm/i915/display/skl_universal_plane.c |  2 ++
>  3 files changed, 18 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
> index c5cb415594ca..cd611593277d 100644
> --- a/drivers/gpu/drm/i915/display/intel_color.c
> +++ b/drivers/gpu/drm/i915/display/intel_color.c
> @@ -27,6 +27,7 @@
>  #include "i9xx_plane_regs.h"
>  #include "intel_color.h"
>  #include "intel_color_regs.h"
> +#include "intel_crtc.h"
>  #include "intel_de.h"
>  #include "intel_display_types.h"
>  #include "intel_display_utils.h"
> @@ -4293,6 +4294,17 @@ void intel_color_plane_commit_arm(struct intel_dsb *dsb,
>  		glk_lut_3d_commit(dsb, crtc, !!plane_state->hw.lut_3d);
>  }
>  
> +void intel_color_plane_disable_arm(struct intel_dsb *dsb,
> +				   struct intel_plane *plane,
> +				   const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(plane);
> +	struct intel_crtc *crtc = intel_crtc_for_pipe(display, plane->pipe);

I really didn't dig into this any deeper, but the "code smell" is that
adding intel_crtc.h and using intel_crtc_for_pipe() is wrong.

BR,
Jani.

> +
> +	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
> +		glk_lut_3d_commit(dsb, crtc, false);
> +}
> +
>  static void
>  intel_color_load_plane_csc_matrix(struct intel_dsb *dsb,
>  				  const struct intel_plane_state *plane_state)
> diff --git a/drivers/gpu/drm/i915/display/intel_color.h b/drivers/gpu/drm/i915/display/intel_color.h
> index 02ef30390558..9c7da2d2d77b 100644
> --- a/drivers/gpu/drm/i915/display/intel_color.h
> +++ b/drivers/gpu/drm/i915/display/intel_color.h
> @@ -13,6 +13,7 @@ struct intel_crtc_state;
>  struct intel_crtc;
>  struct intel_display;
>  struct intel_dsb;
> +struct intel_plane;
>  struct intel_plane_state;
>  struct drm_property_blob;
>  enum pipe;
> @@ -49,6 +50,9 @@ void intel_color_plane_program_pipeline(struct intel_dsb *dsb,
>  					const struct intel_plane_state *plane_state);
>  void intel_color_plane_commit_arm(struct intel_dsb *dsb,
>  				  const struct intel_plane_state *plane_state);
> +void intel_color_plane_disable_arm(struct intel_dsb *dsb,
> +				   struct intel_plane *plane,
> +				   const struct intel_crtc_state *crtc_state);
>  bool intel_color_crtc_has_3dlut(struct intel_display *display, enum pipe pipe);
>  bool intel_color_plane_has_3dlut(struct intel_display *display,
>  				 enum pipe pipe, enum plane_id plane_id);
> diff --git a/drivers/gpu/drm/i915/display/skl_universal_plane.c b/drivers/gpu/drm/i915/display/skl_universal_plane.c
> index def4798f8502..e4f720569ca6 100644
> --- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
> +++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
> @@ -925,6 +925,8 @@ icl_plane_disable_arm(struct intel_dsb *dsb,
>  
>  	icl_plane_disable_sel_fetch_arm(dsb, plane, crtc_state);
>  
> +	intel_color_plane_disable_arm(dsb, plane, crtc_state);
> +
>  	if (plane_has_normalizer(plane))
>  		intel_de_write_dsb(display, dsb,
>  				   PLANE_PIXEL_NORMALIZE(plane->pipe, plane->id), 0);

-- 
Jani Nikula, Intel
