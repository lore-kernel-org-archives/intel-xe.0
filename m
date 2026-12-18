Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6931E606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 18:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L3rTlsdj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3089D10F235;
	Fri, 18 Dec 2026 18:00:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2339C10F235
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 18:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797616823; x=1829152823;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=wB09HmFAOSQUVpxBrT+vxdt7AUm2vOCLD/JthMyhnec=;
 b=L3rTlsdjz597KA1TOPh8rEbtCJ0Yo/CE9MXW6N4v/IA/CThZrCNjgpxY
 lWgtD/ufsAl/XfQ0UQZM1LQPh06GzBrH1XbeHuZJ5Q1ssGoDeBArkga7G
 dW5GY9CqoBzHXkGZ5hjbN+Os963/ckb9vv2jTdPfTJp2hv/AVmzwAQDU7
 2EMy9VOyVq34uwyGqgngStt9Sa2uWxv18InpQKukEKJ6+P1an9n0BD/Vl
 lbdvS+7tL/xxU+SAJIN/TwXF0OFu00v620I2Xzj9lr6K9nG+GLhTXJP/c
 NqdezE4C8tPh1bopFWU3pNoFcAk/4ClNe6+b0nfdD5z140rIZii30vbVM Q==;
X-CSE-ConnectionGUID: uoqH4AMOR5CGwxdLPUdh7w==
X-CSE-MsgGUID: 6gs3bzndTNGO7xBp7WuyGw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6724784"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6724784"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 10:00:16 -0800
X-CSE-ConnectionGUID: kIoMcrxAShajg3Yk/SFk1A==
X-CSE-MsgGUID: kpQrmm1sTeiWfFVqwMQEWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; d="scan'208";a="18153387"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 10:00:12 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v5] drm/xe/hwmon: Enable fan support for CRI
Date: Fri, 18 Dec 2026 23:31:51 +0530
Message-Id: <20261218180151.1933346-2-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218180151.1933346-1-karthik.poosa@intel.com>
References: <20261218180151.1933346-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable fan control support for CRI only if fan count is > 0.
Use the new fan 3 speed register offset for CRI.
Add PMT sample offset of fan pwm.

v2:
 - Add missing PMT sample descriptions fans pwm.
 - Enable fan control support on CRI platforms with at least one fan
   (Sashiko).

Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pcode_regs.h |  1 +
 drivers/gpu/drm/xe/xe_hwmon.c           |  7 +++++--
 drivers/gpu/drm/xe/xe_pci.c             | 25 +++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.c            |  3 +++
 4 files changed, 34 insertions(+), 2 deletions(-)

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
index 0b54a23c39cc..b01cf20f014b 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -609,7 +609,8 @@ static struct xe_reg xe_hwmon_get_reg(struct xe_hwmon *hwmon, enum xe_hwmon_reg
 		else if (channel == FAN_2)
 			return BMG_FAN_2_SPEED;
 		else if (channel == FAN_3)
-			return BMG_FAN_3_SPEED;
+			return (xe->info.platform == XE_CRESCENTISLAND) ? CRI_FAN_3_SPEED :
+				BMG_FAN_3_SPEED;
 		break;
 	default:
 		drm_warn(&xe->drm, "Unknown xe hwmon reg id: %d\n", hwmon_reg);
@@ -2733,7 +2734,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 
 	lockdep_assert_held(&hwmon->hwmon_lock);
 
-	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
+	if (hwmon->xe->info.platform != XE_BATTLEMAGE &&
+	    hwmon->xe->info.platform != XE_CRESCENTISLAND)
 		return -EOPNOTSUPP;
 
 	switch (channel) {
@@ -2778,6 +2780,7 @@ xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
 	case hwmon_pwm_input:
 		switch (hwmon->xe->info.platform) {
 		case XE_BATTLEMAGE:
+		case XE_CRESCENTISLAND:
 			if (fi->pwm_enable_mode == XE_FAN_PWM_UNINITIALIZED)
 				ret = -ENODATA;
 			else
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 2af9258f74b1..95f9224c2a37 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -30,6 +30,8 @@
 #include "xe_log.h"
 #include "xe_mmio.h"
 #include "xe_module.h"
+#include "xe_pcode.h"
+#include "xe_pcode_api.h"
 #include "xe_pci_error.h"
 #include "xe_pci_rebar.h"
 #include "xe_pci_sriov.h"
@@ -493,6 +495,8 @@ static const struct xe_device_desc cri_desc = {
 	.has_device_uid = true,
 	.has_driver_cper = true,
 	.has_drm_ras = true,
+	.has_fan = true,
+	.has_fan_control = true,
 	.has_flat_ccs = false,
 	.has_gsc_nvm = 1,
 	.has_i2c = true,
@@ -1048,6 +1052,25 @@ static int xe_probe_info(struct xe_device *xe,
 	return 0;
 }
 
+static bool xe_has_fan_control(struct xe_device *xe)
+{
+	u32 num_fans = 0;
+	int ret;
+
+	if (!xe->desc->has_fan_control)
+		return false;
+
+	if (xe->info.platform != XE_CRESCENTISLAND)
+		return true;
+
+	ret = xe_pcode_read(xe_device_get_root_tile(xe),
+			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), &num_fans,
+			    NULL);
+	if (ret)
+		return false;
+	return hweight32(num_fans) ? true : false;
+}
+
 /*
  * Initialize device info content that does require knowledge about
  * graphics / media IP version.
@@ -1155,6 +1178,8 @@ static int xe_info_init(struct xe_device *xe,
 	for_each_gt(gt, xe, id)
 		xe->info.gt_count++;
 
+	xe->info.has_fan_control = xe_has_fan_control(xe);
+
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index e6a4b1f024cb..6cd1d45f2d57 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -874,6 +874,9 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
 	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(102, 64, 0, 63),
-- 
2.34.1

