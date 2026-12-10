Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4367D606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EtJGqcvh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 076FD10E24E;
	Thu, 10 Dec 2026 09:47:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E10E10E24E;
 Thu, 10 Dec 2026 09:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796896041; x=1828432041;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=386uLNANLRndMtdQ7RUsGpqIZ2uQxz7850KqNT2kq9U=;
 b=EtJGqcvhOV9Qkf9qHMjze28vgTDGvahX8AtI9894jE3cDBZph0GWKWyE
 BmCKvpfREwjbFrKoTauojOCN4H1NiRd0B6U8/oSx/N0KOEBHGoce0Wr+m
 xbsqNGMwjP0SQeWtU+AeVwwTCd6+xgLysALlOF43N7EWjvdTVdzj8wQ1b
 VLeqFN/wq8hJhuUyeol/NJA1bEtcF9zsoA5LxJh7NhlUIIxjOs4tV53tq
 3JZnC86nnuTZV+af/w22nK86fQAQpmGMhtmfbSFgUhRLOeyqaDLoHSH4o
 DBhLY9iYMQwjeYK+3yQWwFUrxgMZrTDE8npksDy7jtxWZGJAPvvMPdZc6 Q==;
X-CSE-ConnectionGUID: JbxfuGLkQeCEafggci7nxA==
X-CSE-MsgGUID: AqacfzzgS4GpBEODWWhMhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5867367"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5867367"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:47:07 -0800
X-CSE-ConnectionGUID: Silovi7/TO+Qz/LAU3eyOw==
X-CSE-MsgGUID: UfvnCucYRNyV754vEucwvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16082522"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:47:05 -0800
Date: Thu, 10 Dec 2026 10:46:59 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH v2 1/2] drm/i915: add shared register definition file
Message-ID: <tz47tnxbapvndiypl4tb44qzac4vywgmonjy5vdnndgxhxovy7@6fizokcgdbxa>
References: <20261209134255.1713973-1-jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209134255.1713973-1-jani.nikula@intel.com>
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

On Wed, Dec 09, 2026 at 03:42:54PM GMT, Jani Nikula wrote:
> The last direct i915 core file include from display is i915_reg_defs.h

*included

> for the i915_reg_t type and _MMIO() macro. Add a shared reg_type.h file
> for them. Call the type __intel_reg_t, and typedef in each user to avoid
> using the wrong types.
> 
> It would be preferrable for i915 and display each have their own types
> and macros, but due to the GVT display register usage and all the

Does it mean that each i915_reg_defs.h and intel_display_reg_defs.h would
duplicate __intel_reg_t's definition and _MMIO() macro? Asking because
intel_reg_t is only used in display, so to me it sounds like display's
own type; but I suspect I mix "display's own type" with "type being
typedef'd".

Since that is a side question:

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> includes, it gets a bit complicated. This is the easiest way out for the
> time being.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> ---
>  .../gpu/drm/i915/display/intel_display_reg_defs.h |  7 +++++--
>  drivers/gpu/drm/i915/i915_reg_defs.h              |  8 +++-----
>  include/drm/intel/reg_type.h                      | 15 +++++++++++++++
>  3 files changed, 23 insertions(+), 7 deletions(-)
>  create mode 100644 include/drm/intel/reg_type.h
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h b/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
> index d50bcebd58e5..e9bb3966c70b 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
> @@ -6,9 +6,12 @@
>  #ifndef __INTEL_DISPLAY_REG_DEFS_H__
>  #define __INTEL_DISPLAY_REG_DEFS_H__
>  
> -#include "i915_reg_defs.h"
> +#include <drm/intel/pick.h>
> +#include <drm/intel/reg_bits.h>
> +#include <drm/intel/reg_type.h>
>  
> -typedef i915_reg_t intel_reg_t;
> +/* FIXME: drop the dependency on reg_type.h */
> +typedef __intel_reg_t intel_reg_t;
>  
>  #define INTEL_REG_INVALID _MMIO(0)
>  
> diff --git a/drivers/gpu/drm/i915/i915_reg_defs.h b/drivers/gpu/drm/i915/i915_reg_defs.h
> index e897d3ccbf9e..2885a7d65d14 100644
> --- a/drivers/gpu/drm/i915/i915_reg_defs.h
> +++ b/drivers/gpu/drm/i915/i915_reg_defs.h
> @@ -8,12 +8,10 @@
>  
>  #include <drm/intel/pick.h>
>  #include <drm/intel/reg_bits.h>
> +#include <drm/intel/reg_type.h>
>  
> -typedef struct {
> -	u32 reg;
> -} i915_reg_t;
> -
> -#define _MMIO(r) ((const i915_reg_t){ .reg = (r) })
> +/* FIXME: drop the dependency on reg_type.h */
> +typedef __intel_reg_t i915_reg_t;
>  
>  typedef struct {
>  	u32 reg;
> diff --git a/include/drm/intel/reg_type.h b/include/drm/intel/reg_type.h
> new file mode 100644
> index 000000000000..784b81af76bf
> --- /dev/null
> +++ b/include/drm/intel/reg_type.h
> @@ -0,0 +1,15 @@
> +/* SPDX-License-Identifier: MIT */
> +/* Copyright © 2026 Intel Corporation */
> +
> +#ifndef __DRM_INTEL_REG_TYPE_H__
> +#define __DRM_INTEL_REG_TYPE_H__
> +
> +#include <linux/types.h>
> +
> +typedef struct {
> +	u32 reg;
> +} __intel_reg_t;
> +
> +#define _MMIO(r) ((const __intel_reg_t){ .reg = (r) })
> +
> +#endif
> -- 
> 2.47.3
> 
