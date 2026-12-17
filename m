Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831F3606A323
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X1OEaCHc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44E6110E5B0;
	Thu, 17 Dec 2026 15:38:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2515F1131A8
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797521921; x=1829057921;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=OLBj+lte9W0nevg9FG20DM51Olf+mwaHSXoorXCXZQo=;
 b=X1OEaCHctDl0jZFxchn41ZFNg9YizRm/NLuxt0XABT+0DM7qNdOg7kjc
 YylAQ5WYOGLaYowYyJRQpYssmHib2fpCh0I61yjmMRJwwBbwgr1mlix8Y
 K0pPGwa9y3zI4lkaWLVaJ6WnU8zo2XBfl2QmqUrOBQRd74y+H1+LlOPOB
 mRMWAnd+XMzWNM9X0wIu86NL9l+CmtKXiizuRJX8YN/Sci6TO03SlJPUV
 JgyJ0Ap/VAb0gZbLX85UoiUic+MR04qPK8Ih6eamhWFu6uyuK8/z8aNDb
 dPjDSUwG7O0tfc2yNElrKZeK2GfeROuke5iv6PDdqbGelrwmwoHXy0BTX g==;
X-CSE-ConnectionGUID: CT5gR7c0Szyip/X0Q19bXg==
X-CSE-MsgGUID: A7kbEm3uQqyyxknaaWNGrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6694883"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6694883"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:38:40 -0800
X-CSE-ConnectionGUID: GHbTU6KgSha4eLQKDcNipg==
X-CSE-MsgGUID: /IrogQrTTkSOhVJxjVnlUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9235755"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:38:37 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, riana.tauro@intel.com, sk.anirban@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 ravi.kishore.koppuravuri@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v3 2/2] drm/xe/hwmon: Expose memory voltage
Date: Thu, 17 Dec 2026 21:10:20 +0530
Message-Id: <20261217154020.1292492-3-karthik.poosa@intel.com>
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

Expose memory voltages VCCDRQX, VCCDRQ, read from the PMT telemetry,
as in2_input to in3_input with labels, mem_vccdrqx and mem_vccdrq.

Each voltage is a 9-bit value in U1.8 format, converted to millivolts.

Supported on CRI, not on VFs.

v2:
 - Change a xe_warn to xe_dbg in xe_hwmon_get_mem_voltage(). (Rodrigo)
 - Change KernelVersion to 7.6 in hwmon documentation. (Rodrigo)

v3:
 - Rebase.

Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---
 .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 18 +++++++++
 drivers/gpu/drm/xe/xe_hwmon.c                 | 40 ++++++++++++++++++-
 drivers/gpu/drm/xe/xe_vsec.c                  |  2 +
 drivers/gpu/drm/xe/xe_vsec.h                  |  4 ++
 4 files changed, 63 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
index 091d7695f5a4..b452881bde2c 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
@@ -109,6 +109,24 @@ Description:	RO. Package current voltage in millivolt.
 
 		Only supported for particular Intel Xe graphics platforms.
 
+What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/in[2-3]_input
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	intel-xe@lists.freedesktop.org
+Description:	RO. Memory voltage in millivolt: VCCDRQX and VCCDRQ
+		for in2 to in3 respectively.
+
+		Only supported for particular Intel Xe graphics platforms.
+
+What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/in[2-3]_label
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	intel-xe@lists.freedesktop.org
+Description:	RO. Label of the memory voltage channel: "mem_vccdrqx",
+		or "mem_vccdrq" for in2 to in3 respectively.
+
+		Only supported for particular Intel Xe graphics platforms.
+
 What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp2_crit
 Date:		January 2026
 KernelVersion:	7.0
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 55d2d4f82d78..75d359745c12 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -73,6 +73,12 @@ enum xe_fan_channel {
 	FAN_MAX,
 };
 
+/* inN channels following the card and pkg voltages */
+enum xe_in_mem_channel {
+	IN_MEM_VCCDRQX = CHANNEL_PKG + 1,
+	IN_MEM_VCCDRQ,
+};
+
 enum xe_temp_limit {
 	TEMP_LIMIT_PKG_SHUTDOWN,
 	TEMP_LIMIT_PKG_CRIT,
@@ -1076,7 +1082,8 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
 			   HWMON_P_MAX | HWMON_P_RATED_MAX | HWMON_P_LABEL | HWMON_P_CAP |
 			   HWMON_P_CAP_MAX),
 	HWMON_CHANNEL_INFO(curr, HWMON_C_LABEL, HWMON_C_CRIT | HWMON_C_LABEL),
-	HWMON_CHANNEL_INFO(in, HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL),
+	HWMON_CHANNEL_INFO(in, HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL,
+			   HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL),
 	HWMON_CHANNEL_INFO(energy, HWMON_E_INPUT | HWMON_E_LABEL, HWMON_E_INPUT | HWMON_E_LABEL),
 	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_MAX, HWMON_F_INPUT | HWMON_F_MAX,
 			   HWMON_F_INPUT | HWMON_F_MAX),
@@ -2051,6 +2058,29 @@ static void xe_hwmon_get_voltage(struct xe_hwmon *hwmon, int channel, long *valu
 	*value = DIV_ROUND_CLOSEST(REG_FIELD_GET(VOLTAGE_MASK, reg_val) * 2500, SF_VOLTAGE);
 }
 
+/* Memory voltages from PMT VRAM state in U1.8 format. */
+static int xe_hwmon_get_mem_voltage(struct xe_hwmon *hwmon, int channel, long *value)
+{
+	u64 pmt_val;
+	int ret;
+
+	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform != XE_CRESCENTISLAND)
+		return -EOPNOTSUPP;
+
+	ret = xe_pmt_read_sample(hwmon->xe, channel == IN_MEM_VCCDRQX ? XE_PMT_VOLTAGE_VCCDDRQX :
+				 XE_PMT_VOLTAGE_VCCDDRQ, &pmt_val);
+	if (ret) {
+		xe_dbg(hwmon->xe, "mem voltage read from PMT failed: %d\n", ret);
+		return ret;
+	}
+	xe_dbg(hwmon->xe, "mem voltage read from PMT : 0x%llx\n", pmt_val);
+
+	if (value)
+		*value = DIV_ROUND_CLOSEST(pmt_val * SF_VOLTAGE, 1 << 8);
+
+	return 0;
+}
+
 static bool xe_hwmon_temp_probe(struct xe_hwmon *hwmon, int channel)
 {
 	struct xe_mmio *mmio = xe_root_tile_mmio(hwmon->xe);
@@ -2480,6 +2510,8 @@ xe_hwmon_in_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 	switch (attr) {
 	case hwmon_in_input:
 	case hwmon_in_label:
+		if (channel >= IN_MEM_VCCDRQX && channel <= IN_MEM_VCCDRQ)
+			return !xe_hwmon_get_mem_voltage(hwmon, channel, NULL) ? 0444 : 0;
 		return xe_reg_is_valid(xe_hwmon_get_reg(hwmon, REG_GT_PERF_STATUS,
 				       channel)) ? 0444 : 0;
 	default:
@@ -2492,6 +2524,8 @@ xe_hwmon_in_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
 {
 	switch (attr) {
 	case hwmon_in_input:
+		if (channel >= IN_MEM_VCCDRQX && channel <= IN_MEM_VCCDRQ)
+			return xe_hwmon_get_mem_voltage(hwmon, channel, val);
 		xe_hwmon_get_voltage(hwmon, channel, val);
 		return 0;
 	default:
@@ -2977,6 +3011,10 @@ static int xe_hwmon_read_label(struct device *dev,
 			*str = "card";
 		else if (channel == CHANNEL_PKG)
 			*str = "pkg";
+		else if (type == hwmon_in && channel == IN_MEM_VCCDRQX)
+			*str = "mem_vccdrqx";
+		else if (type == hwmon_in && channel == IN_MEM_VCCDRQ)
+			*str = "mem_vccdrq";
 		return 0;
 	default:
 		return -EOPNOTSUPP;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index c5c6e336de34..e6a4b1f024cb 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -890,6 +890,8 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_VR_TEMP_2]			= XE_PMT_SAMPLE(29, 32, 0, 31),
 	[XE_PMT_VR_TEMP_3]			= XE_PMT_SAMPLE(29, 32, 32, 63),
 	[XE_PMT_COMPOSITE_TEMP]			= XE_PMT_SAMPLE(34, 32, 0, 31),
+	[XE_PMT_VOLTAGE_VCCDDRQX]		= XE_PMT_SAMPLE(7, 9, 32, 40),
+	[XE_PMT_VOLTAGE_VCCDDRQ]		= XE_PMT_SAMPLE(7, 9, 50, 58),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 17b72441855e..8343fecaa520 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -32,6 +32,8 @@ struct xe_device;
  * @XE_PMT_VR_TEMP_2: VR temperature 2
  * @XE_PMT_VR_TEMP_3: VR temperature 3
  * @XE_PMT_COMPOSITE_TEMP: composite temperature
+ * @XE_PMT_VOLTAGE_VCCDDRQX: voltage of VCCDDRQX
+ * @XE_PMT_VOLTAGE_VCCDDRQ: voltage of VCCDDRQ
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -59,6 +61,8 @@ enum xe_pmt_sample {
 	XE_PMT_VR_TEMP_2,
 	XE_PMT_VR_TEMP_3,
 	XE_PMT_COMPOSITE_TEMP,
+	XE_PMT_VOLTAGE_VCCDDRQX,
+	XE_PMT_VOLTAGE_VCCDDRQ,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.34.1

