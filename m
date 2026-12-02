Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CEE606A323
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UHVgvgGK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F68B11227B;
	Wed,  2 Dec 2026 14:55:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4BBA112273;
 Wed,  2 Dec 2026 14:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223326; x=1827759326;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ZpaMQcqtM3Pq6zFI1kXjsIFLN0PsTuFGmUqcMTcJ0Ok=;
 b=UHVgvgGKFXqEI75sQG7lJictOOZwICimnUJe4wLLXcyVVd3Z7kGkyvYU
 TxD6YbAbeOKnxX6203URxomjdNGXS/ZPCA0HvLHxzK1MIaIxJa790hIWW
 uOGRrCMOqVQEBDA2Us6Lh1ZY1/p/EXie//XmO/y0aEFM/WCIaQWi1G0dS
 rov80emg0ry6mgr92gho2ZyW4qIcGLb4ygg5LNLGpUm/CAMpp9p0Y2Nb2
 zj9RSRWwSbqfjiwdBLxu2PpTZkv7C2rmvXTM9wxrDtJUiTcYWoWliaKCZ
 K2cVCh/9G0uYzykpUzUM74ArTWVS2DbkTXnaHSmTM7OWxyUbSiPA6DiBr Q==;
X-CSE-ConnectionGUID: zpIUtlZlSj2pXhI0sDKWIw==
X-CSE-MsgGUID: 2M0eIcYHSVOModDG9VaCAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5157021"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5157021"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:55:25 -0800
X-CSE-ConnectionGUID: sfQLK/CcShCDSwudKVbyWA==
X-CSE-MsgGUID: tpQzuASES2+vk9WvIj5KAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13635485"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 06:55:24 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 3/5] drm/i915/color: Program the 3D LUT on the plane's own
 pipe with joiner
Date: Wed,  2 Dec 2026 20:02:23 +0530
Message-ID: <20261202143225.3049308-4-chaitanya.kumar.borah@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With joiner, a secondary pipe plane gets its hw state from the primary
pipe's plane, but its own uapi.crtc stays NULL. intel_color_load_3dlut()
and intel_color_plane_commit_arm() take the CRTC from uapi.crtc, so they
skip the secondary plane and its pipe's 3D LUT is never loaded or
enabled, leaving that part of the screen without it.

Use hw.crtc, the CRTC the plane is actually on. It is always set for a
visible plane, so drop the crtc NULL checks.

v2:
- Correct the commit message (Sashiko)

v3:
- Rebase to use intel_color_plane_has_3dlut()
- Drop the crtc NULL checks (Ville)

Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
index ea4e6c9f0309..9b78875209f6 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -4291,9 +4291,9 @@ void intel_color_plane_commit_arm(struct intel_dsb *dsb,
 {
 	struct intel_display *display = to_intel_display(plane_state);
 	struct intel_plane *plane = to_intel_plane(plane_state->uapi.plane);
-	struct intel_crtc *crtc = to_intel_crtc(plane_state->uapi.crtc);
+	struct intel_crtc *crtc = to_intel_crtc(plane_state->hw.crtc);
 
-	if (crtc && intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
+	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
 		glk_lut_3d_commit(dsb, crtc, !!plane_state->hw.lut_3d);
 }
 
@@ -4338,9 +4338,10 @@ intel_color_load_3dlut(struct intel_dsb *dsb,
 		       const struct intel_plane_state *plane_state)
 {
 	struct intel_display *display = to_intel_display(plane_state);
-	struct intel_crtc *crtc = to_intel_crtc(plane_state->uapi.crtc);
+	struct intel_plane *plane = to_intel_plane(plane_state->uapi.plane);
+	struct intel_crtc *crtc = to_intel_crtc(plane_state->hw.crtc);
 
-	if (crtc && intel_color_crtc_has_3dlut(display, crtc->pipe))
+	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
 		glk_load_lut_3d(dsb, crtc, plane_state->hw.lut_3d);
 }
 
-- 
2.50.1

