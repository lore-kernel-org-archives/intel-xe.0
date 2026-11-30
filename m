Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FB1606A327
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GVJOsh9E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C07CC10E892;
	Mon, 30 Nov 2026 04:56:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A16910E45E;
 Mon, 30 Nov 2026 04:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014570; x=1827550570;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PmrcQe/bofdGVAZUTcsj/zHtGXJorXaH9wGCixgaQ2g=;
 b=GVJOsh9EmG1JitXrEKlOVzoASjDGVsfGfHXH+4J0OCh0dql7kjCaAExH
 d3i4knoh3hA07RZlbsZybVkj/xIu5lgk30QxN0vJNywPpt6X71mwRSCtc
 5Dr7lPboW5GfgZ0U96Vu/IV8O5VVWYJ3gnIa6Ea6xz63p+kkj3IUntSzh
 vtmlHBZFKKhlg4b24AF5jgW0uP9BV4fCaGeOBX/d6D9LramRMlEN5+1nY
 fjpIVZz/Pbv4lCrEkPSsebEuayWl1XgIkpZgqcmDlYoEzfV+amCmoQobi
 BxWtoBoFmD514z837DPQs+zMw1sYT5IVfTXYVG3M603/80nJbZJ1EQ6jo A==;
X-CSE-ConnectionGUID: qkhmIGwCRwOe0ueX6n+eog==
X-CSE-MsgGUID: Q1yINRdhQYqSQl7LW1hw8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829610"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829610"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:08 -0800
X-CSE-ConnectionGUID: yRVOEdSXT9q/lF1xZrUD5g==
X-CSE-MsgGUID: VjUGJSGwTAayg0WEIoMjRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839547"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:08 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 07/14] drm/i915/dp: Move intel_dp_has_audio() and
 intel_dp_port_has_audio() up
Date: Mon, 30 Nov 2026 10:02:40 +0530
Message-ID: <20261130043253.2165877-8-chaitanya.kumar.borah@intel.com>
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

Move intel_dp_has_audio() and intel_dp_port_has_audio() before the MSA
placement WA helpers, so that the follow-up changes can use them while
selecting the link configuration and validating modes.

No functional changes.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 56 ++++++++++++-------------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 396518ea8d66..4d871343b902 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1357,6 +1357,34 @@ void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
 		    m_n_ratio, max_m_n_ratio);
 }
 
+static bool intel_dp_port_has_audio(struct intel_display *display, enum port port)
+{
+	if (display->platform.g4x)
+		return false;
+	if (DISPLAY_VER(display) < 12 && port == PORT_A)
+		return false;
+
+	return true;
+}
+
+static bool intel_dp_has_audio(struct intel_encoder *encoder,
+			       const struct drm_connector_state *conn_state)
+{
+	struct intel_display *display = to_intel_display(encoder);
+	const struct intel_digital_connector_state *intel_conn_state =
+		to_intel_digital_connector_state(conn_state);
+	struct intel_connector *connector =
+		to_intel_connector(conn_state->connector);
+
+	if (!intel_dp_port_has_audio(display, encoder->port))
+		return false;
+
+	if (intel_conn_state->force_audio == HDMI_AUDIO_AUTO)
+		return connector->base.display_info.has_audio;
+	else
+		return intel_conn_state->force_audio == HDMI_AUDIO_ON;
+}
+
 /*
  * Wa_14027342164: MSA placement Data M/N workaround
  *
@@ -3610,16 +3638,6 @@ bool intel_dp_limited_color_range(const struct intel_crtc_state *crtc_state,
 	}
 }
 
-static bool intel_dp_port_has_audio(struct intel_display *display, enum port port)
-{
-	if (display->platform.g4x)
-		return false;
-	if (DISPLAY_VER(display) < 12 && port == PORT_A)
-		return false;
-
-	return true;
-}
-
 static void intel_dp_compute_vsc_colorimetry(const struct intel_crtc_state *crtc_state,
 					     const struct drm_connector_state *conn_state,
 					     struct drm_dp_vsc_sdp *vsc)
@@ -3947,24 +3965,6 @@ intel_dp_drrs_compute_config(struct intel_connector *connector,
 		pipe_config->dp_m2_n2.data_m *= pipe_config->splitter.link_count;
 }
 
-static bool intel_dp_has_audio(struct intel_encoder *encoder,
-			       const struct drm_connector_state *conn_state)
-{
-	struct intel_display *display = to_intel_display(encoder);
-	const struct intel_digital_connector_state *intel_conn_state =
-		to_intel_digital_connector_state(conn_state);
-	struct intel_connector *connector =
-		to_intel_connector(conn_state->connector);
-
-	if (!intel_dp_port_has_audio(display, encoder->port))
-		return false;
-
-	if (intel_conn_state->force_audio == HDMI_AUDIO_AUTO)
-		return connector->base.display_info.has_audio;
-	else
-		return intel_conn_state->force_audio == HDMI_AUDIO_ON;
-}
-
 static int
 intel_dp_compute_output_format(struct intel_encoder *encoder,
 			       struct intel_crtc_state *crtc_state,
-- 
2.50.1

