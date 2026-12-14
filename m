Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E66E606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XHCFwP1h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E09C710F470;
	Mon, 14 Dec 2026 10:02:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAF8310E11B;
 Mon, 14 Dec 2026 10:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242509; x=1828778509;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=wVr2l1HVkDGO3v6DyC29bWxF+MgeCEn0vD2IthKu7hM=;
 b=XHCFwP1hBsMih537Bf1PhO59skx2iblH+NhUeUV3zvGpRRc5allqoBkx
 xcqnKlg9Y0NO7QHYl/FsEz+hglQ56sn7xHV1OFfsV8jPRw1OwJ5ABc/nZ
 8c0qqkjEODkNfROq99IUzjKgBSjww2ISUQtjrRnhS1qCTh9XggRvJkbb6
 N99q4FqS40Oyt8NuV0Jcss0NfS9MsbxrlUZWcYkOdz7FnqaItqDC41LEo
 eDO2uM0WYEkwY9nG6oU3RyH3d5EdHct+TmAajZZY1MNV4i0WEf5SS/goo
 NhAip3QCfsvBrsL71IltpxiMKkYMT25Mu9yguhtV3zN4YMw40rKS3LdS0 Q==;
X-CSE-ConnectionGUID: Zk1QZn8gQ7KzSX5F0JOR1A==
X-CSE-MsgGUID: a1iWip6gTTiChUr5rw6SoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275720"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275720"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:45 -0800
X-CSE-ConnectionGUID: ckVG+OVyTF+eBvvPoqDgIg==
X-CSE-MsgGUID: WtY8H5oJQA2be4oI+pJ3Xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193748"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:44 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 16/16] drm/i915/dp: Add a debugfs knob to disable the MSA
 placement WA
Date: Mon, 14 Dec 2026 15:08:27 +0530
Message-ID: <20261214093829.2227331-17-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 1a9a4dec0e95..7c51b1d24cad 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1868,7 +1868,8 @@ static bool intel_dp_msa_wa_needed(struct intel_dp *intel_dp, bool is_mst,
 {
 	struct intel_display *display = to_intel_display(intel_dp);
 
-	if (!intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
+	if (!intel_dp->msa_wa_enable ||
+	    !intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
 		return false;
 
 	/*
@@ -8152,6 +8153,7 @@ intel_dp_init_connector(struct intel_digital_port *dig_port,
 		return false;
 
 	intel_dp->reset_link_params = true;
+	intel_dp->msa_wa_enable = true;
 
 	/* Preserve the current hw state. */
 	intel_dp->DP = intel_de_read(display, intel_dp->output_reg);
-- 
2.50.1

