Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4308C606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rjz8Io0h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E65FF10F456;
	Mon, 14 Dec 2026 10:01:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E174510F454;
 Mon, 14 Dec 2026 10:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242502; x=1828778502;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hlnSvL/07zOeBthZQx7UzpsbXgPbWmUOEWucah63ZFk=;
 b=Rjz8Io0h0Z8jTPKL+PqejlhopYnE8DRwrQa/1qw9LtLzdDreZcMVUzpu
 cTwliP/bpriNI3ayjmhjODXlrDx3tMQoPvzfztBFick//NySOUDj3Z+g3
 ogtI9x+efMgoacIKSA0l0HDnuBqTaQVc5N2f+X2hcJhWejyKFi03WLY0g
 PaGkbE6YLqD2QnfcNUDC2tMQ7JAHhBY6vLG7vceipOUgN138XSqRLtetA
 rKTt6HMo1ddQ2gdBvfk45AYWHezs3CD2fEbt014d2dwAAYnIQFk7LHX0C
 vMJtSrivqnlfCcXz7Ww8po3fHeDv6Y4l/60QSvFv/+KIEKcMRAMCyRu2t g==;
X-CSE-ConnectionGUID: xGwsf8lCTlmDX0m1Xjim2w==
X-CSE-MsgGUID: h88PONN3T1+Y9zmvPJTv2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275709"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275709"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:38 -0800
X-CSE-ConnectionGUID: aOkf++QRSFCfEL1stNSq9g==
X-CSE-MsgGUID: BoIv1soaQP6OiyFb1l+5Cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193692"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:37 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 12/16] drm/i915/dp: Move intel_dp_mode_valid_format() and
 intel_dp_mode_valid() down
Date: Mon, 14 Dec 2026 15:08:23 +0530
Message-ID: <20261214093829.2227331-13-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move intel_dp_mode_valid_format() and intel_dp_mode_valid() after the
DSC compressed bpp helpers, so that a follow-up change can validate the
MSA placement WA for DSC modes using these helpers, without a forward
declaration.

No functional changes.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 398 ++++++++++++------------
 1 file changed, 199 insertions(+), 199 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index f5b54ebb19f2..e785a1488c1b 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -2017,205 +2017,6 @@ static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
 	return found;
 }
 
-static enum drm_mode_status
-intel_dp_mode_valid_format(struct intel_connector *connector,
-			   const struct drm_display_mode *mode,
-			   int target_clock,
-			   enum intel_output_format sink_format)
-{
-	struct intel_display *display = to_intel_display(connector);
-	struct intel_dp *intel_dp = intel_attached_dp(connector);
-	enum intel_output_format output_format;
-	int max_rate, mode_rate, max_lanes, max_link_clock;
-	struct intel_dp_link_config max_bw_config;
-	u16 dsc_max_compressed_bpp = 0;
-	enum drm_mode_status status;
-	bool msa_wa_uncompressed_valid;
-	bool msa_wa_needed;
-	bool dsc = false;
-	int num_joined_pipes;
-	int link_bpp_x16;
-
-	status = intel_dp_sink_format_valid(connector, mode, sink_format);
-	if (status != MODE_OK)
-		return status;
-
-	output_format = intel_dp_output_format(connector, sink_format);
-
-	intel_dp_link_caps_get_max_bw_config(intel_dp->link.caps, &max_bw_config);
-	max_link_clock = max_bw_config.rate;
-	max_lanes = max_bw_config.lane_count;
-
-	max_rate = intel_dp_max_link_data_rate(intel_dp, max_link_clock, max_lanes);
-
-	link_bpp_x16 = intel_dp_mode_min_link_bpp_x16(connector, mode,
-						      output_format);
-	mode_rate = intel_dp_link_required(max_link_clock, max_lanes,
-					   target_clock, mode->hdisplay,
-					   link_bpp_x16, 0);
-
-	msa_wa_needed = intel_dp_msa_wa_mode_needed(intel_dp, connector, max_link_clock);
-	msa_wa_uncompressed_valid = !msa_wa_needed ||
-		intel_dp_msa_wa_mode_valid_uncompressed(intel_dp, connector, mode,
-							output_format, target_clock,
-							max_link_clock, max_lanes,
-							max_rate);
-
-	/*
-	 * We cannot determine the required pipe‑join count before knowing whether
-	 * DSC is needed, nor can we determine DSC need without knowing the pipe
-	 * count.
-	 * Because of this dependency cycle, the only correct approach is to iterate
-	 * over candidate pipe counts and evaluate each combination.
-	 */
-	status = MODE_CLOCK_HIGH;
-	for_each_joiner_candidate(connector, mode, num_joined_pipes) {
-		int dsc_slice_count = 0;
-
-		status = intel_pfit_mode_valid(display, mode, output_format, num_joined_pipes);
-		if (status != MODE_OK)
-			continue;
-
-		if (intel_dp_has_dsc(connector)) {
-			int pipe_bpp;
-
-			dsc_slice_count = intel_dp_dsc_get_slice_count(connector,
-								       target_clock,
-								       mode->hdisplay,
-								       num_joined_pipes);
-
-			/*
-			 * TBD pass the connector BPC,
-			 * for now U8_MAX so that max BPC on that platform would be picked
-			 */
-			pipe_bpp = intel_dp_dsc_compute_max_bpp(connector, U8_MAX);
-
-			/*
-			 * Output bpp is stored in 6.4 format so right shift by 4 to get the
-			 * integer value since we support only integer values of bpp.
-			 */
-			if (intel_dp_is_edp(intel_dp)) {
-				dsc_max_compressed_bpp =
-					drm_edp_dsc_sink_output_bpp(connector->dp.dsc_dpcd) >> 4;
-
-				dsc = dsc_max_compressed_bpp && dsc_slice_count;
-			} else if (drm_dp_sink_supports_fec(connector->dp.fec_capability)) {
-				unsigned long bw_overhead_flags = 0;
-
-				if (!drm_dp_is_uhbr_rate(max_link_clock))
-					bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
-
-				dsc = intel_dp_mode_valid_with_dsc(connector,
-								   max_link_clock, max_lanes,
-								   target_clock, mode->hdisplay,
-								   num_joined_pipes,
-								   output_format, pipe_bpp,
-								   bw_overhead_flags);
-			}
-		}
-
-		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
-			status = MODE_CLOCK_HIGH;
-			continue;
-		}
-
-		if (mode_rate > max_rate && !dsc) {
-			status = MODE_CLOCK_HIGH;
-			continue;
-		}
-
-		if (!dsc && !msa_wa_uncompressed_valid) {
-			status = MODE_CLOCK_HIGH;
-			continue;
-		}
-
-		status = intel_mode_valid_max_plane_size(display, mode, num_joined_pipes);
-		if (status != MODE_OK)
-			continue;
-
-		if (!dsc)
-			dsc_slice_count = 0;
-
-		if (!intel_dp_dotclk_valid(display,
-					   target_clock,
-					   mode->htotal,
-					   dsc_slice_count,
-					   num_joined_pipes)) {
-			status = MODE_CLOCK_HIGH;
-			continue;
-		}
-
-		break;
-	}
-
-	if (status != MODE_OK)
-		return status;
-
-	return intel_dp_mode_valid_downstream(connector, mode,
-					      target_clock, sink_format);
-}
-
-static enum drm_mode_status
-intel_dp_mode_valid(struct drm_connector *_connector,
-		    const struct drm_display_mode *mode)
-{
-	struct intel_display *display = to_intel_display(_connector->dev);
-	struct intel_connector *connector = to_intel_connector(_connector);
-	const struct drm_display_info *info = &connector->base.display_info;
-	struct intel_dp *intel_dp = intel_attached_dp(connector);
-	int target_clock = mode->clock;
-	enum drm_mode_status status;
-
-	status = intel_cpu_transcoder_mode_valid(display, mode);
-	if (status != MODE_OK)
-		return status;
-
-	if (mode->flags & DRM_MODE_FLAG_DBLCLK)
-		return MODE_H_ILLEGAL;
-
-	if (mode->clock < 10000)
-		return MODE_CLOCK_LOW;
-
-	if (intel_dp_hdisplay_bad(display, mode->hdisplay))
-		return MODE_H_ILLEGAL;
-
-	if (intel_dp_is_edp(intel_dp)) {
-		status = intel_panel_mode_valid(connector, mode, &target_clock);
-		if (status != MODE_OK)
-			return status;
-	}
-
-	if (!intel_dp_mode_valid_m_n(intel_dp, target_clock))
-		return MODE_CLOCK_HIGH;
-
-	/*
-	 * TODO: Even when using a 4:2:0 sink_format intel_dp_output_format()
-	 * will always choose a 4:4:4 output_format if the DFP can do the
-	 * 4:4:4->4:2:0 conversion for us. Thus a mode may still be rejected
-	 * if we only have enough DP link bandwidth for 4:2:0 but not for
-	 * 4:4:4. Another attempt with an explicit 4:2:0 output_format might
-	 * be needed here. intel_dp_compute_config() would need the same
-	 * logic, or else the actual modeset would still fail.
-	 *
-	 * Also a lot of the checks only depend on output_format but not
-	 * sink_format, so we are potentially doing redundant work by
-	 * testing the same output_format for two different sink_formats.
-	 */
-	if (drm_mode_is_420_only(info, mode)) {
-		status = intel_dp_mode_valid_format(connector, mode, target_clock,
-						    INTEL_OUTPUT_FORMAT_YCBCR420);
-	} else {
-		status = intel_dp_mode_valid_format(connector, mode, target_clock,
-						    INTEL_OUTPUT_FORMAT_RGB);
-
-		if (status != MODE_OK && drm_mode_is_420_also(info, mode))
-			status = intel_dp_mode_valid_format(connector, mode, target_clock,
-							    INTEL_OUTPUT_FORMAT_YCBCR420);
-	}
-
-	return status;
-}
-
 bool intel_dp_source_supports_tps3(struct intel_display *display)
 {
 	return DISPLAY_VER(display) >= 9 ||
@@ -3300,6 +3101,205 @@ bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
 					       bw_overhead_flags);
 }
 
+static enum drm_mode_status
+intel_dp_mode_valid_format(struct intel_connector *connector,
+			   const struct drm_display_mode *mode,
+			   int target_clock,
+			   enum intel_output_format sink_format)
+{
+	struct intel_display *display = to_intel_display(connector);
+	struct intel_dp *intel_dp = intel_attached_dp(connector);
+	enum intel_output_format output_format;
+	int max_rate, mode_rate, max_lanes, max_link_clock;
+	struct intel_dp_link_config max_bw_config;
+	u16 dsc_max_compressed_bpp = 0;
+	enum drm_mode_status status;
+	bool msa_wa_uncompressed_valid;
+	bool msa_wa_needed;
+	bool dsc = false;
+	int num_joined_pipes;
+	int link_bpp_x16;
+
+	status = intel_dp_sink_format_valid(connector, mode, sink_format);
+	if (status != MODE_OK)
+		return status;
+
+	output_format = intel_dp_output_format(connector, sink_format);
+
+	intel_dp_link_caps_get_max_bw_config(intel_dp->link.caps, &max_bw_config);
+	max_link_clock = max_bw_config.rate;
+	max_lanes = max_bw_config.lane_count;
+
+	max_rate = intel_dp_max_link_data_rate(intel_dp, max_link_clock, max_lanes);
+
+	link_bpp_x16 = intel_dp_mode_min_link_bpp_x16(connector, mode,
+						      output_format);
+	mode_rate = intel_dp_link_required(max_link_clock, max_lanes,
+					   target_clock, mode->hdisplay,
+					   link_bpp_x16, 0);
+
+	msa_wa_needed = intel_dp_msa_wa_mode_needed(intel_dp, connector, max_link_clock);
+	msa_wa_uncompressed_valid = !msa_wa_needed ||
+		intel_dp_msa_wa_mode_valid_uncompressed(intel_dp, connector, mode,
+							output_format, target_clock,
+							max_link_clock, max_lanes,
+							max_rate);
+
+	/*
+	 * We cannot determine the required pipe‑join count before knowing whether
+	 * DSC is needed, nor can we determine DSC need without knowing the pipe
+	 * count.
+	 * Because of this dependency cycle, the only correct approach is to iterate
+	 * over candidate pipe counts and evaluate each combination.
+	 */
+	status = MODE_CLOCK_HIGH;
+	for_each_joiner_candidate(connector, mode, num_joined_pipes) {
+		int dsc_slice_count = 0;
+
+		status = intel_pfit_mode_valid(display, mode, output_format, num_joined_pipes);
+		if (status != MODE_OK)
+			continue;
+
+		if (intel_dp_has_dsc(connector)) {
+			int pipe_bpp;
+
+			dsc_slice_count = intel_dp_dsc_get_slice_count(connector,
+								       target_clock,
+								       mode->hdisplay,
+								       num_joined_pipes);
+
+			/*
+			 * TBD pass the connector BPC,
+			 * for now U8_MAX so that max BPC on that platform would be picked
+			 */
+			pipe_bpp = intel_dp_dsc_compute_max_bpp(connector, U8_MAX);
+
+			/*
+			 * Output bpp is stored in 6.4 format so right shift by 4 to get the
+			 * integer value since we support only integer values of bpp.
+			 */
+			if (intel_dp_is_edp(intel_dp)) {
+				dsc_max_compressed_bpp =
+					drm_edp_dsc_sink_output_bpp(connector->dp.dsc_dpcd) >> 4;
+
+				dsc = dsc_max_compressed_bpp && dsc_slice_count;
+			} else if (drm_dp_sink_supports_fec(connector->dp.fec_capability)) {
+				unsigned long bw_overhead_flags = 0;
+
+				if (!drm_dp_is_uhbr_rate(max_link_clock))
+					bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
+
+				dsc = intel_dp_mode_valid_with_dsc(connector,
+								   max_link_clock, max_lanes,
+								   target_clock, mode->hdisplay,
+								   num_joined_pipes,
+								   output_format, pipe_bpp,
+								   bw_overhead_flags);
+			}
+		}
+
+		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
+			status = MODE_CLOCK_HIGH;
+			continue;
+		}
+
+		if (mode_rate > max_rate && !dsc) {
+			status = MODE_CLOCK_HIGH;
+			continue;
+		}
+
+		if (!dsc && !msa_wa_uncompressed_valid) {
+			status = MODE_CLOCK_HIGH;
+			continue;
+		}
+
+		status = intel_mode_valid_max_plane_size(display, mode, num_joined_pipes);
+		if (status != MODE_OK)
+			continue;
+
+		if (!dsc)
+			dsc_slice_count = 0;
+
+		if (!intel_dp_dotclk_valid(display,
+					   target_clock,
+					   mode->htotal,
+					   dsc_slice_count,
+					   num_joined_pipes)) {
+			status = MODE_CLOCK_HIGH;
+			continue;
+		}
+
+		break;
+	}
+
+	if (status != MODE_OK)
+		return status;
+
+	return intel_dp_mode_valid_downstream(connector, mode,
+					      target_clock, sink_format);
+}
+
+static enum drm_mode_status
+intel_dp_mode_valid(struct drm_connector *_connector,
+		    const struct drm_display_mode *mode)
+{
+	struct intel_display *display = to_intel_display(_connector->dev);
+	struct intel_connector *connector = to_intel_connector(_connector);
+	const struct drm_display_info *info = &connector->base.display_info;
+	struct intel_dp *intel_dp = intel_attached_dp(connector);
+	int target_clock = mode->clock;
+	enum drm_mode_status status;
+
+	status = intel_cpu_transcoder_mode_valid(display, mode);
+	if (status != MODE_OK)
+		return status;
+
+	if (mode->flags & DRM_MODE_FLAG_DBLCLK)
+		return MODE_H_ILLEGAL;
+
+	if (mode->clock < 10000)
+		return MODE_CLOCK_LOW;
+
+	if (intel_dp_hdisplay_bad(display, mode->hdisplay))
+		return MODE_H_ILLEGAL;
+
+	if (intel_dp_is_edp(intel_dp)) {
+		status = intel_panel_mode_valid(connector, mode, &target_clock);
+		if (status != MODE_OK)
+			return status;
+	}
+
+	if (!intel_dp_mode_valid_m_n(intel_dp, target_clock))
+		return MODE_CLOCK_HIGH;
+
+	/*
+	 * TODO: Even when using a 4:2:0 sink_format intel_dp_output_format()
+	 * will always choose a 4:4:4 output_format if the DFP can do the
+	 * 4:4:4->4:2:0 conversion for us. Thus a mode may still be rejected
+	 * if we only have enough DP link bandwidth for 4:2:0 but not for
+	 * 4:4:4. Another attempt with an explicit 4:2:0 output_format might
+	 * be needed here. intel_dp_compute_config() would need the same
+	 * logic, or else the actual modeset would still fail.
+	 *
+	 * Also a lot of the checks only depend on output_format but not
+	 * sink_format, so we are potentially doing redundant work by
+	 * testing the same output_format for two different sink_formats.
+	 */
+	if (drm_mode_is_420_only(info, mode)) {
+		status = intel_dp_mode_valid_format(connector, mode, target_clock,
+						    INTEL_OUTPUT_FORMAT_YCBCR420);
+	} else {
+		status = intel_dp_mode_valid_format(connector, mode, target_clock,
+						    INTEL_OUTPUT_FORMAT_RGB);
+
+		if (status != MODE_OK && drm_mode_is_420_also(info, mode))
+			status = intel_dp_mode_valid_format(connector, mode, target_clock,
+							    INTEL_OUTPUT_FORMAT_YCBCR420);
+	}
+
+	return status;
+}
+
 bool
 intel_dp_get_connector_max_link_config(struct intel_connector *connector,
 				       const struct link_config_limits *limits,
-- 
2.50.1

