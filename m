Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93570606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 06:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VdtA6HS8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5473A10E241;
	Tue, 22 Dec 2026 06:42:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C613410E241
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 06:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797921733; x=1829457733;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=uU+pL4EuwIjNutG7+XBV5aKGxjAKXO2e1rrlcMhxPGc=;
 b=VdtA6HS8wrHIJWGATjk/IfyrXhTp09S8bzlyh2p4t46RCPeJSVPUPya5
 nQr13YiER0yEtJ+rmnH7cVENklhOYLaWaJJF8FtYXprfnRZURbrS6F7Rv
 z9EMzIgsCwTxUoIh+X1vTBE9phZSicryTfMZzVQ/7NzjAiyljsILpxN1S
 jzSjeBxydyoJecC5yLT1AHLvR/FnuRlZ/+iKBhp2EolLQYun/jCXgTze0
 kpjTviHm6ET6LVKo0SOE1ZfmJnSRTl/w+vwqCiT3IhmLqIc9lEBzGUs8u
 R0Iir86C498GSgrAJoHGwIm/ZCB0GKtQYNw9RvdInqCqRXWiZshEocET2 A==;
X-CSE-ConnectionGUID: yoJqdZvQSESERh8fdvEqow==
X-CSE-MsgGUID: JuAusRULQaqqweIYxiMeSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6908187"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6908187"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:42:13 -0800
X-CSE-ConnectionGUID: CfkNEvuIQ+a/Y0Ys8v+ftw==
X-CSE-MsgGUID: 0bl03kZ+TvuWPzc5k8cRLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18681860"
Received: from nitin-super-server.iind.intel.com ([10.190.238.72])
 by orviesa005.jf.intel.com with ESMTP; 21 Dec 2026 22:42:11 -0800
From: Nitin Gote <nitin.r.gote@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Nitin Gote <nitin.r.gote@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH] drm/xe: Skip media L3SQCREG3 tuning on Xe3p_HPM
Date: Tue, 22 Dec 2026 12:53:35 +0530
Message-ID: <20261222072335.3151799-2-nitin.r.gote@intel.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On CRI (Xe3p_HPM media), L3SQCREG3 exists only at 0xB108; there is no
media instance at 0x38B608 (0xB608 + media GSI base), and 0x38B608 has
no register definition on CRI. The media "partial write overfetch"
tuning still matches Xe3p_HPM, so the driver writes COMPPWOVERFETCHEN
to an offset that reads as zero and ignores writes, and
igt@xe_debugfs@check-gt-reg-sr fails on the media GT:

  0xb608 & 0x10000000 : expected 0x10000000 got 0x0

HW has confirmed that 0xB108 is the only L3SQCREG3 on CRI and that
0x38B608 does not need to be programmed. 0xB608 itself (without the
media offset) is used for GT PSMI programming (GTPSMI_CONTROL_0), so it
is not an alternative location either. COMPPWOVERFETCHEN is already set
in 0xB108 by default.

Exclude Xe3p_HPM from the media rule.

Bspec: 59928, 74019
Cc: Matt Roper <matthew.d.roper@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
---
 drivers/gpu/drm/xe/xe_tuning.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_tuning.c b/drivers/gpu/drm/xe/xe_tuning.c
index 1c230993648f..70460121a2a5 100644
--- a/drivers/gpu/drm/xe/xe_tuning.c
+++ b/drivers/gpu/drm/xe/xe_tuning.c
@@ -60,7 +60,8 @@ VISIBLE_IF_KUNIT const struct xe_rtp_table_sr gt_tunings = XE_RTP_TABLE_SR(
 	  XE_RTP_ACTIONS(SET(L3SQCREG3, COMPPWOVERFETCHEN))
 	},
 	{ XE_RTP_NAME("Tuning: Enable compressible partial write overfetch in L3 - media"),
-	  XE_RTP_RULES(MEDIA_VERSION_RANGE(2000, XE_RTP_END_VERSION_UNDEFINED)),
+	  XE_RTP_RULES(MEDIA_VERSION_RANGE(2000, 3502), OR,
+		       MEDIA_VERSION_RANGE(3504, XE_RTP_END_VERSION_UNDEFINED)),
 	  XE_RTP_ACTIONS(SET(XE2LPM_L3SQCREG3, COMPPWOVERFETCHEN))
 	},
 	{ XE_RTP_NAME("Tuning: L2 Overfetch Compressible Only"),
-- 
2.50.1

