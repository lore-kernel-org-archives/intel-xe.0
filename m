Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE25E606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 23:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hRrGlngJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A858710EE06;
	Thu, 10 Dec 2026 23:26:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 677C8112FDF;
 Thu, 10 Dec 2026 23:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796945209; x=1828481209;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=0dHyVcZP/8IJb764I4rUGJXiWVjDNzVxmsiGhkvBgaE=;
 b=hRrGlngJiJvhcVSpsH3+0YS8FuKQsbole6tZylPDdy9sEIjbABxxehB+
 p5GU3gNd4d3YcReFpTdol0W+p6BlKIdoOvV5bS6i/dwPU4zRUeMbqn+dD
 sF31zsJRKDV1TDUCfAmtNm8AJXVMdXTSFZk7C+Wa4YN1RHdcmFp6sYLVF
 PO3BEtlkY7NRyKXIQZeDXTZAcwK1VZ7Jg6jZKbJVDzpTPHIucA1HcYIX1
 1Ey8yasvthgXGeEpLNUFfxWLKxoMLH4yxm/D5tUNlwLHIyjwzt2zQnwyV
 Zt7PCj2g6FWNqgkEAJmg+v3cmoDQyJES86Y71F+qydEBXXXSAJ/iAhHOZ A==;
X-CSE-ConnectionGUID: YXo3e/3uQsOcEevSKcK+jA==
X-CSE-MsgGUID: aGquIcwdSBCVh7x7Wh3UQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5966813"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5966813"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:26:49 -0800
X-CSE-ConnectionGUID: dPCMap0wTPyjtPastjUGIg==
X-CSE-MsgGUID: nTnp50OHTaCqKL5mCOInBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15734756"
Received: from dev-417.igk.intel.com (HELO dev-417) ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:26:48 -0800
Date: Fri, 11 Dec 2026 00:26:41 +0100
From: =?utf-8?Q?Micha=C5=82?= Grzelak <michal.grzelak@linux.intel.com>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Subject: Re: [PATCH 0/6] drm/i915 and drm/xe include cleanups
Message-ID: <c7l75jidjpki7nzhhl6ae5lbo7sbies6d7amjney2as2aqfqdn@bugrsf2ndiue>
References: <cover.1796836312.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <cover.1796836312.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:12:26PM GMT, Jani Nikula wrote:
> Reduce the include footprint a bit.

sorry if it's a dumb question, but how do you measure footprint of
include's? patch 6/6 indicates that should be correlated with number of
lines per header file, but does it have any impact? I thought all this
is compiled away.

BR,
Michał

> 
> Jani Nikula (6):
>   drm/i915/bw: stop including <drm/drm_atomic.h> from bw headers
>   drm/i915/display: stop including <drm/drm_util.h> from intel_display.h
>   drm/i915/dsi: stop including <drm/drm_crtc.h> from intel_dsi.h
>   drm/i915/dp: reduce includes in intel_dp_link_training.h
>   drm/i915/dvo: reduce includes in intel_dvo_dev.h
>   drm/xe/display: reduce intel_display_core.h include to
>     intel_display_power.h
> 
>  drivers/gpu/drm/i915/display/intel_bw.h               | 2 +-
>  drivers/gpu/drm/i915/display/intel_dbuf_bw.h          | 2 +-
>  drivers/gpu/drm/i915/display/intel_display.h          | 2 --
>  drivers/gpu/drm/i915/display/intel_dp_link_training.h | 4 +---
>  drivers/gpu/drm/i915/display/intel_dsi.h              | 1 -
>  drivers/gpu/drm/i915/display/intel_dvo_dev.h          | 2 +-
>  drivers/gpu/drm/xe/display/xe_display.c               | 2 +-
>  7 files changed, 5 insertions(+), 10 deletions(-)
> 
> 
> base-commit: b841fa3ee2ecdcd28da10327e886c22058464112
> -- 
> 2.47.3
> 
