Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F1F606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hsPQB65Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B9BD1122A0;
	Wed,  2 Dec 2026 14:59:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71BB010E5B9;
 Wed,  2 Dec 2026 14:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223533; x=1827759533;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pWeoYJ/V3mDhhggUqZjrsqg+9NLv0tsrqpdFEgcij10=;
 b=hsPQB65YPThyhXLTOLlsJxbJzQOuzTlkBH0V/8fRE2hJrkl/VIGlnYCd
 Vj5ECtBZOC4eHpa8qIE7VWJ3hwAzagsdXtod2ZmJczNVdQDvm50hmGi+l
 c5dtjv1oLA1FPDGmX2WHygL8rw6207BjxlBFQhcRW898gs5eV+IKQqNAl
 j87W0oOLwLgTDcQqyBZ+dTfotxBJoaxmexbHrpUAEnQCKQFL97U94bhGF
 KND0TRmeSRJKjMWuzOnNMSV+aGYJq3uTUIv6Zt8BW/ay5Jx7MLJt9ODvA
 9z4wRNhEe7cCtWYWThD6M4KK0/T1q2+AjrwC3iEpwWenMQE08r5i3ai6l w==;
X-CSE-ConnectionGUID: IEtIJD9tQ9igxP94IRxpKQ==
X-CSE-MsgGUID: IlrOLdvpR16ZCg94KtUFRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5155743"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5155743"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:53 -0800
X-CSE-ConnectionGUID: MmP/INAVRFCTclBnnJMeEQ==
X-CSE-MsgGUID: ACtDPyAYRN2Wk9syT59WTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13500868"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:53 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 06/11] drm/i915/dsi: pass operation size to exec hooks
Date: Wed,  2 Dec 2026 16:58:19 +0200
Message-ID: <82ee2c1a197614c9c2dbf11c65b409dbb2046fa9.1796223381.git.jani.nikula@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pass operation size to element execution hooks for sequence version 3
and later. The size will be 0 for earlier sequence versions.

This will allow consistency checks.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index cfe9e79fa6ec..84dbe1d35f49 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -98,7 +98,7 @@ static enum port intel_dsi_seq_port_to_port(struct intel_dsi *intel_dsi,
 	return PORT_A;
 }
 
-static int mipi_exec_send_packet(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_send_packet(struct intel_dsi *intel_dsi, const u8 *data, int size)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	struct mipi_dsi_device *dsi_device;
@@ -186,7 +186,7 @@ static int mipi_exec_send_packet(struct intel_dsi *intel_dsi, const u8 *data)
 	return payload_size + 4;
 }
 
-static int mipi_exec_delay(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_delay(struct intel_dsi *intel_dsi, const u8 *data, int size)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	u32 delay = *((const u32 *) data);
@@ -391,7 +391,7 @@ static void icl_native_gpio_set_value(struct intel_display *display,
 	}
 }
 
-static int mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data, int size)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	struct intel_connector *connector = intel_dsi->attached_connector;
@@ -485,7 +485,7 @@ static inline void i2c_acpi_find_adapter(struct intel_dsi *intel_dsi,
 }
 #endif
 
-static int mipi_exec_i2c(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_i2c(struct intel_dsi *intel_dsi, const u8 *data, int size)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	struct i2c_adapter *adapter;
@@ -536,7 +536,7 @@ static int mipi_exec_i2c(struct intel_dsi *intel_dsi, const u8 *data)
 	return payload_size + 7;
 }
 
-static int mipi_exec_spi(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_spi(struct intel_dsi *intel_dsi, const u8 *data, int size)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	int payload_size = data[5];
@@ -546,7 +546,7 @@ static int mipi_exec_spi(struct intel_dsi *intel_dsi, const u8 *data)
 	return payload_size + 6;
 }
 
-static int mipi_exec_pmic(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_pmic(struct intel_dsi *intel_dsi, const u8 *data, int size)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 #ifdef CONFIG_PMIC_OPREGION
@@ -573,7 +573,7 @@ static int mipi_exec_pmic(struct intel_dsi *intel_dsi, const u8 *data)
 	return 15;
 }
 
-typedef int (*fn_mipi_elem_exec)(struct intel_dsi *intel_dsi, const u8 *data);
+typedef int (*fn_mipi_elem_exec)(struct intel_dsi *intel_dsi, const u8 *data, int size);
 
 static const fn_mipi_elem_exec exec_elem[] = {
 	[MIPI_SEQ_ELEM_SEND_PKT] = mipi_exec_send_packet,
@@ -643,7 +643,7 @@ static void intel_dsi_vbt_exec(struct intel_dsi *intel_dsi,
 
 	while (*data != MIPI_SEQ_ELEM_END) {
 		u8 operation_byte = *data++;
-		u8 operation_size = 0;
+		int operation_size = 0;
 		int ret;
 
 		/* Size of Operation. */
@@ -670,7 +670,7 @@ static void intel_dsi_vbt_exec(struct intel_dsi *intel_dsi,
 			continue;
 		}
 
-		ret = mipi_elem_exec(intel_dsi, data);
+		ret = mipi_elem_exec(intel_dsi, data, operation_size);
 		if (ret < 0) {
 			if (!operation_size) {
 				/* No size, can't continue without parse result. */
-- 
2.47.3

