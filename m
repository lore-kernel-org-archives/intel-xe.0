Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A7E606A32D
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xildmr9F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FEC3112B7F;
	Thu,  3 Dec 2026 20:03:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E191810EB68;
 Thu,  3 Dec 2026 20:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328210; x=1827864210;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=hrw2B1sqn8c3WAofABVL3u7kS0z1y6kwzxO/SjkROB4=;
 b=Xildmr9Fqp7ffpfeaj8gNvcenL9n1+4ICc1voofQQlktroT2XM7OCJwW
 23DJlkoBhSJllKPS2yJfZgPfNe+8LWuzy7kaYBSYyUdXIWRVf4lCE1bck
 Pc0v0rrjNnfB/x+Z8TAu4hQSdKetUO/Wo0UnvBCcnYl3P4fjakbdnXhnl
 ryhO8ytsgRryJH48M+hkSnj/jmaspshMxVUEIlIsgmCvXqZS+aA2A5LIz
 nXy8Jbu0CYkjoUK2awp3VNu1HZhbwzIn+3xJSZ37AFcyEDOSiHC8EWJIQ
 R1vm/nghhztLpFIdMeHM7HD+9oQiVmXGlJQqs7lE/iNpBZ23Uo3cVxawe w==;
X-CSE-ConnectionGUID: qOaEtwuORQaSfxKhpO21hQ==
X-CSE-MsgGUID: MM3wN+7+R1KmqZ+BkzrxeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5219740"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5219740"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:03:30 -0800
X-CSE-ConnectionGUID: A2hlGGFUTKu/PxvYnPG2FQ==
X-CSE-MsgGUID: /LjfUprwS4ewrWiCZLe2+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13685594"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:03:29 -0800
Date: Thu, 3 Dec 2026 21:03:21 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>, g@dev-417
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 4/9] drm/i915/fdi: Pass the full atomic state to
 ilk_check_fdi_lanes()
Message-ID: <7qisebhjww4jknaafuchto4byxn3dr3xxpraihzgx2dcovxtex@oas4l2hevg5a>
References: <20261123225139.23087-1-ville.syrjala@linux.intel.com>
 <20261123225139.23087-5-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123225139.23087-5-ville.syrjala@linux.intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 12:51:34AM GMT, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> ilk_check_fdi_lanes() is currently using the crtc_state_uapi.state
> footgun. Get rid of it by passing the full atomic state all the
> way from the top.
> 
> The crtc_state->uapi.state pointer is only valid up to
> swap_state() after which it becomes NULL. Thus any code
> using it cannot be reused between atomic_check() and
> atomic_commit(). It's best if people just forget that
> the pointer even exists. Then they are forced to pass in
> the atomic state explicitly, thus guaranteeing its existence.
> 
> And while there, let's also eliminate all the redundant function
> parameters. All we need is the overall state, the crtc, and the
> one output parameter.
> 
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_fdi.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_fdi.c b/drivers/gpu/drm/i915/display/intel_fdi.c
> index c170d3104e4c..2a823494f8b2 100644
> --- a/drivers/gpu/drm/i915/display/intel_fdi.c
> +++ b/drivers/gpu/drm/i915/display/intel_fdi.c
> @@ -182,13 +182,16 @@ static int pipe_required_fdi_lanes(struct intel_crtc_state *crtc_state)
>  	return 0;
>  }
>  
> -static int ilk_check_fdi_lanes(struct intel_display *display, enum pipe pipe,
> -			       struct intel_crtc_state *pipe_config,
> +static int ilk_check_fdi_lanes(struct intel_atomic_state *state,
> +			       struct intel_crtc *crtc,
>  			       enum pipe *pipe_to_reduce)
>  {
> -	struct drm_atomic_commit *state = pipe_config->uapi.state;
> -	struct intel_crtc *other_crtc;
> +	struct intel_display *display = to_intel_display(state);
> +	const struct intel_crtc_state *pipe_config =
> +		intel_atomic_get_new_crtc_state(state, crtc);
>  	struct intel_crtc_state *other_crtc_state;
> +	struct intel_crtc *other_crtc;
> +	enum pipe pipe = crtc->pipe;

not part of this patch, but would it make sense to rename pipe_config
into like crtc_state? Especially that just beneath there are
other_crtc_state and other_crtc.

also not part of this patch, but do you think it would harm to sprinkle
intel_fdi.c with a handful of newlines before return statements? I mean:

diff --git a/drivers/gpu/drm/i915/display/intel_fdi.c b/drivers/gpu/drm/i915/display/intel_fdi.c
index eecd2ddb24a1c..4023ebb30a477 100644
--- a/drivers/gpu/drm/i915/display/intel_fdi.c
+++ b/drivers/gpu/drm/i915/display/intel_fdi.c
@@ -202,6 +202,7 @@ static int ilk_check_fdi_lanes(struct intel_atomic_state *state,
                drm_dbg_kms(display->drm,
                            "invalid fdi lane config on pipe %c: %i lanes\n",
                            pipe_name(pipe), pipe_config->fdi_lanes);
+
                return -EINVAL;
        }

@@ -210,6 +211,7 @@ static int ilk_check_fdi_lanes(struct intel_atomic_state *state,
                        drm_dbg_kms(display->drm,
                                    "only 2 lanes on haswell, required: %i lanes\n",
                                    pipe_config->fdi_lanes);
+
                        return -EINVAL;
                } else {
                        return 0;
@@ -237,14 +239,17 @@ static int ilk_check_fdi_lanes(struct intel_atomic_state *state,
                        drm_dbg_kms(display->drm,
                                    "invalid shared fdi lane config on pipe %c: %i lanes\n",
                                    pipe_name(pipe), pipe_config->fdi_lanes);
+
                        return -EINVAL;
                }
+
                return 0;
        case PIPE_C:
                if (pipe_config->fdi_lanes > 2) {
                        drm_dbg_kms(display->drm,
                                    "only 2 lanes on pipe %c: required %i lanes\n",
                                    pipe_name(pipe), pipe_config->fdi_lanes);
+
                        return -EINVAL;
                }

@@ -262,9 +267,11 @@ static int ilk_check_fdi_lanes(struct intel_atomic_state *state,

                        return -EINVAL;
                }
+
                return 0;
        default:
                MISSING_CASE(pipe);
+
                return 0;
        }
 }

Apart from those side questions:

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

>  
>  	*pipe_to_reduce = pipe;
>  
> @@ -226,7 +229,7 @@ static int ilk_check_fdi_lanes(struct intel_display *display, enum pipe pipe,
>  
>  		other_crtc = intel_crtc_for_pipe(display, PIPE_C);
>  		other_crtc_state =
> -			intel_atomic_get_crtc_state(state, other_crtc);
> +			intel_atomic_get_crtc_state(&state->base, other_crtc);
>  		if (IS_ERR(other_crtc_state))
>  			return PTR_ERR(other_crtc_state);
>  
> @@ -247,7 +250,7 @@ static int ilk_check_fdi_lanes(struct intel_display *display, enum pipe pipe,
>  
>  		other_crtc = intel_crtc_for_pipe(display, PIPE_B);
>  		other_crtc_state =
> -			intel_atomic_get_crtc_state(state, other_crtc);
> +			intel_atomic_get_crtc_state(&state->base, other_crtc);
>  		if (IS_ERR(other_crtc_state))
>  			return PTR_ERR(other_crtc_state);
>  
> @@ -326,15 +329,12 @@ int ilk_fdi_compute_config(struct intel_crtc *crtc,
>  
>  static int intel_fdi_atomic_check_bw(struct intel_atomic_state *state,
>  				     struct intel_crtc *crtc,
> -				     struct intel_crtc_state *pipe_config,
>  				     struct intel_link_bw_limits *limits)
>  {
> -	struct intel_display *display = to_intel_display(crtc);
>  	enum pipe pipe_to_reduce;
>  	int ret;
>  
> -	ret = ilk_check_fdi_lanes(display, crtc->pipe, pipe_config,
> -				  &pipe_to_reduce);
> +	ret = ilk_check_fdi_lanes(state, crtc, &pipe_to_reduce);
>  	if (ret != -EINVAL)
>  		return ret;
>  
> @@ -377,7 +377,7 @@ int intel_fdi_atomic_check_link(struct intel_atomic_state *state,
>  		    !crtc_state->hw.enable)
>  			continue;
>  
> -		ret = intel_fdi_atomic_check_bw(state, crtc, crtc_state, limits);
> +		ret = intel_fdi_atomic_check_bw(state, crtc, limits);
>  		if (ret)
>  			return ret;
>  	}
> -- 
> 2.56.1
> 
