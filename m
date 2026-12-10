Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B8E606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 23:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AY2iQKxl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3F45112FE7;
	Thu, 10 Dec 2026 23:21:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89ED3112FD8;
 Thu, 10 Dec 2026 23:21:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796944902; x=1828480902;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=/hwdKgYYMmxfPXqLcvPiaKACYG79T0yefRkuwFxQhq8=;
 b=AY2iQKxlz1ATwfh0XXWPZ3CMQyduTtMKseV07Ma0YnD/jrluuth+ZMsh
 qOoHg9eULnMwnA1oiiTzaSIFJL6lHm63gBrQ3VTI4gsoLtR4R0327YMnV
 k8Yveq4MZVjgS+KwlXvBzlUG3slbUi4FUkzohM+iVJYNvQn9my2Ilp+UI
 S6GxmR8McHW7WBlhoCLyedD4Vdjgc88ZtCGMFJLrZqABD/ha1MVMe3KDz
 4RT+/h5/t7RywisUvTlsRNJpVfrN7vc9KlNoBiYfDL3jgHbSepGduyzqy
 KVb/6s6eH7+sahETIShGBB/HayPHMP7LZcQadcYEq6P7eFA3UOpEsHHR4 g==;
X-CSE-ConnectionGUID: 9A9gqVwfQhqmqA3Oaj78ew==
X-CSE-MsgGUID: rfktNt26RDWkMENgqVdkVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5960394"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5960394"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:21:41 -0800
X-CSE-ConnectionGUID: Un0aV9ykRg6OJ5wgdIeUwA==
X-CSE-MsgGUID: WD76LIRlRoqvXSjkHkp9qA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15821666"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:21:40 -0800
Date: Fri, 11 Dec 2026 00:21:34 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 1/6] drm/i915/bw: stop including <drm/drm_atomic.h> from
 bw headers
Message-ID: <aym6dxek4rmogsvbsvnqrsvxecjmh4ybknz2v6zlgik32y7ib2@e6col3vwt2xi>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <d5292df0656ecc5da5133d4230092aed98b0bf47.1796836312.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d5292df0656ecc5da5133d4230092aed98b0bf47.1796836312.git.jani.nikula@intel.com>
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

On Wed, Dec 09, 2026 at 07:12:27PM GMT, Jani Nikula wrote:
> Neither intel_bw.h nor intel_dbuf_bw.h need <drm/drm_atomic.h> for
> anything. Replace with <linux/types.h>.

turns out most of display don't need to include drm_atomic.h at all:

intel_atomic.c _____________.
intel_dp_mst.c ____________. \
			    \ \
			     v v
			intel_display_types.h -> drm_dp_mst_helper.h -> drm_atomic.h
			     ^ ^
intel_vrr.c ________________/ /
intel_load_detect.c _________/

.. although thought my build system is broken.

should we include it in this series? or should I send a new series
dropping drm_atomic.h from the files above (excluding
drm_dp_mst_helper.h)?

otherwise:

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_bw.h      | 2 +-
>  drivers/gpu/drm/i915/display/intel_dbuf_bw.h | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_bw.h b/drivers/gpu/drm/i915/display/intel_bw.h
> index 99b447388245..661c8c44b4dd 100644
> --- a/drivers/gpu/drm/i915/display/intel_bw.h
> +++ b/drivers/gpu/drm/i915/display/intel_bw.h
> @@ -6,7 +6,7 @@
>  #ifndef __INTEL_BW_H__
>  #define __INTEL_BW_H__
>  
> -#include <drm/drm_atomic.h>
> +#include <linux/types.h>
>  
>  struct intel_atomic_state;
>  struct intel_bw_state;
> diff --git a/drivers/gpu/drm/i915/display/intel_dbuf_bw.h b/drivers/gpu/drm/i915/display/intel_dbuf_bw.h
> index 61875b9d5969..330a4464dd9b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dbuf_bw.h
> +++ b/drivers/gpu/drm/i915/display/intel_dbuf_bw.h
> @@ -6,7 +6,7 @@
>  #ifndef __INTEL_DBUF_BW_H__
>  #define __INTEL_DBUF_BW_H__
>  
> -#include <drm/drm_atomic.h>
> +#include <linux/types.h>
>  
>  struct intel_atomic_state;
>  struct intel_dbuf_bw_state;
> -- 
> 2.47.3
> 
