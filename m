Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0CD606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 06:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ReySsWsn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C59AD10E18E;
	Thu, 17 Dec 2026 06:27:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FC3610E18E;
 Thu, 17 Dec 2026 06:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797488852; x=1829024852;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=+BmjsVu2h7X1wj8N3xJ42MG9ldDiyjZBvT3EVkxnKxg=;
 b=ReySsWsn3AH3Z+GV4kf9jDsStzzRdpuq8eXYZprl79EOQf5fVDIT74Oc
 Lm0wonMS9joc7pUrhgAB5IN11XL2F+wvLDxbFSKOJtqBjCErnoN2LCBpy
 j5ylLI1bVaKyN/Fk/EOxtTbVrZVKvZ2jpT4oKKfiubipLXFqh1tkVm8yF
 ut6cvz5k3OmXe4s8uWE8a8s4lSa0eymfHt8yVmfTh+MRJIEmRdRk69DZU
 BuSj8XOq91TRujmwGPGZURrHj56c9y3T72wx+YkjP+lTjupt+gXIhS84z
 t4myzn25YLc1bAmljTExP8fkqu2hqbwzLwqzYDEBooVvZLiSYHivNhXNV g==;
X-CSE-ConnectionGUID: bBbCzNpFSPSgiHbZTMPUAg==
X-CSE-MsgGUID: CuHi6twUQTS6eV1Q56ASkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6735479"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6735479"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:27:32 -0800
X-CSE-ConnectionGUID: jRaNzh5/SNa3yeajgZ1CGA==
X-CSE-MsgGUID: PB+jTcv3Sqik2ZlKktEHUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17677120"
Received: from srr4-3-linux-103-aknautiy.iind.intel.com ([10.223.34.160])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:27:29 -0800
From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jouni.hogander@intel.com, ville.syrjala@linux.intel.com,
 Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Subject: [PATCH] drm/i915/dp: Compute VSC SDP late
Date: Thu, 17 Dec 2026 11:42:12 +0530
Message-ID: <20261217061212.3699388-1-ankit.k.nautiyal@intel.com>
X-Mailer: git-send-email 2.50.1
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

The VSC SDP has fields that depend on PSR and Panel Replay being
enabled. Since these can get disabled in intel_psr_compute_config_late(),
due to an insufficient guardband or wake lines, the VSC SDP fields can
become stale.

Instead of computing the VSC SDP in the compute_config phase, compute it
in the compute_config_late phase, as that is the point where we are
actually sure about PSR/PR enablement.

Also, while computing the optimized guardband, always assume that the
VSC SDP will be enabled. This doesn't have much impact on the guardband
requirement, as the GMP SDP, which we already assume to be enabled,
takes more lines than the VSC SDP.

Fixes: 0d7f4e99217f ("drm/i915/display: Introduce dp/psr_compute_config_late()")
Cc: Jouni Högander <jouni.hogander@intel.com>
Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index bc7d86d83cc9..ab6de70a4390 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3884,7 +3884,6 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 	intel_dp_compute_as_sdp(intel_dp, pipe_config);
 	intel_alpm_lobf_compute_config(intel_dp, pipe_config, conn_state);
 	intel_dp_drrs_compute_config(connector, pipe_config, link_bpp_x16);
-	intel_dp_compute_vsc_sdp(intel_dp, pipe_config, conn_state);
 	intel_dp_compute_hdr_metadata_infoframe_sdp(intel_dp, pipe_config, conn_state);
 
 	return intel_dp_tunnel_atomic_compute_stream_bw(state, intel_dp, connector,
@@ -7633,11 +7632,17 @@ void intel_dp_mst_resume(struct intel_display *display)
 }
 
 static
-int intel_dp_sdp_compute_config_late(struct intel_crtc_state *crtc_state)
+int intel_dp_sdp_compute_config_late(struct intel_dp *intel_dp,
+				     struct intel_crtc_state *crtc_state,
+				     struct drm_connector_state *conn_state)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
 	int guardband = intel_crtc_vblank_length(crtc_state);
-	int min_sdp_guardband = intel_dp_sdp_min_guardband(crtc_state, false);
+	int min_sdp_guardband;
+
+	intel_dp_compute_vsc_sdp(intel_dp, crtc_state, conn_state);
+
+	min_sdp_guardband = intel_dp_sdp_min_guardband(crtc_state, false);
 
 	if (guardband < min_sdp_guardband) {
 		drm_dbg_kms(display->drm, "guardband %d < min sdp guardband %d\n",
@@ -7659,7 +7664,7 @@ int intel_dp_compute_config_late(struct intel_encoder *encoder,
 
 	intel_psr_compute_config_late(intel_dp, crtc_state);
 
-	ret = intel_dp_sdp_compute_config_late(crtc_state);
+	ret = intel_dp_sdp_compute_config_late(intel_dp, crtc_state, conn_state);
 	if (ret)
 		return ret;
 
@@ -7759,7 +7764,8 @@ int intel_dp_sdp_min_guardband(const struct intel_crtc_state *crtc_state,
 		sdp_guardband = max(sdp_guardband,
 				    intel_dp_get_lines_for_sdp(crtc_state, DP_SDP_ADAPTIVE_SYNC));
 
-	if (crtc_state->infoframes.enable &
+	if (assume_all_enabled ||
+	    crtc_state->infoframes.enable &
 	    intel_hdmi_infoframe_enable(DP_SDP_VSC))
 		sdp_guardband = max(sdp_guardband,
 				    intel_dp_get_lines_for_sdp(crtc_state, DP_SDP_VSC));
-- 
2.50.1

