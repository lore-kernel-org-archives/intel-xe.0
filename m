Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834EF606A338
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lWexN3W6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44E8110E84E;
	Fri,  4 Dec 2026 14:28:05 +0000 (UTC)
X-Greylist: delayed 427 seconds by postgrey-1.36 at gabe;
 Fri, 04 Dec 2026 14:27:54 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 250B310E364;
 Fri,  4 Dec 2026 14:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796394475; x=1827930475;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=PCupJZEs5Y+hJALnYQgTOz2kP85TJI4W3eoaxUPAWoo=;
 b=lWexN3W67ncIkaSlcu7mDF5sX2GTv48JnezF3ZHSwXoTp+GtKFzsvcuf
 KrjPUxsk7+0hq3N9fqBxlN6xcltkconKw+liN05baNkIu0eLpH6WAVysj
 CZ75xuy++ljyuQtsuWmZUf4GfFAfblBS+2UouxgRGo8yjVLxQ5+CofssK
 dsDkQtr2x7hoayGsWjU5z+SpRP7oZJowGbCAFKL5U4JqAeKML6iZmemCX
 fG0VToxyUMBONYSvAobj95cw549AXOMHl7vJOyWAtopUt3y/faD29o5XH
 QCOAxGxDpQ9m7i2sO/+MG5hQZUMyJWL1zPviRNCeQJo66rw8YPuXpK1M8 g==;
X-CSE-ConnectionGUID: 55VW2hfwSwa25WfMvpWgVA==
X-CSE-MsgGUID: hEO9nngYTBq5vUD9S4yedA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="73889"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="73889"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:20:47 -0800
X-CSE-ConnectionGUID: vUCo+FHwS+CV6Z+kmi/BQQ==
X-CSE-MsgGUID: fhGDe2x3QyinP4AudJoWzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5565223"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa010.jf.intel.com with ESMTP; 04 Dec 2026 06:20:46 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: imre.deak@intel.com,
	Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v2] drm/i915/display: Select AUX path before power-up
Date: Fri,  4 Dec 2026 14:20:43 +0000
Message-ID: <20261204142043.1049728-1-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select TBT/native AUX before requesting power on display version 20+.
Clear it on AUX power-well disable. This patch updates the sequence
according to a recent BSpec change to avoid following error.

 [drm] Timeout waiting for PHY G AUX channel power to be up

The timeout was only occurring during the first AUX power-up, since the
AUX transfer left the TBT_IO bit on, so all subsequent power-ups would see
that bit set.

BSpec: 65247, 68967

v2: Combine AUX selector and power request in one RMW (Imre)

Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 .../i915/display/intel_display_power_well.c   | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_power_well.c b/drivers/gpu/drm/i915/display/intel_display_power_well.c
index cc91eafb30f8..044b819cf1ef 100644
--- a/drivers/gpu/drm/i915/display/intel_display_power_well.c
+++ b/drivers/gpu/drm/i915/display/intel_display_power_well.c
@@ -1941,11 +1941,20 @@ static void xelpdp_aux_power_well_enable(struct intel_display *display,
 					 struct i915_power_well *power_well)
 {
 	enum aux_ch aux_ch = i915_power_well_instance(power_well)->xelpdp.aux_ch;
+	struct intel_digital_port *dig_port = aux_ch_to_digital_port(display, aux_ch);
 	enum phy phy = icl_aux_pw_to_phy(display, power_well);
+	u32 clear_bits = XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
+			 DP_AUX_CH_CTL_SEND_BUSY;
+	u32 set_bits = XELPDP_DP_AUX_CH_CTL_POWER_REQUEST;
 
 	if (icl_aux_pw_is_tc_phy(display, power_well))
-		icl_tc_port_assert_ref_held(display, power_well,
-					    aux_ch_to_digital_port(display, aux_ch));
+		icl_tc_port_assert_ref_held(display, power_well, dig_port);
+
+	if (DISPLAY_VER(display) >= 20) {
+		clear_bits |= DP_AUX_CH_CTL_TBT_IO;
+		if (dig_port && intel_tc_port_in_tbt_alt_mode(dig_port))
+			set_bits |= DP_AUX_CH_CTL_TBT_IO;
+	}
 
 	/*
 	 * This is the same register the AUX engine is driven through, so
@@ -1954,9 +1963,7 @@ static void xelpdp_aux_power_well_enable(struct intel_display *display,
 	 * and trigger the transaction again.
 	 */
 	intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
-		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
-		     DP_AUX_CH_CTL_SEND_BUSY,
-		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST);
+		     clear_bits, set_bits);
 
 	if (HAS_LT_PHY(display)) {
 		if (intel_de_wait_for_set_ms(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
@@ -1980,12 +1987,16 @@ static void xelpdp_aux_power_well_disable(struct intel_display *display,
 {
 	enum aux_ch aux_ch = i915_power_well_instance(power_well)->xelpdp.aux_ch;
 	enum phy phy = icl_aux_pw_to_phy(display, power_well);
+	u32 clear_bits = XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
+			 DP_AUX_CH_CTL_SEND_BUSY;
+	u32 set_bits = 0;
+
+	if (DISPLAY_VER(display) >= 20)
+		clear_bits |= DP_AUX_CH_CTL_TBT_IO;
 
 	/* don't write Send Busy back as 1, see the enable path */
 	intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
-		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
-		     DP_AUX_CH_CTL_SEND_BUSY,
-		     0);
+		     clear_bits, set_bits);
 
 	if (HAS_LT_PHY(display)) {
 		if (intel_de_wait_for_clear_ms(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
-- 
2.43.0

