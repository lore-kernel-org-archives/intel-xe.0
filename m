Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45C5606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cuyaj3Au
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E5781128B2;
	Fri, 18 Dec 2026 08:21:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3369F112736;
 Fri, 18 Dec 2026 08:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797582073; x=1829118073;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=mG3vMLDaiYyMKHQIqj8VvNFdoJyhilzI1TfZZIl0KA8=;
 b=Cuyaj3AuHo0+taa/XkYKQiZGz5Ir8Z0Ff+F9buFDQGOEA+8nyqetxova
 TnSWcPp8PYLzmgC0gU8y04P8Bi6/+VxG84A21nQwYIoDZd6oH3M+TxE3d
 FmeelnN/a291cUkp6nDfmrUY3TSfySDhJBrKX1QDWcDa/5F2XVQ0RwQpB
 NZxU1XOYaPKEddGS/VV2DjnkbF42WOHXC229fn9ecuw4PHDAM1MD/kJzf
 ccsLTKm1cSaKutz858Su75KGsh9Gg00iJFpkxK2X+xYjWR8rguG7Xa5Zp
 AhR+AorX/gNPTsk8y33AgTF13xbVN7ykVjYf64ZuhEJB6LBMhcpyZUrB7 A==;
X-CSE-ConnectionGUID: 2yx3dplQTyakD7GiIHYSWg==
X-CSE-MsgGUID: nemx8PQmREiEC9xZOOnxBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6628252"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6628252"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:21:12 -0800
X-CSE-ConnectionGUID: Cp4HnHQUTgiBklRMmNQjIQ==
X-CSE-MsgGUID: 0i8w5DFkQhSIjF8NpiWAlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19567208"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa012.fm.intel.com with ESMTP; 18 Dec 2026 00:21:11 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v11 16/18] drm/i915/pipelock: Equalize the guardband across a
 pipelock group
Date: Fri, 18 Dec 2026 13:50:37 +0530
Message-Id: <20261218082039.3337621-17-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218082039.3337621-1-suraj.kandpal@intel.com>
References: <20261218082039.3337621-1-suraj.kandpal@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pipelock needs the same VRR guardband on all the transcoders in the
group, as the frame sync is sent at the start of the guardband. The
optimized guardband is computed per CRTC though, and can differ
between tiles, for instance when their pipes don't have the same
number of scalers. That would make us give up on syncing the tiles.

Instead, once the group is known, raise the guardband of each tile to
the largest one in its group. The tiles have the same timings, so that
guardband fits all of them. The group is computed before the DP late
config, so the SDP transmission lines, which are relative to the
guardband, are computed from the final value.

Bspec: 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
v2 -> v3:
- Move computing the group before the DP late config to the group commit (Ankit)

v1 -> v2:
- Check hw.enable before using cpu_transcoder (Sashiko)
- Use transcoder_mask and intel_vrr_set_guardband() (Jani)

 drivers/gpu/drm/i915/display/intel_ddi.c      |  2 +-
 drivers/gpu/drm/i915/display/intel_pipelock.c | 27 +++++++++++++++++--
 drivers/gpu/drm/i915/display/intel_pipelock.h |  5 +++-
 3 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index 34108bd4add1..ae038ec14c3d 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -4757,7 +4757,7 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
 	}
 
 	if (HAS_PIPELOCK(display))
-		intel_pipelock_compute_config(crtc_state);
+		intel_pipelock_compute_config(state, crtc_state, port_sync_transcoder_mask);
 
 	if (intel_crtc_has_dp_encoder(crtc_state))
 		return intel_dp_compute_config_late(encoder, crtc_state, conn_state);
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
index 16d2f0d804c4..c4e74d6a6d09 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.c
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
@@ -15,6 +15,7 @@
 #include "intel_dpll_mgr.h"
 #include "intel_hdmi.h"
 #include "intel_pipelock.h"
+#include "intel_vrr.h"
 
 /**
  * DOC: Transcoder Pipelock
@@ -168,7 +169,6 @@ bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
 		crtc_state1->vrr.vmin == crtc_state2->vrr.vmin &&
 		crtc_state1->vrr.vmax == crtc_state2->vrr.vmax &&
 		crtc_state1->vrr.flipline == crtc_state2->vrr.flipline &&
-		crtc_state1->vrr.guardband == crtc_state2->vrr.guardband &&
 		(crtc_state1->infoframes.enable & infoframes_mask) ==
 		(crtc_state2->infoframes.enable & infoframes_mask) &&
 		intel_dpll_compare_hw_state(display, pipelock_dpll_hw_state(crtc_state1),
@@ -182,8 +182,27 @@ bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
 	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
 }
 
-void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
+static int pipelock_group_guardband(struct intel_atomic_state *state, u16 transcoder_mask)
 {
+	const struct intel_crtc_state *crtc_state;
+	struct intel_crtc *crtc;
+	int guardband = 0;
+
+	for_each_new_intel_crtc_in_state(state, crtc, crtc_state) {
+		if (crtc_state->hw.enable &&
+		    transcoder_mask & BIT(crtc_state->cpu_transcoder))
+			guardband = max_t(int, guardband, crtc_state->vrr.guardband);
+	}
+
+	return guardband;
+}
+
+void intel_pipelock_compute_config(struct intel_atomic_state *state,
+				   struct intel_crtc_state *crtc_state,
+				   u16 transcoder_mask)
+{
+	int guardband;
+
 	if (!intel_crtc_in_sync_group(crtc_state))
 		return;
 
@@ -194,6 +213,10 @@ void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
 	 */
 	crtc_state->update_lrr = false;
 
+	guardband = pipelock_group_guardband(state, transcoder_mask);
+	if (guardband != crtc_state->vrr.guardband)
+		intel_vrr_set_guardband(crtc_state, guardband);
+
 	if (crtc_state->sync_primary_transcoder == INVALID_TRANSCODER)
 		return;
 
diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
index 03ab979dc157..9d61953396ff 100644
--- a/drivers/gpu/drm/i915/display/intel_pipelock.h
+++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
@@ -8,6 +8,7 @@
 
 #include <linux/types.h>
 
+struct intel_atomic_state;
 struct intel_connector;
 struct intel_crtc_state;
 
@@ -17,6 +18,8 @@ bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
 bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
 			       const struct intel_crtc_state *crtc_state2);
 bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state);
-void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state);
+void intel_pipelock_compute_config(struct intel_atomic_state *state,
+				   struct intel_crtc_state *crtc_state,
+				   u16 transcoder_mask);
 
 #endif /* __INTEL_PIPELOCK_H__ */
-- 
2.34.1

