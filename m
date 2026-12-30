Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D909606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TjVSBBim
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E10F910E55D;
	Wed, 30 Dec 2026 09:28:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3B2910E3D1;
 Wed, 30 Dec 2026 09:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798622875; x=1830158875;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=9W2yhO98ZItmtN/Dyf2zB/XEdYDt5lomKBpcxyNlH1Q=;
 b=TjVSBBimrywIVpGC/5bJKS43vbSSs/90qXICAds2QLOHzrncSp0NLxj3
 /1pZBoCO9ZoxR1IspSNFTc/ME4nGTkc4P4qNG0awUBppd7ENUf1rvJla8
 xJWojRGbpGfpIxEguJsVNV7ZQM/6DlcRyMsSJGfTBM65G3XbQRLdw8tT5
 Bambf8CEtXP0O7q6C6EkiuC6SS2A66rxA8TfISfFV7hiDEPC5mP7Dnco/
 s630bCiv7PrMH8WiZu+6iipbglUwuuEqGlSH29bvM9J0CBAsPDV0nM/gX
 SYRZMEsLaOmnNXz3tXl31sANuyvNE9Q0xgmcJ5JFqhMXcQHIuEpissUS6 A==;
X-CSE-ConnectionGUID: ++GT5MmsSg2QDprFE0LT7A==
X-CSE-MsgGUID: KuK0a96fT7uihvbwsZWIDg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7422334"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7422334"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:27:55 -0800
X-CSE-ConnectionGUID: MRSWvGsRTHK+0wCUCqL82w==
X-CSE-MsgGUID: pCyR5KnyTAu5dp0vcPH9Zw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20637028"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa004.fm.intel.com with ESMTP; 30 Dec 2026 01:27:52 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Wed, 30 Dec 2026 14:51:25 +0530
Subject: [PATCH 2/2] drm/i915/display: Conditionally allow odd ypan/ysize
 on semiplanar
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-nv12-odd-ysize-v1-2-7614626309f4@intel.com>
References: <20261230-nv12-odd-ysize-v1-0-7614626309f4@intel.com>
In-Reply-To: <20261230-nv12-odd-ysize-v1-0-7614626309f4@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Juha-pekka Heikkila <juha-pekka.heikkila@intel.com>, 
 Gustavo Sousa <gustavo.sousa@intel.com>, uma.shankar@intel.com, 
 20261230065553.650283-1-arun.r.murthy@intel.com, 
 Arun R Murthy <arun.r.murthy@intel.com>
X-Mailer: b4 0.15-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit c128c31393ba ("drm/i915/xe3p_lpd: Don't allow odd ypan or ysize
with semiplanar format") unconditionally disallows odd ypan/ysize for
semiplanar formats on display ver 35. Per Bspec an odd vertical size/pan
only needs to be rejected when the chroma upsampler can't get a 1 line
window between the end of V. Active and the start of the delayed V. Blank,
i.e. when the plane touches the bottom of the pipe source with no delayed
vblank and neither pipe nor plane scaling in use.

Bspec: 68903
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_plane.c         |  3 --
 drivers/gpu/drm/i915/display/skl_universal_plane.c | 47 ++++++++++++++++++++++
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index ff1e899c47ef886b5f06c49229d87d54fd270922..2101703f115f4e5a2d2c309e44257a5edb4db77d 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -1317,9 +1317,6 @@ int intel_plane_check_src_coordinates(struct intel_plane_state *plane_state)
 		     DISPLAY_VERx100(display) == 3002) &&
 		     src_x % 2 != 0)
 			hsub = 2;
-
-		if (DISPLAY_VER(display) == 35)
-			vsub = 2;
 	} else {
 		hsub = fb->format->hsub;
 		vsub = fb->format->vsub;
diff --git a/drivers/gpu/drm/i915/display/skl_universal_plane.c b/drivers/gpu/drm/i915/display/skl_universal_plane.c
index 667abfc31464d82ffecdc792a4bfcfdc237f623d..7b74a7f0b4ed65eb1f581275cea6face127b1f4f 100644
--- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
+++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
@@ -27,6 +27,7 @@
 #include "intel_plane.h"
 #include "intel_psr.h"
 #include "intel_psr_regs.h"
+#include "intel_vblank.h"
 #include "skl_scaler.h"
 #include "skl_universal_plane.h"
 #include "skl_universal_plane_regs.h"
@@ -2383,6 +2384,48 @@ static void clip_damage(struct intel_plane_state *plane_state)
 	drm_rect_intersect(damage, &src);
 }
 
+/*
+ * An odd vertical source size or pan of a semiplanar YUV420 surface needs a
+ * 1 line window between the end of V. Active and the start of the delayed
+ * V. Blank for the chroma upsampler when the image touches the bottom of the
+ * pipe source. Disallow the odd size/pan only if that window can't be
+ * guaranteed, i.e. there is no delayed vblank, no pipe/plane scaling and the
+ * image touches the bottom of the pipe source.
+ */
+static int xe3p_plane_check_semiplanar_odd_ysize(const struct intel_crtc_state *crtc_state,
+						 const struct intel_plane_state *plane_state)
+{
+	struct intel_display *display = to_intel_display(plane_state);
+	struct intel_plane *plane = to_intel_plane(plane_state->uapi.plane);
+	const struct drm_framebuffer *fb = plane_state->hw.fb;
+	const struct drm_display_mode *mode = &crtc_state->hw.adjusted_mode;
+	int src_y = plane_state->uapi.src.y1 >> 16;
+	int src_h = drm_rect_height(&plane_state->uapi.src) >> 16;
+
+	if (DISPLAY_VER(display) < 35 ||
+	    !intel_format_info_is_yuv_semiplanar(fb->format, fb->modifier))
+		return 0;
+
+	if (!(src_y & 1) && !(src_h & 1))
+		return 0;
+
+	if (intel_mode_vblank_delay(mode) > 0)
+		return 0;
+
+	if (crtc_state->pfit.enabled || intel_plane_is_scaled(plane_state))
+		return 0;
+
+	/* chroma upsampler if not at the bottom */
+	if (plane_state->uapi.dst.y2 != drm_rect_height(&crtc_state->pipe_src))
+		return 0;
+
+	drm_dbg_kms(display->drm,
+		    "[PLANE:%d:%s] odd src y/h (%d, %d) not allowed when touching the bottom of the pipe source without scaling or delayed vblank\n",
+		    plane->base.base.id, plane->base.name, src_y, src_h);
+
+	return -EINVAL;
+}
+
 static int skl_plane_check(struct intel_crtc_state *crtc_state,
 			   struct intel_plane_state *plane_state)
 {
@@ -2425,6 +2468,10 @@ static int skl_plane_check(struct intel_crtc_state *crtc_state,
 	if (ret)
 		return ret;
 
+	ret = xe3p_plane_check_semiplanar_odd_ysize(crtc_state, plane_state);
+	if (ret)
+		return ret;
+
 	clip_damage(plane_state);
 
 	ret = skl_plane_check_nv12_rotation(plane_state);

-- 
2.25.1

