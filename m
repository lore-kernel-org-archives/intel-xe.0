Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDF4606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 14:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mV8lCqHQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 263811133C2;
	Fri, 11 Dec 2026 14:33:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2591011344B;
 Fri, 11 Dec 2026 14:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999582; x=1828535582;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=qQv18hFi5YFfOnfQDzqfAHgJwAg0xfTa/lc7qSCeVcU=;
 b=mV8lCqHQqh+Nqo5J2MZVAn2ghhBjc3MkeAuGw3nuZaOExPbMCdDjVUzf
 vaju+++GiiHzZ4rawNqLPLpSqaYI9XLAc5xH7egMZZSd8fS/SQ8IjefkM
 pG2qTnxX6ERucnrgvELJgm2+NkJOR13cFWy10zY0bx9RCGYYTJLnB0mJU
 ZIf1lr6t73GD6/0x5vZO3/hhYco4km4grUBkBVbc6WC6S3WJmIze4XTTI
 0zkOpN34rsZzKETo5L2eP2slS4Nr1V8l337HLLF6otPIkkGZMmt9To1ex
 dhvQzD9otQJOjctJLJRVP7iPagJCmwy3cMfyp0PMKFNFHwJm4pD1U0aqO Q==;
X-CSE-ConnectionGUID: Iw5nlzjKT+2f1SJdW7V7ZA==
X-CSE-MsgGUID: KB6FWs+LRgatgpsIsO86yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899607"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899607"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:01 -0800
X-CSE-ConnectionGUID: C2ynkTHHRiuj/AQaRogmUw==
X-CSE-MsgGUID: NA8eLtbhQMmHmlZYmrnyXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379424"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:32:59 -0800
Date: Fri, 11 Dec 2026 15:32:46 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 3/6] drm/i915/dsi: stop including <drm/drm_crtc.h> from
 intel_dsi.h
Message-ID: <thmbga2qht4wkemx5vxo7532tveorfpuzdefzic6j5os6n224v@wq4sj6ambyju>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <62a5bc04a7762eff96242e69627b5fe9d4c4d5e5.1796836312.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <62a5bc04a7762eff96242e69627b5fe9d4c4d5e5.1796836312.git.jani.nikula@intel.com>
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

On Wed, Dec 09, 2026 at 07:12:29PM GMT, Jani Nikula wrote:
> intel_dsi.h doesn't need anything from <drm/drm_crtc.h>. Remove it,
> although this doesn't really make a difference, as it does still get
> included via intel_display_types.h.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

As already discussed, will follow with more similar cleanups.

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> ---
>  drivers/gpu/drm/i915/display/intel_dsi.h | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_dsi.h b/drivers/gpu/drm/i915/display/intel_dsi.h
> index 9fcdabbf3740..83ef30306121 100644
> --- a/drivers/gpu/drm/i915/display/intel_dsi.h
> +++ b/drivers/gpu/drm/i915/display/intel_dsi.h
> @@ -24,7 +24,6 @@
>  #ifndef _INTEL_DSI_H
>  #define _INTEL_DSI_H
>  
> -#include <drm/drm_crtc.h>
>  #include <drm/drm_mipi_dsi.h>
>  
>  #include "intel_display_types.h"
> -- 
> 2.47.3
> 
