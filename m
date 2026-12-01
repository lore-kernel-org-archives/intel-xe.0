Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C547606A325
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 09:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m58IMA5v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA69A10F6A8;
	Tue,  1 Dec 2026 09:11:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6946B10F6A7
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 09:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796116289; x=1827652289;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hA7pXbUqNVSnJRNow/E/WeZMYJs7sLhqB3Tz/Yq9t5Q=;
 b=m58IMA5vhAVa5G7NeHvwacOWLBuPIDDr1d0vvP4rWbJ19VpWP9BqJquX
 4QrtBoed8BpqS3Z3yvJLpDr4xwGJJbi0NsvAdznDc8eBEQcawJ4FqWH5s
 VsiSKfGoMrMmTc16K0eP2aZJa+GVNlineQcpTfNSC1cNgPqUakOALkyza
 Qat8MUTKvyPqwxp4Ex5xrDW3jrdyzEfYpY3WOzNlkCqpkyrJtTqBCC+EM
 r/SnFwAhYSf0Rz3f4As1rnvQcf9Pj+tsPiIyH8l+MTmRRSEZWsYVfNu9I
 Ue/sWCckfZW8uw6y0XhQ6ZDDnCvlwdWq9LjYupyWN3SAUIizYLlmKU6qG Q==;
X-CSE-ConnectionGUID: d5ECXC6ETGiK48C9rW88pw==
X-CSE-MsgGUID: reK6uN3NS/OC7ZhkJuxqMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4889150"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4889150"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:11:29 -0800
X-CSE-ConnectionGUID: S/Gvcr7IRJ2P5oiwhC+lCQ==
X-CSE-MsgGUID: jaZgYX2UThyP3dAu40QLGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="14924094"
Received: from bnilawar-desk2.iind.intel.com ([10.190.239.41])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:11:27 -0800
From: Badal Nilawar <badal.nilawar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, rodrigo.vivi@intel.com, raag.jadav@intel.com,
 riana.tauro@intel.com, mallesh.koujalagi@intel.com,
 aravind.iddamsetty@intel.com, heikki.krogerus@linux.intel.com,
 himal.prasad.ghimiray@intel.com
Subject: [PATCH v2 5/5] drm/xe: Request vendor recovery for AMC firmware
 download alert
Date: Tue,  1 Dec 2026 14:41:15 +0530
Message-ID: <20261201091109.1343470-12-badal.nilawar@intel.com>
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

AMC reports a firmware download alert when a device firmware update is
in progress. Request vendor-specific recovery so userspace can identify
the alert reason and perform the documented recovery.

Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
---
v2:
  - Rephrase recovery procedure (Rodrigo)
---
 drivers/gpu/drm/xe/xe_amc.c   |  3 +++
 drivers/gpu/drm/xe/xe_wedge.c | 19 +++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
index f23abee5eb5c..e0ff01b1d0a5 100644
--- a/drivers/gpu/drm/xe/xe_amc.c
+++ b/drivers/gpu/drm/xe/xe_amc.c
@@ -217,6 +217,9 @@ static void xe_amc_work(struct work_struct *work)
 
 	switch (alert_reason) {
 	case AMC_ALERT_FW_DOWNLOAD:
+		alert_str = amc_alert[alert_reason];
+		recovery = DRM_WEDGE_RECOVERY_VENDOR;
+		break;
 	case AMC_ALERT_OOB_RESET:
 		alert_str = amc_alert[alert_reason];
 		recovery = DRM_WEDGE_RECOVERY_REBIND | DRM_WEDGE_RECOVERY_BUS_RESET;
diff --git a/drivers/gpu/drm/xe/xe_wedge.c b/drivers/gpu/drm/xe/xe_wedge.c
index e48cca34d660..7d58ca3b2f4b 100644
--- a/drivers/gpu/drm/xe/xe_wedge.c
+++ b/drivers/gpu/drm/xe/xe_wedge.c
@@ -54,6 +54,25 @@
  *
  * - Admin/userspace consumer can use firmware flashing tools like fwupd to flash
  *   firmware and restore device to normal operation.
+ *
+ * Case: Firmware Download (AMC alert)
+ * -----------------------------------
+ *
+ * Identification Hint
+ * +++++++++++++++++++
+ *
+ * ``WEDGED=vendor-specific`` drm device wedged uevent with
+ * ``/sys/bus/pci/devices/<device>/amc_alert_reason`` reporting
+ * ``Firmware Download`` indicates that a firmware download is in progress.
+ *
+ * Recovery Procedure
+ * ++++++++++++++++++
+ *
+ * Once ``WEDGED=vendor-specific`` drm device wedged uevent is received, follow
+ * the below steps
+ *
+ * - Check the AMC alert reason sysfs. If it reports ``Firmware Download``,
+ *   ensure device reset completes and re-enumerate the device.
  */
 
 /**
-- 
2.56.0

