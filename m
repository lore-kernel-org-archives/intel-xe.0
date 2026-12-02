Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F055E606A32A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V4Lyh/1E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2A72112280;
	Wed,  2 Dec 2026 14:55:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F6E111227B;
 Wed,  2 Dec 2026 14:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223329; x=1827759329;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=9xuRK2uYxmiOKQr2axk6Eviz6T9BYjYMWQIuNRxK/Pw=;
 b=V4Lyh/1E1q1ik0ImlX5SnOyiJZq+ZYnQHZa856zOXV1mlqnCUiHbeppF
 rHy2pehfCodRjF3H3V+Wqv2wBS9geG5dwN/hwGn1ER/0xAdE03Z4zKFRS
 JPc/+PPIxwfC876qk3hroESlDaHqylORtxX0jnBTqIOHM4uojBEHpQY6d
 AJPxFOml/DZ9i3PuHoU3Et/MU7OU9PPZnokR6aBeyXOGJ084eEi+9zwLl
 s4tNqH/wa6NJ0X0+McJAymUE/MNBuPcnZyZmDlV9tmca3DKSsjFMrf8jG
 TiEaqTVnGurCTIhWftwfCh7PgUQPsdFutHHeXvXmWMhGgVBjyyB17PE7i Q==;
X-CSE-ConnectionGUID: 0X4H70/xTWGyo+xJe8XRVg==
X-CSE-MsgGUID: 7T0lHKRTRcuwV2tMwtKVoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5157032"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5157032"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:55:28 -0800
X-CSE-ConnectionGUID: YeJZJeQjTfGbx/dzt+hn2Q==
X-CSE-MsgGUID: bMYDeeh2R1e2YqZEymd0eA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13635496"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 06:55:27 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Swati Sharma <swati2.sharma@intel.com>,
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 5/5] drm/i915/color: Disable 3D LUT when its plane is disabled
Date: Wed,  2 Dec 2026 20:02:25 +0530
Message-ID: <20261202143225.3049308-6-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
References: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Swati Sharma <swati2.sharma@intel.com>

LUT_3D_CTL is only written from the update path of the plane bound to
the 3D LUT, so disabling that plane leaves the LUT enabled. That has no
visible effect, since the LUT only applies to that plane's pixels and
the next update of the plane rewrites LUT_3D_CTL from its new state,
but it leaves the LUT enabled with no plane to drive it.

Clear the 3D LUT control register when the plane bound to it is
disabled.

Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color.c         | 12 ++++++++++++
 drivers/gpu/drm/i915/display/intel_color.h         |  4 ++++
 drivers/gpu/drm/i915/display/skl_universal_plane.c |  2 ++
 3 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
index c5cb415594ca..cd611593277d 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -27,6 +27,7 @@
 #include "i9xx_plane_regs.h"
 #include "intel_color.h"
 #include "intel_color_regs.h"
+#include "intel_crtc.h"
 #include "intel_de.h"
 #include "intel_display_types.h"
 #include "intel_display_utils.h"
@@ -4293,6 +4294,17 @@ void intel_color_plane_commit_arm(struct intel_dsb *dsb,
 		glk_lut_3d_commit(dsb, crtc, !!plane_state->hw.lut_3d);
 }
 
+void intel_color_plane_disable_arm(struct intel_dsb *dsb,
+				   struct intel_plane *plane,
+				   const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(plane);
+	struct intel_crtc *crtc = intel_crtc_for_pipe(display, plane->pipe);
+
+	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
+		glk_lut_3d_commit(dsb, crtc, false);
+}
+
 static void
 intel_color_load_plane_csc_matrix(struct intel_dsb *dsb,
 				  const struct intel_plane_state *plane_state)
diff --git a/drivers/gpu/drm/i915/display/intel_color.h b/drivers/gpu/drm/i915/display/intel_color.h
index 02ef30390558..9c7da2d2d77b 100644
--- a/drivers/gpu/drm/i915/display/intel_color.h
+++ b/drivers/gpu/drm/i915/display/intel_color.h
@@ -13,6 +13,7 @@ struct intel_crtc_state;
 struct intel_crtc;
 struct intel_display;
 struct intel_dsb;
+struct intel_plane;
 struct intel_plane_state;
 struct drm_property_blob;
 enum pipe;
@@ -49,6 +50,9 @@ void intel_color_plane_program_pipeline(struct intel_dsb *dsb,
 					const struct intel_plane_state *plane_state);
 void intel_color_plane_commit_arm(struct intel_dsb *dsb,
 				  const struct intel_plane_state *plane_state);
+void intel_color_plane_disable_arm(struct intel_dsb *dsb,
+				   struct intel_plane *plane,
+				   const struct intel_crtc_state *crtc_state);
 bool intel_color_crtc_has_3dlut(struct intel_display *display, enum pipe pipe);
 bool intel_color_plane_has_3dlut(struct intel_display *display,
 				 enum pipe pipe, enum plane_id plane_id);
diff --git a/drivers/gpu/drm/i915/display/skl_universal_plane.c b/drivers/gpu/drm/i915/display/skl_universal_plane.c
index def4798f8502..e4f720569ca6 100644
--- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
+++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
@@ -925,6 +925,8 @@ icl_plane_disable_arm(struct intel_dsb *dsb,
 
 	icl_plane_disable_sel_fetch_arm(dsb, plane, crtc_state);
 
+	intel_color_plane_disable_arm(dsb, plane, crtc_state);
+
 	if (plane_has_normalizer(plane))
 		intel_de_write_dsb(display, dsb,
 				   PLANE_PIXEL_NORMALIZE(plane->pipe, plane->id), 0);
-- 
2.50.1

