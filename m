Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAD2606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 05:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jm9P9TkE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E289110EA79;
	Tue,  8 Dec 2026 05:37:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9088210E4A1;
 Tue,  8 Dec 2026 05:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796708246; x=1828244246;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=plbF+ShmQDuXwMDicADDmN08MsnNKk80B/BL7IJZZP4=;
 b=jm9P9TkEXP6qsq4ajzo80KA9Vn70UsBskD7x6rRWfIiCMwhNhvHLaqC5
 ASFRe7sm3lWDFlyZc4XGgVRXMKutQfn6tBljISRa8W0feROZkVERwtj20
 pyk5yvAti0so7UYvywmVAgxquHQUKk6BEVWPCCz4dIj3UhCYQDg0X6I/d
 fT7ikx0N7pE9DbliG/AY3lswMRMEqRxcrK4hLfghLB/auQmzhPSoBEpsH
 GAtfDdmyJ0Aiv39VFt7k5cDag+uwXEWco6klvGm1CbeMiuoeXCuqvC/Zs
 kdl4z8giQzLRNurC4mkX8GzxmPc8/+BChRCF3J4wRmKqLfGNYceXvSRM1 g==;
X-CSE-ConnectionGUID: Hve7JH5ZRGaKLtf8kein4g==
X-CSE-MsgGUID: BWtcE5FqS46/i5xkZ8ynxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="58996"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="58996"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 21:37:25 -0800
X-CSE-ConnectionGUID: UxYGgSSCTBW532Im7ELQmA==
X-CSE-MsgGUID: DDYW/R8QRHOLdZa/1chCDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15101433"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa001.jf.intel.com with ESMTP; 07 Dec 2026 21:37:24 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 2/4] drm/i915/hdcp: Reject unachievable HDCP Type 1 at atomic
 check
Date: Tue,  8 Dec 2026 11:07:13 +0530
Message-Id: <20261208053714.2232045-3-suraj.kandpal@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Type 1 needs an HDCP2.2 sink. When that is not available
_intel_hdcp_enable() skips the HDCP1.4 and its error is dropped,
so the commit succeeds and "Content Protection" stays DESIRED with no
uevent.
Reject it at atomic check instead.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_atomic.c |  5 ++-
 drivers/gpu/drm/i915/display/intel_hdcp.c   | 41 ++++++++++++++++++---
 drivers/gpu/drm/i915/display/intel_hdcp.h   |  8 ++--
 3 files changed, 43 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
index 8badcd4c04ae..14bc794a84f1 100644
--- a/drivers/gpu/drm/i915/display/intel_atomic.c
+++ b/drivers/gpu/drm/i915/display/intel_atomic.c
@@ -123,8 +123,11 @@ int intel_digital_connector_atomic_check(struct drm_connector *conn,
 	struct intel_digital_connector_state *old_conn_state =
 		to_intel_digital_connector_state(old_state);
 	struct drm_crtc_state *crtc_state;
+	int ret;
 
-	intel_hdcp_atomic_check(state, conn, old_state, new_state);
+	ret = intel_hdcp_atomic_check(state, conn, old_state, new_state);
+	if (ret)
+		return ret;
 
 	if (!new_state->crtc)
 		return 0;
diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
index 282af01eb34f..a9ff8660aa73 100644
--- a/drivers/gpu/drm/i915/display/intel_hdcp.c
+++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
@@ -2745,13 +2745,30 @@ void intel_hdcp_cleanup(struct intel_connector *connector)
 	mutex_unlock(&hdcp->mutex);
 }
 
-void intel_hdcp_atomic_check(struct drm_atomic_commit *state,
-			     struct drm_connector *connector,
-			     struct drm_connector_state *old_state,
-			     struct drm_connector_state *new_state)
+static bool intel_hdcp_type1_possible(struct intel_connector *connector)
 {
+	struct intel_hdcp *hdcp = &connector->hdcp;
+
+	if (!hdcp->hdcp2_supported)
+		return false;
+
+	if (hdcp->sink_capability == INTEL_HDCP_SINK_HDCP1)
+		return false;
+
+	return true;
+}
+
+int intel_hdcp_atomic_check(struct drm_atomic_commit *state,
+			    struct drm_connector *_connector,
+			    struct drm_connector_state *old_state,
+			    struct drm_connector_state *new_state)
+{
+	struct intel_connector *connector = to_intel_connector(_connector);
+	struct intel_display *display = to_intel_display(connector);
 	u64 old_cp = old_state->content_protection;
 	u64 new_cp = new_state->content_protection;
+	u64 old_ct = old_state->hdcp_content_type;
+	u64 new_ct = new_state->hdcp_content_type;
 	struct drm_crtc_state *crtc_state;
 
 	if (!new_state->crtc) {
@@ -2762,7 +2779,17 @@ void intel_hdcp_atomic_check(struct drm_atomic_commit *state,
 		if (old_cp == DRM_MODE_CONTENT_PROTECTION_ENABLED)
 			new_state->content_protection =
 				DRM_MODE_CONTENT_PROTECTION_DESIRED;
-		return;
+		return 0;
+	}
+
+	if ((old_ct != new_ct || old_cp != new_cp) &&
+	    new_cp != DRM_MODE_CONTENT_PROTECTION_UNDESIRED &&
+	    new_ct == DRM_MODE_HDCP_CONTENT_TYPE1 &&
+	    !intel_hdcp_type1_possible(connector)) {
+		drm_dbg_kms(display->drm,
+			    "[CONNECTOR:%d:%s] HDCP Type 1 is not possible\n",
+			    connector->base.base.id, connector->base.name);
+		return -EINVAL;
 	}
 
 	crtc_state = drm_atomic_get_new_crtc_state(state, new_state->crtc);
@@ -2786,10 +2813,12 @@ void intel_hdcp_atomic_check(struct drm_atomic_commit *state,
 	     new_cp == DRM_MODE_CONTENT_PROTECTION_ENABLED)) {
 		if (old_state->hdcp_content_type ==
 				new_state->hdcp_content_type)
-			return;
+			return 0;
 	}
 
 	crtc_state->mode_changed = true;
+
+	return 0;
 }
 
 /* Handles the CP_IRQ raised from the DP HDCP sink */
diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.h b/drivers/gpu/drm/i915/display/intel_hdcp.h
index adcc6746cbe5..99b55b81b6b7 100644
--- a/drivers/gpu/drm/i915/display/intel_hdcp.h
+++ b/drivers/gpu/drm/i915/display/intel_hdcp.h
@@ -29,10 +29,10 @@ struct intel_encoder;
 struct intel_hdcp_shim;
 enum port;
 
-void intel_hdcp_atomic_check(struct drm_atomic_commit *state,
-			     struct drm_connector *connector,
-			     struct drm_connector_state *old_state,
-			     struct drm_connector_state *new_state);
+int intel_hdcp_atomic_check(struct drm_atomic_commit *state,
+			    struct drm_connector *_connector,
+			    struct drm_connector_state *old_state,
+			    struct drm_connector_state *new_state);
 int intel_hdcp_init(struct intel_connector *connector,
 		    struct intel_digital_port *dig_port,
 		    const struct intel_hdcp_shim *hdcp_shim);
-- 
2.34.1

