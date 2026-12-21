Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B509606A334
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gkkV87cI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C538510E8F8;
	Mon, 21 Dec 2026 09:45:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75E8010E8F8
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846306; x=1829382306;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=1vblIYqxXEbX4tfufF/hHr5WgrOHOxMeFA37NdIQ4Ps=;
 b=gkkV87cI27jQBQoNKq60tmsQ3xlnF+Gv79l6Inn9JjuwcRR4Y0nMD4BO
 vFx64JEe1k22eGy7PkLo8bTJ/zYHfbyCYCjCX/Nb4xoJyduRUmC02ltJp
 /T5wklH5O4HQsBZrNM1PpuYTRVDZrztAkVFEt+iaR4QmXGiYFvFUO5hBu
 K5OqDLadpU5/uyXZmHP4vIDpCokeHcZfR3SgIE9AefmP8aXzC5PScR1Uh
 p7FcVeEw8J3sSTceVxGCXxPKfaMw7eyyL+qoW1P5Sd4MGwc+T/Slcn9zv
 xIgi+P8c8jcb0YCHryfUYDu5FshY0SNXJ8c3Z1AVKeMjtbUTWH/W43KKi A==;
X-CSE-ConnectionGUID: y9Hf9dStQAGFh847+Ff/2w==
X-CSE-MsgGUID: xqeGKfVATguWTYX7vui7dA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6950796"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6950796"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:45:06 -0800
X-CSE-ConnectionGUID: LNWVlkEGRgKbrnOn/1EEZw==
X-CSE-MsgGUID: P1Cevbh1SOm+MxLNZTfzdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18778814"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:45:04 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, mallesh.koujalagi@intel.com,
 ravi.kishore.koppuravuri@intel.com, rodrigo.vivi@intel.com,
 soham.purkait@intel.com, "Michael J. Ruhl" <michael.j.ruhl@intel.com>
Subject: [PATCH 3/4] drm/xe: Print device UID and IFWI version at probe
Date: Mon, 21 Dec 2026 15:14:43 +0530
Message-ID: <20261221094440.3418509-9-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261221094440.3418509-6-riana.tauro@intel.com>
References: <20261221094440.3418509-6-riana.tauro@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the IFWI firmware code and data versions from the OOBMSM GFSP
telemetry region during early probe for platforms that support it.
Print this fw version in early probe so that bug reports
identify the firmware in use.

Also print the device UID and driver source version, reading the UID in
early probe instead of xe_device_probe().

Cc: Badal Nilawar <badal.nilawar@intel.com>
Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h     |  3 ++
 drivers/gpu/drm/xe/regs/xe_regs.h    |  3 ++
 drivers/gpu/drm/xe/xe_device.c       | 51 +++++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_device_types.h |  6 ++++
 drivers/gpu/drm/xe/xe_pci.c          |  2 ++
 drivers/gpu/drm/xe/xe_pci_types.h    |  1 +
 drivers/gpu/drm/xe/xe_vsec.c         |  2 --
 7 files changed, 58 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index a736146edf90..3b290b1cce4f 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -17,4 +17,7 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
+#define CRI_IDX_TELEM_DISCOVERY		0x00
+#define CRI_IDX_TELEM_OOBMSM		0x02
+
 #endif
diff --git a/drivers/gpu/drm/xe/regs/xe_regs.h b/drivers/gpu/drm/xe/regs/xe_regs.h
index 437485b5a0af..652e1c1239a8 100644
--- a/drivers/gpu/drm/xe/regs/xe_regs.h
+++ b/drivers/gpu/drm/xe/regs/xe_regs.h
@@ -66,4 +66,7 @@
 
 #define PVC_RP_STATE_CAP			XE_REG(0x281014)
 
+#define IFWI_FW_CODE_VER			XE_REG(0x361614)
+#define IFWI_FW_DATA_VER			XE_REG(0x36161c)
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index d693ff447d52..e3a0cfd7ce74 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -24,6 +24,7 @@
 #include "display/xe_display.h"
 #include "instructions/xe_gpu_commands.h"
 #include "regs/xe_gt_regs.h"
+#include "regs/xe_pmt.h"
 #include "regs/xe_regs.h"
 #include "xe_bo.h"
 #include "xe_bo_evict.h"
@@ -686,6 +687,7 @@ static void vf_update_device_info(struct xe_device *xe)
 	xe_assert(xe, IS_SRIOV_VF(xe));
 	/* disable features that are not available/applicable to VFs */
 	xe->info.probe_display = 0;
+	xe->info.has_fw_ver = 0;
 	xe->info.has_heci_cscfi = 0;
 	xe->info.has_heci_gscfi = 0;
 	xe->info.has_i2c = 0;
@@ -714,6 +716,45 @@ static int xe_device_vram_alloc(struct xe_device *xe)
 	return 0;
 }
 
+static void get_ifwi_ver(struct xe_device *xe)
+{
+	struct xe_mmio *mmio = xe_root_tile_mmio(xe);
+
+	xe_assert(xe, xe->info.has_soc_remapper_telem);
+
+	xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_OOBMSM);
+	xe->fw_code_ver = xe_mmio_read64_2x32(mmio, IFWI_FW_CODE_VER);
+	xe->fw_data_ver = xe_mmio_read32(mmio, IFWI_FW_DATA_VER);
+	xe->soc_remapper.set_telem_region(xe, CRI_IDX_TELEM_DISCOVERY);
+}
+
+static void probe_uid_fw_info(struct xe_device *xe)
+{
+	char buf[128];
+	int len = 0;
+
+	if (xe->info.has_device_uid) {
+		xe->device_uid = xe_mmio_read64_2x32(xe_root_tile_mmio(xe), CRI_DEVICE_UID);
+		len += scnprintf(buf + len, sizeof(buf) - len, "device_uid=%016llx ",
+				 xe->device_uid);
+	}
+
+	if (xe->info.has_fw_ver) {
+		get_ifwi_ver(xe);
+		len += scnprintf(buf + len, sizeof(buf) - len, "fw_ver=%016llx-%08x ",
+				 xe->fw_code_ver, xe->fw_data_ver);
+	}
+
+#ifdef MODULE
+	if (THIS_MODULE->srcversion)
+		len += scnprintf(buf + len, sizeof(buf) - len, "driver_ver=%s ",
+				 THIS_MODULE->srcversion);
+#endif
+
+	if (len)
+		xe_info(xe, "%s\n", buf);
+}
+
 /**
  * xe_device_probe_early: Device early probe
  * @xe: xe device instance
@@ -746,6 +787,8 @@ int xe_device_probe_early(struct xe_device *xe)
 	if (err)
 		return err;
 
+	probe_uid_fw_info(xe);
+
 	/*
 	 * Check for pcode uncore_init status to confirm if the SoC
 	 * initialization is complete. Until done, any MMIO or lmem access from
@@ -908,12 +951,6 @@ static int xe_debug_page_size_alloc_ctrl_init(struct xe_device *xe)
 }
 #endif
 
-static void xe_uid_probe(struct xe_device *xe)
-{
-	if (xe->info.has_device_uid)
-		xe->device_uid = xe_mmio_read64_2x32(xe_root_tile_mmio(xe), CRI_DEVICE_UID);
-}
-
 static void xe_device_force_wake_stop(struct xe_device *xe)
 {
 	struct xe_gt *gt;
@@ -930,8 +967,6 @@ int xe_device_probe(struct xe_device *xe)
 	int err;
 	u8 id;
 
-	xe_uid_probe(xe);
-
 	err = xe_pat_init_early(xe);
 	if (err)
 		return err;
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index 774bca3e6889..4fe5753a6be2 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -184,6 +184,8 @@ struct xe_device {
 		u8 has_fixed_vram_channels:1;
 		/** @info.has_flat_ccs: Whether flat CCS metadata is used */
 		u8 has_flat_ccs:1;
+		/** @info.has_fw_ver: Device has firmware version information */
+		u8 has_fw_ver:1;
 		/** @info.has_gsc_nvm: Device has gsc non-volatile memory */
 		u8 has_gsc_nvm:1;
 		/** @info.has_heci_cscfi: device has heci cscfi */
@@ -270,6 +272,10 @@ struct xe_device {
 
 	/** @device_uid: unique 64-bit GPU SOC identifier */
 	u64 device_uid;
+	/** @fw_code_ver: IFWI firmware code version */
+	u64 fw_code_ver;
+	/** @fw_data_ver: IFWI firmware data version */
+	u32 fw_data_ver;
 
 	/** @survivability: survivability information for device */
 	struct xe_survivability survivability;
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 8ca68dbf9af3..47bd647d8e63 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -494,6 +494,7 @@ static const struct xe_device_desc cri_desc = {
 	.has_driver_cper = true,
 	.has_drm_ras = true,
 	.has_flat_ccs = false,
+	.has_fw_ver = true,
 	.has_gsc_nvm = 1,
 	.has_i2c = true,
 	.has_mbx_power_limits = true,
@@ -832,6 +833,7 @@ static int xe_info_init_early(struct xe_device *xe,
 	xe->info.has_fixed_vram_channels = desc->has_fixed_vram_channels;
 	/* runtime fusing may force flat_ccs to disabled later */
 	xe->info.has_flat_ccs = desc->has_flat_ccs;
+	xe->info.has_fw_ver = desc->has_fw_ver;
 	xe->info.has_mbx_power_limits = desc->has_mbx_power_limits;
 	xe->info.has_mbx_thermal_info = desc->has_mbx_thermal_info;
 	xe->info.has_gsc_nvm = desc->has_gsc_nvm;
diff --git a/drivers/gpu/drm/xe/xe_pci_types.h b/drivers/gpu/drm/xe/xe_pci_types.h
index c00f0638906b..da90e25eab87 100644
--- a/drivers/gpu/drm/xe/xe_pci_types.h
+++ b/drivers/gpu/drm/xe/xe_pci_types.h
@@ -48,6 +48,7 @@ struct xe_device_desc {
 	u8 has_fan_control:1;
 	u8 has_fixed_vram_channels:1;
 	u8 has_flat_ccs:1;
+	u8 has_fw_ver:1;
 	u8 has_gsc_nvm:1;
 	u8 has_heci_gscfi:1;
 	u8 has_heci_cscfi:1;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index ae545d97fe06..746840241562 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -176,9 +176,7 @@ static struct intel_vsec_platform_info xe_vsec_info[] = {
 #define BMG_OOBMSM_0_WATCHER_OFFSET	0x18D8
 #define BMG_OOBMSM_1_TELEMETRY_OFFSET	0x1000
 
-#define CRI_IDX_TELEM_DISCOVERY		0x00
 #define CRI_IDX_TELEM_PUNIT		0x01
-#define CRI_IDX_TELEM_OOBMSM		0x02
 #define CRI_IDX_CRASHLOG_PUNIT		0x03
 #define CRI_IDX_WATCHER_OOBMSM		0x03  /* PUNIT and OOBMSM share this index */
 #define CRI_IDX_CRASHLOG_OOBMSM		0x04
-- 
2.47.1

