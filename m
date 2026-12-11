Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A064B606A329
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 14:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dQ1oJPM3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 647AD1131F3;
	Fri, 11 Dec 2026 14:33:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A214113435;
 Fri, 11 Dec 2026 14:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999622; x=1828535622;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=1xSI13KhrqWph8i+Nqiy2nioBPs4UamzGKDwTIcq6Gk=;
 b=dQ1oJPM3azRrq37d9eKVkl9DjRtUS3l0NYN9BzVWj11hdAT9C1aLdIWQ
 vU+LEGOU5NyFwoz0XrSvHYGGMjErl8SzSjZQbKmgGXpW6U2P/mi7xDUYd
 fptXyICbyHSTugmae6Umnzcu6aEkNi+FtIWQmJ8zMbzzqNSQRNngUyaZN
 OEYKXzZacCo13n6exW/1j9ulwKYeiPiiSfgV8E5eybWdtp4zaYRkGe4rZ
 Rz+KSqfe1OfUwit2oxhbBV9H9kacK79N/V56etNF6JSp62Yb9eDzVmOkg
 J4WiEOVHpCUoewKt9sDmbAz6BwxOnNrZ0THoIzaeA7/EvNe3F98taHuzG g==;
X-CSE-ConnectionGUID: YLSGdP28SEyTKRBD1CPQog==
X-CSE-MsgGUID: UAUb/yUeRVqmXvC7IuIpYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6018626"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6018626"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:42 -0800
X-CSE-ConnectionGUID: y36jj61tQXCsafUxG4RYfQ==
X-CSE-MsgGUID: C9u5iBXOQG6LP0QyUURSaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16043332"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:41 -0800
Date: Fri, 11 Dec 2026 15:33:35 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 5/6] drm/i915/dvo: reduce includes in intel_dvo_dev.h
Message-ID: <acz74drn2lw3pzp2la5iswwjpze3uwphxsmwbwqxsl7ffcvteb@tswv4edbixnq>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <6d285c8d28179a20b07c1092df584ec8fb588bbd.1796836312.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6d285c8d28179a20b07c1092df584ec8fb588bbd.1796836312.git.jani.nikula@intel.com>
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

On Wed, Dec 09, 2026 at 07:12:31PM GMT, Jani Nikula wrote:
> Replace intel_display_ref_defs.h with <linux/types.h>.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> ---
>  drivers/gpu/drm/i915/display/intel_dvo_dev.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_dvo_dev.h b/drivers/gpu/drm/i915/display/intel_dvo_dev.h
> index 1f049f79a534..3fa52a1b77f6 100644
> --- a/drivers/gpu/drm/i915/display/intel_dvo_dev.h
> +++ b/drivers/gpu/drm/i915/display/intel_dvo_dev.h
> @@ -23,7 +23,7 @@
>  #ifndef __INTEL_DVO_DEV_H__
>  #define __INTEL_DVO_DEV_H__
>  
> -#include "intel_display_reg_defs.h"
> +#include <linux/types.h>
>  
>  #include "intel_display_limits.h"
>  
> -- 
> 2.47.3
> 
