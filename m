Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A22606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BiX1Jk+5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B275112078;
	Wed,  2 Dec 2026 11:25:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91B2410E526
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796210702; x=1827746702;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Nsn40ztuu74WjR69GTuN3ck+T1lJP4n5cXb4XObVAlo=;
 b=BiX1Jk+5SfmprVQNUX9pax1bARyJYCPSXvJkt//w50E5OLHLzgah2mkw
 5K5mSjXWLLoRqDENbJt7qKx6YHOlqSvzRCRYHu/ml3jp7zkilA1JBc4p4
 zxo4dXTmqFpQuX7oc7gqqppyuDBLddFoN6q9tOcJzlNfcMUDpoBf6HWcN
 dGRS2SMRD58GXrJoIkdDcqQA66aC3E57wO3ALyNE8PZrQsHaawH9i8Xg/
 ia1HM0PfqueaG9MOxSAQofjvpdgH21x4yEQd3zhTl+vpQt6Yo4i8pdALA
 lwPYy7TXqqDHLXGseEEYTG9xxU5mzYxXQMMsUre8+YlPcm7HOSWpAP+Qv A==;
X-CSE-ConnectionGUID: ZPLmSnGuS+iuViS+/5orow==
X-CSE-MsgGUID: HCQGpVoFSQKIQ6VMQYsMvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5032275"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5032275"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:24:56 -0800
X-CSE-ConnectionGUID: lQ+sNjylS9ibHkrViBUPbQ==
X-CSE-MsgGUID: B5bjjPmOSG22RYYyxtCLbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13885075"
Received: from bnilawar-desk2.iind.intel.com ([10.190.239.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:18:28 -0800
From: Badal Nilawar <badal.nilawar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, rodrigo.vivi@intel.com, raag.jadav@intel.com,
 riana.tauro@intel.com, mallesh.koujalagi@intel.com,
 aravind.iddamsetty@intel.com, heikki.krogerus@linux.intel.com,
 himal.prasad.ghimiray@intel.com
Subject: [PATCH v3 1/5] drm/xe: Request cold-reset recovery on AMC thermal
 trip alert
Date: Wed,  2 Dec 2026 16:48:22 +0530
Message-ID: <20261202111820.1404257-8-badal.nilawar@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202111820.1404257-7-badal.nilawar@intel.com>
References: <20261202111820.1404257-7-badal.nilawar@intel.com>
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

AMC powers down the SoC after reporting a thermal trip. Notify userspace
through a uevent to attempt cold-reset recovery after the SoC cools down.

v2: Use DRM style logging (Anshuman)

Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
Reviewed-by: Anshuman Gupta <anshuman.gupta@intel.com>
---
v3:
  - Drop unrelated diff (Anshuman)
---
 drivers/gpu/drm/xe/xe_amc.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
index 37694e34271a..1069ec365cda 100644
--- a/drivers/gpu/drm/xe/xe_amc.c
+++ b/drivers/gpu/drm/xe/xe_amc.c
@@ -4,7 +4,6 @@
  */
 
 #include <linux/delay.h>
-#include <linux/dev_printk.h>
 #include <linux/err.h>
 #include <linux/i2c.h>
 #include <linux/pci_ids.h>
@@ -12,6 +11,8 @@
 #include <linux/string.h>
 #include <linux/workqueue.h>
 
+#include <drm/drm_print.h>
+
 #include "regs/xe_i2c_regs.h"
 
 #include "xe_amc.h"
@@ -115,6 +116,8 @@ static void xe_amc_work(struct work_struct *work)
 	u8 alert_reason = AMC_ALERT_UNKNOWN;
 	struct amc_response response;
 	struct i2c_client *client;
+	const char *alert_str;
+	unsigned long recovery = 0;
 	int ret;
 
 	xe_pm_runtime_get(xe);
@@ -161,19 +164,25 @@ static void xe_amc_work(struct work_struct *work)
 
 	switch (alert_reason) {
 	case AMC_ALERT_FW_DOWNLOAD:
-	case AMC_ALERT_THERMAL_TRIP:
 	case AMC_ALERT_OOB_REQUEST:
 	case AMC_ALERT_OOB_RESET:
 	case AMC_ALERT_CATERR:
-		dev_warn(amc->i2c->drm_dev, "AMC Alert: %s\n", amc_alert[alert_reason]);
-		xe_wedge_declare(i2c_client_to_xe_device(client),
-				 DRM_WEDGE_RECOVERY_REBIND | DRM_WEDGE_RECOVERY_BUS_RESET);
+		alert_str = amc_alert[alert_reason];
+		recovery = DRM_WEDGE_RECOVERY_REBIND | DRM_WEDGE_RECOVERY_BUS_RESET;
+		break;
+	case AMC_ALERT_THERMAL_TRIP:
+		alert_str = amc_alert[alert_reason];
+		recovery = DRM_WEDGE_RECOVERY_COLD_RESET;
 		break;
 	default:
-		dev_warn(amc->i2c->drm_dev, "unknown AMC alert: %d\n", alert_reason);
+		alert_str = "unknown";
 		break;
 	}
 
+	drm_warn(&xe->drm, "AMC Alert: %s (%u)\n", alert_str, alert_reason);
+	if (recovery)
+		xe_wedge_declare(xe, recovery);
+
 	xe_pm_runtime_put(xe);
 }
 
-- 
2.56.0

