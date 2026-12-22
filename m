Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AC0606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 00:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jCjTQHjx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F49510EF4E;
	Tue, 22 Dec 2026 00:43:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB63810EF1F;
 Tue, 22 Dec 2026 00:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797900195; x=1829436195;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=s+uyiewaTF+GS8WBVREPO9v0QT0GMaWHxOJK21crQiU=;
 b=jCjTQHjxbdo8yycsp47HFbKKjP3phPeuD/wPtNezqLy5jBHKRt/PDCwU
 SKfELZo5gJQvOxXNgtrvPK2Ij8nAk0oWyhlYeK0n6pVF5cf9BfqJ9Ah1O
 GQG5KH4jJRR3k8q+wICR4EbIoU5pDrjn49gzYPRmYZnEnBsqS1cD854N1
 mUy8vZlgqsVOLbqXo6S2eWYv3Xds5kD801IrDRP1gPl1sWWrHsZr5ualL
 nFqepNyaHdd6vNzeYYE/ae88LmLB/ptN+2jfwEtT9KsdMad7yO7Xoe5P5
 m9rLfUdmJJywJ1CGHFgKT5RoqUT2WgVY/x9dL0SsO0RnASL0+AGTrH2fA g==;
X-CSE-ConnectionGUID: utqDFkeKSjWqaJbdyhzJ1g==
X-CSE-MsgGUID: k7Fjp/OtRIaxeT5KhD74VQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7002160"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7002160"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:43:10 -0800
X-CSE-ConnectionGUID: M2qX+NyeTwS9vYXbOSnWqQ==
X-CSE-MsgGUID: mIKNOhpsQMCUKBSSqJHZDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18804895"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.243])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:43:08 -0800
Date: Tue, 22 Dec 2026 02:43:04 +0200
From: Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
To: Mika Kahola <mika.kahola@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 jouni.hogander@intel.com
Subject: Re: [PATCH v6 2/5] drm/i915/wm: Keep joined pipes together when the
 ddb changes
Message-ID: <aynHmLoMhorIkrIV@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-3-mika.kahola@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221104915.289330-3-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:49:12AM +0000, Mika Kahola wrote:
> A ddb reallocation adds only the pipes whose allocation changes to the
> atomic state. That can add a joiner secondary without its primary. Only
> the primary has a uapi event, so the commit does not wait for the
> secondary's DSB to finish:

The uapi event isn't really relevant here. The important thing
is the flip_done completion, and the fact that
drm_atomic_helper_setup_commit() completes it immediately for
non-uapi enabled CRTCs.

> 
>  [CRTC:690:pipe D] DSB 0 timed out waiting for idle
> 
> Add all the joined pipes when the ddb code adds one of them.
> 
> Fixes: 45c548642b56 ("drm/i915/dsb: Use DSB for plane/color management updates")
> Signed-off-by: Mika Kahola <mika.kahola@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_display.c | 28 ++++++++++++++------
>  drivers/gpu/drm/i915/display/intel_display.h |  1 +
>  drivers/gpu/drm/i915/display/skl_watermark.c |  5 ++++
>  3 files changed, 26 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index 19caae633d29..5ca0929c63f1 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -6437,6 +6437,22 @@ static int intel_async_flip_check_hw(struct intel_atomic_state *state, struct in
>  	return 0;
>  }
>  
> +int intel_joiner_add_crtcs(struct intel_atomic_state *state, u8 joiner_pipes)

This function really has nothing to do with the joiner. It just
adds a bunch of crtcs to the state based. It could very well 
be used for all kinds of other things besides joiner.

> +{
> +	struct intel_display *display = to_intel_display(state);
> +	struct intel_crtc *crtc;
> +
> +	for_each_intel_crtc_in_pipe_mask(display, crtc, joiner_pipes) {
> +		struct intel_crtc_state *crtc_state =
> +			intel_atomic_get_crtc_state(&state->base, crtc);
> +
> +		if (IS_ERR(crtc_state))
> +			return PTR_ERR(crtc_state);
> +	}
> +
> +	return 0;
> +}
> +
>  static int intel_joiner_add_affected_crtcs(struct intel_atomic_state *state)
>  {
>  	struct intel_display *display = to_intel_display(state);
> @@ -6446,7 +6462,7 @@ static int intel_joiner_add_affected_crtcs(struct intel_atomic_state *state)
>  	struct intel_crtc *crtc;
>  	u8 affected_pipes = 0;
>  	u8 modeset_pipes = 0;
> -	int i;
> +	int i, ret;
>  
>  	/*
>  	 * Any plane which is in use by the joiner needs its crtc.
> @@ -6470,15 +6486,11 @@ static int intel_joiner_add_affected_crtcs(struct intel_atomic_state *state)
>  			modeset_pipes |= crtc_state->joiner_pipes;
>  	}
>  
> -	for_each_intel_crtc_in_pipe_mask(display, crtc, affected_pipes) {
> -		crtc_state = intel_atomic_get_crtc_state(&state->base, crtc);
> -		if (IS_ERR(crtc_state))
> -			return PTR_ERR(crtc_state);
> -	}
> +	ret = intel_joiner_add_crtcs(state, affected_pipes);
> +	if (ret)
> +		return ret;

I think a better solution might be to just add the primary crtcs
to the commit for every secondary already included. And do that
somewhere at the end of the state computation so that we don't 
need to recompute a bunch of redundant stuff for those newly added
crtcs.

I've also been thinking about how to deal with the transcoder level
stuff in the commits better, and I think for that we also want to
always pull in the primary crtcs, and then commit the primary+all
its included secondaries as a single unit, performing the vblank
evasion and transcoder level updates only once for the whole set.

>  
>  	for_each_intel_crtc_in_pipe_mask(display, crtc, modeset_pipes) {
> -		int ret;
> -
>  		crtc_state = intel_atomic_get_new_crtc_state(state, crtc);
>  
>  		crtc_state->uapi.mode_changed = true;
> diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
> index 8bb37dfe47fc..cf78ebed2e4d 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.h
> +++ b/drivers/gpu/drm/i915/display/intel_display.h
> @@ -379,6 +379,7 @@ u8 intel_crtc_joiner_secondary_pipes(const struct intel_crtc_state *crtc_state);
>  u8 _intel_modeset_primary_pipes(const struct intel_crtc_state *crtc_state);
>  u8 _intel_modeset_secondary_pipes(const struct intel_crtc_state *crtc_state);
>  struct intel_crtc *intel_primary_crtc(const struct intel_crtc_state *crtc_state);
> +int intel_joiner_add_crtcs(struct intel_atomic_state *state, u8 joiner_pipes);
>  bool intel_crtc_get_pipe_config(struct intel_crtc_state *crtc_state);
>  bool intel_pipe_config_compare(const struct intel_crtc_state *current_config,
>  			       const struct intel_crtc_state *pipe_config,
> diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/drm/i915/display/skl_watermark.c
> index 4351f460cc83..3163d565eb9a 100644
> --- a/drivers/gpu/drm/i915/display/skl_watermark.c
> +++ b/drivers/gpu/drm/i915/display/skl_watermark.c
> @@ -577,6 +577,11 @@ skl_crtc_allocate_ddb(struct intel_atomic_state *state, struct intel_crtc *crtc)
>  	if (IS_ERR(crtc_state))
>  		return PTR_ERR(crtc_state);
>  
> +	/* Joined pipes are committed as one unit */
> +	ret = intel_joiner_add_crtcs(state, crtc_state->joiner_pipes);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * Used for checking overlaps, so we need absolute
>  	 * offsets instead of MBUS relative offsets.
> -- 
> 2.43.0

-- 
Ville Syrjälä
Intel
