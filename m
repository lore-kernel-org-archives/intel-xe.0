Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937CF606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 09:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndBPeZY7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42C561120AA;
	Wed,  9 Dec 2026 09:07:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E9C8112087;
 Wed,  9 Dec 2026 09:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796807220; x=1828343220;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6LSq0CZ5xwdzORme3L+SCZEwW4M8KnuHB1WYaLHWXT4=;
 b=ndBPeZY7yayuiYyOO2O+X2M14FaZB7ENIGB6QO3rYWzCTRCaurUKxXjq
 54N2gkeFjZlzFXJMIlB8ONU/dm0b9tgD4fwO8Sr2r1HjFFbJk4GSgOZe2
 PdNOQs2qoNTD3fRGkXQZTooVOo6GzmQCeo8OxdJOYRCZGYVIn/fWHPBc+
 tGDLLcZJXtCMQHnc6jJHEktG5TAx9LP9B3ikG9gPQV/u2mdbBG2gOkM94
 P3Y1zHVSXZZmmu2Aoge9wSN222Mr8BWDVpdLgxFmbgKjysf6BVx3GCmoM
 cw6ULTXG4xQSJdXjp8501MHbHgewS+cRZamHrVvaRIIJJWqSPbgzfCu+Q Q==;
X-CSE-ConnectionGUID: J1/6aZPsRt6P7Yh6WxNRnQ==
X-CSE-MsgGUID: Jw1L1lL2Rx+oYmtxvWxIWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5793498"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5793498"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:07:00 -0800
X-CSE-ConnectionGUID: Vd0s9j+7Q0Ke1H2jF/I/YQ==
X-CSE-MsgGUID: KPOIRRiXSmCr/q8326wHag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15626972"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa006.fm.intel.com with ESMTP; 09 Dec 2026 01:06:58 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v5 05/17] drm/i915/ddi: Don't hold the DP link in idle with
 pipelock
Date: Wed,  9 Dec 2026 14:36:33 +0530
Message-Id: <20261209090645.3316236-6-suraj.kandpal@intel.com>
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

Port sync needs all the links in the group kept in the idle pattern
until every port is trained, and then switched to normal together.
Pipelock has no such requirement, each port can go to normal as soon
as it's trained. Limit the idle hold to port sync.

Bspec: 73521
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index 7e813b09391c..f0412d5cbc83 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -2662,6 +2662,13 @@ static void mtl_port_buf_ctl_io_selection(struct intel_encoder *encoder)
 		     XELPDP_PORT_BUF_IO_SELECT_TBT, val);
 }
 
+static bool port_sync_hold_link_idle(const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+
+	return !HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
+}
+
 static void mtl_ddi_pre_enable_dp(struct intel_atomic_state *state,
 				  struct intel_encoder *encoder,
 				  const struct intel_crtc_state *crtc_state,
@@ -2759,7 +2766,7 @@ static void mtl_ddi_pre_enable_dp(struct intel_atomic_state *state,
 	intel_dp_start_link_train(state, intel_dp, crtc_state);
 
 	/* 6.n Set DP_TP_CTL link training to Normal */
-	if (!intel_crtc_in_sync_group(crtc_state))
+	if (!port_sync_hold_link_idle(crtc_state))
 		intel_dp_stop_link_train(intel_dp, crtc_state);
 
 	/* 6.o Configure and enable FEC if needed */
@@ -2909,7 +2916,7 @@ static void tgl_ddi_pre_enable_dp(struct intel_atomic_state *state,
 	intel_dp_start_link_train(state, intel_dp, crtc_state);
 
 	/* 7.k Set DP_TP_CTL link training to Normal */
-	if (!intel_crtc_in_sync_group(crtc_state))
+	if (!port_sync_hold_link_idle(crtc_state))
 		intel_dp_stop_link_train(intel_dp, crtc_state);
 
 	/* 7.l Configure and enable FEC if needed */
@@ -2982,7 +2989,7 @@ static void hsw_ddi_pre_enable_dp(struct intel_atomic_state *state,
 	intel_dp_sink_set_fec_ready(intel_dp, crtc_state, true);
 	intel_dp_start_link_train(state, intel_dp, crtc_state);
 	if ((port != PORT_A || DISPLAY_VER(display) >= 9) &&
-	    !intel_crtc_in_sync_group(crtc_state))
+	    !port_sync_hold_link_idle(crtc_state))
 		intel_dp_stop_link_train(intel_dp, crtc_state);
 
 	intel_ddi_enable_fec(encoder, crtc_state);
@@ -3374,7 +3381,8 @@ static void trans_port_sync_stop_link_train(struct intel_atomic_state *state,
 	struct drm_connector *conn;
 	int i;
 
-	if (!crtc_state->sync_secondaries_mask)
+	if (!port_sync_hold_link_idle(crtc_state) ||
+	    !intel_crtc_is_sync_primary(crtc_state))
 		return;
 
 	for_each_new_connector_in_state(&state->base, conn, conn_state, i) {
-- 
2.34.1

