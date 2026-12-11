Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D097606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 05:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cNNn3SGW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 344F910E168;
	Fri, 11 Dec 2026 05:59:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0E7D10E232;
 Fri, 11 Dec 2026 05:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796968775; x=1828504775;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=NLOXaA0Ems4+4gQewGI58DDUj4fHJ4NYn5oxj0i+gyE=;
 b=cNNn3SGWZF0Hv4ggkQ5TdPUkBfLE2kJN/xXtflkXj9WYthovYQv+6TJj
 iif8YRyP2WQ0bzYgFyUVoV+XNCNMQVKssO4ZKr5l9lXAPjK7zORo/AU5M
 UieYxL52KxlwUC4GqmEYgNYZ8/ClrSteOMHE6HV93OScMv4Jz+2HYtzM9
 qRHNC2hkGbEfCcMVc9KU1MuhfQNBTJ2kmwHXxZ7JVIxwZ2IcZ/cdwuiFL
 5jDHbEOK8DUmlS+dXopQn8y+zXvypIEjqJPqiS1iC19ba7aKFXlxFdlCD
 VjLzUbplTyijzWG+z59cxWiiVWcxtf3SzeApLy/EdaTf8F7Wv/d0p3Gm3 g==;
X-CSE-ConnectionGUID: rTY1MV6kS/mtPmhllSYwww==
X-CSE-MsgGUID: eH9YqOrET/6sh9NxQyEcUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5912666"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5912666"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 21:59:35 -0800
X-CSE-ConnectionGUID: nsKyoOHJRT2qZB0+YtQNvg==
X-CSE-MsgGUID: NZbXc0UcTiWF2+yHJakl/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15663555"
Received: from pgcooper-mobl2.ger.corp.intel.com (HELO
 jhogande-mobl3.intel.com) ([10.245.246.75])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 21:59:33 -0800
From: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH] drm/i915/psr: Fix full update area with panel fitting
Date: Fri, 11 Dec 2026 07:59:08 +0200
Message-ID: <20261211055908.1967999-1-jouni.hogander@intel.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7, 02160 Espoo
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Panel fitting can make the pipe source height differ from the output
height, causing a DSC slice alignment warning on full updates.

Use the output dimensions for the selective update area and the pipe
source dimensions for plane selective fetch.

Fixes: 384679cd97c8 ("drm/i915/psr: Take the selective fetch area from pipe_src")
Cc: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 6c68d63a2c550..2a4255c754cf4 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -3117,12 +3117,7 @@ static int psr2_sel_fetch_apply_su_area(struct intel_atomic_state *state,
 	struct intel_crtc_state *crtc_state = intel_atomic_get_new_crtc_state(state, crtc);
 	struct intel_plane_state *new_plane_state, *old_plane_state;
 	struct intel_plane *plane;
-	struct drm_rect display_area = {
-		.x1 = 0,
-		.y1 = 0,
-		.x2 = drm_rect_width(&crtc_state->pipe_src),
-		.y2 = drm_rect_height(&crtc_state->pipe_src),
-	};
+	struct drm_rect psr2_sf_area;
 	int i;
 
 	/*
@@ -3131,8 +3126,14 @@ static int psr2_sel_fetch_apply_su_area(struct intel_atomic_state *state,
 	 * the duplicate with a zero sized area, so this has to run on full
 	 * update as well.
 	 */
-	if (full_update)
-		crtc_state->psr2_su_area = display_area;
+	if (full_update) {
+		psr2_sf_area = crtc_state->pipe_src;
+		drm_rect_init(&crtc_state->psr2_su_area, 0, 0,
+			      crtc_state->hw.pipe_mode.crtc_hdisplay,
+			      crtc_state->hw.pipe_mode.crtc_vdisplay);
+	} else {
+		psr2_sf_area = crtc_state->psr2_su_area;
+	}
 
 	/*
 	 * Now that we have the pipe damaged area check if it intersect with
@@ -3147,7 +3148,7 @@ static int psr2_sel_fetch_apply_su_area(struct intel_atomic_state *state,
 		    !new_plane_state->uapi.visible)
 			continue;
 
-		inter = crtc_state->psr2_su_area;
+		inter = psr2_sf_area;
 		sel_fetch_area = &new_plane_state->psr2_sel_fetch_area;
 		if (drm_rect_intersect(&inter, &new_plane_state->uapi.dst)) {
 			sel_fetch_area->y1 = inter.y1 - new_plane_state->uapi.dst.y1;
-- 
2.53.0

