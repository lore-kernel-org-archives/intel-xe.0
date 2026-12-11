Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4CB606A33F
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 14:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4jJ6fQx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4464113448;
	Fri, 11 Dec 2026 14:34:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86F23113435;
 Fri, 11 Dec 2026 14:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999640; x=1828535640;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=O4FCa+zXqyU89xllXcMRMLB1ZxLr3JEmVy2+ds4YNG0=;
 b=f4jJ6fQxmSrvxQmzOQlsOz8/7m42qBXwd3atj0YZMsu0AJ3pb9UaIHlx
 yvICs7xMUtj09Dc9fXlslcrKzriA1QMYSzYttwQWD/LIb4ZKH4a3+H+hx
 qVrehOUpOVaKcyE7wm8fxHtfxD6DMSY3NjMYFUogoArzYW8RtyOb4rgRl
 Su/exs4CmZ3lvmw0gAxlDxuQgTnRwK2NXhHHZBU2mnFpF2Fszyjj66m3L
 Xh3slE5yPft4bBIC73KniApLS8gsL2RlkLyyj+N30rx84fLQdZFnP1odT
 f6sE+iDrc2Faiw7URokRJmy5ieY4V6t6jU3ooymM0tf6lsWvR0F8MiHoh g==;
X-CSE-ConnectionGUID: 302qFx0FSoGDI0NO0sTANw==
X-CSE-MsgGUID: drkYlMC/T6G3d/YRRS5z6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899665"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899665"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:19 -0800
X-CSE-ConnectionGUID: BIFa4J4PSeC8zIBlSjt9wA==
X-CSE-MsgGUID: GPt5DBGZTHGXpXmgq4/H+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379465"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:17 -0800
Date: Fri, 11 Dec 2026 15:33:12 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 4/6] drm/i915/dp: reduce includes in
 intel_dp_link_training.h
Message-ID: <ieb66h5aj6xbcruxyo4pjuolfiqcu2cngasg3i5zzlesap7dh6@nr6fhn3e2qb2>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <8984f3326156fa194134bfdf312996e191c84b2a.1796836312.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <8984f3326156fa194134bfdf312996e191c84b2a.1796836312.git.jani.nikula@intel.com>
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

On Wed, Dec 09, 2026 at 07:12:30PM GMT, Jani Nikula wrote:
> The file only really needs <drm/display/drm_dp.h>, only include it.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> ---
>  drivers/gpu/drm/i915/display/intel_dp_link_training.h | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.h b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
> index 581f2361fdfd..2930239f38c0 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
> @@ -6,9 +6,7 @@
>  #ifndef __INTEL_DP_LINK_TRAINING_H__
>  #define __INTEL_DP_LINK_TRAINING_H__
>  
> -#include <drm/display/drm_dp_helper.h>
> -
> -#include "intel_dp_link_caps.h"
> +#include <drm/display/drm_dp.h>
>  
>  struct intel_atomic_state;
>  struct intel_connector;
> -- 
> 2.47.3
> 
