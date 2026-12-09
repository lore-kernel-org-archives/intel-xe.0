Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AE1606A33C
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 08:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JSdYwjRP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A904D11204A;
	Wed,  9 Dec 2026 08:29:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F36F112018;
 Wed,  9 Dec 2026 08:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796804983; x=1828340983;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PNIDsa49D6VjZs2qcZSS2Lgz2WRYdpqGDeho847l5es=;
 b=JSdYwjRPclQn04mBsAk8me2wMacjzd8Dv80QvYIzZQvgQ9lUCZyUjXoO
 wPULyQJ9D9jlRTqSIFN+5rZpZwLCVu94frR8zxvwe06VbnmMswqRTozso
 n4zFUyemFr5l5dkx2ejPsViJh1OFYpmJjmcGHreI/Gx/MbwVIVwzQ1HBs
 +1cGR6GFJFlQl1YFbmjrFUBwLxhBGfag5QU3lDtN9tmExogKoFxtTpICi
 h2E4wYUrLd5Lf6yLHXPxpRyHJcyJtW7T4TDGgEBnEHg1M2bbMOyoxwl3W
 35iM8SodIw4eZhr4hO3mTXrGfWD6hD8fehOuYsodABA+7XUn99ACE9LU0 w==;
X-CSE-ConnectionGUID: ZENUPVroQcaSxa9D2PZbuA==
X-CSE-MsgGUID: liGo5QhcTw6RNp9s8q78vw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687232"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687232"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:29:41 -0800
X-CSE-ConnectionGUID: +u+gheFIRluC3A0pf57Khg==
X-CSE-MsgGUID: /Uwkf6PXSzmfmiKu9Edp8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15230059"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by orviesa002.jf.intel.com with ESMTP; 09 Dec 2026 00:29:40 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Swati Sharma <swati2.sharma@intel.com>,
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 5/5] drm/i915/color: Disable 3D LUT when its plane is
 disabled
Date: Wed,  9 Dec 2026 13:36:42 +0530
Message-ID: <20261209080642.370926-6-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209080642.370926-1-chaitanya.kumar.borah@intel.com>
References: <20261209080642.370926-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v2:
- Drop intel_crtc_for_pipe() and the intel_crtc.h include (Jani)

Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color.c         | 11 +++++++++++
 drivers/gpu/drm/i915/display/intel_color.h         |  4 ++++
 drivers/gpu/drm/i915/display/skl_universal_plane.c |  2 ++
 3 files changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
index 4c4bf595d7c4..b40175436b1e 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -4297,6 +4297,17 @@ void intel_color_plane_commit_arm(struct intel_dsb *dsb,
 		glk_lut_3d_commit(dsb, crtc, !!plane_state->hw.lut_3d);
 }
 
+void intel_color_plane_disable_arm(struct intel_dsb *dsb,
+				   struct intel_plane *plane,
+				   const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(plane);
+	struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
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

