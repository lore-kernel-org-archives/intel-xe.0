Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF47606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 14:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n47x4moO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AB62113468;
	Fri, 11 Dec 2026 14:42:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DB3910E397;
 Fri, 11 Dec 2026 14:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797000135; x=1828536135;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=JsFGmOC/R2lvwbnR8uarLgjWxBJS+d8C8li12S9lL9Q=;
 b=n47x4moOFF7m2ebma3cIeEBlVto6/fsqrNo+2R92qOwANUVnasDSlKk9
 +1BC+YbM9sLqOMkdX3XyzdcE6QD546tVRCdBJE9CfnvTA53fEDh3Xa8pU
 h/iB8IayRunHLj63FArJahvRX3MXVondW+i5X8S7YElOzSdqf7/9b1lAk
 BiNwQVQAJzA4/J54ustdRBwu/DWLd9cOs8Ika9NAx0TdczAp9L6mBsjua
 LO+wC3ZcHbgHDjUxpTHOVoiVF/EAhyOchJfRkHeHJTkaqT+vvi2c7mc2P
 XdwuNNu4DcZjJFTgyPFoJBCjRhqE+zDSQpjL6GilbKKrNtuXfWgLocZZX A==;
X-CSE-ConnectionGUID: dIS2pmPRQkebyjGlJRXbhQ==
X-CSE-MsgGUID: CpIhmAVxRbiz6Tz9QWRGeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6046641"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6046641"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:42:15 -0800
X-CSE-ConnectionGUID: bs311EE0S+iI3IXU02zBpA==
X-CSE-MsgGUID: r0EekC5HR5eb/kgz3M242w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15883481"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:42:14 -0800
Date: Fri, 11 Dec 2026 15:42:08 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH] drm/i915/bios: drop _INTEL_BIOS_PRIVATE check from
 intel_vbt_defs.h
Message-ID: <p7qo3jlb5dbuquhznz5swg3j22sncek7gjqslnz5eitp6ainfw@7qol553qflqc>
References: <20261124135852.1542458-1-jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124135852.1542458-1-jani.nikula@intel.com>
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

On Tue, Nov 24, 2026 at 03:58:52PM GMT, Jani Nikula wrote:
> intel_vbt_defs.h remains private to intel_bios.c (and gvt/opregion.c),
> but drop the extra check to ensure it's only included from said places.
> 

I'm actually slightly reluctant to this. This very check prevented me
from doing dumb stuff while working on vswing / pre-emphasis override,
and I think it can probably benefit others as well. Also, once we
neglect it, I'm not sure it will get ever re-added. 

But I also see the need to run headercheck properly, so maybe a FIXME:
to reintroduce it and call it a day?

in either case, whether the comment applies or not:

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> This allows running
> 
> $ make HEADER_CHECK=drivers/gpu/drm/i915 headercheck
> 
> without any exclusions.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> ---
>  drivers/gpu/drm/i915/Makefile                 | 8 +-------
>  drivers/gpu/drm/i915/display/intel_bios.c     | 4 +---
>  drivers/gpu/drm/i915/display/intel_vbt_defs.h | 3 ---
>  drivers/gpu/drm/i915/gvt/opregion.c           | 1 -
>  4 files changed, 2 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
> index ba7eecfffdca..43f7c433c447 100644
> --- a/drivers/gpu/drm/i915/Makefile
> +++ b/drivers/gpu/drm/i915/Makefile
> @@ -446,14 +446,8 @@ ifdef CONFIG_DRM_I915_WERROR
>  endif
>  
>  # header test
> -
> -# exclude some broken headers from the test coverage
> -no-header-test := \
> -	display/intel_vbt_defs.h
> -
>  always-$(CONFIG_DRM_I915_WERROR) += \
> -	$(patsubst %.h,%.hdrtest, $(filter-out $(no-header-test), \
> -		$(shell cd $(src) && find * -name '*.h')))
> +	$(patsubst %.h,%.hdrtest, $(shell cd $(src) && find * -name '*.h'))
>  
>  quiet_cmd_hdrtest = HDRTEST $(patsubst %.hdrtest,%.h,$@)
>        cmd_hdrtest = $(CC) $(filter-out $(CFLAGS_GCOV), $(c_flags)) -S -o /dev/null -x c /dev/null -include $<; \
> diff --git a/drivers/gpu/drm/i915/display/intel_bios.c b/drivers/gpu/drm/i915/display/intel_bios.c
> index 7b6a6f8c3cf1..deb6c7912631 100644
> --- a/drivers/gpu/drm/i915/display/intel_bios.c
> +++ b/drivers/gpu/drm/i915/display/intel_bios.c
> @@ -42,10 +42,8 @@
>  #include "intel_display_utils.h"
>  #include "intel_gmbus.h"
>  #include "intel_rom.h"
> -#include "intel_vdsc.h"
> -
> -#define _INTEL_BIOS_PRIVATE
>  #include "intel_vbt_defs.h"
> +#include "intel_vdsc.h"
>  
>  /**
>   * DOC: Video BIOS Table (VBT)
> diff --git a/drivers/gpu/drm/i915/display/intel_vbt_defs.h b/drivers/gpu/drm/i915/display/intel_vbt_defs.h
> index 0dc13d080e8a..6858d2318b2d 100644
> --- a/drivers/gpu/drm/i915/display/intel_vbt_defs.h
> +++ b/drivers/gpu/drm/i915/display/intel_vbt_defs.h
> @@ -30,9 +30,6 @@
>   *
>   * Please do NOT include anywhere else.
>   */
> -#ifndef _INTEL_BIOS_PRIVATE
> -#error "intel_vbt_defs.h is private to intel_bios.c"
> -#endif
>  
>  #ifndef _INTEL_VBT_DEFS_H_
>  #define _INTEL_VBT_DEFS_H_
> diff --git a/drivers/gpu/drm/i915/gvt/opregion.c b/drivers/gpu/drm/i915/gvt/opregion.c
> index d6e76ba31d60..ff77ba0df2fe 100644
> --- a/drivers/gpu/drm/i915/gvt/opregion.c
> +++ b/drivers/gpu/drm/i915/gvt/opregion.c
> @@ -30,7 +30,6 @@
>   * Note: Only for GVT-g virtual VBT generation, other usage must
>   * not do like this.
>   */
> -#define _INTEL_BIOS_PRIVATE
>  #include "display/intel_vbt_defs.h"
>  
>  #define OPREGION_SIGNATURE "IntelGraphicsMem"
> -- 
> 2.47.3
> 
