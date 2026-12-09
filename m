Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94F7606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 08:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B8KfdNEj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94D6A112047;
	Wed,  9 Dec 2026 08:29:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBC5B10FFF9;
 Wed,  9 Dec 2026 08:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796804981; x=1828340981;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PZpkWvhUgUMU9cvNuC0piLxWqJFSQwnh1wRtYQk4Skw=;
 b=B8KfdNEjCvp9LP7whF04sAbS5zIBw53ou5kMaXjjyufJcDxYvKVOGeLM
 4Ul3am78gz75NINmvZpLDAOmeOldCj2vHNzzSwVvp3IfDvcRSx2/u6Pdt
 20wvpWi1VPVEUO4J1GtKXLSI1tybkcbRCVKa3fOhp7vlM9oZePWOcgCi1
 Xzjy6tj0DDc/FVgNH/oywNXWHJOHJlB7hWsMVXUufcgTigz54mbmMo4g6
 Ivaaw6YfpHxOpDVWZ7w8XzLjyfz2B67HcaCnPhcE6xP3eUdgY7H6yGDiY
 cv8mmWuZcFj/j4y3L+n/viV6rzxHzQ9x5NxyB1c8HsJR8Sol+Ye7PNZmT g==;
X-CSE-ConnectionGUID: kUKOASYnTOKO+R3WdytCYA==
X-CSE-MsgGUID: Sen8lXnKQzu/eCtL+A+irg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687217"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687217"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:29:38 -0800
X-CSE-ConnectionGUID: 46U6sp8bTbCiJa0pu2VEcg==
X-CSE-MsgGUID: Y64XDnuUTmyvfBde3gBW/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15230042"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by orviesa002.jf.intel.com with ESMTP; 09 Dec 2026 00:29:38 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 3/5] drm/i915/color: Program the 3D LUT on the plane's own
 pipe with joiner
Date: Wed,  9 Dec 2026 13:36:40 +0530
Message-ID: <20261209080642.370926-4-chaitanya.kumar.borah@intel.com>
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
index 3583bef350a0..f1d9b5572049 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -4295,9 +4295,9 @@ void intel_color_plane_commit_arm(struct intel_dsb *dsb,
 {
 	struct intel_display *display = to_intel_display(plane_state);
 	struct intel_plane *plane = to_intel_plane(plane_state->uapi.plane);
-	struct intel_crtc *crtc = to_intel_crtc(plane_state->uapi.crtc);
+	struct intel_crtc *crtc = to_intel_crtc(plane_state->hw.crtc);
 
-	if (crtc && intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
+	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
 		glk_lut_3d_commit(dsb, crtc, !!plane_state->hw.lut_3d);
 }
 
@@ -4342,9 +4342,10 @@ intel_color_load_3dlut(struct intel_dsb *dsb,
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

