Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D53606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S+LDqSLa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE9E6112251;
	Wed,  2 Dec 2026 14:58:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E7D3112293;
 Wed,  2 Dec 2026 14:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223517; x=1827759517;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sOQmqu7+W0vAjq/aWUsQFFoUdmZdl3LZfbWptVYEVdg=;
 b=S+LDqSLahk2jc9eZa+veNZ8wwR9IFzTSuE7FJ7JufchJIYuhoDeQcu2P
 +oiD2ML8LROCgvolSeu06uY3wR93MdseMeehZ+5R2NZe+pAE6CuwlI2dR
 dTnIhKtgmP/I/tYeH9AkI6cM8qsIwbS5LIrQQ3X4M6xoc5LnlIE9pg1Q8
 JfGdGKyP0lugbIeHAMPSGmYsbGs5xnv6F/ZLQZhj4VQ+sktFc+SPJpI/H
 5PrJ6DS4V/UD3RBEQ1Oatns06hY7SRHjOD1oxvIildQOz3j1QO+SOfDke
 W8ghOoutqAt5f3P9O7ZKxmnSr0jF7ZFYCPCr8wPoDu8nxEFghHVi+tS6r w==;
X-CSE-ConnectionGUID: wZUu3m0DQOeDpMcSIYYQOg==
X-CSE-MsgGUID: H+tmA/PBTIKT526s1NmJmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5152117"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5152117"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:37 -0800
X-CSE-ConnectionGUID: QpI9eLOxSOy5Gr9oJuRZ5A==
X-CSE-MsgGUID: HdMBXzE1RcOfufQTWjGJhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13928005"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:35 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 02/11] drm/i915/dsi: use payload_size name in mipi_exec_gpio()
Date: Wed,  2 Dec 2026 16:58:15 +0200
Message-ID: <2b81b0941e7788a9060c2f8e94c37b5677332ad4.1796223381.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unify the naming a bit across exec hooks.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index 0efd4625aacb..2f22f700f91c 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -399,11 +399,11 @@ static const u8 *mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data)
 	struct intel_connector *connector = intel_dsi->attached_connector;
 	u8 gpio_source = 0, gpio_index = 0, gpio_number;
 	bool value;
-	int size;
+	int payload_size;
 	bool native = DISPLAY_VER(display) >= 11;
 
 	if (connector->panel.vbt.dsi.seq_version >= 3) {
-		size = 3;
+		payload_size = 3;
 
 		gpio_index = data[0];
 		gpio_number = data[1];
@@ -412,7 +412,7 @@ static const u8 *mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data)
 		if (connector->panel.vbt.dsi.seq_version >= 4 && data[2] & BIT(1))
 			native = false;
 	} else {
-		size = 2;
+		payload_size = 2;
 
 		gpio_number = data[0];
 		value = data[1] & BIT(0);
@@ -433,7 +433,7 @@ static const u8 *mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data)
 	else if (display->platform.cherryview)
 		chv_gpio_set_value(connector, gpio_source, gpio_number, value);
 
-	return data + size;
+	return data + payload_size;
 }
 
 #ifdef CONFIG_ACPI
-- 
2.47.3

