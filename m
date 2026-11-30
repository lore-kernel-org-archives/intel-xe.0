Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C71A2606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JwUP2txw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DD6B10E6AF;
	Mon, 30 Nov 2026 04:56:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAF9D10E51D;
 Mon, 30 Nov 2026 04:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014578; x=1827550578;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=teLR+iOuGY7uos+gHZMayxFCA4AsD6c3yky+NaRonk0=;
 b=JwUP2txwKq6y/EoJkaZOpDceri/RpaJt/DO93yRjXbwi//FPcycCK3uF
 zv9HcYti11O/+keKVj+No5AGnUBKpgcX/BLbdPBvhEYXoV4oNDEN0CVPv
 /aHugYh1zXvfdGzdPkhiBMrl3cXBjOgdxW+RjeIH/PycmLPB8Lauh+SG1
 4gCn6SW/zGT/xe+r3pgO40+JHCuNqSIQo5SerWyL+Pez77eSnFf+hBxci
 DTeLe+ttapYQS9cDiYL2NZtGIHrYuX/VCZGU1NO8UI6vD9mZQ7Y5Vco6V
 dg6NtPrfYNOFaMQsTwl2JKbBmqGD/pX3OR/9BtAeCl6Pmq9KrODl5AFQt g==;
X-CSE-ConnectionGUID: SGjJRH9WRHy+qF5G3AuZog==
X-CSE-MsgGUID: AWuM6BVYQ2uR9s6ZqwFfeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829622"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829622"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:16 -0800
X-CSE-ConnectionGUID: oOgcqHVVSHW09umqJ2WNCQ==
X-CSE-MsgGUID: J6eie+jHS56BDmSKbt9f3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839564"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:15 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 12/14] drm/i915/dp: Apply the MSA WA to the Data M/N
Date: Mon, 30 Nov 2026 10:02:45 +0530
Message-ID: <20261130043253.2165877-13-chaitanya.kumar.borah@intel.com>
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

Adjust the Data M/N for the MSA placement WA after computing the link
M/N values, tracking whether the end of line got shifted left, which
requires the Audio Hblank Early adjustment.

The link configuration selection skips the configurations failing the
WA, so it is expected to pass here. The WA also requires that the Audio
SDPs are not split, which is the case as SDP splitting is enabled only
for 128b/132b, not affected by the WA.

No functional changes, since the MSA placement WA isn't enabled yet.

Bspec: 68922
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 75ddfa30a3c3..0f7be0608644 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1858,6 +1858,46 @@ static bool intel_dp_msa_wa_link_config_valid(struct intel_dp *intel_dp,
 					   link_bpp_x16, dsc, &m_n) == 0;
 }
 
+static int intel_dp_msa_wa_compute_config(struct intel_dp *intel_dp,
+					  struct intel_crtc_state *crtc_state,
+					  int link_bpp_x16)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
+	struct intel_link_m_n *m_n = &crtc_state->dp_m_n;
+	u32 data_m = m_n->data_m, data_n = m_n->data_n;
+	int ret;
+
+	if (!intel_dp_msa_wa_needed(intel_dp,
+				    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
+				    crtc_state->port_clock) ||
+	    !crtc_state->has_audio)
+		return 0;
+
+	/*
+	 * The WA requires the Audio SDPs not to be split, as the HW always
+	 * finishes a split SDP right before transmitting the MSA. SDP
+	 * splitting is enabled only with 128b/132b, which the WA doesn't
+	 * apply to.
+	 */
+	drm_WARN_ON(display->drm, crtc_state->sdp_split_enable);
+
+	ret = intel_dp_msa_wa_compute_m_n(crtc_state, crtc_state->port_clock,
+					  crtc_state->lane_count, link_bpp_x16,
+					  crtc_state->dsc.compression_enable, m_n);
+	/* The link configuration selection must have rejected such a config. */
+	if (drm_WARN_ON(display->drm, ret))
+		return ret;
+
+	drm_dbg_kms(display->drm,
+		    "[ENCODER:%d:%s] MSA placement WA: Data M/N %u/%u -> %u/%u, end of line shifted %s\n",
+		    encoder->base.base.id, encoder->base.name,
+		    data_m, data_n, m_n->data_m, m_n->data_n,
+		    m_n->msa_wa_shift_left ? "left" : "right");
+
+	return 0;
+}
+
 /* Without an atomic state use the sink's audio capability */
 static bool intel_dp_msa_wa_mode_needed(struct intel_dp *intel_dp,
 					const struct intel_connector *connector,
@@ -4428,6 +4468,10 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 				       &pipe_config->dp_m_n);
 
 		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
+
+		ret = intel_dp_msa_wa_compute_config(intel_dp, pipe_config, link_bpp_x16);
+		if (ret)
+			return ret;
 	}
 
 	ret = intel_dp_compute_min_hblank(pipe_config, conn_state);
-- 
2.50.1

