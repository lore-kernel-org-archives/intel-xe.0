Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6949D606A32E
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 11:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P4ceELZv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CB6410E093;
	Wed, 16 Dec 2026 11:13:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE26410E093
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 11:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797419628; x=1828955628;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=piRAyOnFoNxr7LyLl96ChR+7DUpWOf+OBWMIFIQ8fM4=;
 b=P4ceELZvUc3i4XKqLh9k9dTyB0aDu7On9Vd6OM/uWnkMuyP+mQ8yv8cR
 zm4vA/fSMptc1/X94xgPZEkOjRU/lbVJONbmK89MkFxiqcpbX71p/rqs4
 ZKdSIe5ajEUIwS1nuxbxkFb3w24ciJTbiEJNVg4qwui73qDToXQ35/kzc
 a7JXMlhexA7YD8IgqCRODHe82qBvhNqBrXjZ5gw8vQSgy70sBSlKT4eFb
 JSeE9x3HMLVEieRtIYcWCiRfn5dr8CJosubc6HELCUjbgQv77KYoVg8wY
 nBjSwt8Qg3Lrkgh6gsnB3Jdoq6scJxF7iEuVJg7J7K5j56Td3mRRbN9Q7 g==;
X-CSE-ConnectionGUID: XIltBYjoQGGF7W/n4bDXew==
X-CSE-MsgGUID: YM+ogZYiRJOlNBmiOcAsoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6390634"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6390634"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:13:48 -0800
X-CSE-ConnectionGUID: v16shMqKSeWEh/dPFwP51g==
X-CSE-MsgGUID: P4XUqMA2TPKFztfVG3RDYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17221165"
Received: from nitin-super-server.iind.intel.com ([10.190.238.72])
 by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 03:13:46 -0800
From: Nitin Gote <nitin.r.gote@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Nitin Gote <nitin.r.gote@intel.com>,
 Stuart Summers <stuart.summers@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>
Subject: [PATCH] drm/xe/xe3p_hpm: Add Wa_16032579288
Date: Wed, 16 Dec 2026 17:24:52 +0530
Message-ID: <20261216115451.37933-2-nitin.r.gote@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Deny PPGTT batch buffer access to MFX_ERROR_INJECT_PARAM
by adding a FORCE_TO_NONPRIV denylist entry on each VDBOX engine.

Cc: Stuart Summers <stuart.summers@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: Matt Roper <matthew.d.roper@intel.com>
Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_engine_regs.h | 2 ++
 drivers/gpu/drm/xe/xe_reg_whitelist.c    | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/xe/regs/xe_engine_regs.h b/drivers/gpu/drm/xe/regs/xe_engine_regs.h
index aaec9d02b986..fb9271b7a8a8 100644
--- a/drivers/gpu/drm/xe/regs/xe_engine_regs.h
+++ b/drivers/gpu/drm/xe/regs/xe_engine_regs.h
@@ -245,6 +245,8 @@
 #define CS_GPR_REG(base, n)			CS_GPR_DATA((base), (n) * 2)
 #define CS_GPR_REG_UDW(base, n)			CS_GPR_DATA((base), (n) * 2 + 1)
 
+#define MFX_ERROR_INJECT_PARAM(base)		XE_REG((base) + 0x854)
+
 #define VDBOX_CGCTL3F08(base)			XE_REG((base) + 0x3f08)
 #define   CG3DDISHRS_CLKGATE_DIS		REG_BIT(5)
 
diff --git a/drivers/gpu/drm/xe/xe_reg_whitelist.c b/drivers/gpu/drm/xe/xe_reg_whitelist.c
index cab1b578ca0e..1c13dbd0ed80 100644
--- a/drivers/gpu/drm/xe/xe_reg_whitelist.c
+++ b/drivers/gpu/drm/xe/xe_reg_whitelist.c
@@ -105,6 +105,12 @@ VISIBLE_IF_KUNIT const struct xe_rtp_table_sr register_whitelist = XE_RTP_TABLE_
 			 WHITELIST(VFLSKPD,
 				   RING_FORCE_TO_NONPRIV_ACCESS_RW))
 	},
+	{ XE_RTP_NAME("16032579288"),
+	  XE_RTP_RULES(MEDIA_VERSION(3503), ENGINE_CLASS(VIDEO_DECODE)),
+	  XE_RTP_ACTIONS(WHITELIST(MFX_ERROR_INJECT_PARAM(0),
+				   RING_FORCE_TO_NONPRIV_DENY,
+				   XE_RTP_ACTION_FLAG(ENGINE_BASE)))
+	},
 );
 EXPORT_SYMBOL_IF_KUNIT(register_whitelist);
 
-- 
2.50.1

