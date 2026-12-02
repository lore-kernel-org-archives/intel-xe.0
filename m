Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF8D606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L2vIxy0R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D22610E92B;
	Wed,  2 Dec 2026 11:50:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D43AA10E4C0;
 Wed,  2 Dec 2026 11:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796212218; x=1827748218;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=v8XIhywTApdG129VV1kszMUAEwGzArhHB99Jt3jdAM4=;
 b=L2vIxy0RDLsaBk6liqFSQiwnZlhdFKcTAIkpW1uNBiWR3DwRJMDO0NfF
 /pfDc+3yttqswAe+4elO4+jDZ8c4Y4MHkOoDm0lZG/nDIIrpa4CCBWmMN
 Rug1lmB8lUpeeI4XMLcE3UbNhnDPrbOVhC00lBr19jCCRqHqMutnVau57
 p6YFLMEqsHOEjSJ4ts1k0tlZcvmauhfBdYFVvRO3ovAvrLyNvb5nNZj+7
 xqjcL/TbzPnJNVFn/w17aYN3OU5YueXy3dkcxpEmKG6LvF0KdtAjAhRVc
 nHyO/vH8wx7XVe3hxHUBRbeqfbhQPey0NlWautVFxNA55hF2LeRkklbv+ g==;
X-CSE-ConnectionGUID: CUfzouB+S3W426x6OMzObA==
X-CSE-MsgGUID: gKWoIuXpQ0KStWcLXnk+Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4988488"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4988488"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:49:35 -0800
X-CSE-ConnectionGUID: zXzZJJAsT965bW+5ju6S1A==
X-CSE-MsgGUID: zmQBKP/PRDOE2u4Weglw7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15476496"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa013.fm.intel.com with ESMTP; 02 Dec 2026 03:49:34 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: imre.deak@intel.com,
	Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH] drm/i915/display: Select AUX path before power-up
Date: Wed,  2 Dec 2026 11:49:32 +0000
Message-ID: <20261202114932.3985646-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select the AUX I/O path before requesting power on LT PHY platforms, and
clear the selection on disable.

BSpec: 68967
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 .../drm/i915/display/intel_display_power_well.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_power_well.c b/drivers/gpu/drm/i915/display/intel_display_power_well.c
index cc91eafb30f8..71ccf14ad67e 100644
--- a/drivers/gpu/drm/i915/display/intel_display_power_well.c
+++ b/drivers/gpu/drm/i915/display/intel_display_power_well.c
@@ -1941,18 +1941,25 @@ static void xelpdp_aux_power_well_enable(struct intel_display *display,
 					 struct i915_power_well *power_well)
 {
 	enum aux_ch aux_ch = i915_power_well_instance(power_well)->xelpdp.aux_ch;
+	struct intel_digital_port *dig_port = aux_ch_to_digital_port(display, aux_ch);
 	enum phy phy = icl_aux_pw_to_phy(display, power_well);
+	bool is_tbt = dig_port && intel_tc_port_in_tbt_alt_mode(dig_port);
 
 	if (icl_aux_pw_is_tc_phy(display, power_well))
-		icl_tc_port_assert_ref_held(display, power_well,
-					    aux_ch_to_digital_port(display, aux_ch));
+		icl_tc_port_assert_ref_held(display, power_well, dig_port);
 
 	/*
 	 * This is the same register the AUX engine is driven through, so
-	 * mask Send Busy out of the read-modify-write.  Otherwise, if a
+	 * mask Send Busy out of the read-modify-writes. Otherwise, if a
 	 * transaction is still in flight, we'd write Send Busy back as 1
 	 * and trigger the transaction again.
 	 */
+	if (HAS_LT_PHY(display))
+		intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
+			     DP_AUX_CH_CTL_TBT_IO |
+			     DP_AUX_CH_CTL_SEND_BUSY,
+			     is_tbt ? DP_AUX_CH_CTL_TBT_IO : 0);
+
 	intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
 		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
 		     DP_AUX_CH_CTL_SEND_BUSY,
@@ -1981,6 +1988,10 @@ static void xelpdp_aux_power_well_disable(struct intel_display *display,
 	enum aux_ch aux_ch = i915_power_well_instance(power_well)->xelpdp.aux_ch;
 	enum phy phy = icl_aux_pw_to_phy(display, power_well);
 
+	if (HAS_LT_PHY(display))
+		intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
+			     DP_AUX_CH_CTL_TBT_IO | DP_AUX_CH_CTL_SEND_BUSY, 0);
+
 	/* don't write Send Busy back as 1, see the enable path */
 	intel_de_rmw(display, XELPDP_DP_AUX_CH_CTL(display, aux_ch),
 		     XELPDP_DP_AUX_CH_CTL_POWER_REQUEST |
-- 
2.43.0

