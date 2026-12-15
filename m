Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02BF606A32C
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uzy7pbsH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9286B10E8E3;
	Tue, 15 Dec 2026 03:24:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E99C10ED03;
 Tue, 15 Dec 2026 03:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305036; x=1828841036;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+5cOsyw8bkZ4tAg+oirPIdA8Q4kxZcY72pp/GLsP1Lo=;
 b=Uzy7pbsHjShDF6gqfMPkpP75HFRdxA6NIeWitmUMDcfy0gdzyq1Goq+l
 dlgk/dBDxG6VV3NbO7/fN/4vhvFPc9QbaPQ9lG5Ba+if9PtOOGUEp0w43
 /wS96ohDfiwN21sHtLisdn10MiOulnB3XH4cGdFcPjH/oqoCvS2L7KdhJ
 EVhCGOsXIxGzSrpZovi1x+dWWVeUbuNNK5dYNDf6UpbPlEqfB/v+sd9T0
 ydzTdU3NiYiVa5j3nQ/fyj8D7PuqbN13AIvy8IlC8/H5KkI/rFMWdHO6I
 K1f5cK0wmUCGyNmpnU4OY9O6x6clloZIhLXZrmnC2wKUZyA5h5YaQR7H0 A==;
X-CSE-ConnectionGUID: SrHPpjdIQXCINmxyE/dgxw==
X-CSE-MsgGUID: VUsSNVczScO5XapkdgD6gQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6372396"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6372396"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:23:56 -0800
X-CSE-ConnectionGUID: ZnM4jUeGSMmeTjFlHe5+DQ==
X-CSE-MsgGUID: JsHgea92RL+KuD8leBFuSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16935863"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 19:23:50 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v10 15/18] drm/i915/vrr: Split out setting the guardband
Date: Tue, 15 Dec 2026 08:53:18 +0530
Message-Id: <20261215032321.1614255-16-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215032321.1614255-1-suraj.kandpal@intel.com>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

