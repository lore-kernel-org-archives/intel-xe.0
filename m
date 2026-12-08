Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77C1606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:04:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g1YMiL8W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1725810F8E1;
	Tue,  8 Dec 2026 10:04:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76DB910E100;
 Tue,  8 Dec 2026 10:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724243; x=1828260243;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=aNNjhqiLMweees4L7ssVAHhwC+cVr/1QJp1F4bmZ9PI=;
 b=g1YMiL8WJ9SNfXK4cWKYDTtSv3lLUOApaLOdoAijeAY0q3xzIbne+NNe
 KqkZhS7Do/iNiy5i83LGXsREhl3kRYcy3G4D7l9cnBUVky+XR9wItPiQh
 JVUMh3J9Jm/MALZCJ0C1tldm8u3cGoGyLJjWKBFrY65YkIatzF/Ggp3gh
 Hx3Mp8ijMZ1FZarNmu17g4scIY1sT8PWZgI1MNX+YZZA/glcH9FpRznDi
 XOPGF5ZebSKrKzaQHqRSC7Oo3ebJelhqhmu/4Ph0c5tJTbW/GtdgCz2dM
 VAqHzUzrMm96/68fIlWM0rf9oOqlxA+/mGVkkNfOO2VefnMxPpkXhrPO1 Q==;
X-CSE-ConnectionGUID: YrSLSRf8ShuCYFyuyoLYDA==
X-CSE-MsgGUID: 4/0PIOeaRQiUlx4ZheYwhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5640838"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5640838"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:04:03 -0800
X-CSE-ConnectionGUID: IMD/J5ZMRTydQb1o5X6uSA==
X-CSE-MsgGUID: MZricSKuQninDZsG2NkQzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15232688"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.158])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:04:00 -0800
From: Jani Nikula <jani.nikula@linux.intel.com>
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>
Subject: Re: [PATCH 4/4] drm/i915/hdcp: Re-check the sink HDCP capability
 after hotplug
In-Reply-To: <20261208053714.2232045-5-suraj.kandpal@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
References: <20261208053714.2232045-1-suraj.kandpal@intel.com>
 <20261208053714.2232045-5-suraj.kandpal@intel.com>
Date: Tue, 08 Dec 2026 12:03:57 +0200
Message-ID: <f785c615d30de35a03df77d856c0241331f8690b@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026, Suraj Kandpal <suraj.kandpal@intel.com> wrote:
> Right after a hotplug the sink, or a dock in front of it, may not be
> fully up yet and can under-report its HDCP capability. An HDCP2.2 sink
> then gets cached as HDCP1.x and Type 1 is wrongly rejected until the
> next detect.
> When detect reads anything below HDCP2.2, check again from a delayed
> work and only ever raise the cached value from there. The cache is now
> also written outside connection_mutex, so access it with READ_ONCE()
> and WRITE_ONCE().
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
>  .../drm/i915/display/intel_display_types.h    |  1 +
>  drivers/gpu/drm/i915/display/intel_hdcp.c     | 72 +++++++++++++++----
>  2 files changed, 58 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
> index 8e0df564c678..436f76cfae27 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -507,6 +507,7 @@ struct intel_hdcp {
>  	bool force_hdcp14;
>  
>  	u8 sink_capability;
> +	struct delayed_work sink_capability_work;
>  };
>  
>  enum intel_panel_replay_dsc_support {
> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
> index 63d53ed9af07..33e7e4d6cd24 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -22,6 +22,7 @@
>  
>  #include "intel_connector.h"
>  #include "intel_de.h"
> +#include "intel_display_driver.h"
>  #include "intel_display_jiffies.h"
>  #include "intel_display_power.h"
>  #include "intel_display_power_well.h"
> @@ -39,6 +40,7 @@
>  
>  #define KEY_LOAD_TRIES	5
>  #define HDCP2_LC_RETRY_CNT			3
> +#define HDCP_SINK_CAPABILITY_RECHECK_MS		2000
>  
>  static void
>  intel_hdcp_adjust_hdcp_line_rekeying(struct intel_encoder *encoder,
> @@ -338,22 +340,12 @@ static void intel_hdcp_check_sink_capability(struct intel_connector *connector,
>  	*hdcp_capable = intel_hdcp_get_capability(connector);
>  }
>  
> -void intel_hdcp_update_sink_capability(struct intel_connector *connector,
> -				       enum drm_connector_status status)
> +static u8 intel_hdcp_read_sink_capability(struct intel_connector *connector)
>  {

This looks like you need to figure out what your end goal is, and update
the series from patch 1 to aim for that goal.

>  	struct intel_display *display = to_intel_display(connector);
> -	struct intel_hdcp *hdcp = &connector->hdcp;
>  	bool hdcp_capable, hdcp2_capable;
>  	u8 capability;
>  
> -	if (!hdcp->shim)
> -		return;
> -
> -	if (status != connector_status_connected) {
> -		hdcp->sink_capability = INTEL_HDCP_SINK_UNKNOWN;
> -		return;
> -	}
> -
>  	intel_hdcp_check_sink_capability(connector, &hdcp_capable,
>  					 &hdcp2_capable);
>  
> @@ -364,13 +356,59 @@ void intel_hdcp_update_sink_capability(struct intel_connector *connector,
>  	else
>  		capability = INTEL_HDCP_SINK_NONE;
>  
> -	hdcp->sink_capability = capability;
> -
>  	drm_dbg_kms(display->drm,
>  		    "[CONNECTOR:%d:%s] Sink HDCP capability: %s\n",
>  		    connector->base.base.id, connector->base.name,
>  		    capability == INTEL_HDCP_SINK_HDCP2 ? "HDCP2.2 HDCP 1.4" :
>  		    capability == INTEL_HDCP_SINK_HDCP1 ? "HDCP1.4" : "None");
> +
> +	return capability;
> +}
> +
> +static void intel_hdcp_sink_capability_work(struct work_struct *work)
> +{
> +	struct intel_connector *connector =
> +		container_of(work, struct intel_connector,
> +			     hdcp.sink_capability_work.work);
> +	struct intel_display *display = to_intel_display(connector);
> +	u8 capability;
> +
> +	if (drm_connector_is_unregistered(&connector->base) ||
> +	    !intel_display_driver_check_access(display))

Why the check access here?

> +		return;
> +
> +	capability = intel_hdcp_read_sink_capability(connector);
> +
> +	/* A sink that wasn't ready can under-report, never over-report */
> +	if (capability > READ_ONCE(connector->hdcp.sink_capability))
> +		WRITE_ONCE(connector->hdcp.sink_capability, capability);
> +}
> +
> +void intel_hdcp_update_sink_capability(struct intel_connector *connector,
> +				       enum drm_connector_status status)
> +{
> +	struct intel_display *display = to_intel_display(connector);
> +	struct intel_hdcp *hdcp = &connector->hdcp;
> +	u8 capability;
> +
> +	if (!hdcp->shim)
> +		return;
> +
> +	cancel_delayed_work_sync(&hdcp->sink_capability_work);
> +
> +	if (status != connector_status_connected) {
> +		WRITE_ONCE(hdcp->sink_capability, INTEL_HDCP_SINK_UNKNOWN);
> +		return;
> +	}
> +
> +	capability = intel_hdcp_read_sink_capability(connector);
> +	WRITE_ONCE(hdcp->sink_capability, capability);
> +
> +	/* The sink may not be fully up right at hotplug, check it again later */
> +	if (capability != INTEL_HDCP_SINK_HDCP2)
> +		queue_delayed_work(display->wq.unordered,
> +				   &hdcp->sink_capability_work,
> +				   msecs_to_jiffies(HDCP_SINK_CAPABILITY_RECHECK_MS));
>  }
>  
>  static bool intel_hdcp_in_use(struct intel_display *display,
> @@ -2494,6 +2532,8 @@ int intel_hdcp_init(struct intel_connector *connector,
>  	mutex_init(&hdcp->mutex);
>  	INIT_DELAYED_WORK(&hdcp->check_work, intel_hdcp_check_work);
>  	INIT_WORK(&hdcp->prop_work, intel_hdcp_prop_work);
> +	INIT_DELAYED_WORK(&hdcp->sink_capability_work,
> +			  intel_hdcp_sink_capability_work);
>  	init_waitqueue_head(&hdcp->cp_irq_queue);
>  
>  	return 0;
> @@ -2690,6 +2730,7 @@ void intel_hdcp_cancel_works(struct intel_connector *connector)
>  
>  	cancel_delayed_work_sync(&connector->hdcp.check_work);
>  	cancel_work_sync(&connector->hdcp.prop_work);
> +	cancel_delayed_work_sync(&connector->hdcp.sink_capability_work);
>  }
>  
>  void intel_hdcp_component_fini(struct intel_display *display)
> @@ -2728,6 +2769,7 @@ void intel_hdcp_cleanup(struct intel_connector *connector)
>  	 * but cancel any outstanding instances of it
>  	 */
>  	cancel_delayed_work_sync(&hdcp->check_work);
> +	cancel_delayed_work_sync(&hdcp->sink_capability_work);
>  
>  	/*
>  	 * We don't cancel prop_work in the same way as check_work since it
> @@ -2762,7 +2804,7 @@ static bool intel_hdcp_mst_type1_possible(struct intel_connector *connector)
>  		    drm_connector_is_unregistered(&iter->base))
>  			continue;
>  
> -		if (iter->hdcp.sink_capability == INTEL_HDCP_SINK_HDCP1) {
> +		if (READ_ONCE(iter->hdcp.sink_capability) == INTEL_HDCP_SINK_HDCP1) {
>  			drm_dbg_kms(display->drm,
>  				    "[CONNECTOR:%d:%s] HDCP1.x sink [CONNECTOR:%d:%s] on the same MST topology\n",
>  				    connector->base.base.id, connector->base.name,
> @@ -2783,7 +2825,7 @@ static bool intel_hdcp_type1_possible(struct intel_connector *connector)
>  	if (!hdcp->hdcp2_supported)
>  		return false;
>  
> -	if (hdcp->sink_capability == INTEL_HDCP_SINK_HDCP1)
> +	if (READ_ONCE(hdcp->sink_capability) == INTEL_HDCP_SINK_HDCP1)
>  		return false;
>  
>  	if (connector->mst.dp && !intel_hdcp_mst_type1_possible(connector))

-- 
Jani Nikula, Intel
