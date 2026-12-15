Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8F1606A32C
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 03:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AJIEYv6S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AD9110E7EA;
	Tue, 15 Dec 2026 03:24:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83DFF10EBA0;
 Tue, 15 Dec 2026 03:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797305027; x=1828841027;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=wAjBx22xxHly1hz17gFGfrCLkk0hZoI2MLWyRm/DCDs=;
 b=AJIEYv6SmJ3T0Oudl8ZRCcCDVoM9jJD0nyA0dqNFtsteIGEF3P6FP795
 qr1Des6nuoOqXUnxjBdEQPEksXkm6GNK4LXOJutIfmXOs0QQkSC7V/8WG
 DNz8o57VSvksJBMiNuOXUsLB8ukWjLE3htifXI8+Ih6tLC/+3X8xabKlt
 d01TzCiOU/t49pq233pau+RwrYzogFMzhOvdODdG78P7PB/jzWNThgv/P
 rKYNdbPvarjr/7kf4QDRtW90GhoQnXhlUaOSQkLa5AzrOvKUiFhRBUmtI
 Xn0j67c5VtX2VO27p398iztkubM4iACYyrhbKBI4UuMMjkOI3suFTQ9z+ w==;
X-CSE-ConnectionGUID: ThJaB0ZESaupvD9VM3f8Ow==
X-CSE-MsgGUID: c3+APZyTRmCbF4uyqqJ4aA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6372386"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6372386"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 19:23:45 -0800
X-CSE-ConnectionGUID: bEi0RyDxSJS9XC5HZIOsrA==
X-CSE-MsgGUID: x5qw9/m7T6+HFrtwZgB3Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16935839"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 19:23:43 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v10 11/18] drm/i915/ddi: Rename the port sync transcoders to
 transcoder_mask
Date: Tue, 15 Dec 2026 08:53:14 +0530
Message-Id: <20261215032321.1614255-12-suraj.kandpal@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_ddi_port_sync_transcoders() returns a bitmask of transcoders.
Rename it to intel_ddi_port_sync_transcoder_mask(), and the variables
holding the mask to match.

No functional change.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi.c | 25 ++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
index c1d920b7c502..393a3ed79160 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi.c
@@ -4661,14 +4661,14 @@ static bool crtcs_port_sync_compatible(const struct intel_crtc_state *crtc_state
 }
 
 static u16
-intel_ddi_port_sync_transcoders(struct intel_atomic_state *state,
-				const struct intel_crtc_state *ref_crtc_state,
-				int tile_group_id)
+intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
+				    const struct intel_crtc_state *ref_crtc_state,
+				    int tile_group_id)
 {
 	struct intel_display *display = to_intel_display(ref_crtc_state);
 	struct drm_connector *connector;
 	const struct drm_connector_state *conn_state;
-	u16 transcoders = 0;
+	u16 transcoder_mask = 0;
 	int i;
 
 	/*
@@ -4699,10 +4699,10 @@ intel_ddi_port_sync_transcoders(struct intel_atomic_state *state,
 		if (!crtcs_port_sync_compatible(ref_crtc_state,
 						crtc_state))
 			continue;
-		transcoders |= BIT(crtc_state->cpu_transcoder);
+		transcoder_mask |= BIT(crtc_state->cpu_transcoder);
 	}
 
-	return transcoders;
+	return transcoder_mask;
 }
 
 static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
@@ -4712,7 +4712,7 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
 {
 	struct intel_display *display = to_intel_display(encoder);
 	struct drm_connector *connector = conn_state->connector;
-	u16 port_sync_transcoders = 0;
+	u16 port_sync_transcoder_mask = 0;
 	int ret = 0;
 
 	if (intel_crtc_has_dp_encoder(crtc_state))
@@ -4726,21 +4726,22 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
 		    crtc_state->uapi.crtc->base.id, crtc_state->uapi.crtc->name);
 
 	if (connector->has_tile)
-		port_sync_transcoders = intel_ddi_port_sync_transcoders(state, crtc_state,
-									connector->tile_group->id);
+		port_sync_transcoder_mask =
+			intel_ddi_port_sync_transcoder_mask(state, crtc_state,
+							    connector->tile_group->id);
 
 	/*
 	 * EDP Transcoders cannot be secondaries
 	 * make them the primary always when present
 	 */
-	if (port_sync_transcoders & BIT(TRANSCODER_EDP))
+	if (port_sync_transcoder_mask & BIT(TRANSCODER_EDP))
 		crtc_state->sync_primary_transcoder = TRANSCODER_EDP;
 	else
-		crtc_state->sync_primary_transcoder = ffs(port_sync_transcoders) - 1;
+		crtc_state->sync_primary_transcoder = ffs(port_sync_transcoder_mask) - 1;
 
 	if (crtc_state->sync_primary_transcoder == crtc_state->cpu_transcoder) {
 		crtc_state->sync_primary_transcoder = INVALID_TRANSCODER;
-		crtc_state->sync_secondaries_mask = port_sync_transcoders &
+		crtc_state->sync_secondaries_mask = port_sync_transcoder_mask &
 			~REG_BIT(crtc_state->cpu_transcoder);
 	}
 
-- 
2.34.1

