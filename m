Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A565B606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 19:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jewZyKAK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66DBA10EBFB;
	Mon, 14 Dec 2026 19:21:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF6F110EBFB
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 19:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797276101; x=1828812101;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=DZeRgDgf/C+ooeR+eYNOB9KfPXEvak2PwsWtXyF0CKA=;
 b=jewZyKAKiSPc/vg/uGD3txBZSXxLfPRwNEW1vAR0C//NPDSK0xbHFzVj
 EuzoBvGcBFHhB6tHPr55tE3hMnwsMWWOoNSbZiTDr/7NJwAhKgi51YjQ2
 B6t/xu5QC8XL4eZa15iiMOzRGRx5IAav5IACSjw1lHMg+QZzKYtgj5eTH
 AUrHKeJySf9iuKGOXQnWoi2oZLIEuGs82EfixsfheeC8+zFOvz0otJC2X
 1mViKvArFGkWMl+0tAxgov8eEyViYpPaVT3bOtL5g/u8zn9QyfkgtQnjL
 7HbQoc3eW4Stkm0mMXbglztKr+4NCYATU8RTc17OT5c6ZJu+2Vt791YjU Q==;
X-CSE-ConnectionGUID: 2zzeJmIBTkO+See9tDzEog==
X-CSE-MsgGUID: xRvkv+t0RCWAJ0z8F00W9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6284725"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6284725"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:21:41 -0800
X-CSE-ConnectionGUID: +7ZuvvKFTSiaCREJLDSBmQ==
X-CSE-MsgGUID: AmIQ1C+mQ12FD7OL1Ob1OQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16941118"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 11:21:38 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v1 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
Date: Tue, 15 Dec 2026 00:53:16 +0530
Message-Id: <20261214192317.3797978-2-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214192317.3797978-1-karthik.poosa@intel.com>
References: <20261214192317.3797978-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose temperatures of platform voltage regulators VR 0-3 and composite
temperature, read from PMT telemetry, as temp86_input to temp90_input
with labels vr_0 to vr_3 and composite.
Channels are placed after the VRAM channels to keep the existing
temperature channel numbering unchanged.

Only input and label are exposed for now; critical and emergency limits
are not.

Supported only on CRI, not on VFs.

Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---
 .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 19 +++++
 drivers/gpu/drm/xe/xe_hwmon.c                 | 75 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.c                  |  4 +
 drivers/gpu/drm/xe/xe_vsec.h                  | 10 +++
 4 files changed, 108 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
index 81c0c8217d4a..7a14ac8c90a2 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
@@ -235,6 +235,25 @@ Description:	RO. VRAM channel temperature in millidegree Celsius.
 
 		Only supported for particular Intel Xe graphics platforms.
 
+What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_input
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	intel-xe@lists.freedesktop.org
+Description:	RO. Platform voltage regulator (VR 0-3) and composite
+		temperature respectively in millidegree Celsius.
+
+		Only supported for particular Intel Xe graphics platforms.
+
+What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_label
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	intel-xe@lists.freedesktop.org
+Description:	RO. Label of the platform voltage regulator and composite
+		temperature channels: "vr_0", "vr_1", "vr_2", "vr_3"
+		"composite" for temp86 to temp90 respectively.
+
+		Only supported for particular Intel Xe graphics platforms.
+
 What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/fan1_input
 Date:		March 2025
 KernelVersion:	6.16
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 30b2cbe9ec7a..7b5e3fb3c1c5 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -58,6 +58,11 @@ enum xe_hwmon_channel {
 	CHANNEL_VRAM_N,
 	/* Compile-time upper bound; actual channel count is hwmon->temp.vram_count */
 	CHANNEL_VRAM_N_MAX = CHANNEL_VRAM_N + MAX_VRAM_CHANNELS - 1,
+	CHANNEL_VR_0,
+	CHANNEL_VR_1,
+	CHANNEL_VR_2,
+	CHANNEL_VR_3,
+	CHANNEL_COMPOSITE,
 	CHANNEL_MAX,
 };
 
@@ -1055,6 +1060,7 @@ static const u32 hwmon_temp_config[CHANNEL_MAX + 1] = {
 					 HWMON_T_INPUT | HWMON_T_LABEL,
 	[CHANNEL_VRAM_N ... CHANNEL_VRAM_N_MAX] = HWMON_T_CRIT | HWMON_T_EMERGENCY |
 							 HWMON_T_INPUT | HWMON_T_LABEL,
+	[CHANNEL_VR_0 ... CHANNEL_COMPOSITE] = HWMON_T_INPUT | HWMON_T_LABEL,
 	[CHANNEL_MAX] = 0, /* hwmon config terminator */
 };
 
@@ -1080,6 +1086,8 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
 	NULL
 };
 
+static int xe_hwmon_temperature_decode(u32 reg_val, long *temperature);
+
 static int xe_hwmon_pcode_read_thermal_info(struct xe_hwmon *hwmon)
 {
 	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
@@ -1171,6 +1179,58 @@ static u8 xe_hwmon_pcie_temp_index(const struct xe_hwmon *hwmon)
 	return TEMP_INDEX_PCIE;
 }
 
+/* Platform VR temperature from PMT in IEEE 754 format. */
+static int get_pmt_temp(struct xe_hwmon *hwmon, int channel, long *val)
+{
+	enum xe_pmt_sample sample;
+	u64 pmt_val;
+	long temperature;
+	int ret;
+
+	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform != XE_CRESCENTISLAND)
+		return -EOPNOTSUPP;
+
+	switch (channel) {
+	case CHANNEL_VR_0:
+		sample = XE_PMT_VR_TEMP_0;
+		break;
+	case CHANNEL_VR_1:
+		sample = XE_PMT_VR_TEMP_1;
+		break;
+	case CHANNEL_VR_2:
+		sample = XE_PMT_VR_TEMP_2;
+		break;
+	case CHANNEL_VR_3:
+		sample = XE_PMT_VR_TEMP_3;
+		break;
+	case CHANNEL_COMPOSITE:
+		sample = XE_PMT_COMPOSITE_TEMP;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
+	if (ret) {
+		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
+		return ret;
+	}
+
+	if (mmio_temp_valid(hwmon, (u32)pmt_val) &&
+	    !xe_hwmon_temperature_decode((u32)pmt_val, &temperature)) {
+		if (val)
+			*val = temperature;
+		xe_dbg(hwmon->xe, "VR temperature for channel %d: %ld\n", channel,
+		       temperature);
+	} else {
+		if (val)
+			*val = 0;
+		return -ENODATA;
+	}
+
+	return 0;
+}
+
 static int get_mc_temp(struct xe_hwmon *hwmon, long *val)
 {
 	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
@@ -2024,6 +2084,8 @@ static bool xe_hwmon_temp_probe(struct xe_hwmon *hwmon, int channel)
 		return hwmon->temp.count && !get_mc_temp(hwmon, NULL);
 	case CHANNEL_PCIE:
 		return hwmon->temp.count && !get_pcie_temp(hwmon, NULL);
+	case CHANNEL_VR_0...CHANNEL_COMPOSITE:
+		return !get_pmt_temp(hwmon, channel, NULL);
 	default:
 		return false;
 	}
@@ -2104,6 +2166,7 @@ xe_hwmon_temp_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 		case CHANNEL_MCTRL:
 		case CHANNEL_PCIE:
 		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
+		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
 			return hwmon->temp.available[channel] ? 0444 : 0;
 		default:
 			return 0;
@@ -2190,6 +2253,8 @@ xe_hwmon_temp_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
 			return get_mc_temp(hwmon, val);
 		case CHANNEL_PCIE:
 			return get_pcie_temp(hwmon, val);
+		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
+			return get_pmt_temp(hwmon, channel, val);
 		case CHANNEL_PKG:
 		case CHANNEL_VRAM:
 		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
@@ -2888,6 +2953,16 @@ static int xe_hwmon_read_label(struct device *dev,
 			*str = "mctrl";
 		else if (channel == CHANNEL_PCIE)
 			*str = "pcie";
+		else if (channel == CHANNEL_VR_0)
+			*str = "vr_0";
+		else if (channel == CHANNEL_VR_1)
+			*str = "vr_1";
+		else if (channel == CHANNEL_VR_2)
+			*str = "vr_2";
+		else if (channel == CHANNEL_VR_3)
+			*str = "vr_3";
+		else if (channel == CHANNEL_COMPOSITE)
+			*str = "composite";
 		else if (in_range(channel, CHANNEL_VRAM_N, hwmon->temp.vram_count))
 			*str = hwmon->temp.vram_label[channel - CHANNEL_VRAM_N];
 		else
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index d6c2c92d2d71..55f4aad5123e 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -846,6 +846,10 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
 	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
 	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
+	[XE_PMT_VR_TEMP_0]			= XE_PMT_SAMPLE(28, 32, 0, 31),
+	[XE_PMT_VR_TEMP_1]			= XE_PMT_SAMPLE(28, 32, 32, 63),
+	[XE_PMT_VR_TEMP_2]			= XE_PMT_SAMPLE(29, 32, 0, 31),
+	[XE_PMT_VR_TEMP_3]			= XE_PMT_SAMPLE(29, 32, 32, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index ac8f84912aae..c07aceb99175 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -26,6 +26,11 @@ struct xe_device;
  * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
  * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
  * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
+ * @XE_PMT_VR_TEMP_0: VR temperature 0
+ * @XE_PMT_VR_TEMP_1: VR temperature 1
+ * @XE_PMT_VR_TEMP_2: VR temperature 2
+ * @XE_PMT_VR_TEMP_3: VR temperature 3
+ * @XE_PMT_COMPOSITE_TEMP: composite temperature
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -48,6 +53,11 @@ enum xe_pmt_sample {
 	XE_PMT_PCIE_LINK_L0_RESIDENCY,
 	XE_PMT_PCIE_LINK_L1_RESIDENCY,
 	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
+	XE_PMT_VR_TEMP_0,
+	XE_PMT_VR_TEMP_1,
+	XE_PMT_VR_TEMP_2,
+	XE_PMT_VR_TEMP_3,
+	XE_PMT_COMPOSITE_TEMP,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.34.1

