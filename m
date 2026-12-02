Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028BA606A323
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eGRZf+nT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B70C91122A1;
	Wed,  2 Dec 2026 14:59:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 760CF1122A1;
 Wed,  2 Dec 2026 14:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223547; x=1827759547;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=REcdjoaZC1HVmDAZRUzq0wA/qn6w6d+Fd/vllIHv2OY=;
 b=eGRZf+nTPbjS68ZWSt+msosH4HZXv/1CqfF6CePJLx8TWepCzdCnWh98
 rFWRhXurftXQ1gduUaNhE0EnyH/gtr8rO79hHw3J5gXTQPlDgjZI+OvU9
 KPg0r8JQuK7F+GAx+LYJOryvnDNM9AE1lFLOAm0UMm8qwBMPgtAzXCNjM
 Pogm5qHHkgPW5jjALEppyfBoqMwN3AGUtzd6WiWYOYC2rSHj+c2ZNFrLt
 ybAjLJaiZ9IsOw09C98iYpRyuB3S663SfixcMCIH2NTvBsA4f+zPKs5i/
 SWjDbUQ51t5EDmtMc+EzIcFZd3eJUDUfUXdsQeHH1Sf/VnHp+wvcqLvZW A==;
X-CSE-ConnectionGUID: wntygghzRkyh5Zvn+8N/AA==
X-CSE-MsgGUID: L8BrL2/pQ+2OV10jK8qf7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5157382"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5157382"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:59:06 -0800
X-CSE-ConnectionGUID: xXmlb0EQT/G/HhQjMR/sRA==
X-CSE-MsgGUID: ByVpcTNTSM2XokTvjGcBbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13636189"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:59:05 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 09/11] drm/i915/dsi: add bounds checks to mipi_exec_gpio()
Date: Wed,  2 Dec 2026 16:58:22 +0200
Message-ID: <0ae1f4e8a8e40dc0680e433e38fbdc3358cbd6d9.1796223381.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796223381.git.jani.nikula@intel.com>
References: <cover.1796223381.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the	passed in size to check	for bounds.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index dd06ddcf7fc6..f9c731978313 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -409,12 +409,13 @@ static int mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data, int size)
 	struct intel_connector *connector = intel_dsi->attached_connector;
 	u8 gpio_source = 0, gpio_index = 0, gpio_number;
 	bool value;
-	int payload_size;
+	int payload_size = connector->panel.vbt.dsi.seq_version >= 3 ? 3 : 2;
 	bool native = DISPLAY_VER(display) >= 11;
 
-	if (connector->panel.vbt.dsi.seq_version >= 3) {
-		payload_size = 3;
+	if (size && size < payload_size)
+		return -EINVAL;
 
+	if (connector->panel.vbt.dsi.seq_version >= 3) {
 		gpio_index = data[0];
 		gpio_number = data[1];
 		value = data[2] & BIT(0);
@@ -422,8 +423,6 @@ static int mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data, int size)
 		if (connector->panel.vbt.dsi.seq_version >= 4 && data[2] & BIT(1))
 			native = false;
 	} else {
-		payload_size = 2;
-
 		gpio_number = data[0];
 		value = data[1] & BIT(0);
 
-- 
2.47.3

