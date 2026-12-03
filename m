Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F153A606A68A
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 10:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l8NcaE/J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9E5C1127B8;
	Thu,  3 Dec 2026 10:47:35 +0000 (UTC)
X-Greylist: delayed 435 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 10:47:29 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35D3B1127B8;
 Thu,  3 Dec 2026 10:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796294849; x=1827830849;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PzShrR3GNCXOjK8Mc8A1TIOHMBDxClAOvmJY/kdtnLs=;
 b=l8NcaE/J2wezh3Jzb00jwsGFHu5+WASx26Aw4BGvR7g7Pf4wc9d97CRG
 5VnLg/K0JMq3zxWxb6Mj16Bg4mBMsDXUdiGVBCijZnZxdpwaS8lR5dnwz
 0Gcy9wYkeJCHBu4fyK21ISEH1y8f5SyAc24HHlLOz4VAKGa6b/yOGkdMQ
 5f/rcDlIlCKHmY72Do6WUQ0rJZoHHR29DeN0+Y+6g4FwkSfq1/+2p8/DK
 EFPdpgqsVilXULS/KSGbxS7XBOJsIdABY9nTCykwiDeqy+XuT17YVeKoC
 p0/lFOK9XYCVF2NO2zUaIRtkNlGrlpBXs0pgA8m66xoNMCtL54BueBHCa g==;
X-CSE-ConnectionGUID: q+YdwmN8QGmjbWze+6pYEg==
X-CSE-MsgGUID: oClb6FxWRpKgcwsNScvNNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="1361"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="1361"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:40:12 -0800
X-CSE-ConnectionGUID: y5UvS9OKRdqAy3rVLuS4Cg==
X-CSE-MsgGUID: uxNjVwUpQnKKjtluPbWZlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13644110"
Received: from shawnle1-z890-eagle-wifi7.itwn.intel.com ([10.225.64.208])
 by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 02:40:11 -0800
From: Lee Shawn C <shawn.c.lee@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Lee Shawn C <shawn.c.lee@intel.com>,
 Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
 =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>
Subject: [PATCH v3] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake time
Date: Thu,  3 Dec 2026 10:38:22 +0000
Message-ID: <20261203103822.585716-1-shawn.c.lee@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203034645.582597-1-shawn.c.lee@intel.com>
References: <20261203034645.582597-1-shawn.c.lee@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

eDP 1.5 Figure 5-8 shows the CDS period as 2 x t2, which is also
the default of DPCD 0x116 bit 3. Use it in the wake time
calculation instead of 1 x t2.

This fixes panel flickering seen on some panels when Panel Replay
is enabled.

v2: Add Fixes tag
v3: Update commit message

Fixes: da6a9836ac09 ("drm/i915/psr: Calculate aux less wake time")
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Cc: Jouni Högander <jouni.hogander@intel.com>
Signed-off-by: Lee Shawn C <shawn.c.lee@intel.com>
Reviewed-by: Jouni Högander <jouni.hogander@intel.com>
---
 drivers/gpu/drm/i915/display/intel_alpm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
index 105006ca6be7..897b24c7fafd 100644
--- a/drivers/gpu/drm/i915/display/intel_alpm.c
+++ b/drivers/gpu/drm/i915/display/intel_alpm.c
@@ -92,7 +92,7 @@ static int get_lfps_half_cycle_clocks(const struct intel_crtc_state *crtc_state)
  * The tLFPS_Period, Max term is 800ns
  * The tSilence, Max term is 180ns
  * The tPHY Establishment (a.k.a. t1) term is 50us
- * The tCDS term is 1 or 2 times t2
+ * The tCDS term is 2 times t2, it can be configurable
  * t2 = Number ML_PHY_LOCK * tML_PHY_LOCK
  * Number ML_PHY_LOCK = ( 7 + CEILING( 6.5us / tML_PHY_LOCK ) + 1)
  * Rounding up the 6.5us padding to the next ML_PHY_LOCK boundary and
@@ -111,7 +111,7 @@ static int _lnl_compute_aux_less_wake_time(const struct intel_crtc_state *crtc_s
 	int tml_phy_lock = 1000 * 1000 * tps4 / crtc_state->port_clock;
 	int num_ml_phy_lock = 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
 	int t2 = num_ml_phy_lock * tml_phy_lock;
-	int tcds = 1 * t2;
+	int tcds = 2 * t2;
 
 	return DIV_ROUND_UP(tphy2_p2_to_p0 + get_lfps_cycle_time(crtc_state) +
 			    SILENCE_PERIOD_TIME + t1 + tcds, 1000);
-- 
2.53.0

