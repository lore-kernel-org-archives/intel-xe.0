Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FFE606A320
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 18:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PZDwpUtM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65FE710E063;
	Mon, 30 Nov 2026 18:25:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B872010E063
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 18:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796063116; x=1827599116;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=wxYNyO4Gg4OqTTEaJ2bTvFvbSOnvEsDsCu0ljI1wtHY=;
 b=PZDwpUtMWItyIokSwHfSOqIbqcPggiPSv/4Ctz5dxfE/78kylcdqj+rv
 7zv51jlqPwdG5Q+s1fplVIYE59pmrcJTO/sM/Tnq8wXjRfMxDr20vQFl6
 lFQUMn7yaO1/Ng70GIK7o+ER7pbuuBOnwOjgPUzIVpPyiBuEHPdbc1rxr
 Q+FUTo0Q4hUTuuqE6xkXorY+L93bsgj5DKWGAVQqidGCfTVOZQ/0lIEP7
 t+6x2nU9TJXhBIvBjCz4QfmgiHlPBJqHORkqRoYrWeyHs+CZEu9PG17hv
 7maNNp8NlQv5sL2PIi/5gmVvQdlgjGf0AZnlIzjBCvez9mcH3DVEsCOYx w==;
X-CSE-ConnectionGUID: I6choMcCT4iyMYHeiAk1VA==
X-CSE-MsgGUID: GP822/usQ4a+S9Clq7XaLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4813945"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4813945"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:25:15 -0800
X-CSE-ConnectionGUID: TYRTiYJsQ+eVgiMTijjBWw==
X-CSE-MsgGUID: JBh8YLhfQqK6yZwCHs7C5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13382474"
Received: from kniemiec-mobl1.ger.corp.intel.com (HELO
 vgovind2-mobl4.intel.com) ([10.245.244.142])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:25:14 -0800
From: Vinod Govindapillai <vinod.govindapillai@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: vinod.govindapillai@intel.com,
	jouni.hoganded@intel.com
Subject: [PATCH] drm/xe/pm: update the platforms supported for PM PME
Date: Mon, 30 Nov 2026 20:25:02 +0200
Message-ID: <20261130182502.208782-1-vinod.govindapillai@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo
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

PM PME is supported from NVL-S onwards as per the power management
capabilities regiter's platform support information. At the same
time DGFX versions are excluded from the list. So update the flag
which tracks PM PME support based on this.

Bspec: 52979, 68970
Fixes: 41dae8ac5a3e ("drm/xe/pm: introduce PM PME support")
Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>
---
 drivers/gpu/drm/xe/xe_pm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index f73f68bd449b..25d45c83c95f 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -78,7 +78,7 @@
  * management (RPS).
  */
 
-#define HAS_PM_PME_SUPPORT(xe) (GRAPHICS_VERx100(xe) >= 3500)
+#define HAS_PM_PME_SUPPORT(xe) (GRAPHICS_VERx100(xe) >= 3004 && !IS_DGFX(xe))
 
 #ifdef CONFIG_LOCKDEP
 static struct lockdep_map xe_pm_runtime_d3cold_map = {
-- 
2.43.0

