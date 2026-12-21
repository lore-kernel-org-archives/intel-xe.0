Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A1A606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 16:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JgXJQFAA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3838810F7B3;
	Mon, 21 Dec 2026 16:50:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 147E810F7B3;
 Mon, 21 Dec 2026 16:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797871824; x=1829407824;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=yPzQln5Utan5cAtn2UHT3aMSWb97iRBJwPWKXkPy3yg=;
 b=JgXJQFAAAOFpdtPNKxulEJWads352Cpnp/lZPXrbmdWTazgTQoreLpHv
 gODew4vkqz/yXPov1Gxq9FbcG7TJM3hHfSWl1hiJ+9QjwNURTMK8mXuK9
 LCv+5X7GLetN3oVwdqGxVrY5OGid8k67j5ki8sxdOc7juglV2J6PKvvb2
 IgWBpDmwP3fQvNy8OPBIqBFrUYMH1gKpJ9OcfsVeKPXlgXWlX9i9ZnGQQ
 11yMhvXpjiM7HsRSOdfEoBALFdJgcRccKrNyOyJmGST/SomNpSP4rEXRz
 CrrUR6KuzuC1TWY9IxBrO2BF0cH6KWTkdSByjXLlZ6zB60SUFFtypUfN1 A==;
X-CSE-ConnectionGUID: JtcC50n3T+STsVmJeAAbhA==
X-CSE-MsgGUID: tTBlN1iqTdGlc+08Guq6Sw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6881126"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6881126"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:50:24 -0800
X-CSE-ConnectionGUID: tNUl7ILKSyCdo5/CtTb72A==
X-CSE-MsgGUID: EeGeZsoXQmu/U6i82hpFWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19045284"
Received: from vsrini4-xps-8920.iind.intel.com ([10.223.167.75])
 by fmviesa009.fm.intel.com with ESMTP; 21 Dec 2026 08:50:21 -0800
From: Vidya Srinivas <vidya.srinivas@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jani.nikula@intel.com,
 rodrigo.vivi@intel.com, vinod.govindapillai@intel.com,
 uma.shankar@intel.com, gildekel@google.com, sammc@google.com,
 Vidya Srinivas <vidya.srinivas@intel.com>
Subject: [RFC PATCH] drm/i915/pmdemand: Replace firmware PM Demand values on
 first modeset
Date: Mon, 21 Dec 2026 22:09:05 +0530
Message-ID: <20261221163905.2214677-1-vidya.srinivas@intel.com>
X-Mailer: git-send-email 2.45.2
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the firmware lit pipe is taken over without a full modeset of all
CRTCs (e.g. to keep the boot logo), PM Demand keeps the values firmware
programmed. On PTL that is QCLK GV BW 0xffff, which keeps SAGV disabled
and memory at its max frequency (~800 mW extra at idle).

Values read out at probe can only be lowered by a serialized commit
(all CRTCs in the state), other commits use the current register value
as a floor. If userspace only touches the inherited pipe, that never
happens and the firmware values stay until suspend/resume.

Pull all CRTCs into the first userspace modeset so it is serialized,
and compute a real QGV peak BW for it. Skip while another active pipe
is still inherited to not force a modeset on it, and keep retrying
until a non-max QCLK GV BW has been written.

Signed-off-by: Vidya Srinivas <vidya.srinivas@intel.com>
---
 drivers/gpu/drm/i915/display/intel_bw.c       |  8 +++
 drivers/gpu/drm/i915/display/intel_display.c  |  4 ++
 .../gpu/drm/i915/display/intel_display_core.h |  3 +
 drivers/gpu/drm/i915/display/intel_pmdemand.c | 69 +++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_pmdemand.h |  2 +
 5 files changed, 86 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_bw.c b/drivers/gpu/drm/i915/display/intel_bw.c
index 44024154cb27..cd075f10505e 100644
--- a/drivers/gpu/drm/i915/display/intel_bw.c
+++ b/drivers/gpu/drm/i915/display/intel_bw.c
@@ -18,6 +18,7 @@
 #include "intel_dram.h"
 #include "intel_mchbar.h"
 #include "intel_parent.h"
+#include "intel_pmdemand.h"
 #include "skl_watermark.h"
 
 struct intel_bw_state {
@@ -1408,6 +1409,13 @@ int intel_bw_atomic_check(struct intel_atomic_state *state)
 	if (ret)
 		return ret;
 
+	if (intel_pmdemand_fw_params_pending(state)) {
+		new_bw_state = intel_atomic_get_bw_state(state);
+		if (IS_ERR(new_bw_state))
+			return PTR_ERR(new_bw_state);
+		changed = true;
+	}
+
 	old_bw_state = intel_atomic_get_old_bw_state(state);
 	new_bw_state = intel_atomic_get_new_bw_state(state);
 
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 91dd9d3c9f35..17146986ce76 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -6621,6 +6621,10 @@ int intel_atomic_check(struct drm_device *dev,
 	if (!intel_display_driver_check_access(display))
 		return -ENODEV;
 
+	ret = intel_pmdemand_add_crtcs_for_fw_params(state);
+	if (ret)
+		return ret;
+
 	for_each_oldnew_intel_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state) {
 		/*
 		 * crtc's state no longer considered to be inherited
diff --git a/drivers/gpu/drm/i915/display/intel_display_core.h b/drivers/gpu/drm/i915/display/intel_display_core.h
index 6a3acfaa6b55..129ec40daf2e 100644
--- a/drivers/gpu/drm/i915/display/intel_display_core.h
+++ b/drivers/gpu/drm/i915/display/intel_display_core.h
@@ -569,6 +569,9 @@ struct intel_display {
 		/* mutex to protect pmdemand programming sequence */
 		struct mutex lock;
 
+		/* params still hold the values left by firmware */
+		bool fw_params;
+
 		struct intel_global_obj obj;
 	} pmdemand;
 
diff --git a/drivers/gpu/drm/i915/display/intel_pmdemand.c b/drivers/gpu/drm/i915/display/intel_pmdemand.c
index 4916f145f970..a49151ea8cb3 100644
--- a/drivers/gpu/drm/i915/display/intel_pmdemand.c
+++ b/drivers/gpu/drm/i915/display/intel_pmdemand.c
@@ -300,6 +300,9 @@ static bool intel_pmdemand_needs_update(struct intel_atomic_state *state)
 	const struct intel_crtc_state *new_crtc_state, *old_crtc_state;
 	struct intel_crtc *crtc;
 
+	if (intel_pmdemand_fw_params_pending(state))
+		return true;
+
 	if (intel_bw_pmdemand_needs_update(state))
 		return true;
 
@@ -316,6 +319,65 @@ static bool intel_pmdemand_needs_update(struct intel_atomic_state *state)
 	return intel_pmdemand_connector_needs_update(state);
 }
 
+/*
+ * Firmware may leave PM Demand at its max (QCLK GV BW 0xffff keeps SAGV
+ * off). Those values can only be lowered by a serialized commit (all
+ * CRTCs in the state), otherwise the current register value acts as a
+ * floor. If the firmware lit pipe is taken over without such a commit,
+ * the firmware values stay until the next suspend/resume.
+ */
+bool intel_pmdemand_fw_params_pending(struct intel_atomic_state *state)
+{
+	struct intel_display *display = to_intel_display(state);
+
+	return HAS_PMDEMAND(display) && !state->internal &&
+		READ_ONCE(display->pmdemand.fw_params) &&
+		intel_atomic_global_state_is_serialized(state);
+}
+
+/* Pull all CRTCs into the first userspace modeset to replace them. */
+int intel_pmdemand_add_crtcs_for_fw_params(struct intel_atomic_state *state)
+{
+	struct intel_display *display = to_intel_display(state);
+	struct intel_crtc *crtc;
+	int ret;
+
+	if (!HAS_PMDEMAND(display) || state->internal ||
+	    !state->base.allow_modeset ||
+	    !READ_ONCE(display->pmdemand.fw_params))
+		return 0;
+
+	/*
+	 * Don't pull in another pipe still lit by firmware, that would
+	 * force a modeset on it. Retry once userspace has taken it over.
+	 */
+	for_each_intel_crtc(display, crtc) {
+		const struct intel_crtc_state *crtc_state;
+
+		if (intel_atomic_get_new_crtc_state(state, crtc))
+			continue;
+
+		ret = drm_modeset_lock(&crtc->base.mutex,
+				       state->base.acquire_ctx);
+		if (ret)
+			return ret;
+
+		crtc_state = to_intel_crtc_state(crtc->base.state);
+		if (crtc_state->hw.active && crtc_state->inherited)
+			return 0;
+	}
+
+	for_each_intel_crtc(display, crtc) {
+		struct intel_crtc_state *crtc_state =
+			intel_atomic_get_crtc_state(&state->base, crtc);
+
+		if (IS_ERR(crtc_state))
+			return PTR_ERR(crtc_state);
+	}
+
+	return 0;
+}
+
 int intel_pmdemand_atomic_check(struct intel_atomic_state *state)
 {
 	struct intel_display *display = to_intel_display(state);
@@ -446,6 +508,8 @@ intel_pmdemand_init_pmdemand_params(struct intel_display *display,
 			REG_FIELD_GET(XELPDP_PMDEMAND_SCALERS_MASK, reg2);
 	}
 
+	WRITE_ONCE(display->pmdemand.fw_params, true);
+
 unlock:
 	mutex_unlock(&display->pmdemand.lock);
 }
@@ -672,4 +736,9 @@ void intel_pmdemand_post_plane_update(struct intel_atomic_state *state)
 
 	intel_pmdemand_program_params(display, new_pmdemand_state, NULL,
 				      intel_atomic_global_state_is_serialized(state));
+
+	/* Keep retrying while SAGV is still blocked (e.g. pipe still inherited) */
+	if (intel_atomic_global_state_is_serialized(state) &&
+	    new_pmdemand_state->params.qclk_gv_bw != U16_MAX)
+		WRITE_ONCE(display->pmdemand.fw_params, false);
 }
diff --git a/drivers/gpu/drm/i915/display/intel_pmdemand.h b/drivers/gpu/drm/i915/display/intel_pmdemand.h
index 821ef2c4134a..e86978ecaf60 100644
--- a/drivers/gpu/drm/i915/display/intel_pmdemand.h
+++ b/drivers/gpu/drm/i915/display/intel_pmdemand.h
@@ -35,5 +35,7 @@ void intel_pmdemand_program_dbuf(struct intel_display *display,
 void intel_pmdemand_pre_plane_update(struct intel_atomic_state *state);
 void intel_pmdemand_post_plane_update(struct intel_atomic_state *state);
 int intel_pmdemand_atomic_check(struct intel_atomic_state *state);
+bool intel_pmdemand_fw_params_pending(struct intel_atomic_state *state);
+int intel_pmdemand_add_crtcs_for_fw_params(struct intel_atomic_state *state);
 
 #endif /* __INTEL_PMDEMAND_H__ */
-- 
2.45.2

