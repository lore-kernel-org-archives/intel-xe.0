Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F514606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cgR1kZVq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15AAE10E825;
	Mon, 30 Nov 2026 04:56:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAD5810E51D;
 Mon, 30 Nov 2026 04:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014572; x=1827550572;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=IeotLkTXf9bf2a14ecICKkS1Uusgcnznmbh6E0V9hcM=;
 b=cgR1kZVqWmONH6874No0mQ+OY75ChB+qL6mSVlcklvvElX+P/9u+H7p+
 aRrAuxO3qDssdhSem/JpwJY4aowUlBzS5lMB0HhuNr+BjdZXFOp+SkKcE
 z1OIDFC1okowPvbgIaoOdNtv3Gbh4nT1bz7UKMWm/1v0H9MT/d6JU7K0l
 wFQXUc4Jgb1mKclb4uwMcfw7rPq1t1531p8UdkqlOJ0t9Vh01k1ZT/pM0
 GxNb6jVoLvwEqfv7dyuaT8eiUXWd+zM32wlGjstfleoiCnNMHp70Cqgfz
 NuJjb9xIHbBXBmNwQSxJA6IVXIQYNMX3J1Cuu7DLgpKzjvNMVGvmEfg0p w==;
X-CSE-ConnectionGUID: sOBtFqpMTBeG6xvtexUNqg==
X-CSE-MsgGUID: CI686Lu3QyurKBGzEiZ5aQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829613"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829613"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:10 -0800
X-CSE-ConnectionGUID: HqlWQSSVTrKilFwhdzrJeg==
X-CSE-MsgGUID: 6tjbdgaFRdGlwK5C39o/+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839551"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:09 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 08/14] drm/i915/dp: Account for the MSA WA in SST link config
 selection
Date: Mon, 30 Nov 2026 10:02:41 +0530
Message-ID: <20261130043253.2165877-9-chaitanya.kumar.borah@intel.com>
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

Shifting the data end of line left for the MSA placement WA raises the
Data M/N, which may exceed 1.0 for a link configuration that has
otherwise enough bandwidth for the mode. Skip such link configurations
while selecting the link configuration, for both the uncompressed and
compressed cases.

The WA also fails if a shift left is needed with an H. Active too small
for the Audio Hblank Early programming. That doesn't depend on the link
configuration, so no link configuration passes then.

Add a helper determining whether the WA applies, returning false for now,
the WA being enabled by a follow-up change.

No functional changes.

Bspec: 68922
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 44 ++++++++++++++++++++++++-
 1 file changed, 43 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 4d871343b902..4d286fef7748 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1828,6 +1828,36 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
 					     crtc_state->fec_enable, m_n);
 }
 
+/*
+ * The MSA placement WA applies only to 8b/10b SST streams. Callers must check
+ * separately that the stream has audio.
+ */
+static bool intel_dp_msa_wa_needed(struct intel_dp *intel_dp, bool is_mst,
+				   int link_rate)
+{
+	/* Wa_14027342164: Enabled by a follow-up change. */
+	return false;
+}
+
+static bool intel_dp_msa_wa_link_config_valid(struct intel_dp *intel_dp,
+					      const struct intel_crtc_state *crtc_state,
+					      const struct drm_connector_state *conn_state,
+					      int link_rate, int lane_count,
+					      int link_bpp_x16, bool dsc)
+{
+	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
+	struct intel_link_m_n m_n = {};
+
+	if (!intel_dp_msa_wa_needed(intel_dp,
+				    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
+				    link_rate) ||
+	    !intel_dp_has_audio(encoder, conn_state))
+		return true;
+
+	return intel_dp_msa_wa_compute_m_n(crtc_state, link_rate, lane_count,
+					   link_bpp_x16, dsc, &m_n) == 0;
+}
+
 static int intel_dp_mso_pixel_clock(struct intel_dp *intel_dp, int pixel_clock)
 {
 	if (!intel_dp->mso_link_count)
@@ -2332,7 +2362,12 @@ intel_dp_compute_link_config_wide(struct intel_dp *intel_dp,
 								 link_config.rate,
 								 link_config.lane_count);
 
-			if (mode_rate <= link_avail) {
+			if (mode_rate <= link_avail &&
+			    intel_dp_msa_wa_link_config_valid(intel_dp, pipe_config,
+							      conn_state,
+							      link_config.rate,
+							      link_config.lane_count,
+							      link_bpp_x16, false)) {
 				pipe_config->lane_count = link_config.lane_count;
 				pipe_config->pipe_bpp = bpp;
 				pipe_config->port_clock = link_config.rate;
@@ -2590,6 +2625,13 @@ static int dsc_compute_link_config(struct intel_dp *intel_dp,
 							     dsc_bpp_x16,
 							     bw_overhead_flags))
 				continue;
+
+			if (!intel_dp_msa_wa_link_config_valid(intel_dp, pipe_config,
+							       conn_state,
+							       link_config.rate,
+							       link_config.lane_count,
+							       dsc_bpp_x16, true))
+				continue;
 		}
 
 		err = 0;
-- 
2.50.1

