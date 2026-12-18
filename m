Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF6D606A32C
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 04:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SLlvWv5D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6787710EE0D;
	Fri, 18 Dec 2026 04:29:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8740F10EE2D;
 Fri, 18 Dec 2026 04:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797568134; x=1829104134;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5dTleZxBs72ZSw9zsLabC8vsXZH1QAFHquMl4Jd3U5Y=;
 b=SLlvWv5DJIXU7lp6+GePl6zFSv4sbvBhAmKBZNQiPyPt5V1p8dvyZeg0
 0HnP34cwqvJbXSuNo8auqnuSJORUqDVOefTScoz8BM4X2mQBGSxx/YHgy
 cL0UkpiGSX8eFFEMbpyi7Xcn86+RunQ/QtOXJyUD/WARsGwNl33qAk5n6
 nztu+Vo4n4v06cWnAiUvtuJIpDFU9jCxUfvb5EStLhQ0L65LGdiPBI1b9
 c7k2cGUEwaPmCSOiqe/xCqTRdxrpCqPpLLq+gKCbaw04oGyKFki+wcFSV
 seW5DOlL9pyKf0N02l+5HT73/CkSieZopAGncTUuKYgAiPKsbl5Z1/a44 A==;
X-CSE-ConnectionGUID: x7hxCV8VScqQYRf6MMMp+Q==
X-CSE-MsgGUID: lQLiHms4QPK3VnIOr2kPxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6658266"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6658266"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 20:28:53 -0800
X-CSE-ConnectionGUID: zJYY95ZpSsy08VsRSUS7aw==
X-CSE-MsgGUID: ngC8iLNNTnG0kI9Qrv9oZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18038035"
Received: from nemesa.iind.intel.com ([10.190.239.22])
 by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 20:28:47 -0800
From: Nemesa Garg <nemesa.garg@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, ankit.k.nautiyal@intel.com,
 Nemesa Garg <nemesa.garg@intel.com>
Subject: [PATCH 5/5] drm/i915/pfit: Allow pfit scaling with joiner again
Date: Fri, 18 Dec 2026 09:56:03 +0530
Message-Id: <20261218042603.1087470-6-nemesa.garg@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218042603.1087470-1-nemesa.garg@intel.com>
References: <20261218042603.1087470-1-nemesa.garg@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pipe_src and the pfit dst window are now clipped to each joined pipe's
slice of the output after the joiner state has been set up, so the
panel fitter can scale with the joiner as well. Drop the restriction.

Signed-off-by: Nemesa Garg <nemesa.garg@intel.com>
---
 drivers/gpu/drm/i915/display/intel_pfit.c | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_pfit.c b/drivers/gpu/drm/i915/display/intel_pfit.c
index 01a2b8bc25af..293ec2aae095 100644
--- a/drivers/gpu/drm/i915/display/intel_pfit.c
+++ b/drivers/gpu/drm/i915/display/intel_pfit.c
@@ -6,7 +6,6 @@
 #include <drm/drm_print.h>
 
 #include "intel_de.h"
-#include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_driver.h"
 #include "intel_display_regs.h"
@@ -201,21 +200,6 @@ static int ilk_pfit_compute_config(struct intel_crtc_state *crtc_state,
 	    crtc_state->hw.sharpness_strength == 0)
 		return 0;
 
-	/*
-	 * The pfit dst window is computed for the full joined output
-	 * but each joined pipe only drives its own slice of it.
-	 * Reject actual scaling with joiner until the pfit dst/pipe_src
-	 * get clipped to each pipe's slice.
-	 */
-	if (intel_crtc_num_joined_pipes(crtc_state) > 1 &&
-	    (adjusted_mode->crtc_hdisplay != pipe_src_w ||
-	     adjusted_mode->crtc_vdisplay != pipe_src_h)) {
-		drm_dbg_kms(display->drm,
-			    "[CRTC:%d:%s] pfit scaling not supported with joiner\n",
-			    crtc->base.base.id, crtc->base.name);
-		return -EINVAL;
-	}
-
 	switch (conn_state->scaling_mode) {
 	case DRM_MODE_SCALE_CENTER:
 		if (adjusted_mode->crtc_hdisplay < pipe_src_w ||
-- 
2.25.1

