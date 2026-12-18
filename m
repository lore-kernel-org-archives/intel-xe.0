Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F88606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 04:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jmmQRTpI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AE4610E93F;
	Fri, 18 Dec 2026 04:28:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 289A510E93F;
 Fri, 18 Dec 2026 04:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797568125; x=1829104125;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=wxVD3jq/EMnKA8thpuR2v1IEtcOXB0EyV7UWE2z08JQ=;
 b=jmmQRTpIPHw0eD7HLM7W37wcd1zNfDbGyzBgFbA2I8hOyDBhP4zRFYeq
 g7ZEEMHIbTjJQaLsFcMl9dOdV6k9dsPjnLfbQZdbxn06qtbjnqJ8nzHSF
 gDzqPHFCR+gEtgbb8BqfBMhQrhHa6v49Rgz/hofspPaXmkDO+jH9lVmmk
 ZKA61zajoFVWVMz1nCKzaBBlfzWJdBEfP+Crs4lNKOuf+AtYWVttFYGfT
 dkzwaYJQqGZ5LTMbX8VRx5KyC8cDSqKP+uvWdA846rpTqDmbnIOlfD0yj
 hHBWfxrJQeXm8mcI6Nh0PHfj0eB2v+4WFdLMa6AdaU0zeiteqfDiQwZdK g==;
X-CSE-ConnectionGUID: 9GrQGofBS1W1380hEELq+w==
X-CSE-MsgGUID: dCnFTndQQSO45lceSmQynw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6658261"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6658261"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 20:28:45 -0800
X-CSE-ConnectionGUID: RYcJ5LHVSlyP+V3EgrICKA==
X-CSE-MsgGUID: fUyIspbCQvyAH6Kf31jqrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18038024"
Received: from nemesa.iind.intel.com ([10.190.239.22])
 by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 20:28:44 -0800
From: Nemesa Garg <nemesa.garg@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, ankit.k.nautiyal@intel.com,
 Nemesa Garg <nemesa.garg@intel.com>
Subject: [PATCH 4/5] drm/i915/display: Clip joiner pipe_src and pfit dst
Date: Fri, 18 Dec 2026 09:56:02 +0530
Message-Id: <20261218042603.1087470-5-nemesa.garg@intel.com>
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

With the joiner, the pfit dst window describes the full joined output,
but each joined pipe only drives its horizontal slice of it.
Clip the pfit dst to each pipe's slice of the output and clip pipe_src
by the same scaled amount using drm_rect_clip_scaled().

Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Nemesa Garg <nemesa.garg@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 58 +++++++++++++++++---
 1 file changed, 50 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 1cd54319cf3c..0fb5557f3631 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -2436,27 +2436,69 @@ void intel_encoder_get_config(struct intel_encoder *encoder,
 	intel_crtc_readout_derived_state(crtc_state);
 }
 
-static void intel_joiner_compute_pipe_src(struct intel_crtc_state *crtc_state)
+static int intel_joiner_compute_pfit_dst(struct intel_crtc_state *crtc_state,
+					 const struct drm_rect *clip)
 {
+	struct intel_display *display = to_intel_display(crtc_state);
+	struct drm_rect *dst = &crtc_state->pfit.dst;
+	struct drm_rect src;
+
+	/* drm_rect_clip_scaled() wants src in 16.16 fixed point */
+	drm_rect_init(&src, 0, 0,
+		      drm_rect_width(&crtc_state->pipe_src) << 16,
+		      drm_rect_height(&crtc_state->pipe_src) << 16);
+
+	if (!drm_rect_clip_scaled(&src, dst, clip)) {
+		drm_dbg_kms(display->drm, "pfit dst doesn't reach this pipe\n");
+		return -EINVAL;
+	}
+
+	/* convert the edges, not the width, so adjacent pipes share an edge */
+	crtc_state->pipe_src.x1 = src.x1 >> 16;
+	crtc_state->pipe_src.x2 = src.x2 >> 16;
+
+	/* pfit dst is programmed relative to the pipe */
+	drm_rect_translate(dst, -clip->x1, -clip->y1);
+
+	return 0;
+}
+
+static int intel_joiner_compute_pipe_src(struct intel_crtc_state *crtc_state)
+{
+	struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
+	const struct drm_display_mode *pipe_mode = &crtc_state->hw.pipe_mode;
 	int num_pipes = intel_crtc_num_joined_pipes(crtc_state);
-	int width, height;
+	int width, height, i;
+	struct drm_rect clip;
 
 	if (num_pipes == 1)
-		return;
+		return 0;
 
-	width = drm_rect_width(&crtc_state->pipe_src);
-	height = drm_rect_height(&crtc_state->pipe_src);
+	if (!crtc_state->pfit.enabled) {
+		width = drm_rect_width(&crtc_state->pipe_src);
+		height = drm_rect_height(&crtc_state->pipe_src);
 
-	drm_rect_init(&crtc_state->pipe_src, 0, 0,
-		      width / num_pipes, height);
+		drm_rect_init(&crtc_state->pipe_src, 0, 0,
+			      width / num_pipes, height);
+		return 0;
+	}
+
+	i = hweight8(intel_crtc_joined_pipe_mask(crtc_state) & (BIT(crtc->pipe) - 1));
+	drm_rect_init(&clip, i * pipe_mode->crtc_hdisplay, 0,
+		      pipe_mode->crtc_hdisplay, pipe_mode->crtc_vdisplay);
+
+	return intel_joiner_compute_pfit_dst(crtc_state, &clip);
 }
 
 static int intel_crtc_compute_pipe_src(struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
 	struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
+	int ret;
 
-	intel_joiner_compute_pipe_src(crtc_state);
+	ret = intel_joiner_compute_pipe_src(crtc_state);
+	if (ret)
+		return ret;
 
 	/*
 	 * Pipe horizontal size must be even in:
-- 
2.25.1

