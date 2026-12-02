Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F68606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qife4wRX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 444AF112290;
	Wed,  2 Dec 2026 14:58:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B544B11228E;
 Wed,  2 Dec 2026 14:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223521; x=1827759521;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=fSI1nVbsSaMxX5Ecp3DRCg9GH2KH2ck6a8dB4rqh2wg=;
 b=Qife4wRXOZwD3HKHqsYwfx4EWFk2Cq5UVGYG+qFKpjKrn4Y6p/o4HzZ3
 55vvFLiB5FVx9im0u/7RnUJneLKnsP4EDdyhIFfDX5AIugxenq+eQDnOS
 wOWd+w6K5BuKVkSYbf9KjUIozUm8ZayvgAMNXmIZYEknCPRiE2te59IGG
 otcHKCt4lAVrXjtHh7vLzvJKQhLeGkvIu5+GTC6/MmKelK4dVbfjnj9zR
 XRfco5W+VcQKbWpcqkYNiBw+xTHry73/cG9y4F+2I4SOFCs601KT82SiI
 rUWSUd6VlIT43RpS+k3xUXU5C9W39UL9Xg2oVJKvmtr+wfx57C2eDSNcs g==;
X-CSE-ConnectionGUID: 2xqH+lYrTA2n2h52Al+u8A==
X-CSE-MsgGUID: 6V0VLe65QbyIspCxKj0PgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5152132"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5152132"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:41 -0800
X-CSE-ConnectionGUID: vpCO+PgsTdC5TRiO8V3fKg==
X-CSE-MsgGUID: DhCAUE0qR4uQLjSZjQuOkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13928016"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:39 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 03/11] drm/i915/dsi: return parsed length from mipi_exec_*
Date: Wed,  2 Dec 2026 16:58:16 +0200
Message-ID: <7697efa35326f2895b2e0355aac7ad7dbfdb0b6e.1796223381.git.jani.nikula@intel.com>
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

Keep the data pointer modification in the caller side based on the
parsed length.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 39 ++++++++++----------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index 2f22f700f91c..e3c40391df29 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -98,8 +98,7 @@ static enum port intel_dsi_seq_port_to_port(struct intel_dsi *intel_dsi,
 	return PORT_A;
 }
 
-static const u8 *mipi_exec_send_packet(struct intel_dsi *intel_dsi,
-				       const u8 *data)
+static int mipi_exec_send_packet(struct intel_dsi *intel_dsi, const u8 *data)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	struct mipi_dsi_device *dsi_device;
@@ -184,10 +183,10 @@ static const u8 *mipi_exec_send_packet(struct intel_dsi *intel_dsi,
 		vlv_dsi_wait_for_fifo_empty(intel_dsi, port);
 
 out:
-	return data + payload_size + 4;
+	return payload_size + 4;
 }
 
-static const u8 *mipi_exec_delay(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_delay(struct intel_dsi *intel_dsi, const u8 *data)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	u32 delay = *((const u32 *) data);
@@ -195,9 +194,8 @@ static const u8 *mipi_exec_delay(struct intel_dsi *intel_dsi, const u8 *data)
 	drm_dbg_kms(display->drm, "%d usecs\n", delay);
 
 	usleep_range(delay, delay + 10);
-	data += 4;
 
-	return data;
+	return 4;
 }
 
 static void soc_gpio_set_value(struct intel_connector *connector, u8 gpio_index,
@@ -393,7 +391,7 @@ static void icl_native_gpio_set_value(struct intel_display *display,
 	}
 }
 
-static const u8 *mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	struct intel_connector *connector = intel_dsi->attached_connector;
@@ -433,7 +431,7 @@ static const u8 *mipi_exec_gpio(struct intel_dsi *intel_dsi, const u8 *data)
 	else if (display->platform.cherryview)
 		chv_gpio_set_value(connector, gpio_source, gpio_number, value);
 
-	return data + payload_size;
+	return payload_size;
 }
 
 #ifdef CONFIG_ACPI
@@ -487,7 +485,7 @@ static inline void i2c_acpi_find_adapter(struct intel_dsi *intel_dsi,
 }
 #endif
 
-static const u8 *mipi_exec_i2c(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_i2c(struct intel_dsi *intel_dsi, const u8 *data)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	struct i2c_adapter *adapter;
@@ -535,19 +533,20 @@ static const u8 *mipi_exec_i2c(struct intel_dsi *intel_dsi, const u8 *data)
 err_alloc:
 	i2c_put_adapter(adapter);
 err_bus:
-	return data + payload_size + 7;
+	return payload_size + 7;
 }
 
-static const u8 *mipi_exec_spi(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_spi(struct intel_dsi *intel_dsi, const u8 *data)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
+	int payload_size = data[5];
 
 	drm_dbg_kms(display->drm, "Skipping SPI element execution\n");
 
-	return data + *(data + 5) + 6;
+	return payload_size + 6;
 }
 
-static const u8 *mipi_exec_pmic(struct intel_dsi *intel_dsi, const u8 *data)
+static int mipi_exec_pmic(struct intel_dsi *intel_dsi, const u8 *data)
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 #ifdef CONFIG_PMIC_OPREGION
@@ -571,11 +570,11 @@ static const u8 *mipi_exec_pmic(struct intel_dsi *intel_dsi, const u8 *data)
 		"Your hardware requires CONFIG_PMIC_OPREGION and it is not set\n");
 #endif
 
-	return data + 15;
+	return 15;
 }
 
-typedef const u8 * (*fn_mipi_elem_exec)(struct intel_dsi *intel_dsi,
-					const u8 *data);
+typedef int (*fn_mipi_elem_exec)(struct intel_dsi *intel_dsi, const u8 *data);
+
 static const fn_mipi_elem_exec exec_elem[] = {
 	[MIPI_SEQ_ELEM_SEND_PKT] = mipi_exec_send_packet,
 	[MIPI_SEQ_ELEM_DELAY] = mipi_exec_delay,
@@ -656,16 +655,18 @@ static void intel_dsi_vbt_exec(struct intel_dsi *intel_dsi,
 			operation_size = *data++;
 
 		if (mipi_elem_exec) {
-			const u8 *next = data + operation_size;
+			int ret;
 
-			data = mipi_elem_exec(intel_dsi, data);
+			ret = mipi_elem_exec(intel_dsi, data);
 
 			/* Consistency check if we have size. */
-			if (operation_size && data != next) {
+			if (operation_size && ret != operation_size) {
 				drm_err(display->drm,
 					"Inconsistent operation size\n");
 				return;
 			}
+
+			data += ret;
 		} else if (operation_size) {
 			/* We have size, skip. */
 			drm_dbg_kms(display->drm,
-- 
2.47.3

