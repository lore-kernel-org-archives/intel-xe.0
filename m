Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67194606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TMQT8PrN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 302ED1124D4;
	Wed,  9 Dec 2026 17:12:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C0A861124D4;
 Wed,  9 Dec 2026 17:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796836369; x=1828372369;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=XAm7WDxm+jHhOZ+8ykCmXcqzI2c6wboKUmm62f9Sk+c=;
 b=TMQT8PrN45KOZ9qaTiHUv6B1tsAdjPCl/sYG3mnRkq8xZy+QxeeYSE6K
 DndCtYbNZ19QduDGjLd+9GafoOfv5vtiSXj7zPmeiaIMxrjjCwiI1MpiX
 +E67JWKliqtdAWWXWN84xFsluqFmUQ9E4htHlS5Aj/R99rfapFoHfls29
 /slRps+ReOGlDyNYVGMeID4iFFn9I+oVEtsy15e6kZz/DyuQaKlQPQIAK
 YeChdZwv9td0tS4pnNRrCrJna7+9wYCxB+MywnpYeNeGjHwlX65n+o7ut
 uDHRzS1W2DU71klEeruB467G09nos4m0XEIm6OMDegFe937lhgXPokKeq w==;
X-CSE-ConnectionGUID: G3QeAfK+TVGEqjQYNBt6iQ==
X-CSE-MsgGUID: 1LlFEZtUTICdh3jDI8CRcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5802257"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5802257"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:49 -0800
X-CSE-ConnectionGUID: EofvEa6pSL+tKrvSU8m43g==
X-CSE-MsgGUID: dCeh/rx4RBW8m+MAM1xXkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15336821"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:48 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 3/6] drm/i915/dsi: stop including <drm/drm_crtc.h> from
 intel_dsi.h
Date: Wed,  9 Dec 2026 19:12:29 +0200
Message-ID: <62a5bc04a7762eff96242e69627b5fe9d4c4d5e5.1796836312.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796836312.git.jani.nikula@intel.com>
References: <cover.1796836312.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_dsi.h doesn't need anything from <drm/drm_crtc.h>. Remove it,
although this doesn't really make a difference, as it does still get
included via intel_display_types.h.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi.h b/drivers/gpu/drm/i915/display/intel_dsi.h
index 9fcdabbf3740..83ef30306121 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi.h
+++ b/drivers/gpu/drm/i915/display/intel_dsi.h
@@ -24,7 +24,6 @@
 #ifndef _INTEL_DSI_H
 #define _INTEL_DSI_H
 
-#include <drm/drm_crtc.h>
 #include <drm/drm_mipi_dsi.h>
 
 #include "intel_display_types.h"
-- 
2.47.3

