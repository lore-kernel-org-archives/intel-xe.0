Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DB9606A686
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M7f40ORQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5AF310EC9A;
	Fri, 18 Dec 2026 08:06:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54B6010F167;
 Fri, 18 Dec 2026 08:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797581190; x=1829117190;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yeM8CBpVH1X57Q2kcsGhjdu2Yzy0tc2yetSo7uyitzU=;
 b=M7f40ORQkjA/TpSOV2wrP6iyNFi6uALx+WT1OjmiaBSpFnNt33K8SRaD
 KfTJ4tXrvfes1ZOqN4P4IFyjfmGVFGEltryw48KacIx6NkcM8R0sz8/Vd
 uuZqtxhoitni6MM8IwIAyGIlisJkRdFKXV04SmYI6bcQacPe2Np/VrOdV
 01z9Eqb1jvgPMg5/aDUcMOIe3khDfDxulV2zfjnWkML+jLu9ARcvmUUIa
 veY7GdAuLhNn0ZV/320MKqiYdEYdxblP4qI6YrSEUf0LNld43FciHIo04
 OVbMTHr3OZHldXS6ZcHRruz/BcwlPFKJYjNaWkfS3Eln50oEyms6McnoS Q==;
X-CSE-ConnectionGUID: U4t962ugRaClJbWdQXUxvg==
X-CSE-MsgGUID: 04ge6nW1TwWMXV96o2xeXg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6638004"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6638004"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:06:29 -0800
X-CSE-ConnectionGUID: iR9ZBkw2SJ+sXvGjjjyqgg==
X-CSE-MsgGUID: cik2Xq9BSi6Hk5pDSskvQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17838747"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa006.jf.intel.com with ESMTP; 18 Dec 2026 00:06:27 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 2/3] drm/i915/dp: Don't fail the handover commit over eDP
 joiner pipes
Date: Fri, 18 Dec 2026 13:36:17 +0530
Message-Id: <20261218080618.3325585-3-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218080618.3325585-1-suraj.kandpal@intel.com>
References: <20261218080618.3325585-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first commit after taking over from the firmware is usually done by
fbdev, which picks its modes and CRTCs on its own without knowing
anything about pipe joining.
We issues of blank screen when we find ourself in scenario as defined
below:
When 3840x2400 eDP panel that GOP drives in 155 Hz fixed mode
on pipe A and an external 4K60 monitor on pipe B. fbdev
picks the 240 Hz fixed mode (Since that's the highest and default mode
for panel) which exceeds the single pipe dotclock limit and needs
pipes A and B joined, while it also puts the external monitor on pipe B,
so the commit fails with:

[CRTC:368:pipe B] secondary is enabled as normal CRTC, but [CRTC:200:pipe A] claiming this CRTC for joiner.

and the console never shows up.

The handover commit should not fail like this.
The GOP configuration is known to work, so while the panel is still
running it, don't let the panel need more pipes than the GOP gave it:
if the fixed mode matching the requested mode would need more, keep the
fixed mode the GOP is using instead. Both the fixed and the VRR panel
paths then pick that mode, as they look for the fixed mode closest to
the requested refresh rate.

The requested mode itself is left alone, so in that case the panel runs
at the firmware refresh rate rather than the requested one until the
next modeset, even if enough pipes would have been free.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index bc7d86d83cc9..1fee6a1f760a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3773,6 +3773,56 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
 	return 0;
 }
 
+/*
+ * The first commit after taking over from the firmware must not fail just
+ * because the requested panel mode needs more pipes than the firmware
+ * configuration uses for the panel, eg. a high refresh rate mode needing a
+ * joiner while the next pipe drives another output. The client doing that
+ * commit (eg. fbdev) picks its modes and CRTCs without knowing anything about
+ * pipe joining. The firmware configuration is known to work, so for that
+ * commit keep the fixed mode the firmware is using if the requested one would
+ * need more pipes. Later commits are up to userspace to get right.
+ */
+static void intel_edp_handover_fixed_mode(struct intel_atomic_state *state,
+					  struct intel_crtc_state *crtc_state,
+					  struct intel_connector *connector)
+{
+	struct intel_display *display = to_intel_display(state);
+	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
+	const struct drm_display_mode *fixed_mode, *fw_mode;
+	const struct drm_connector_state *old_conn_state;
+	const struct intel_crtc_state *old_crtc_state;
+	int fw_pipes;
+
+	/* only while the panel is still running the firmware configuration */
+	old_conn_state = drm_atomic_get_old_connector_state(&state->base,
+							    &connector->base);
+	if (!old_conn_state || !old_conn_state->crtc)
+		return;
+
+	old_crtc_state = intel_atomic_get_old_crtc_state(state,
+							 to_intel_crtc(old_conn_state->crtc));
+	if (!old_crtc_state || !old_crtc_state->inherited ||
+	    !old_crtc_state->hw.active)
+		return;
+
+	fixed_mode = intel_panel_fixed_mode(connector, adjusted_mode);
+	fw_mode = intel_panel_fixed_mode(connector, &old_crtc_state->hw.adjusted_mode);
+	fw_pipes = intel_crtc_num_joined_pipes(old_crtc_state);
+
+	if (!fixed_mode || !fw_mode ||
+	    fixed_mode->clock <= display->cdclk.max_dotclk_freq * fw_pipes)
+		return;
+
+	drm_dbg_kms(display->drm,
+		    "[CONNECTOR:%d:%s] handover: %d Hz fixed mode needs more than the firmware's %d pipe(s), keeping "
+		    DRM_MODE_FMT "\n",
+		    connector->base.base.id, connector->base.name,
+		    drm_mode_vrefresh(fixed_mode), fw_pipes, DRM_MODE_ARG(fw_mode));
+
+	drm_mode_copy(adjusted_mode, fw_mode);
+}
+
 int
 intel_dp_compute_config(struct intel_atomic_state *state,
 			struct intel_encoder *encoder,
@@ -3786,6 +3836,8 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 	int ret = 0, link_bpp_x16;
 
 	if (intel_dp_is_edp(intel_dp)) {
+		intel_edp_handover_fixed_mode(state, pipe_config, connector);
+
 		ret = intel_panel_compute_config(state, pipe_config, connector);
 		if (ret)
 			return ret;
-- 
2.34.1

