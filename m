Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB4E606A32E
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n7mtAD5O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 519F6112882;
	Fri, 18 Dec 2026 08:21:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39FD3112736;
 Fri, 18 Dec 2026 08:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797582066; x=1829118066;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=fZH+ykN+DBE9X9uHEDtWPX1AcEMaBR1j3FZMJ76AFJ0=;
 b=n7mtAD5OGc2Rpip0yWBRlgDliKuXSVTt8OtvRefP9RTfxNrkG43qWWdR
 eVFDBB5J5/WbZlCr6kmKfd48+z5fGh3Nf/yacx5HXqMmOuZKSs297E7Pq
 OX+GMTSlfwgbGg/xy7OyvW5ud0I2QCz+HgRlxj7Xn83dlRrWALNyAZcw5
 QYdAuG5VlYoi7sOwNWoWHCoTk7TIYaGMUlt9QHYP+Usel7HyuJ3cyoSE5
 U5aOV7WcIVDGe8Ku0cFeiec/ygweLUvjqy1FkGVox45ubT7JYFG9MNCO7
 xhaMZlg+O9gbZp82byRlXYl/3DxUkDO0PWC4WqpFonF7f/fS2u4eSRVJY g==;
X-CSE-ConnectionGUID: vayg8r2WSAe+WX6iZOCRSw==
X-CSE-MsgGUID: Hobsag01SU2Iz6j8zDqyoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6628242"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6628242"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:21:05 -0800
X-CSE-ConnectionGUID: c/A+xWpqRaGNuyhBmO+Sww==
X-CSE-MsgGUID: 8i9DIQTeTiqaDRMwcsZ2Uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19567176"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa012.fm.intel.com with ESMTP; 18 Dec 2026 00:21:04 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v11 12/18] drm/i915/pipelock: Turn PSR,
 panel replay and LOBF off on pipelocked CRTCs
Date: Fri, 18 Dec 2026 13:50:33 +0530
Message-Id: <20261218082039.3337621-13-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218082039.3337621-1-suraj.kandpal@intel.com>
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PSR, panel replay and LOBF can't be used on a pipelocked transcoder.
Whether a CRTC is in a pipelock group is only known in the late
config, so turn them off in their late config when it is.

Bspec: 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
v9 -> v10:
- Drop the VSC SDP recompute and the sink panel replay change, they aren't specific to pipelock (Ankit)

v8 -> v9:
- New patch, split out of "Compute pipelock groups for DP tiled displays" (Ankit)

 drivers/gpu/drm/i915/display/intel_alpm.c     |  2 ++
 drivers/gpu/drm/i915/display/intel_pipelock.c |  8 ++++++++
 drivers/gpu/drm/i915/display/intel_pipelock.h |  2 ++
 drivers/gpu/drm/i915/display/intel_psr.c      | 11 +++++++++++
 4 files changed, 23 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index 897b24c7fafd..01a8e52f9bb0 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -14,6 +14,7 @@
 #include "intel_display_utils.h"
 #include "intel_dp.h"
 #include "intel_dp_aux.h"
+#include "intel_pipelock.h"
 #include "intel_psr.h"
 #include "intel_psr_regs.h"
 #include "intel_vrr.h"
@@ -293,6 +294,7 @@ void intel_alpm_lobf_compute_config_late(struct intel_dp *intel_dp,
 		return;
 
 	if (crtc_state->has_psr ||
+	    intel_pipelock_enabled(crtc_state) ||
 	    !intel_vrr_is_fixed_rr(crtc_state) ||
 	    !intel_alpm_lobf_is_window1_sufficient(crtc_state)) {
 		crtc_state->has_lobf = false;
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
index c99c44c9194f..097c21bd6400 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.c
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
@@ -3,6 +3,7 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_types.h"
 #include "intel_pipelock.h"
@@ -67,3 +68,10 @@ bool intel_pipelock_connector_possible(const struct intel_connector *connector)
 		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
 		!connector->mst.dp;
 }
+
+bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+
+	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
+}
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
index b08b10f8da34..ac930dac1bde 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.h
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
@@ -9,7 +9,9 @@
 #include <linux/types.h>
 
 struct intel_connector;
+struct intel_crtc_state;
 
 bool intel_pipelock_connector_possible(const struct intel_connector *connector);
+bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state);
 
 #endif /* __INTEL_PIPELOCK_H__ */
diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 6c68d63a2c55..dd660cee387a 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -51,6 +51,7 @@
 #include "intel_dsb.h"
 #include "intel_frontbuffer.h"
 #include "intel_hdmi.h"
+#include "intel_pipelock.h"
 #include "intel_psr.h"
 #include "intel_psr_regs.h"
 #include "intel_quirks.h"
@@ -4727,6 +4728,16 @@ void intel_psr_compute_config_late(struct intel_dp *intel_dp,
 	int vblank = intel_crtc_vblank_length(crtc_state);
 	int wake_lines;
 
+	if (intel_pipelock_enabled(crtc_state) &&
+	    (crtc_state->has_psr || crtc_state->has_panel_replay)) {
+		drm_dbg_kms(display->drm, "PSR condition failed: Tiled display with pipelock\n");
+		crtc_state->has_psr = false;
+		crtc_state->has_panel_replay = false;
+		crtc_state->has_sel_update = false;
+		crtc_state->enable_psr2_su_region_et = false;
+		crtc_state->enable_psr2_sel_fetch = false;
+	}
+
 	if (intel_psr_needs_alpm_aux_less(intel_dp, crtc_state))
 		wake_lines = crtc_state->alpm_state.aux_less_wake_lines;
 	else if (intel_psr_needs_alpm(intel_dp, crtc_state))
-- 
2.34.1

