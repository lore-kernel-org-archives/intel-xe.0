Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C424606A32F
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SxwtkIcb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEEF510F45B;
	Mon, 14 Dec 2026 10:01:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1C5410F44B;
 Mon, 14 Dec 2026 10:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242495; x=1828778495;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8jR9zYr3DMKVKOGrj7X+M4/q67B0S/C6S08gF3FvCSY=;
 b=SxwtkIcbm3JA5+LSS3tMXPs/8f9sSBvO3ZT0sWlSBQ72oyRw8Bl4YTFA
 YUTaf8Rw1Gwwjrb26dY3COMwx85zQ9DGW7WK7K70iwdz9RMsuYzcUxchr
 D1Z6fsq5jZ1jUwsnjBF4y8TQMjLxZ+Jy33qDD4cOg5QZPC3757joNqhCi
 EUlsHMr+ESmlFk0vRGTl4BVDkk91hoYOHezrHeP+KKNqmJv56XjNC7J6G
 GnOqJgktbfFzFYgVsnu6tUmHCuxGDodAGnYc9AO5LUgWnAKIbbMLclRYG
 uq2+Y6kkKVk9KzfzyXlJ1lOOBvTD9HBKrmUdzbX1l+tQXJi3XV6iViSgW g==;
X-CSE-ConnectionGUID: qZ3s89rwSsWLWCnfFXzO+g==
X-CSE-MsgGUID: oF/6clh8RbigbrMKEHqhQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275702"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275702"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:32 -0800
X-CSE-ConnectionGUID: vrvhdS9OR/SqWYrPr+ebCA==
X-CSE-MsgGUID: V2bXqrvTS6eFlWvagEDGCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193665"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:32 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 08/16] drm/i915/dp: Move intel_dp_has_audio() and
 intel_dp_port_has_audio() up
Date: Mon, 14 Dec 2026 15:08:19 +0530
Message-ID: <20261214093829.2227331-9-chaitanya.kumar.borah@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 9fb284c7d5d4..9504cf1bca4e 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1388,6 +1388,34 @@ void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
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
@@ -3653,16 +3681,6 @@ bool intel_dp_limited_color_range(const struct intel_crtc_state *crtc_state,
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
@@ -3990,24 +4008,6 @@ intel_dp_drrs_compute_config(struct intel_connector *connector,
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
 intel_dp_compute_output_format(struct intel_atomic_state *state,
 			       struct intel_encoder *encoder,
-- 
2.50.1

