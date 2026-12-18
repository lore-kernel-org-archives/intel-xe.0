Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80707606A32C
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 04:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mFdW1CsO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48C0F10E6E5;
	Fri, 18 Dec 2026 04:28:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4EC710E5F8;
 Fri, 18 Dec 2026 04:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797568117; x=1829104117;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=i9kFCsm/F3DWoDkmtxFp4YQjrVVya2/4qtlx/Q3Urh8=;
 b=mFdW1CsOW/Cfxq+myonFO+0KBoXoGNu7oJ4iWl2V0BCEudzmMcFbNwsM
 kRusL68dw+UdS/nGULju5gN3v6dKEX3IzcBcs5scfIPsMG7aPiJBCbaXO
 YeNsRLqA+8jfCxGsEIz8eEHOorRlzEUYsCM2RbQExgyIWJBQL5rgyiTRm
 /arqvjeD5+Y1GtbRDU9bdsBwQBfMeHAL0s951GnEB1Aec4YfkHSzoJQA3
 60ERxn9DdU8T2DMVJCFYpHidRrqQXor7F8JQ0z87d4G5RlXZTTaCEJig9
 qVgraYoAVccfMMcZVh6U8CxUHPYkpADtNhRtsAX04YPxR5TkhJWNT5UDh Q==;
X-CSE-ConnectionGUID: 6vjnd3BIQj+3DzxIKyPx+Q==
X-CSE-MsgGUID: lWBup5NCR9CcGH2lKFrOfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6658254"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6658254"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 20:28:37 -0800
X-CSE-ConnectionGUID: NSSS7pMTQGuK4P8IB91PBg==
X-CSE-MsgGUID: f1jjYrRURCuMhVPVxKfgqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18038003"
Received: from nemesa.iind.intel.com ([10.190.239.22])
 by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 20:28:35 -0800
From: Nemesa Garg <nemesa.garg@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, ankit.k.nautiyal@intel.com,
 Nemesa Garg <nemesa.garg@intel.com>
Subject: [PATCH 2/5] drm/i915/display: Compute pipe_src and pixel rate after
 joiner
Date: Fri, 18 Dec 2026 09:56:00 +0530
Message-Id: <20261218042603.1087470-3-nemesa.garg@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_crtc_compute_pipe_src() needs the final width of
preceding joined pipes to place each pipe's source, but
those are only known after joiner state has been copied
to the secondary pipes. Computing it and the pixel rate
inside intel_crtc_compute_config() is too early.

Move both into a new intel_crtc_compute_config_final(),
called from intel_atomic_check() after the joiner state
is set up.

Change intel_joiner_adjust_pipe_src() to add up the widths of
preceding joined pipes.

Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Nemesa Garg <nemesa.garg@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 76 +++++++++++++-------
 1 file changed, 51 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29..b4c820b3ce05 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -2586,16 +2586,10 @@ static int intel_crtc_compute_config(struct intel_atomic_state *state,
 	if (ret)
 		return ret;
 
-	ret = intel_crtc_compute_pipe_src(crtc_state);
-	if (ret)
-		return ret;
-
 	ret = intel_crtc_compute_pipe_mode(crtc_state);
 	if (ret)
 		return ret;
 
-	intel_crtc_compute_pixel_rate(crtc_state);
-
 	if (crtc_state->has_pch_encoder)
 		return ilk_fdi_compute_config(crtc, crtc_state);
 
@@ -2604,6 +2598,50 @@ static int intel_crtc_compute_config(struct intel_atomic_state *state,
 	return 0;
 }
 
+static void intel_joiner_adjust_pipe_src(struct intel_atomic_state *state,
+					 struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+	struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
+	int num_pipes = intel_crtc_num_joined_pipes(crtc_state);
+	struct intel_crtc *iter;
+	int x = 0;
+
+	if (num_pipes == 1)
+		return;
+
+	for_each_intel_crtc_in_pipe_mask(display, iter,
+					 intel_crtc_joined_pipe_mask(crtc_state)) {
+		const struct intel_crtc_state *iter_state;
+
+		if (iter->pipe >= crtc->pipe)
+			break;
+
+		iter_state = intel_atomic_get_new_crtc_state(state, iter);
+		x += drm_rect_width(&iter_state->pipe_src);
+	}
+
+	drm_rect_translate_to(&crtc_state->pipe_src, x, 0);
+}
+
+static int intel_crtc_compute_config_final(struct intel_atomic_state *state,
+					   struct intel_crtc *crtc)
+{
+	struct intel_crtc_state *crtc_state =
+		intel_atomic_get_new_crtc_state(state, crtc);
+	int ret;
+
+	ret = intel_crtc_compute_pipe_src(crtc_state);
+	if (ret)
+		return ret;
+
+	intel_joiner_adjust_pipe_src(state, crtc_state);
+
+	intel_crtc_compute_pixel_rate(crtc_state);
+
+	return 0;
+}
+
 static void
 intel_reduce_m_n_ratio(u32 *num, u32 *den)
 {
@@ -3073,23 +3111,6 @@ static void intel_get_transcoder_timings(struct intel_crtc *crtc,
 							DP_MIN_HBLANK_CTL(cpu_transcoder));
 }
 
-static void intel_joiner_adjust_pipe_src(struct intel_crtc_state *crtc_state)
-{
-	struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
-	int num_pipes = intel_crtc_num_joined_pipes(crtc_state);
-	enum pipe primary_pipe, pipe = crtc->pipe;
-	int width;
-
-	if (num_pipes == 1)
-		return;
-
-	primary_pipe = joiner_primary_pipe(crtc_state);
-	width = drm_rect_width(&crtc_state->pipe_src);
-
-	drm_rect_translate_to(&crtc_state->pipe_src,
-			      (pipe - primary_pipe) * width, 0);
-}
-
 static void intel_get_pipe_src_size(struct intel_crtc *crtc,
 				    struct intel_crtc_state *pipe_config)
 {
@@ -3102,7 +3123,10 @@ static void intel_get_pipe_src_size(struct intel_crtc *crtc,
 		      REG_FIELD_GET(PIPESRC_WIDTH_MASK, tmp) + 1,
 		      REG_FIELD_GET(PIPESRC_HEIGHT_MASK, tmp) + 1);
 
-	intel_joiner_adjust_pipe_src(pipe_config);
+	if (intel_crtc_num_joined_pipes(pipe_config) > 1)
+		drm_rect_translate_to(&pipe_config->pipe_src,
+				      (crtc->pipe - joiner_primary_pipe(pipe_config)) *
+				      drm_rect_width(&pipe_config->pipe_src), 0);
 }
 
 void i9xx_set_pipeconf(const struct intel_crtc_state *crtc_state)
@@ -6677,7 +6701,9 @@ int intel_atomic_check(struct drm_device *dev,
 		if (!intel_crtc_needs_modeset(new_crtc_state))
 			continue;
 
-		intel_joiner_adjust_pipe_src(new_crtc_state);
+		ret = intel_crtc_compute_config_final(state, crtc);
+		if (ret)
+			goto fail;
 
 		intel_crtc_check_fastset(old_crtc_state, new_crtc_state);
 	}
-- 
2.25.1

