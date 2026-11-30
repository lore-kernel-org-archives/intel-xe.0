Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263E4606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LO62oUs3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1C6E10E86E;
	Mon, 30 Nov 2026 04:56:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 236E310E6AF;
 Mon, 30 Nov 2026 04:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014582; x=1827550582;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=rFFmwCem9qysT5E4xDPJuhyYDqzNxzLVoy4gwPci3j4=;
 b=LO62oUs3edzw49DiV/wVL1C+BIIccalLPS9RoCffT14qVOpEK9chwfDk
 QG6Az5R9kJnibJWzn5GvsGZgLL5HweboSzgeGpw7JfJc+P6JOa6vARp7m
 3StjfVS53UJITqbxJ0rbPi1jwqbAD0KLYcfxXQSNrgyBYXbHuHzH93piu
 PFcETNSZThmEeBpDXcMWaJCTnZkRIzN1LXiqOcH4d+c30SkoJrpOvcxbQ
 fAXqsL8DrClAS73tFyGjzi7tUMCavHrwgqvaYQJ3EQr+Kum+oOOwjLx0A
 HJbdQse9kqCmWsB02nnVSuln2ADnA5CCxj0RH82PIQDR6NXKDScHCnghO w==;
X-CSE-ConnectionGUID: KQCnv3rlTyOjftKeqrHBkA==
X-CSE-MsgGUID: Cu38XSVTR+arBrSNbtmkiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829629"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829629"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:19 -0800
X-CSE-ConnectionGUID: pPt1hbqnQ5GTbifLTB5e/w==
X-CSE-MsgGUID: jLuTvDJpR5Wrt6HNqLZC/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839571"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:18 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 14/14] drm/i915/dp: Add a debugfs knob to disable the MSA
 placement WA
Date: Mon, 30 Nov 2026 10:02:47 +0530
Message-ID: <20261130043253.2165877-15-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a per-connector "intel_msa_wa_enable" debugfs file, set by default, to
allow disabling Wa_14027342164 at runtime. This makes it possible to
reproduce the issue the WA addresses, to verify the WA, and to debug in
case a sink does not tolerate it.

The WA is evaluated during the link configuration and mode validation, so
the new setting takes effect on the next modeset of the connector.

The file is created only for non-MST DP connectors, since the WA doesn't
apply to eDP or MST.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_debugfs.c | 5 +++++
 drivers/gpu/drm/i915/display/intel_display_types.h   | 3 +++
 drivers/gpu/drm/i915/display/intel_dp.c              | 4 +++-
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
index 3289535650aa..70950ce8d6cf 100644
--- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
+++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
@@ -1356,6 +1356,11 @@ void intel_connector_debugfs_add(struct intel_connector *connector)
 				    connector, &i915_joiner_fops);
 	}
 
+	if (connector_type == DRM_MODE_CONNECTOR_DisplayPort && !connector->mst.dp) {
+		debugfs_create_bool("intel_msa_wa_enable", 0644, root,
+				    &intel_attached_dp(connector)->msa_wa_enable);
+	}
+
 	if (connector_type == DRM_MODE_CONNECTOR_DSI ||
 	    connector_type == DRM_MODE_CONNECTOR_eDP ||
 	    connector_type == DRM_MODE_CONNECTOR_DisplayPort ||
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index d1d775314d6d..c81600765d68 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -1970,6 +1970,9 @@ struct intel_dp {
 	bool force_dsc_fractional_bpp_en;
 	int force_dsc_bpc;
 
+	/* Wa_14027342164 (MSA placement) enabled, can be cleared for testing */
+	bool msa_wa_enable;
+
 	bool hobl_failed;
 	bool hobl_active;
 
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 0bd08087a9c4..83d7aceacbc3 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1837,7 +1837,8 @@ static bool intel_dp_msa_wa_needed(struct intel_dp *intel_dp, bool is_mst,
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 
-	if (!intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
+	if (!intel_dp->msa_wa_enable ||
+	    !intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
 		return false;
 
 	/*
@@ -8084,6 +8085,7 @@ intel_dp_init_connector(struct intel_digital_port *dig_port,
 		return false;
 
 	intel_dp->reset_link_params = true;
+	intel_dp->msa_wa_enable = true;
 
 	/* Preserve the current hw state. */
 	intel_dp->DP = intel_de_read(display, intel_dp->output_reg);
-- 
2.50.1

