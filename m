Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E07606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 05:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GrmynB82
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADC4310E9BD;
	Tue,  8 Dec 2026 05:37:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BCA210E448;
 Tue,  8 Dec 2026 05:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796708244; x=1828244244;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=crUfaqUCWbp2N6rYhxRHI2ai56TwjNE0p/5VtyHNizs=;
 b=GrmynB822sCXGxq3EZWdkg0r0mUTAsRcuETjWp2ODuckhUmC35+HDC0U
 jmJ7qu85T3taPwxWX+VcHcN57LlS+3RCPg8Kw34/MmYwvuaqkQv4SFQ4t
 f250IpA02f5TF1TBlUcW51oUPytPUPSW+ltHm95nVKpLLwjlBa4ByHI8I
 bHqFNFanBKOgqtnXgMv/HLbESch0lpbGR8cbLQA0rP7a3Jp3J+ZxPr2nD
 k2NgXEP1ekhE3Omnk+9QeTUT6dtzLzCsOy4dsVHdoHjvRKqiHaLQQvUCg
 HjkJwkWkGhdl4uzlgLwcxU+VS5eMsrftP/yTiG98QVsfCjaiGRR3k2r6w A==;
X-CSE-ConnectionGUID: V1EYU1RNQJexjhe5sgKehw==
X-CSE-MsgGUID: CBVPReUxRB+GIMyCzyiFhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="58995"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="58995"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 21:37:24 -0800
X-CSE-ConnectionGUID: subqOHZ3RcSapxTZP9CeuQ==
X-CSE-MsgGUID: hfB6uR4AQfml81ej4oY4jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15101428"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa001.jf.intel.com with ESMTP; 07 Dec 2026 21:37:23 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 1/4] drm/i915/hdcp: Cache the sink HDCP capability at detect
Date: Tue,  8 Dec 2026 11:07:12 +0530
Message-Id: <20261208053714.2232045-2-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208053714.2232045-1-suraj.kandpal@intel.com>
References: <20261208053714.2232045-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sink HDCP capability is only read from _intel_hdcp_enable() in the commit
tail, so the atomic check phase nothing to go on and doing a DPCD
read during atomic check time is not feasible.
Sample it in the connector detect callback and cache it. Record what
the sink advertises not the source since at first probe already
connected connectors may show up as HDCP 1.x with GSC/MEI not being up.
On MST HDCP2.2 is authenticated with the branch device, so only report
HDCP2.2 for an MST sink when the branch device supports it too. Read it
through the primary port's connector since an MST connector has no
encoder attached until its first modeset.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 .../drm/i915/display/intel_display_types.h    |  2 +
 drivers/gpu/drm/i915/display/intel_dp.c       |  2 +
 drivers/gpu/drm/i915/display/intel_dp_mst.c   | 11 +++-
 drivers/gpu/drm/i915/display/intel_hdcp.c     | 61 +++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_hdcp.h     |  8 +++
 drivers/gpu/drm/i915/display/intel_hdmi.c     |  2 +
 6 files changed, 84 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index 514ca067e139..8e0df564c678 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -505,6 +505,8 @@ struct intel_hdcp {
 	enum transcoder stream_transcoder;
 	/* Used to force HDCP 1.4 bypassing HDCP 2.x */
 	bool force_hdcp14;
+
+	u8 sink_capability;
 };
 
 enum intel_panel_replay_dsc_support {
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index bc7d86d83cc9..23a4e7ca1328 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -6754,6 +6754,8 @@ intel_dp_detect(struct drm_connector *_connector,
 						 status,
 						 intel_dp->dpcd,
 						 intel_dp->downstream_ports);
+
+	intel_hdcp_update_sink_capability(connector, status);
 out_vdd_off:
 	intel_pps_vdd_off(intel_dp);
 
diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
index 0d9f0b653fba..ffb9e56f1912 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
@@ -1689,6 +1689,7 @@ mst_connector_detect_ctx(struct drm_connector *_connector,
 	struct intel_connector *connector = to_intel_connector(_connector);
 	struct intel_display *display = to_intel_display(connector);
 	struct intel_dp *intel_dp = connector->mst.dp;
+	int status;
 
 	if (!intel_display_device_enabled(display))
 		return connector_status_disconnected;
@@ -1701,8 +1702,14 @@ mst_connector_detect_ctx(struct drm_connector *_connector,
 
 	intel_dp_flush_connector_commits(connector);
 
-	return drm_dp_mst_detect_port(&connector->base, ctx, &intel_dp->mst.mgr,
-				      connector->mst.port);
+	status = drm_dp_mst_detect_port(&connector->base, ctx, &intel_dp->mst.mgr,
+					connector->mst.port);
+	if (status < 0)
+		return status;
+
+	intel_hdcp_update_sink_capability(connector, status);
+
+	return status;
 }
 
 static const struct drm_connector_helper_funcs mst_connector_helper_funcs = {
diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
index 1eb740243bba..282af01eb34f 100644
--- a/drivers/gpu/drm/i915/display/intel_hdcp.c
+++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
@@ -312,6 +312,67 @@ static void intel_hdcp_get_remote_capability(struct intel_connector *connector,
 		*hdcp2_capable = false;
 }
 
+static void intel_hdcp_check_sink_capability(struct intel_connector *connector,
+					     bool *hdcp_capable,
+					     bool *hdcp2_capable)
+{
+	const struct intel_hdcp_shim *shim = connector->hdcp.shim;
+
+	*hdcp_capable = false;
+	*hdcp2_capable = false;
+
+	if (shim->get_remote_hdcp_capability) {
+		shim->get_remote_hdcp_capability(connector, hdcp_capable,
+						 hdcp2_capable);
+
+		/* HDCP2.2 is authenticated with the MST branch device */
+		if (*hdcp2_capable)
+			shim->hdcp_2_2_get_capability(connector->mst.dp->attached_connector,
+						      hdcp2_capable);
+		return;
+	}
+
+	if (shim->hdcp_2_2_get_capability)
+		shim->hdcp_2_2_get_capability(connector, hdcp2_capable);
+
+	*hdcp_capable = intel_hdcp_get_capability(connector);
+}
+
+void intel_hdcp_update_sink_capability(struct intel_connector *connector,
+				       enum drm_connector_status status)
+{
+	struct intel_display *display = to_intel_display(connector);
+	struct intel_hdcp *hdcp = &connector->hdcp;
+	bool hdcp_capable, hdcp2_capable;
+	u8 capability;
+
+	if (!hdcp->shim)
+		return;
+
+	if (status != connector_status_connected) {
+		hdcp->sink_capability = INTEL_HDCP_SINK_UNKNOWN;
+		return;
+	}
+
+	intel_hdcp_check_sink_capability(connector, &hdcp_capable,
+					 &hdcp2_capable);
+
+	if (hdcp2_capable)
+		capability = INTEL_HDCP_SINK_HDCP2;
+	else if (hdcp_capable)
+		capability = INTEL_HDCP_SINK_HDCP1;
+	else
+		capability = INTEL_HDCP_SINK_NONE;
+
+	hdcp->sink_capability = capability;
+
+	drm_dbg_kms(display->drm,
+		    "[CONNECTOR:%d:%s] Sink HDCP capability: %s\n",
+		    connector->base.base.id, connector->base.name,
+		    capability == INTEL_HDCP_SINK_HDCP2 ? "HDCP2.2 HDCP 1.4" :
+		    capability == INTEL_HDCP_SINK_HDCP1 ? "HDCP1.4" : "None");
+}
+
 static bool intel_hdcp_in_use(struct intel_display *display,
 			      enum transcoder cpu_transcoder, enum port port)
 {
diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.h b/drivers/gpu/drm/i915/display/intel_hdcp.h
index 09a344823460..adcc6746cbe5 100644
--- a/drivers/gpu/drm/i915/display/intel_hdcp.h
+++ b/drivers/gpu/drm/i915/display/intel_hdcp.h
@@ -10,7 +10,13 @@
 
 #define HDCP_ENCRYPT_STATUS_CHANGE_TIMEOUT_MS	50
 
+#define INTEL_HDCP_SINK_UNKNOWN		0
+#define INTEL_HDCP_SINK_NONE		1
+#define INTEL_HDCP_SINK_HDCP1		2
+#define INTEL_HDCP_SINK_HDCP2		3
+
 struct drm_atomic_commit;
+enum drm_connector_status;
 struct drm_connector;
 struct drm_connector_state;
 struct drm_printer;
@@ -40,6 +46,8 @@ void intel_hdcp_update_pipe(struct intel_atomic_state *state,
 			    struct intel_encoder *encoder,
 			    const struct intel_crtc_state *crtc_state,
 			    const struct drm_connector_state *conn_state);
+void intel_hdcp_update_sink_capability(struct intel_connector *connector,
+				       enum drm_connector_status status);
 bool is_hdcp_supported(struct intel_display *display, enum port port);
 void intel_hdcp_component_init(struct intel_display *display);
 void intel_hdcp_component_fini(struct intel_display *display);
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
index 26aafaaa0e51..9a76929ab15d 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -2644,6 +2644,8 @@ intel_hdmi_detect(struct drm_connector *_connector, bool force)
 	if (status != connector_status_connected)
 		cec_notifier_phys_addr_invalidate(intel_hdmi->cec_notifier);
 
+	intel_hdcp_update_sink_capability(connector, status);
+
 	return status;
 }
 
-- 
2.34.1

