Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11E2606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jI8MN3wk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B61DA10E51D;
	Mon, 30 Nov 2026 04:56:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0507610E7AC;
 Mon, 30 Nov 2026 04:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014577; x=1827550577;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=BriqpIf5ByiJyboYZbDXWvNJRR7OivslNRtLPXXyAs4=;
 b=jI8MN3wk2zckzVq59AS6bywfgYrBwhf32JczNrVX39nI5okmrWS8BAKY
 eiTGTG8mnkxM2pQZKvWXUzOLQCJ/1P7k50xrTMNXpkDnoRo4iy9KsjcZD
 vNoTjKgz+8VficYukErhLjQplnvD6t3U3L5FWMPzcuOJQbWHQCT2tMOwr
 yauRDVdIjBpcWCtJh12ok/15tr6qGsnZaXNhiHo+SS1EIBg2tR/fSKs/Y
 ENYr/PpTPVB8xCgTY/NyLxXswGxLDhjmMTUiCfTcM1Z0tP0k7eIxLI1Nf
 h52toKLHtEqwKNtHzO0qTzqEmUazGnjZdQIn9XPoS2MLruu4RlwpmevLb A==;
X-CSE-ConnectionGUID: E4JXc+NwSCm7g0b7Mw8J4A==
X-CSE-MsgGUID: VWURbeUeRISCnR7Q3M75+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829618"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829618"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:14 -0800
X-CSE-ConnectionGUID: ay/gwTONRr+k7s1G6Dd1LQ==
X-CSE-MsgGUID: fY+ovkyrRJWPkqYhQhsBtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839561"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:14 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 11/14] drm/i915/dp: Account for the MSA WA in DSC mode
 validation
Date: Mon, 30 Nov 2026 10:02:44 +0530
Message-ID: <20261130043253.2165877-12-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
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
index 0ba9f759f756..75ddfa30a3c3 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3058,6 +3058,49 @@ bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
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
@@ -3153,6 +3196,14 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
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

