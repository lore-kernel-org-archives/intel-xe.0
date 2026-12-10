Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9BC606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 06:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VVlxs3wH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01C4A10E1BF;
	Thu, 10 Dec 2026 06:16:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE24F10E1BF
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 06:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796883369; x=1828419369;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=nYyDz0czDRM+pMLMolNcCsDSfS41j8yqtRKJDxXFFMA=;
 b=VVlxs3wHNtxx+06AZ52zR/9+A0lWcpoV+72Y8QsLtAt5+XBDGg73iX9+
 NdDkFy+rUnZ7IcvyhR3ZTM0EsIDNnc6tDjoeBIFkK9f+dVJqFeMVGx6as
 tZwDy/pJKRCDRMGxkIArVeaClQhYrO+mU9/yGqemWfIw4QaUHV1h8ddwC
 eZqQXyABHdOHizWF4V4JKdh3U9CT2qiStn/sFi1J2h/upmZ17VCRqFRjw
 j4/URi3YTA8gxLS1kaJnfHJdPCxZocyB7lQ1BeGsx3/qDGXaHYdeORUi7
 iolGrqLXyYrcQsJUNooEh90LVuoBl44GP3m3rhN+HF6QyGlq+JKCC+kEP Q==;
X-CSE-ConnectionGUID: /I1TceoxRKiH/dTtvoQj4w==
X-CSE-MsgGUID: U3fcqPfSRrG2rHrotdmRiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5796753"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5796753"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 22:16:08 -0800
X-CSE-ConnectionGUID: g7+7AhKxRcyfmt1XgD4bhw==
X-CSE-MsgGUID: 3ZOgzn6sTZ+Wd/l5YhWa5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15716881"
Received: from bnilawar-desk2.iind.intel.com ([10.190.239.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 22:16:06 -0800
From: Badal Nilawar <badal.nilawar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, rodrigo.vivi@intel.com,
 daniele.ceraolospurio@intel.com
Subject: [PATCH] drm/xe/xe_late_bind_fw: Add MODULE_FIRMWARE entries for ocode
Date: Thu, 10 Dec 2026 11:45:57 +0530
Message-ID: <20261210061556.1977778-2-badal.nilawar@intel.com>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add MODULE_FIRMWARE() declarations for cri_ocode_27.bin and
cri_ocode_28.bin.

Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
---
 drivers/gpu/drm/xe/xe_late_bind_fw.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
index ad39383a7e41..629f217010ef 100644
--- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
+++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
@@ -20,10 +20,8 @@
 #include "xe_pm.h"
 #include "xe_sysctrl.h"
 
-/*
- * TODO: Add MODULE_FIRMWARE() for xe/cri_ocode_<ver>.bin once the
- *       Ocode firmware binary is available upstream.
- */
+MODULE_FIRMWARE("xe/cri_ocode_27.bin");
+MODULE_FIRMWARE("xe/cri_ocode_28.bin");
 
 /*
  * The component should load quite quickly in most cases, but it could take
-- 
2.56.0

