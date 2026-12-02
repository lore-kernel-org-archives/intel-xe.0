Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2984D606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S+DQfpfd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC84E11229C;
	Wed,  2 Dec 2026 14:58:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3733C112251;
 Wed,  2 Dec 2026 14:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796223513; x=1827759513;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Cl22LAI9B5s+yJeAn4qtcTGKoS96m4K29vWLrDdN39Q=;
 b=S+DQfpfdow4hqXmaoQbUf32hcnB5jIqptbEjgRpHDjO6n3dgU35EJZcJ
 RC3bu6LURIEGYVEc0WfkeXR2VhFHtNCVNzoUCF4mS+Xy683pMf7qUt9BS
 UFVdxk+UXsy7R/5T97IF2PfS5htV7bx9q+QErwfsAqcfG31VBIL6/lg8Z
 R8OBKGnYkHUB5gZM86MQNGKqIiX9fO4ir6eqwaG1Q7wGaImfp8vsGPy0k
 /DfAY/eeP1SDK20Aqs8F0cFfeUTaDfZHGepIgeSwM6kqF1VnSjYjpcJiq
 S7lfRZ4vNtl7u4rh0kCikMKtWiY72HkTM8qN72ekh2Feu3BOzq43NRKNH w==;
X-CSE-ConnectionGUID: zYdD5R6RRpCs968kAS1IlQ==
X-CSE-MsgGUID: 2DXBSvI1RImA6dFCCHh8rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5152111"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5152111"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:33 -0800
X-CSE-ConnectionGUID: njZexuDmRh+j3ArjfbajJQ==
X-CSE-MsgGUID: 1gSEWuIySoOciO92r4G0mQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13927985"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:58:31 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 01/11] drm/i915/dsi: don't modify data pointer in
 mipi_exec_send_packet()
Date: Wed,  2 Dec 2026 16:58:14 +0200
Message-ID: <9dbaa2c3f1d241890b428fb5ff6911095faf9443.1796223381.git.jani.nikula@intel.com>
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
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use local variables payload_data and payload_size for the payload
instead of modifying the passed in data pointer. This will be helpful
for follow-up changes.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dsi_vbt.c | 29 ++++++++++----------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
index fe12041e913c..0efd4625aacb 100644
--- a/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
+++ b/drivers/gpu/drm/i915/display/intel_dsi_vbt.c
@@ -103,17 +103,18 @@ static const u8 *mipi_exec_send_packet(struct intel_dsi *intel_dsi,
 {
 	struct intel_display *display = to_intel_display(&intel_dsi->base);
 	struct mipi_dsi_device *dsi_device;
+	const u8 *payload_data;
+	int payload_size;
 	u8 type, flags, seq_port;
-	u16 len;
 	enum port port;
 	ssize_t ret;
 	bool hs_mode;
 
-	flags = *data++;
-	type = *data++;
+	flags = data[0];
+	type = data[1];
 
-	len = *((u16 *) data);
-	data += 2;
+	payload_size = *((u16 *)&data[2]);
+	payload_data = data + 4;
 
 	seq_port = (flags >> MIPI_PORT_SHIFT) & 3;
 
@@ -139,17 +140,17 @@ static const u8 *mipi_exec_send_packet(struct intel_dsi *intel_dsi,
 
 	drm_dbg_kms(display->drm, "DSI packet: Port %c (seq %u), Flags 0x%02x, VC %u, %s, Type 0x%02x, Length %u, Data %*ph\n",
 		    port_name(port), seq_port, flags, dsi_device->channel,
-		    hs_mode ? "HS" : "LP", type, len, (int)len, data);
+		    hs_mode ? "HS" : "LP", type, payload_size, payload_size, payload_data);
 
 	switch (type) {
 	case MIPI_DSI_GENERIC_SHORT_WRITE_0_PARAM:
 		ret = mipi_dsi_generic_write(dsi_device, NULL, 0);
 		break;
 	case MIPI_DSI_GENERIC_SHORT_WRITE_1_PARAM:
-		ret = mipi_dsi_generic_write(dsi_device, data, 1);
+		ret = mipi_dsi_generic_write(dsi_device, payload_data, 1);
 		break;
 	case MIPI_DSI_GENERIC_SHORT_WRITE_2_PARAM:
-		ret = mipi_dsi_generic_write(dsi_device, data, 2);
+		ret = mipi_dsi_generic_write(dsi_device, payload_data, 2);
 		break;
 	case MIPI_DSI_GENERIC_READ_REQUEST_0_PARAM:
 	case MIPI_DSI_GENERIC_READ_REQUEST_1_PARAM:
@@ -157,19 +158,19 @@ static const u8 *mipi_exec_send_packet(struct intel_dsi *intel_dsi,
 		ret = -EOPNOTSUPP;
 		break;
 	case MIPI_DSI_GENERIC_LONG_WRITE:
-		ret = mipi_dsi_generic_write(dsi_device, data, len);
+		ret = mipi_dsi_generic_write(dsi_device, payload_data, payload_size);
 		break;
 	case MIPI_DSI_DCS_SHORT_WRITE:
-		ret = mipi_dsi_dcs_write_buffer(dsi_device, data, 1);
+		ret = mipi_dsi_dcs_write_buffer(dsi_device, payload_data, 1);
 		break;
 	case MIPI_DSI_DCS_SHORT_WRITE_PARAM:
-		ret = mipi_dsi_dcs_write_buffer(dsi_device, data, 2);
+		ret = mipi_dsi_dcs_write_buffer(dsi_device, payload_data, 2);
 		break;
 	case MIPI_DSI_DCS_READ:
 		ret = -EOPNOTSUPP;
 		break;
 	case MIPI_DSI_DCS_LONG_WRITE:
-		ret = mipi_dsi_dcs_write_buffer(dsi_device, data, len);
+		ret = mipi_dsi_dcs_write_buffer(dsi_device, payload_data, payload_size);
 		break;
 	default:
 		ret = -EINVAL;
@@ -183,9 +184,7 @@ static const u8 *mipi_exec_send_packet(struct intel_dsi *intel_dsi,
 		vlv_dsi_wait_for_fifo_empty(intel_dsi, port);
 
 out:
-	data += len;
-
-	return data;
+	return data + payload_size + 4;
 }
 
 static const u8 *mipi_exec_delay(struct intel_dsi *intel_dsi, const u8 *data)
-- 
2.47.3

