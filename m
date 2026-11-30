Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88808606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LMXMTBk3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50ACB10E83C;
	Mon, 30 Nov 2026 04:56:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79D8E10E6AF;
 Mon, 30 Nov 2026 04:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014575; x=1827550575;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=b1bd/BOV9GuQ2jFx9npoJVdaTIWBKeL2egbFG3ybkQQ=;
 b=LMXMTBk3vL3MU/fUAI48v+TnWZX6wJWgJ9aIkjLu4+y25KgSC/6GcRrh
 ZrmTQ0SDiAtVbt8V6PuLtVdTVgmTIW1WET5DwgY4y07dwor2L/VJO6eDv
 4zh0xICZJfMEXoa8H50qkb3b4/ToyHupfuH9NOA+vQUmuYM1NGHJwxPeS
 hRxNi3/xy4atp2bs1jbrv3BcjgspQQJ53K7J7+aEqGELHM9XWf1oyHWtU
 9SbEx1ajGs7C4gdSq7a8XBJKNFSNlC/AsybyUW955TUk2HytsTrvEHp4S
 vXdk7gDskp/ZMQFKOKI8/4OeLI5qHdFpZ95jwB8gTTRPQX3WuA2YwpHF/ g==;
X-CSE-ConnectionGUID: J5A/DWwLQne/Qd48Kjc/aw==
X-CSE-MsgGUID: XSYmxTdlRvW0WR4SP7LUcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829617"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829617"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:13 -0800
X-CSE-ConnectionGUID: EMBLFYMbSpqowbd1sAclWw==
X-CSE-MsgGUID: 5r+jGB8rT5aV9DWGCLu8aA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839557"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:12 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 10/14] drm/i915/dp: Move intel_dp_mode_valid_format() and
 intel_dp_mode_valid() down
Date: Mon, 30 Nov 2026 10:02:43 +0530
Message-ID: <20261130043253.2165877-11-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 78b0ff0ae182..0ba9f759f756 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1986,205 +1986,6 @@ static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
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
@@ -3257,6 +3058,205 @@ bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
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

