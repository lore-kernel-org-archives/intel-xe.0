Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4D5606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 06:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h9zUQQgS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 478A610E2CB;
	Mon,  7 Dec 2026 06:41:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9492110E2CB;
 Mon,  7 Dec 2026 06:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796625679; x=1828161679;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=2O8/aoxXvSj93YJp8grBdvq5jA69Vs6ED/iuNRtzmhY=;
 b=h9zUQQgSvmuBD/MpdwKEsk3QEyo0TzcXpcFIAdp9/pHaQcgfS7eqzrt+
 pPOJ8LonvFAlzc77x9g0ecVcp6ZRkxYwVyWJ/Muxbel9jca+ms+woov5G
 +bdeoWVFxlZvPfrIeRO6llwXnkUWxYZG3IvN9VQvmH9jL4bEhB9tRTNkP
 Idw+CFVYuTAA97FwknY7S7Ys1PM/Imi79Lquz3TS3Fj/q6IuCHcq78Klz
 nLezzuxx8q1i9VtsFKKhOp60Se7xewhP2NgWMv6A5qAyIL0+OTaB/RW39
 J/aaWpo/NLJuguER1VA4w/Uk+QdsvTa21YMk+WXDU/X54TFZPCQ6Cl47f A==;
X-CSE-ConnectionGUID: wPGjuL0uSweyWryMCDYHMQ==
X-CSE-MsgGUID: JartN5h3TsWEbs79sHWKcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5437406"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5437406"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 22:41:18 -0800
X-CSE-ConnectionGUID: zPlV6MW0SW+UddTYrNP1pw==
X-CSE-MsgGUID: RlTZOuLeT52ImdfM1KBFdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14954770"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 22:41:16 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: arun.r.murthy@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>,
 stable@vger.kernel.org,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Subject: [PATCH] drm/i915/backlight: Convert GOP PWM level to nits for VESA
 luminance
Date: Mon,  7 Dec 2026 12:11:02 +0530
Message-Id: <20261207064102.1508207-1-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The panel target luminance is only meaningful when the panel is in
DPCD backlight control mode. When GOP leaves the panel in PWM mode we
read it as 0 and enable the backlight at 0 nits, leaving the screen
black until userspace restores the brightness.

Read the luminance from DPCD only in DPCD mode. Otherwise convert the
current PWM level to nits, falling back to max if the PWM is off.

Fixes: 8d502933ac20 ("drm/i915/backlight: Setup nits based luminance via VESA")
Cc: stable@vger.kernel.org # v6.18+
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/15671
Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 .../drm/i915/display/intel_dp_aux_backlight.c | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
index dc2f0f3088a9..2dc30cc96e58 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
@@ -534,6 +534,20 @@ static void intel_dp_aux_vesa_disable_backlight(const struct drm_connector_state
 						    intel_backlight_invert_pwm_level(connector, 0));
 }
 
+static u32 intel_dp_aux_vesa_level_from_pwm(struct intel_connector *connector, enum pipe pipe)
+{
+	struct intel_panel *panel = &connector->panel;
+	u32 level;
+
+	if (!panel->backlight.pwm_enabled)
+		return panel->backlight.max;
+
+	level = intel_backlight_level_from_pwm(connector,
+					       panel->backlight.pwm_funcs->get(connector, pipe));
+
+	return level > panel->backlight.min ? level : panel->backlight.max;
+}
+
 static int intel_dp_aux_vesa_setup_backlight(struct intel_connector *connector, enum pipe pipe)
 {
 	struct intel_display *display = to_intel_display(connector);
@@ -584,8 +598,13 @@ static int intel_dp_aux_vesa_setup_backlight(struct intel_connector *connector,
 			panel->backlight.max = 512;
 			panel->backlight.min = 0;
 		}
-		panel->backlight.level = intel_dp_aux_vesa_get_backlight(connector, 0);
-		panel->backlight.enabled = panel->backlight.level != 0;
+		if (current_mode == DP_EDP_BACKLIGHT_CONTROL_MODE_DPCD) {
+			panel->backlight.level = intel_dp_aux_vesa_get_backlight(connector, 0);
+			panel->backlight.enabled = panel->backlight.level != 0;
+		} else {
+			panel->backlight.level = intel_dp_aux_vesa_level_from_pwm(connector, pipe);
+			panel->backlight.enabled = false;
+		}
 	} else if (panel->backlight.edp.vesa.info.aux_set) {
 		panel->backlight.max = panel->backlight.edp.vesa.info.max;
 		panel->backlight.min = 0;
-- 
2.34.1

