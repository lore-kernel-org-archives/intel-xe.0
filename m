Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F3A606A32C
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 04:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LUBtxXy+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B6D110E41D;
	Fri, 18 Dec 2026 04:27:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 169AA10E5F9;
 Fri, 18 Dec 2026 04:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797568070; x=1829104070;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PByXeTrBgw1Tv6ENzcnKU3Zt45xIjKWpT6/ncmw1pG4=;
 b=LUBtxXy+ja8fd14ZDdB2s6FgTFzLk5gJEOD/chBfyKZDU7DlPkdJ/O7w
 82QqI0mR7D2tCU1ZIE4M6F+XtUgYKT4QPNn9K8RBF9+Nh3zvMzTZEvoX0
 gxXBXrgxIMkgQTy3MqZok2mUexdkGACjk6YJZTfpCV7Hsa3bVM0H5RWvs
 evkAVLPPIki6FDhu/2IEKm/IcpIX6CZVcc9EalRLv/dp5zU3YxpuMfx3l
 5wjFWW9oi/nsc24VVFDp9VpBzB3LjrVSqUkR5G8osHSUJEAkbbD+efBH4
 tIhzVWYmc2HHZAt2aSb4i1xmKRZdXV2w5LRu99c5/9ovlr3/eSILHj93b w==;
X-CSE-ConnectionGUID: 7ICey9x8QiuO7GF9Z0359w==
X-CSE-MsgGUID: B6zaPxatQZ+821I1LD+DpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6658221"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6658221"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 20:27:50 -0800
X-CSE-ConnectionGUID: yBRwgRGEQ82ZvEI/r3Bixw==
X-CSE-MsgGUID: HQ21A7K8RNu/xYh4ZS6t4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18037952"
Received: from nemesa.iind.intel.com ([10.190.239.22])
 by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 20:27:49 -0800
From: Nemesa Garg <nemesa.garg@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, ankit.k.nautiyal@intel.com,
 Nemesa Garg <nemesa.garg@intel.com>
Subject: [PATCH 1/5] drm/i915/pfit: Reject pfit scaling with joiner
Date: Fri, 18 Dec 2026 09:55:59 +0530
Message-Id: <20261218042603.1087470-2-nemesa.garg@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218042603.1087470-1-nemesa.garg@intel.com>
References: <20261218042603.1087470-1-nemesa.garg@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With joiner each pipe only drives its horizontal slice of the output,
but the pfit state is not adjusted for that. As soon as the panel fitter
scales the joined pipes end up scaling the wrong part of the source into
the wrong window.

Reject pfit scaling with joiner until pfit dst and pipe_src
are computed per pipe.

Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Nemesa Garg <nemesa.garg@intel.com>
---
 drivers/gpu/drm/i915/display/intel_pfit.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_pfit.c b/drivers/gpu/drm/i915/display/intel_pfit.c
index 293ec2aae095..01a2b8bc25af 100644
--- a/drivers/gpu/drm/i915/display/intel_pfit.c
+++ b/drivers/gpu/drm/i915/display/intel_pfit.c
@@ -6,6 +6,7 @@
 #include <drm/drm_print.h>
 
 #include "intel_de.h"
+#include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_driver.h"
 #include "intel_display_regs.h"
@@ -200,6 +201,21 @@ static int ilk_pfit_compute_config(struct intel_crtc_state *crtc_state,
 	    crtc_state->hw.sharpness_strength == 0)
 		return 0;
 
+	/*
+	 * The pfit dst window is computed for the full joined output
+	 * but each joined pipe only drives its own slice of it.
+	 * Reject actual scaling with joiner until the pfit dst/pipe_src
+	 * get clipped to each pipe's slice.
+	 */
+	if (intel_crtc_num_joined_pipes(crtc_state) > 1 &&
+	    (adjusted_mode->crtc_hdisplay != pipe_src_w ||
+	     adjusted_mode->crtc_vdisplay != pipe_src_h)) {
+		drm_dbg_kms(display->drm,
+			    "[CRTC:%d:%s] pfit scaling not supported with joiner\n",
+			    crtc->base.base.id, crtc->base.name);
+		return -EINVAL;
+	}
+
 	switch (conn_state->scaling_mode) {
 	case DRM_MODE_SCALE_CENTER:
 		if (adjusted_mode->crtc_hdisplay < pipe_src_w ||
-- 
2.25.1

