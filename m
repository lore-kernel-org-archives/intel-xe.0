Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639EB606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 04:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eIIMUB5q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E4CD10EAF9;
	Fri, 18 Dec 2026 04:28:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CF9610E5F9;
 Fri, 18 Dec 2026 04:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797568120; x=1829104120;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MU451tzlNCJqcLNCcVh8h1mHHWgSLrWuOJEm6+nS/LY=;
 b=eIIMUB5q0iQNHIbZhhiYSgkgIoHo2X6ar3l4/IvNZpiBT4ZCQPIE5kd4
 Y4odxoI5nEARlPs8lmrPX0Nb0RREYDG22B0V0ElkwGVWZN1iXSEi/SBHC
 MfqQK/BXc9h/7Whu5FpMHMzyqjUaib44lbuS7NBfT0mpKnYRngCDBblUn
 SXWLRvUW35THbM8e7H/M6PO4unyb4+FLxqbEBEfbkZnbuZlWzMFYRQxzb
 n5mwxgPeG7o5cdHw+29LitoKLRToncxzJo0VYle/67fGjpm0BkMOsurqt
 cumDQoUYG8/Xy5xCjWWTQUsSyreZrjK5dZSREsp7VueK0CnVNKMXYb4ke w==;
X-CSE-ConnectionGUID: whUnkp0ATteHNCbj2gXSKw==
X-CSE-MsgGUID: J+5+eiJtR+6ZgrupgPg7ZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6658258"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6658258"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 20:28:40 -0800
X-CSE-ConnectionGUID: jDqOC1FXQPmrfmwYx5/E3Q==
X-CSE-MsgGUID: 27Ohk6/QQq6mAiIxqnJKdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18038010"
Received: from nemesa.iind.intel.com ([10.190.239.22])
 by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 20:28:38 -0800
From: Nemesa Garg <nemesa.garg@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, ankit.k.nautiyal@intel.com,
 Nemesa Garg <nemesa.garg@intel.com>
Subject: [PATCH 3/5] drm/i915/display: Read out joiner pipe_src widths
Date: Fri, 18 Dec 2026 09:56:01 +0530
Message-Id: <20261218042603.1087470-4-nemesa.garg@intel.com>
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

The joined pipes may not have same PIPESRC width, so the full joined
width and each pipe's x offset cannot be derived from a single pipe's
width times the pipe count. Add intel_joiner_pipe_src_width(), which
sums the PIPESRC width of a set of pipes from the registers, and use
it during HW readout.

Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Nemesa Garg <nemesa.garg@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 29 ++++++++++++++++----
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index b4c820b3ce05..1cd54319cf3c 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -2377,8 +2377,23 @@ static void intel_splitter_adjust_timings(const struct intel_crtc_state *crtc_st
 	mode->crtc_clock *= n;
 }
 
+static int intel_joiner_pipe_src_width(struct intel_display *display, u8 pipe_mask)
+{
+	struct intel_crtc *iter;
+	int width = 0;
+
+	for_each_intel_crtc_in_pipe_mask(display, iter, pipe_mask) {
+		u32 tmp = intel_de_read(display, PIPESRC(display, iter->pipe));
+
+		width += REG_FIELD_GET(PIPESRC_WIDTH_MASK, tmp) + 1;
+	}
+
+	return width;
+}
+
 static void intel_crtc_readout_derived_state(struct intel_crtc_state *crtc_state)
 {
+	struct intel_display *display = to_intel_display(crtc_state);
 	struct drm_display_mode *mode = &crtc_state->hw.mode;
 	struct drm_display_mode *pipe_mode = &crtc_state->hw.pipe_mode;
 	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
@@ -2402,8 +2417,8 @@ static void intel_crtc_readout_derived_state(struct intel_crtc_state *crtc_state
 	/* Populate the "user" mode with full numbers */
 	drm_mode_copy(mode, pipe_mode);
 	intel_mode_from_crtc_timings(mode, mode);
-	mode->hdisplay = drm_rect_width(&crtc_state->pipe_src) *
-		intel_crtc_num_joined_pipes(crtc_state);
+	mode->hdisplay = intel_joiner_pipe_src_width(display,
+						     intel_crtc_joined_pipe_mask(crtc_state));
 	mode->vdisplay = drm_rect_height(&crtc_state->pipe_src);
 
 	/* Derive per-pipe timings in case joiner is used */
@@ -3123,10 +3138,12 @@ static void intel_get_pipe_src_size(struct intel_crtc *crtc,
 		      REG_FIELD_GET(PIPESRC_WIDTH_MASK, tmp) + 1,
 		      REG_FIELD_GET(PIPESRC_HEIGHT_MASK, tmp) + 1);
 
-	if (intel_crtc_num_joined_pipes(pipe_config) > 1)
-		drm_rect_translate_to(&pipe_config->pipe_src,
-				      (crtc->pipe - joiner_primary_pipe(pipe_config)) *
-				      drm_rect_width(&pipe_config->pipe_src), 0);
+	/* x offset = widths of the joined pipes before this one */
+	drm_rect_translate_to(&pipe_config->pipe_src,
+			      intel_joiner_pipe_src_width(display,
+							  intel_crtc_joined_pipe_mask(pipe_config) &
+							  (BIT(crtc->pipe) - 1)),
+			      0);
 }
 
 void i9xx_set_pipeconf(const struct intel_crtc_state *crtc_state)
-- 
2.25.1

