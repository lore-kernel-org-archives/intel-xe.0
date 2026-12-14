Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5B3606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RZnDuHml
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF13210F45D;
	Mon, 14 Dec 2026 10:01:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D82010F46F;
 Mon, 14 Dec 2026 10:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242498; x=1828778498;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=viKy22o2DVQwFSbAQ91StQjv7bqXjyomFGia9LIXC+c=;
 b=RZnDuHmllLNrZWUKkLmlOSNDB9dRgs4HtIpMMYjSSA1SFVk4gw+2RDKV
 zvkfV2C6xgroDv8mM4snImXWlNb3DO413arNFkGap/jpWcBOueJ8oAYm9
 OGhaoO/8Ki78YOsQ91f7iUvt4++b3Rw/4+vz2J6Jm38vKoUDirIqU6o+3
 wszeWAnVmlrvvtcP2vCu8wVZ20r6jA5lqztnMvC0XVyffO5LoMmTtGet4
 JwjPxN5xk/f8t0rdjH83xYAbj4vtpkgTlyCxCGkLpaCt2ka0/qOwb+cYC
 akbqYonZXs8QrKNtUaGNDEgKmFpckMjh6aSPiY8InEjNIcI98dyCZnNPk g==;
X-CSE-ConnectionGUID: ETDn5kVxTEiFaTzYBgblaw==
X-CSE-MsgGUID: ACIWieaRTFeklybVejw7oQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275704"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275704"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:35 -0800
X-CSE-ConnectionGUID: nyiI+ikFQqGH8UQQGvr6rA==
X-CSE-MsgGUID: 9KkaW+EaSA2ETi441hjEKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193676"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:34 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 10/16] drm/i915/dp: Account for the MSA WA in SST link
 config selection
Date: Mon, 14 Dec 2026 15:08:21 +0530
Message-ID: <20261214093829.2227331-11-chaitanya.kumar.borah@intel.com>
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
index 6e6298bd1193..6cbb7af98521 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1859,6 +1859,36 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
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
@@ -2365,7 +2395,12 @@ intel_dp_compute_link_config_wide(struct intel_dp *intel_dp,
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
@@ -2625,6 +2660,13 @@ static int dsc_compute_link_config(struct intel_atomic_state *state,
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

