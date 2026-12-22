Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66796606A336
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 14:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l3PH7Aog
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D39510E698;
	Tue, 22 Dec 2026 14:17:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22F5410E2BC;
 Tue, 22 Dec 2026 14:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797949035; x=1829485035;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=4eQTSW4KURWnN8zXTEovDB8nOxcNzzu7sLyLJe/iyp0=;
 b=l3PH7Aog2/V/Ossb4pJQfg0TTcO6V+tk4WJeceKI/wVKjwRZhYe0ZLXB
 67GvwJVvWXN5wQjFF2uIuGfmc6stpuHc7lPtTtRQgfLwesoENmUiiKnul
 bZver6atCihMNVTnGVLNxzgAhn1n5plXeHCcJx+BPfGARt7hW54YaAciQ
 FQRM8JNaJfhlaBqPj98++JzYWF7rTkeiyg4SsqgdE/iIier4yaV0Qgks/
 BTXYjMzatZz2vVLd4IPNxiC/YD1FV+Sxax/weGd14s++J9W2/xYf5k9vZ
 D4X2Kp4bbaJkAgk4ADJrFjTI+9efhU5xsl8NmGSmQhgS9NF+M2X4AQQV2 Q==;
X-CSE-ConnectionGUID: XqcMQMomSFOV0+aDMNKHIQ==
X-CSE-MsgGUID: eAixENKvQWei4MjKYDyW5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6658542"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6658542"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:17:15 -0800
X-CSE-ConnectionGUID: Q87f/bxZTE6B0qGbIBKa3Q==
X-CSE-MsgGUID: RduoecAwTxGYnzlcqLtg6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18994635"
Received: from pgcooper-mobl2.ger.corp.intel.com (HELO
 jhogande-mobl3.intel.com) ([10.245.246.45])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:17:14 -0800
From: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v2] drm/i915/psr: Fix full update area with panel fitting
Date: Tue, 22 Dec 2026 16:16:58 +0200
Message-ID: <20261222141658.2229883-1-jouni.hogander@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Partial updates use the same area for selective fetch and SU. This is
safe because pipe scaling forces a full update.

Joiner secondary pipe sources have a horizontal offset, while plane
destinations are pipe-relative. Start the fetch area at zero on each
pipe so it intersects the planes correctly.

v2: Fix selective fetch on joiner secondary pipes.

Fixes: 384679cd97c8 ("drm/i915/psr: Take the selective fetch area from pipe_src")
Cc: Mika Kahola <mika.kahola@intel.com>
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index dd660cee387ab..6070bf3324e95 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -3118,12 +3118,7 @@ static int psr2_sel_fetch_apply_su_area(struct intel_atomic_state *state,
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
@@ -3132,8 +3127,16 @@ static int psr2_sel_fetch_apply_su_area(struct intel_atomic_state *state,
 	 * the duplicate with a zero sized area, so this has to run on full
 	 * update as well.
 	 */
-	if (full_update)
-		crtc_state->psr2_su_area = display_area;
+	if (full_update) {
+		drm_rect_init(&psr2_sf_area, 0, 0,
+			      drm_rect_width(&crtc_state->pipe_src),
+			      drm_rect_height(&crtc_state->pipe_src));
+		drm_rect_init(&crtc_state->psr2_su_area, 0, 0,
+			      crtc_state->hw.pipe_mode.crtc_hdisplay,
+			      crtc_state->hw.pipe_mode.crtc_vdisplay);
+	} else {
+		psr2_sf_area = crtc_state->psr2_su_area;
+	}
 
 	/*
 	 * Now that we have the pipe damaged area check if it intersect with
@@ -3148,7 +3151,7 @@ static int psr2_sel_fetch_apply_su_area(struct intel_atomic_state *state,
 		    !new_plane_state->uapi.visible)
 			continue;
 
-		inter = crtc_state->psr2_su_area;
+		inter = psr2_sf_area;
 		sel_fetch_area = &new_plane_state->psr2_sel_fetch_area;
 		if (drm_rect_intersect(&inter, &new_plane_state->uapi.dst)) {
 			sel_fetch_area->y1 = inter.y1 - new_plane_state->uapi.dst.y1;
-- 
2.53.0

