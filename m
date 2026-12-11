Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33802606A330
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 14:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ltXMFe7z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0BA4113435;
	Fri, 11 Dec 2026 14:34:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 496C611344C;
 Fri, 11 Dec 2026 14:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999643; x=1828535643;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=z++HJpKNDwX2/FEKHPXDUDVRb/XPzAKGWvMxYg3ezqI=;
 b=ltXMFe7zyP/vzCbqgPpJc+iLI7l1jYw5KgZTcMiQN+HrX645kaxVfWC0
 KaaYT2NcaqsnaI7CniZNvWsjW0Ok/NnqI1f1+wMnik0u5DdrliQf4O20J
 3C8Pw5nhgo8OwJftH/bYDw7j5CE3e0scHuojrWvvDcuV1+9qT/y+wHV9h
 odAHvMtrF6espxnctb8SkvJVBkOKDR52Vn0apQpxruYotT6/nY9SaCg60
 3FjKG3ySXkERjuRCRAnH49clm2xZ9RpCGAcVHGRoqI38uUV/5/W17TUdY
 oIK9TjPHe97WAz2/fPSORlXirgs9NQABUT/io0Mphff36GGeqUlB2UghR w==;
X-CSE-ConnectionGUID: wHBbr5puRHSqOs50VDxdYw==
X-CSE-MsgGUID: CjC4B3oUTHu91h/JTz7kxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6018645"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6018645"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:34:02 -0800
X-CSE-ConnectionGUID: aTOaJjR0RU6WXmYJNSLy+Q==
X-CSE-MsgGUID: ZnqcEbdqTPuuYITorY0sYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16043416"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:34:01 -0800
Date: Fri, 11 Dec 2026 15:33:55 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>, y@dev-417
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 6/6] drm/xe/display: reduce intel_display_core.h include
 to intel_display_power.h
Message-ID: <gmlserbfa3s7dylfctmotu32dysr2cikmm7xh7xegxfdz4hrgg@hrqtn6djpbnl>
References: <cover.1796836312.git.jani.nikula@intel.com>
 <b68a45dbfbe197b603775239061a63465eea7412.1796836312.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b68a45dbfbe197b603775239061a63465eea7412.1796836312.git.jani.nikula@intel.com>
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

On Wed, Dec 09, 2026 at 07:12:32PM GMT, Jani Nikula wrote:
> The intel_display_core.h has a significantly bigger footprint than
> intel_display_power.h. Only include the latter as it's enough.
> 
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

come to think of it, for archivization purposes, can we include here the
metrics since you already collected them?

otherwise:

Reviewed-by: Michał Grzelak <michal.grzelak@linux.intel.com>

BR,
Michał

> ---
>  drivers/gpu/drm/xe/display/xe_display.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
> index 6a179d0683e5..9f452a1317f8 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.c
> +++ b/drivers/gpu/drm/xe/display/xe_display.c
> @@ -14,7 +14,7 @@
>  #include <drm/intel/display_parent_interface.h>
>  
>  #include "intel_display.h"
> -#include "intel_display_core.h"
> +#include "intel_display_power.h"
>  #include "intel_display_device.h"
>  #include "intel_display_driver.h"
>  #include "intel_display_irq.h"
> -- 
> 2.47.3
> 
