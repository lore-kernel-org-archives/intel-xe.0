Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA782606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eyJU5GfN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7672C10EA42;
	Thu, 17 Dec 2026 15:38:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB99C10EA42
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797521918; x=1829057918;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=NK0pjeKpsKztwBe5qSxFuZnckPdwju6AbGW/08RZ4pM=;
 b=eyJU5GfN1n1GrpKEMsXxetHC+sn3w5kPvX5L1+uEE+1Pz7p1/3iKsUa+
 dWKtShh9ChiIFdZ4PDqww6eAZPZ/F5osbk/YpW0ySH//6brMc5ey9Rh3u
 LdZ4MqvCOWMu+w/QY3GCuF0MGgR3mRzZIPh54oHHMjvsp4DAhRPz/48VP
 ot2TFSqzlevKrrbFKOTmMmMF2+CYP1PC+qpun08EgjJf8o6GdkyzNCQ2T
 cexg+heuaxIBPNeZDj5A01+cIOIlVl4cWgrxl2o00IsE7CIdwqO8Itsi4
 xyaNDrTGPi3Pvk3gont4hDOww/p2cHsHt17ALCx5D5isJaCbjVUfVS7eO g==;
X-CSE-ConnectionGUID: KCnOLED9QCO7oCb8VKF8FA==
X-CSE-MsgGUID: c6jdmhCoQmObTSonkJhymA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6694860"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6694860"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:38:37 -0800
X-CSE-ConnectionGUID: cp4TvL/cSRKz1HStDAWgOA==
X-CSE-MsgGUID: iXRDgBDiT6qqn96n7CpdDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9235742"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:38:34 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, riana.tauro@intel.com, sk.anirban@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 ravi.kishore.koppuravuri@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v3 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
Date: Thu, 17 Dec 2026 21:10:19 +0530
Message-Id: <20261217154020.1292492-2-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217154020.1292492-1-karthik.poosa@intel.com>
References: <20261217154020.1292492-1-karthik.poosa@intel.com>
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

Only input and label are exposed; critical and emergency limits are not.

Supported only on CRI, not on VFs.

v2:
 - Add missing PMT sample offset of composite temperature. (Rodrigo)
 - Change KernelVersion to 7.6 in hwmon documentation. (Rodrigo)
 - Changed warning log to debug. (Rodrigo)
 - Add a debug log for unsupported PMT temperature channels.

v3: Rebase.

Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---
 .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 19 +++++
 drivers/gpu/drm/xe/xe_hwmon.c                 | 76 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.c                  |  5 ++
 drivers/gpu/drm/xe/xe_vsec.h                  | 10 +++
 4 files changed, 110 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
index 81c0c8217d4a..091d7695f5a4 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
@@ -235,6 +235,25 @@ Description:	RO. VRAM channel temperature in millidegree Celsius.
 
 		Only supported for particular Intel Xe graphics platforms.
 
+What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_input
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	intel-xe@lists.freedesktop.org
+Description:	RO. Platform voltage regulator (VR 0-3) and composite
+		temperature respectively in millidegree Celsius.
+
+		Only supported for particular Intel Xe graphics platforms.
+
+What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_label
+Date:		December 2026
+KernelVersion:	7.6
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
index 30b2cbe9ec7a..55d2d4f82d78 100644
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
@@ -1171,6 +1179,59 @@ static u8 xe_hwmon_pcie_temp_index(const struct xe_hwmon *hwmon)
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
+		xe_dbg(hwmon->xe, "Unsupported temperature channel of PMT: %d\n", channel);
+		return -EOPNOTSUPP;
+	}
+
+	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
+	if (ret) {
+		xe_dbg(hwmon->xe, "PMT temp read failed: %d, channel %d\n", ret, channel);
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
@@ -2024,6 +2085,8 @@ static bool xe_hwmon_temp_probe(struct xe_hwmon *hwmon, int channel)
 		return hwmon->temp.count && !get_mc_temp(hwmon, NULL);
 	case CHANNEL_PCIE:
 		return hwmon->temp.count && !get_pcie_temp(hwmon, NULL);
+	case CHANNEL_VR_0...CHANNEL_COMPOSITE:
+		return !get_pmt_temp(hwmon, channel, NULL);
 	default:
 		return false;
 	}
@@ -2104,6 +2167,7 @@ xe_hwmon_temp_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 		case CHANNEL_MCTRL:
 		case CHANNEL_PCIE:
 		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
+		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
 			return hwmon->temp.available[channel] ? 0444 : 0;
 		default:
 			return 0;
@@ -2190,6 +2254,8 @@ xe_hwmon_temp_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
 			return get_mc_temp(hwmon, val);
 		case CHANNEL_PCIE:
 			return get_pcie_temp(hwmon, val);
+		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
+			return get_pmt_temp(hwmon, channel, val);
 		case CHANNEL_PKG:
 		case CHANNEL_VRAM:
 		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
@@ -2888,6 +2954,16 @@ static int xe_hwmon_read_label(struct device *dev,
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
index ae545d97fe06..c5c6e336de34 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -885,6 +885,11 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(110, 64, 0, 63),
 	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(111, 64, 0, 63),
 	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(112, 64, 0, 63),
+	[XE_PMT_VR_TEMP_0]			= XE_PMT_SAMPLE(28, 32, 0, 31),
+	[XE_PMT_VR_TEMP_1]			= XE_PMT_SAMPLE(28, 32, 32, 63),
+	[XE_PMT_VR_TEMP_2]			= XE_PMT_SAMPLE(29, 32, 0, 31),
+	[XE_PMT_VR_TEMP_3]			= XE_PMT_SAMPLE(29, 32, 32, 63),
+	[XE_PMT_COMPOSITE_TEMP]			= XE_PMT_SAMPLE(34, 32, 0, 31),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index bc37e5f0dbda..17b72441855e 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -27,6 +27,11 @@ struct xe_device;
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
@@ -49,6 +54,11 @@ enum xe_pmt_sample {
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

