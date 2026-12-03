Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0FF606A330
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RA6Hg8z5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 900A6112B79;
	Thu,  3 Dec 2026 20:04:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63FC1112B83
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328265; x=1827864265;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=ga4vQS0rKdVz3wQI3zIbBHLcmQMi6+L8bcS5Oihzl5M=;
 b=RA6Hg8z5gnM/CXe6wRHzqk5dx1uH+lZO5dmThvANKqpNOHXATX6XXLC2
 skWBXO/RzGP9aYbukYDpmXxEMbKlgRlNLRuWk1K50HmJZEKadLC1vJ5Mw
 5cOxUIss8+T65LdmBuuwperN5yh/9YN3GEoxvRV9AzB5HWFFmCSOl6U9i
 /XudAHl8D3a0p05eqr5nuCoysOTSrnRGUlUfF/a2a5++fcXqB5nPlftvL
 Q2m0uUxkCOfZfpLxljkro1+A/le1wgJ3sRYCYZdPc0Mbqr2LlSsh31+lD
 nyCPg3dHgLPLsQ6aSKcF8VT/YAR/K02xqFzdNfwblFhkSj9DBRNn71W6F w==;
X-CSE-ConnectionGUID: cKo2RTfWSOut8U1ELgBqBw==
X-CSE-MsgGUID: gDvReq8OQsS8Pn46hNx0yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="6687"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="6687"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:04:25 -0800
X-CSE-ConnectionGUID: hqlbiyTyTDmxqI1Uw0GPjw==
X-CSE-MsgGUID: UCWkkZNATRytjXF79QI2Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15657386"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:04:23 -0800
Date: Thu, 3 Dec 2026 21:04:16 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Ville Syrjala <ville.syrjala@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 5/9] drm/i915/hdcp: Pass the full atomic state to
 intel_hdcp_atomic_check()
Message-ID: <g2j5ubelcvkpauvt4nexkdx3cx6sfm57l3ypryiaaade7kez5n@js2quue2fx47>
References: <20261123225139.23087-1-ville.syrjala@linux.intel.com>
 <20261123225139.23087-6-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123225139.23087-6-ville.syrjala@linux.intel.com>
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 12:51:35AM GMT, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
> 
> Stop looking at the connector_state->state footgun in
> intel_hdcp_atomic_check(). Pass the full atomic state
> from the caller instead.
> 
> The connector_state->state pointer is only valid up to
> swap_state() after which it becomes NULL. In this case
> the code only gets called during atomic_check() so we
> do know that the pointer is valid, but it's best to never
> use it since other people, unaware of the danger, might
> blindly mimic the same approach elsewhere.

for same reason, shouldn't we get rid of  'crtc = connector->base.state->crtc;'
from intel_hdcp_force_14_show() as well?

if comment does not apply:

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> 
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_atomic.c | 2 +-
>  drivers/gpu/drm/i915/display/intel_hdcp.c   | 6 +++---
>  drivers/gpu/drm/i915/display/intel_hdcp.h   | 4 +++-
>  3 files changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
> index b042c3cc78e1..8badcd4c04ae 100644
> --- a/drivers/gpu/drm/i915/display/intel_atomic.c
> +++ b/drivers/gpu/drm/i915/display/intel_atomic.c
> @@ -124,7 +124,7 @@ int intel_digital_connector_atomic_check(struct drm_connector *conn,
>  		to_intel_digital_connector_state(old_state);
>  	struct drm_crtc_state *crtc_state;
>  
> -	intel_hdcp_atomic_check(conn, old_state, new_state);
> +	intel_hdcp_atomic_check(state, conn, old_state, new_state);
>  
>  	if (!new_state->crtc)
>  		return 0;
> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
> index dad0c854e4fa..1eb740243bba 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -2684,7 +2684,8 @@ void intel_hdcp_cleanup(struct intel_connector *connector)
>  	mutex_unlock(&hdcp->mutex);
>  }
>  
> -void intel_hdcp_atomic_check(struct drm_connector *connector,
> +void intel_hdcp_atomic_check(struct drm_atomic_commit *state,
> +			     struct drm_connector *connector,
>  			     struct drm_connector_state *old_state,
>  			     struct drm_connector_state *new_state)
>  {
> @@ -2703,8 +2704,7 @@ void intel_hdcp_atomic_check(struct drm_connector *connector,
>  		return;
>  	}
>  
> -	crtc_state = drm_atomic_get_new_crtc_state(new_state->state,
> -						   new_state->crtc);
> +	crtc_state = drm_atomic_get_new_crtc_state(state, new_state->crtc);
>  	/*
>  	 * Fix the HDCP uapi content protection state in case of modeset.
>  	 * FIXME: As per HDCP content protection property uapi doc, an uevent()
> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.h b/drivers/gpu/drm/i915/display/intel_hdcp.h
> index 00f2b265ab4a..09a344823460 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.h
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.h
> @@ -10,6 +10,7 @@
>  
>  #define HDCP_ENCRYPT_STATUS_CHANGE_TIMEOUT_MS	50
>  
> +struct drm_atomic_commit;
>  struct drm_connector;
>  struct drm_connector_state;
>  struct drm_printer;
> @@ -22,7 +23,8 @@ struct intel_encoder;
>  struct intel_hdcp_shim;
>  enum port;
>  
> -void intel_hdcp_atomic_check(struct drm_connector *connector,
> +void intel_hdcp_atomic_check(struct drm_atomic_commit *state,
> +			     struct drm_connector *connector,
>  			     struct drm_connector_state *old_state,
>  			     struct drm_connector_state *new_state);
>  int intel_hdcp_init(struct intel_connector *connector,
> -- 
> 2.56.1
> 
