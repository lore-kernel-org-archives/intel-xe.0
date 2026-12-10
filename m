Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89993606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 07:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EDR5+yow
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 537B910E4C7;
	Thu, 10 Dec 2026 07:17:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A18210E4C7
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 07:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796887053; x=1828423053;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=xH5LOA0Kn9jCjtzc+JvhomC2oCuSgzr8Tj6QyJ6U7To=;
 b=EDR5+yowBlSs5kWz4e61x6GuvOGgxyvZSmOJVIGsX1YQpI/kO4otQ5Cj
 5L/g4PNkeuWgMMdR4croYD4k57r9Vmi/2LbEjrp0H1gRuQO3IGaNbs9lX
 RofVHz8Vbhzt5E3C33Aj8/avX5UvfQYl0Q73k1Cun6KH3EmXa0ANQy4R9
 nPUXyTuu18JPpfjjqXjcpIf58PksuiD0e97fZaWo66SEqPFGuFE7Drd9G
 9FMspPYNDgohtjNHKVyQMyftsEEIjSYODVB4VimLCNQVGfe9mQcgeXgPr
 W6XZLHYzHT8Xh3J/uzpBdfmPFpHs+u23EBglpDFEpN/YiaR0KRB8/TscH Q==;
X-CSE-ConnectionGUID: O8Fr23xaTZGGqIZSt92JZg==
X-CSE-MsgGUID: ovItRELETqutC8qU+WKEEA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5780699"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5780699"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 23:17:32 -0800
X-CSE-ConnectionGUID: 7YRtDua9SMyJNj+Of4C3MA==
X-CSE-MsgGUID: fNJbtO8kR+ez3BUdJZ0GDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16129707"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 23:17:30 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH] drm/xe/hwmon: Enable fan support for CRI
Date: Thu, 10 Dec 2026 12:49:17 +0530
Message-Id: <20261210071917.1714588-1-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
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

Enable fan control support for CRI.
Use the new fan 3 speed register offset for CRI.
Replace the explicit workstation SKU device ID check with a fan count
check, as only workstation SKUs are expected to report a fan count.

Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pcode_regs.h | 1 +
 drivers/gpu/drm/xe/xe_hwmon.c           | 7 +++++--
 drivers/gpu/drm/xe/xe_pci.c             | 2 ++
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pcode_regs.h b/drivers/gpu/drm/xe/regs/xe_pcode_regs.h
index d9e4847dd68e..5657b483d18f 100644
--- a/drivers/gpu/drm/xe/regs/xe_pcode_regs.h
+++ b/drivers/gpu/drm/xe/regs/xe_pcode_regs.h
@@ -28,6 +28,7 @@
 #define BMG_PACKAGE_TEMPERATURE			XE_REG(0x138434)
 
 #define CRI_PACKAGE_ENERGY_STATUS		XE_REG(0x138120)
+#define CRI_FAN_3_SPEED				XE_REG(0x138174)
 #define CRI_MSU_VRAM_ENABLE			XE_REG(0x138340)
 #define CRI_PACKAGE_TEMPERATURE			XE_REG(0x138344)
 #define CRI_VRAM_TEMPERATURE			XE_REG(0x138348)
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index d09e12fffdba..f42a0528bba6 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -596,7 +596,8 @@ static struct xe_reg xe_hwmon_get_reg(struct xe_hwmon *hwmon, enum xe_hwmon_reg
 		else if (channel == FAN_2)
 			return BMG_FAN_2_SPEED;
 		else if (channel == FAN_3)
-			return BMG_FAN_3_SPEED;
+			return (xe->info.platform == XE_CRESCENTISLAND) ? CRI_FAN_3_SPEED :
+				BMG_FAN_3_SPEED;
 		break;
 	default:
 		drm_warn(&xe->drm, "Unknown xe hwmon reg id: %d\n", hwmon_reg);
@@ -2638,7 +2639,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 
 	lockdep_assert_held(&hwmon->hwmon_lock);
 
-	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
+	if (!(hwmon->xe->info.platform == XE_BATTLEMAGE ||
+	      hwmon->xe->info.platform == XE_CRESCENTISLAND))
 		return -EOPNOTSUPP;
 
 	ret = xe_vsec_get_guid(hwmon->xe, &guid);
@@ -2689,6 +2691,7 @@ xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
 	case hwmon_pwm_input:
 		switch (hwmon->xe->info.platform) {
 		case XE_BATTLEMAGE:
+		case XE_CRESCENTISLAND:
 			if (fi->pwm_enable_mode == XE_FAN_PWM_UNINITIALIZED)
 				ret = -ENODATA;
 			else
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 2af9258f74b1..8348678873b2 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -493,6 +493,8 @@ static const struct xe_device_desc cri_desc = {
 	.has_device_uid = true,
 	.has_driver_cper = true,
 	.has_drm_ras = true,
+	.has_fan = true,
+	.has_fan_control = true,
 	.has_flat_ccs = false,
 	.has_gsc_nvm = 1,
 	.has_i2c = true,
-- 
2.34.1

