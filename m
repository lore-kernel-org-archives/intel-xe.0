Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7771D606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dJnpl08q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 412DA1127EC;
	Thu, 10 Dec 2026 09:47:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E99C10E24E;
 Thu, 10 Dec 2026 09:47:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796896063; x=1828432063;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=0Pm0UFUFRzIr+QDoqLMsiDvSGEh2tKBvlZngFsVJ9rE=;
 b=dJnpl08qcI6mDyjJg1V7cgWi03E9T6QqMcBAwKPHNNKXwJq56xfyIJtj
 uOWDsACnFIPS0aQGNyfOMnEbPQ8izSku5K5FOAw4qkeAVJ4JLiB2Bk1PQ
 dN5b+bpNkObnkos96h8egcAI2pkOXCd8+z77JamX4NISPhwoHfGtpcfx9
 6q9D37EKxeWPV3qOeUoTFLw1jDV+mPEfKkZ1rcp20RN0GKYRreV02+UW3
 8yEZolPcVJBV4v8uxcnwE8dkDXDgTCBJXpJ86rudshoqFRElBw6vvolNk
 JLHKr3hRXY19hKGGIPJMsfYQtBRUFtjxi4soopFYhAKfGNr/j+nZ+CzpQ w==;
X-CSE-ConnectionGUID: WcbjXV1tRiaKvT0+b9/8Pg==
X-CSE-MsgGUID: +BL02ae2SwCW8ABoo8qQrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5893251"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5893251"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:47:42 -0800
X-CSE-ConnectionGUID: 8ypteofZQraASft87MQVhQ==
X-CSE-MsgGUID: sgHAHgq+Q/mbWxao5U30TA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15965133"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:47:41 -0800
Date: Thu, 10 Dec 2026 10:47:35 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 2/2] drm/xe: remove final compat i915 headerg
Message-ID: <3h5ib3gi5psxu3wbwkbvxjd2vqaqkuvwvsw7i3a6pnj7u2c4fi@sq7t2slqjicm>
References: <20261209134255.1713973-1-jani.nikula@intel.com>
 <20261209134255.1713973-2-jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209134255.1713973-2-jani.nikula@intel.com>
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

On Wed, Dec 09, 2026 at 03:42:55PM GMT, Jani Nikula wrote:
> Now that the last compat header user has been removed, remove the final
> i915_reg_defs.h compat header, and all references to the subdirectory.
> 
> This is a small victory in the long saga of making display independent
> of the i915 and xe core drivers. Yay! \o/

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>
Congratulated-by: Michał Grzelak <michal.grzelak@linux.intel.com>

;D

BR,
Michał

> 
> v2: Also remove compat-i915-headers from MAINTAINERS (Sashiko)
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> ---
>  MAINTAINERS                                            | 1 -
>  drivers/gpu/drm/xe/Makefile                            | 3 +--
>  drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h | 6 ------
>  3 files changed, 1 insertion(+), 9 deletions(-)
>  delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0c117eac98c5..dd13a1e16ab3 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -13390,7 +13390,6 @@ L:	intel-xe@lists.freedesktop.org
>  S:	Supported
>  F:	drivers/gpu/drm/i915/display/
>  F:	drivers/gpu/drm/xe/display/
> -F:	drivers/gpu/drm/xe/compat-i915-headers
>  F:	include/drm/intel/
>  
>  INTEL DRM I915 DRIVER (Meteor Lake, DG2 and older excluding Poulsbo, Moorestown and derivative)
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index acd32476356c..3bfffdf5cbf6 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -216,7 +216,6 @@ endif
>  
>  # i915 Display compat #defines and #includes
>  subdir-ccflags-$(CONFIG_DRM_XE_DISPLAY) += \
> -	-I$(src)/compat-i915-headers \
>  	-I$(srctree)/drivers/gpu/drm/i915/display/
>  
>  # Rule to build display code shared with i915
> @@ -391,7 +390,7 @@ endif
>  # header test
>  hdrtest_find_args := -not -path xe_rtp_helpers.h
>  ifneq ($(CONFIG_DRM_XE_DISPLAY),y)
> -	hdrtest_find_args += -not -path display/\* -not -path compat-i915-headers/\* -not -path xe_display.h
> +	hdrtest_find_args += -not -path display/\* -not -path xe_display.h
>  endif
>  
>  always-$(CONFIG_DRM_XE_WERROR) += \
> diff --git a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h b/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
> deleted file mode 100644
> index 723279c975b1..000000000000
> --- a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
> +++ /dev/null
> @@ -1,6 +0,0 @@
> -/* SPDX-License-Identifier: MIT */
> -/*
> - * Copyright © 2023 Intel Corporation
> - */
> -
> -#include "../../i915/i915_reg_defs.h"
> -- 
> 2.47.3
> 
