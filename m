Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9E3606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 14:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RS/awx23
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3B4B10E444;
	Tue,  8 Dec 2026 14:48:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CFD310E4A9
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 14:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796741323; x=1828277323;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=iYGcTo2GKJbYSHqqFCw83CNdfZUuLveLL0f6BJUWe2g=;
 b=RS/awx23EHWpo2SGgQZBwwWeimwR2Wb73Oo7rzfz4P+DlBi0wWoPQ7pn
 xQ8c58xy6Yd35TCnoo+P/3HqSoZy38Xv6m86OMUzS2at+SfQyO/97zGA7
 ulml4XNvS8gGyD0o0OBK7C8mwaExjrMsyyYV+Y7IrWAnzoaWeC/CYOU8S
 7mD//j7fdl5fSwbaZYPrqd0ZsN0QXDjAr0zU0vjJpf5566LUF14Y6jKTZ
 Tu5ldXoxGq4EEzaBK/FGWvWJY6kBP+rhgopruUiKluLLpn1FqEtJSe9Cn
 jsT0V6tM6I9/fTkH1wfojTe9hhAPG49zdVDi4rI+1Q7hWCC4Zu2VY8+jj A==;
X-CSE-ConnectionGUID: 6O492CRcTd2JcheO3eh0ZA==
X-CSE-MsgGUID: yeFOD8SYS+aZEtGLlba9Rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5600017"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5600017"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:48:42 -0800
X-CSE-ConnectionGUID: jdeULAJTTXq/kxUijshLOQ==
X-CSE-MsgGUID: nYS2nsUfQ3md9WBI2ultWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15209204"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:48:40 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, rodrigo.vivi@intel.com,
 raag.jadav@intel.com, badal.nilawar@intel.com,
 Alexander Usyskin <alexander.usyskin@intel.com>
Subject: [PATCH] drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
Date: Tue,  8 Dec 2026 20:18:31 +0530
Message-ID: <20261208144830.970531-2-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The nvm auxiliary device provides access to the internal non-volatile
memory on DGFX. During a PCIe FLR the device is reset and MMIO is
unavailable, so the aux device must not be left bound while the reset
happens.

Unbind the nvm aux device when preparing for FLR, and re-create it once
the device has been fully re-initialized in the resume flow.

If FLR preparation or re-initialization fails, the device is wedged and
the nvm aux device is intentionally left removed until a rebind or bus
reset recreates it.

Assisted-by: LLM
Suggested-by: Alexander Usyskin <alexander.usyskin@intel.com>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/gpu/drm/xe/xe_device.c | 17 +++++++++++++++++
 drivers/gpu/drm/xe/xe_nvm.c    | 10 ++++++++++
 drivers/gpu/drm/xe/xe_nvm.h    |  1 +
 3 files changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index d1a6ed2d1500..0834d8d2b9cd 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1419,6 +1419,17 @@ void xe_device_exit(void)
 	}
 }
 
+/* Prepare auxiliary devices for FLR */
+static void aux_devices_flr_prepare(struct xe_device *xe)
+{
+	xe_nvm_flr_prepare(xe);
+}
+
+static void aux_devices_flr_done(struct xe_device *xe)
+{
+	xe_nvm_init(xe);
+}
+
 /**
  * xe_device_suspend() - Common helper for system suspend and FLR prepare
  * @xe: xe device instance
@@ -1433,6 +1444,9 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 	u8 id;
 	int err;
 
+	if (flr)
+		aux_devices_flr_prepare(xe);
+
 	err = xe_pxp_pm_suspend(xe->pxp);
 	if (err)
 		return err;
@@ -1580,5 +1594,8 @@ int xe_device_resume(struct xe_device *xe, bool flr)
 	xe_late_bind_pm_resume(&xe->late_bind);
 	xe_hwmon_resume(xe, false);
 
+	if (flr)
+		aux_devices_flr_done(xe);
+
 	return 0;
 }
diff --git a/drivers/gpu/drm/xe/xe_nvm.c b/drivers/gpu/drm/xe/xe_nvm.c
index 783c3103a8a4..6d0ccda7fa06 100644
--- a/drivers/gpu/drm/xe/xe_nvm.c
+++ b/drivers/gpu/drm/xe/xe_nvm.c
@@ -128,6 +128,16 @@ static void xe_nvm_fini(void *arg)
 	xe->nvm = NULL;
 }
 
+/**
+ * xe_nvm_flr_prepare() - Remove the nvm aux device before FLR
+ * @xe: xe device instance
+ */
+void xe_nvm_flr_prepare(struct xe_device *xe)
+{
+	if (xe->nvm)
+		devm_release_action(xe->drm.dev, xe_nvm_fini, xe);
+}
+
 int xe_nvm_init(struct xe_device *xe)
 {
 	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
diff --git a/drivers/gpu/drm/xe/xe_nvm.h b/drivers/gpu/drm/xe/xe_nvm.h
index b14722103f81..d22c994dd2c0 100644
--- a/drivers/gpu/drm/xe/xe_nvm.h
+++ b/drivers/gpu/drm/xe/xe_nvm.h
@@ -9,5 +9,6 @@
 struct xe_device;
 
 int xe_nvm_init(struct xe_device *xe);
+void xe_nvm_flr_prepare(struct xe_device *xe);
 
 #endif
-- 
2.47.1

