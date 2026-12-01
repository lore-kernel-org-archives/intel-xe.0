Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34137606A327
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 09:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A7mHXtOC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECF5710F6A5;
	Tue,  1 Dec 2026 09:11:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8681110F69C
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 09:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796116281; x=1827652281;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MdRrIfmh/HSuZEUiVc10cSCjyco6/OeBJYJfsn/u3SM=;
 b=A7mHXtOCGO8oXakbPZQyZY6RCykRffvi0WIp5q6L26+/M8AZlmEQ6BJy
 m5/LJr4dyuBnSyET4FrA63UfOvQjNKR048RLbBmjQxB8xinfOO22g1YaB
 ZJY8urgHjeZY7ixlk4rZSDtzuYOlYPkfpFIh+UeoX6DTKF4SbxP9KWIBO
 jPCJhsvuj4BZKfWrgEeTcohnlExlaDts1ifkyGWZvg28kcnpNfsMDJ/f2
 0ZaX1+ts0ckgNZCFxFHIqrxHBaid96PcJzyu06mwfGn86vh3zu8A68Rph
 Ey08yN9utr6yuI+rIi1pCEXQTAC1q8EoZpqzHbQ+kbXHwJ7ChPozc2Ts9 A==;
X-CSE-ConnectionGUID: DuUQ+9qzTl290JuFXAZeaA==
X-CSE-MsgGUID: sR3iHkSvR92lIYdBR61YMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4889124"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4889124"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:11:21 -0800
X-CSE-ConnectionGUID: K4osKix0R36auobrgiC8OQ==
X-CSE-MsgGUID: tqEgKIIMQemjEWrFOVZOmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="14924046"
Received: from bnilawar-desk2.iind.intel.com ([10.190.239.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:11:19 -0800
From: Badal Nilawar <badal.nilawar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, rodrigo.vivi@intel.com, raag.jadav@intel.com,
 riana.tauro@intel.com, mallesh.koujalagi@intel.com,
 aravind.iddamsetty@intel.com, heikki.krogerus@linux.intel.com,
 himal.prasad.ghimiray@intel.com
Subject: [PATCH v2 2/5] drm/xe: Request cold-reset recovery on AMC OOB request
 alert
Date: Tue,  1 Dec 2026 14:41:12 +0530
Message-ID: <20261201091109.1343470-9-badal.nilawar@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201091109.1343470-7-badal.nilawar@intel.com>
References: <20261201091109.1343470-7-badal.nilawar@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMC sends an OOB power-down request alert to KMD before powering down the
SoC. Notify userspace through a uevent to request cold-reset recovery.

Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
---
 drivers/gpu/drm/xe/xe_amc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
index a673d56ad673..2b53c5ff0d2b 100644
--- a/drivers/gpu/drm/xe/xe_amc.c
+++ b/drivers/gpu/drm/xe/xe_amc.c
@@ -164,12 +164,12 @@ static void xe_amc_work(struct work_struct *work)
 
 	switch (alert_reason) {
 	case AMC_ALERT_FW_DOWNLOAD:
-	case AMC_ALERT_OOB_REQUEST:
 	case AMC_ALERT_OOB_RESET:
 	case AMC_ALERT_CATERR:
 		alert_str = amc_alert[alert_reason];
 		recovery = DRM_WEDGE_RECOVERY_REBIND | DRM_WEDGE_RECOVERY_BUS_RESET;
 		break;
+	case AMC_ALERT_OOB_REQUEST:
 	case AMC_ALERT_THERMAL_TRIP:
 		alert_str = amc_alert[alert_reason];
 		recovery = DRM_WEDGE_RECOVERY_COLD_RESET;
-- 
2.56.0

