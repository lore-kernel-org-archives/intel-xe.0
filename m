Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4FF606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LdR+G5ef
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7830A10E868;
	Mon, 30 Nov 2026 04:56:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABF1010E767;
 Mon, 30 Nov 2026 04:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014573; x=1827550573;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ZcUtgjEs7DyAwbIWJteHn4xaO5LmSjneBld/Y6WJ0pg=;
 b=LdR+G5ef6mdoPuzyhaNktiu5X09sTcB7vHeiACqXltBCQxMQLakk64jw
 KAUdO4mPYMhka/yS1xNqe+vsOAn0GV37IKxcB5c9EGbT8YdKuuN3KwW+5
 2qr+IxDNEIlIg7kBBbaRgK4CjEVmp5902j1qjrK06jnsHo9WaYGgeBvp6
 42N8GE6OLuT5phhF7uNI/TrlwmoBf73FTtSiL3Sb8MW9umBJt9trLpoFl
 CQVkVAghpRLJHQE75DqOF4ZBPGyjqdaKTLX9r9mhp8w5ot1POtD4/xFc+
 mIZWN0sLwmgaPRZnTh1eTpJH1Ay6Jcifa4PSj3I4KimZUspw05Vx40/8F Q==;
X-CSE-ConnectionGUID: EHVDz8rOROWZH64id7CaeQ==
X-CSE-MsgGUID: WoYGtJ3MQeWCpR5XnQXtdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829614"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829614"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:11 -0800
X-CSE-ConnectionGUID: yOIq0YuvRjm6RvCDZvOBew==
X-CSE-MsgGUID: ENpqS3zdSgGyrAtc8zNvjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839554"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:11 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 09/14] drm/i915/dp: Prune uncompressed modes failing the MSA WA
Date: Mon, 30 Nov 2026 10:02:42 +0530
Message-ID: <20261130043253.2165877-10-chaitanya.kumar.borah@intel.com>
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

Prune the uncompressed modes for which the MSA placement WA would fail
with the maximum link configuration, by raising the Data M/N above 1.0
or by needing more H. Active than the mode has for the Audio Hblank
Early.

Similarly to the link configuration selection, consider the mode
supported if the WA passes with any pipe bpp fitting the link
configuration. The WA result isn't monotonic in the bpp, as positioning
the end of line within the last TU depends on it, so the minimum bpp
failing the WA doesn't imply the same for a higher bpp.

Without an atomic state use the sink's audio capability to determine
whether the WA applies. The check doesn't depend on the number of joined
pipes, so do it only once, before iterating over the joiner candidates.

No functional changes, since the MSA placement WA isn't enabled yet.

Bspec: 68922
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 72 +++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 4d286fef7748..78b0ff0ae182 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1858,6 +1858,64 @@ static bool intel_dp_msa_wa_link_config_valid(struct intel_dp *intel_dp,
 					   link_bpp_x16, dsc, &m_n) == 0;
 }
 
+/* Without an atomic state use the sink's audio capability */
+static bool intel_dp_msa_wa_mode_needed(struct intel_dp *intel_dp,
+					const struct intel_connector *connector,
+					int link_rate)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
+
+	return intel_dp_msa_wa_needed(intel_dp, false, link_rate) &&
+	       intel_dp_port_has_audio(display, encoder->port) &&
+	       connector->base.display_info.has_audio;
+}
+
+static bool intel_dp_msa_wa_mode_config_valid(const struct drm_display_mode *mode,
+					      int clock, int link_rate, int lane_count,
+					      int link_bpp_x16, int dsc_slice_count)
+{
+	struct intel_link_m_n m_n = {};
+	int active_bits = intel_dp_msa_wa_active_bits(mode->hdisplay, link_bpp_x16,
+						      lane_count, dsc_slice_count);
+
+	/* With DSC FEC is always enabled on 8b/10b */
+	return __intel_dp_msa_wa_compute_m_n(mode->hdisplay, mode->htotal, clock,
+					     link_rate, lane_count, active_bits,
+					     !!dsc_slice_count, &m_n) == 0;
+}
+
+/*
+ * Similarly to the link configuration selection, the uncompressed mode is
+ * valid if the WA passes with any pipe bpp fitting the link configuration.
+ */
+static bool intel_dp_msa_wa_mode_valid_uncompressed(struct intel_dp *intel_dp,
+						    const struct intel_connector *connector,
+						    const struct drm_display_mode *mode,
+						    enum intel_output_format output_format,
+						    int clock, int link_rate, int lane_count,
+						    int max_rate)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+	int sink_bpc = connector->base.display_info.bpc ? : 8;
+	int max_bpp = min(intel_display_max_pipe_bpp(display), sink_bpc * 3);
+	int bpp;
+
+	for (bpp = intel_dp_min_bpp(output_format); bpp <= max_bpp; bpp += 2 * 3) {
+		int link_bpp_x16 = intel_dp_output_format_link_bpp_x16(output_format, bpp);
+
+		if (intel_dp_link_required(link_rate, lane_count, clock, mode->hdisplay,
+					   link_bpp_x16, 0) > max_rate)
+			break;
+
+		if (intel_dp_msa_wa_mode_config_valid(mode, clock, link_rate, lane_count,
+						      link_bpp_x16, 0))
+			return true;
+	}
+
+	return false;
+}
+
 static int intel_dp_mso_pixel_clock(struct intel_dp *intel_dp, int pixel_clock)
 {
 	if (!intel_dp->mso_link_count)
@@ -1941,6 +1999,8 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 	struct intel_dp_link_config max_bw_config;
 	u16 dsc_max_compressed_bpp = 0;
 	enum drm_mode_status status;
+	bool msa_wa_uncompressed_valid;
+	bool msa_wa_needed;
 	bool dsc = false;
 	int num_joined_pipes;
 	int link_bpp_x16;
@@ -1963,6 +2023,13 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 					   target_clock, mode->hdisplay,
 					   link_bpp_x16, 0);
 
+	msa_wa_needed = intel_dp_msa_wa_mode_needed(intel_dp, connector, max_link_clock);
+	msa_wa_uncompressed_valid = !msa_wa_needed ||
+		intel_dp_msa_wa_mode_valid_uncompressed(intel_dp, connector, mode,
+							output_format, target_clock,
+							max_link_clock, max_lanes,
+							max_rate);
+
 	/*
 	 * We cannot determine the required pipe‑join count before knowing whether
 	 * DSC is needed, nor can we determine DSC need without knowing the pipe
@@ -2026,6 +2093,11 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 			continue;
 		}
 
+		if (!dsc && !msa_wa_uncompressed_valid) {
+			status = MODE_CLOCK_HIGH;
+			continue;
+		}
+
 		status = intel_mode_valid_max_plane_size(display, mode, num_joined_pipes);
 		if (status != MODE_OK)
 			continue;
-- 
2.50.1

