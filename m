Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C9F606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 23:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lj+e9yl9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F9AB10EDFF;
	Thu, 10 Dec 2026 23:26:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A373C10E070;
 Thu, 10 Dec 2026 23:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796945176; x=1828481176;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=YXykzWyWAiLE5akwTdC/poCJPh40GFM0a+ZK1fmZ1rA=;
 b=Lj+e9yl9IUgF2g4jk9wlMhwMuhZnwYTwDnS4zp9VILo9BaJyL76Yjcu7
 LJw1J/JyYUc1/vQJmGM1q/nLz3mwXrJqGWoqRMlWpa68u9XiKW6B4con2
 g8I8BZmO71s5Pb5/IXQTpUV0DxwMjxA+msxbLLvfJN2ViaaOhhnWXtNlz
 sidpto9kl1+AspPC1eRCEe+uYAdbYrfPF6Dpg+KoFP5xlXbCxAKTxh3Kt
 h5e9uSsO5iQ1INfn7N6lL1trjYGe1NhokWSFZU2D8yQ8hunhESP2fJSwi
 DeSI8pGYTtQhIyWJIQMrcgnhL8Wd1DWL+2/4MRWh2kS5JjgUncQKhbVsa A==;
X-CSE-ConnectionGUID: YjDyJeWcSNSVcT3BE8aKHw==
X-CSE-MsgGUID: R6agpeFJRVO3t93rIAfujw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5868290"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5868290"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:26:15 -0800
X-CSE-ConnectionGUID: nZyWI+aRSW+6PGzznkUK0g==
X-CSE-MsgGUID: VukDp/OcQcqTOQ052vzsRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17672281"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:26:14 -0800
Date: Fri, 11 Dec 2026 00:26:03 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 2/6] drm/i915/display: stop including <drm/drm_util.h>
 from intel_display.h
Message-ID: <rbt23nsqxyor7jq6cvbq3thw5pyersxfj6a7vqw5f3jq2xkd7n@cdmmlxaa4m3b>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <09f4d2eec54f5de966ca42823e4c6200b5326a1d.1796836312.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <09f4d2eec54f5de966ca42823e4c6200b5326a1d.1796836312.git.jani.nikula@intel.com>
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

On Wed, Dec 09, 2026 at 07:12:28PM GMT, Jani Nikula wrote:
> intel_display.h doesn't need anything from <drm/drm_util.h>. Remove it.

looks like there are other files that could see the same:

xe_gt.h
xe_force_wake.c
xe_device.h
gt/intel_engine.h

.. and even more outside of our drivers. Sorry for not drawing depedency
graph but I'm plain lazy. :)

Same question as with previous patch, but I guess here all that is not
related to display code:

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_display.h | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
> index 8bb37dfe47fc..79c0621d6015 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.h
> +++ b/drivers/gpu/drm/i915/display/intel_display.h
> @@ -25,8 +25,6 @@
>  #ifndef _INTEL_DISPLAY_H_
>  #define _INTEL_DISPLAY_H_

side question, but while checking I noticed there are header guards
having varying form from file to file; should we stick to one
convention, like __INTEL_HEADER_H__ instead of _INTEL_DISPLAY_H_?

BR,
Michał

>  
> -#include <drm/drm_util.h>
> -
>  #include "intel_display_reg_defs.h"
>  #include "intel_display_limits.h"
>  
> -- 
> 2.47.3
> 
