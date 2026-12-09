Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917C4606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 09:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O65jgoVi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5241B11209B;
	Wed,  9 Dec 2026 09:07:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41F0E1120B0;
 Wed,  9 Dec 2026 09:07:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796807235; x=1828343235;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+5cOsyw8bkZ4tAg+oirPIdA8Q4kxZcY72pp/GLsP1Lo=;
 b=O65jgoVib6eDZ06V9QtmzE0zLh2Heo3rbyLcAdefBFWWBRnE0X67flhP
 ji3vXYTVw9aHnC5bRsWrnDSZ8iapJoTCDNEav3l1UWCHVtZyecUAcQiUD
 dqkvFj9FkWUPFWeH8YT52QQSUvVvLbVsqVIKZa5FnSixeNvoSPxKQR0Lj
 DDcKNgWdfHqNda3Ha6/61ZwRGpDWTeM4Oc7vV69+hmGGbC/yS9BRCVpPI
 ehjnpIwyxqnb5YOTR7ZSNr8rWopuCz9pw/ZJJyTK7d9lN42EPR0RwS5zL
 nSbPP02Rp8gAO6V7WeogiFW3z5xYdnORuIhE1ElV2nQSuOVdwts3IgDwF Q==;
X-CSE-ConnectionGUID: GiYHofy7Rd6Nvhn6Y+wtNA==
X-CSE-MsgGUID: 7OGc70I2TK+BqiOByOChLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5793514"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5793514"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:07:15 -0800
X-CSE-ConnectionGUID: Y/dCNy0gQXqU7JXOnVYGMA==
X-CSE-MsgGUID: L4Q7AC+jRyuThWXEH7dNAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15627039"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa006.fm.intel.com with ESMTP; 09 Dec 2026 01:07:13 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v5 13/17] drm/i915/vrr: Split out setting the guardband
Date: Wed,  9 Dec 2026 14:36:41 +0530
Message-Id: <20261209090645.3316236-14-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209090645.3316236-1-suraj.kandpal@intel.com>
References: <20261209090645.3316236-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move setting the VRR guardband, and the vblank start and pipeline
full derived from it, out of intel_vrr_compute_guardband() into a
new intel_vrr_set_guardband(). Pipelock is going to use it to raise
the guardband of a tile to match the other tiles in its group.

No functional change.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
v1 -> v2:
- Rename intel_vrr_guardband_val() to intel_vrr_set_guardband() (Jani)

 drivers/gpu/drm/i915/display/intel_vrr.c | 30 +++++++++++++++---------
 drivers/gpu/drm/i915/display/intel_vrr.h |  1 +
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index 20278c08baa9..1fba73bff57f 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -624,22 +624,13 @@ static bool intel_vrr_use_optimized_guardband(const struct intel_crtc_state *crt
 	return true;
 }
 
-void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state)
+void intel_vrr_set_guardband(struct intel_crtc_state *crtc_state, int guardband)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
 	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
 	struct drm_display_mode *pipe_mode = &crtc_state->hw.pipe_mode;
-	int guardband;
 
-	if (!intel_vrr_possible(crtc_state))
-		return;
-
-	if (intel_vrr_use_optimized_guardband(crtc_state))
-		guardband = intel_vrr_compute_optimized_guardband(crtc_state);
-	else
-		guardband = crtc_state->vrr.vmin - adjusted_mode->crtc_vdisplay;
-
-	crtc_state->vrr.guardband = min(guardband, intel_vrr_max_guardband(crtc_state));
+	crtc_state->vrr.guardband = guardband;
 
 	if (intel_vrr_always_use_vrr_tg(display)) {
 		adjusted_mode->crtc_vblank_start  =
@@ -658,6 +649,23 @@ void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state)
 							     crtc_state->vrr.guardband);
 }
 
+void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state)
+{
+	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
+	int guardband;
+
+	if (!intel_vrr_possible(crtc_state))
+		return;
+
+	if (intel_vrr_use_optimized_guardband(crtc_state))
+		guardband = intel_vrr_compute_optimized_guardband(crtc_state);
+	else
+		guardband = crtc_state->vrr.vmin - adjusted_mode->crtc_vdisplay;
+
+	intel_vrr_set_guardband(crtc_state,
+				min(guardband, intel_vrr_max_guardband(crtc_state)));
+}
+
 static u32 trans_vrr_ctl(const struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
diff --git a/drivers/gpu/drm/i915/display/intel_vrr.h b/drivers/gpu/drm/i915/display/intel_vrr.h
index 19c7990be1b2..5fd39969647a 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.h
+++ b/drivers/gpu/drm/i915/display/intel_vrr.h
@@ -24,6 +24,7 @@ void intel_vrr_check_modeset(struct intel_atomic_state *state);
 void intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
 			      struct drm_connector_state *conn_state);
 void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state);
+void intel_vrr_set_guardband(struct intel_crtc_state *crtc_state, int guardband);
 void intel_vrr_set_transcoder_timings(const struct intel_crtc_state *crtc_state);
 void intel_vrr_enable(const struct intel_crtc_state *crtc_state);
 void intel_vrr_send_push(struct intel_dsb *dsb,
-- 
2.34.1

