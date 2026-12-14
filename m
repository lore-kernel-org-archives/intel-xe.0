Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50842606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zdx+Ee65
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0799A10F469;
	Mon, 14 Dec 2026 10:01:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC5FF10F456;
 Mon, 14 Dec 2026 10:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242503; x=1828778503;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TUPaq014CqxDMBs2jDPqDvCjPHQlsH4gv2um9kXooXY=;
 b=Zdx+Ee65IRz0wEj+ttgiYG6CjelBG9KWqHsrf1XMlc1bjZL/64OnQ3yc
 sr241C4Es1D8LuJRTOWT20/g+hMrtgXes2MplO/B237s0KizEzU5I/6gI
 Wqpl/aWDwQPPgzywTomLXXh5iAq2stK31QfdABIfLqUR0Un2B8bynVhBM
 ZOeP4dN6ODoT5v0r3ueZ1bqzJye/7yPLvoRmKy/eMhBTeARGQiOeSbr/V
 vae4FL4Nl/oslxSeLZgOyXfY1k1YvI6YKgiHvlzn7BUkdqX9/JiKgqryj
 KWJwKBh+X7/e2y5IB1nk3gepQ0Gu4nM83AlHOimBzvuGpEDA4drdn5b9m w==;
X-CSE-ConnectionGUID: LtJRgv8NSxmX/cRyihODKA==
X-CSE-MsgGUID: FE97adGhQp6S8RdPJiUsDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275710"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275710"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:40 -0800
X-CSE-ConnectionGUID: D64PYXh/Qqah9mADMsGimQ==
X-CSE-MsgGUID: t4q5QZi+RSyMMS9zxynV4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193701"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:39 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 13/16] drm/i915/dp: Account for the MSA WA in DSC mode
 validation
Date: Mon, 14 Dec 2026 15:08:24 +0530
Message-ID: <20261214093829.2227331-14-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MSA placement WA can also fail for a mode using DSC. If the WA fails
for all the compressed bpps fitting the maximum link configuration,
consider the mode as not supported with DSC.

Start the check with the minimum compressed bpp, which the compressed bpp
can be lowered to while computing the link configuration and which is
the most likely to pass, checking the higher bpps only if it fails. The
WA result isn't monotonic in the bpp, as positioning the end of line
within the last TU depends on it, so the minimum bpp failing the WA
doesn't imply the same for a higher bpp. This keeps the cost of the
validation at a single check in most cases.

No functional changes, since the MSA placement WA isn't enabled yet.

Bspec: 68922
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 51 +++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index e785a1488c1b..add53745ac10 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3101,6 +3101,49 @@ bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
 					       bw_overhead_flags);
 }
 
+/*
+ * Check the MSA placement WA for a DSC mode. Start with the minimum compressed
+ * bpp, the most likely to pass as a lower bpp lowers the Data M/N, checking the
+ * higher bpps fitting the link configuration only if it fails.
+ */
+static bool intel_dp_msa_wa_mode_valid_with_dsc(struct intel_connector *connector,
+						const struct drm_display_mode *mode,
+						int link_clock, int lane_count,
+						int mode_clock, int num_joined_pipes,
+						enum intel_output_format output_format,
+						int pipe_bpp, int dsc_slice_count)
+{
+	struct intel_dp *intel_dp = intel_attached_dp(connector);
+	int min_bpp_x16 = intel_dp_compute_min_compressed_bpp_x16(connector,
+								  output_format);
+	int max_bpp_x16 = compute_max_compressed_bpp_x16(connector,
+							 mode_clock, mode->hdisplay,
+							 num_joined_pipes,
+							 output_format,
+							 pipe_bpp, INT_MAX);
+	int step_x16 = intel_dp_dsc_bpp_step_x16(connector);
+	int bpp_x16;
+
+	for (bpp_x16 = min_bpp_x16; bpp_x16 <= max_bpp_x16; bpp_x16 += step_x16) {
+		if (!intel_dp_dsc_valid_compressed_bpp(intel_dp, bpp_x16))
+			continue;
+
+		/* The WA applies only to 8b/10b, always using FEC with DSC */
+		if (!is_bw_sufficient_for_dsc_config(intel_dp, link_clock, lane_count,
+						     mode_clock, mode->hdisplay,
+						     dsc_slice_count, bpp_x16,
+						     DRM_DP_BW_OVERHEAD_FEC))
+			break;
+
+		if (intel_dp_msa_wa_mode_config_valid(mode, mode_clock, link_clock,
+						      lane_count, bpp_x16,
+						      dsc_slice_count))
+			return true;
+	}
+
+	return false;
+}
+
 static enum drm_mode_status
 intel_dp_mode_valid_format(struct intel_connector *connector,
 			   const struct drm_display_mode *mode,
@@ -3196,6 +3239,14 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
 								   output_format, pipe_bpp,
 								   bw_overhead_flags);
 			}
+
+			if (dsc && msa_wa_needed)
+				dsc = intel_dp_msa_wa_mode_valid_with_dsc(connector, mode,
+									  max_link_clock, max_lanes,
+									  target_clock,
+									  num_joined_pipes,
+									  output_format, pipe_bpp,
+									  dsc_slice_count);
 		}
 
 		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
-- 
2.50.1

