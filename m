Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A5A606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMyWhALM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58FDC10F4C5;
	Mon, 21 Dec 2026 09:51:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E75F410E8C5
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 09:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797846676; x=1829382676;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=CcbTgtZ3hYdlrkj7T7EGqXJ8aZIES65mURMTb6LRdgg=;
 b=dMyWhALMuYotc5qlQCQ6r8Adk9ZWdKQt4PAFcwbw/hNPHdCc8pB32oVt
 0lOegLVzZIl+4/SJ1NVC+Pr53Y2AZhgDfB9brxqj6PIqP0iEguNNI0ZAf
 Iv820jHGHUvKzRfgJ/r+IB6xkRUxtF+XLpdCR7dBDycd7eK3h8/gShbtW
 FlkOfxpHxrJfG6fdSAtkrT/18ESmhFwC34ni6KVqMG6Ir695NVYQ5gEw4
 BriVEPKmfSGFCGOkjWe//TovQvX581663308U+FK98PoOwzazWxWvvIjm
 q20y3eKgVhDZKNGFMn75N6ypfOjuNWDdqMD5hVZaqEv1/rw6fAcZ1PMKc A==;
X-CSE-ConnectionGUID: N6ZwfSN8QtObDjhS2aBWfg==
X-CSE-MsgGUID: bYjt/m1vTJmM1KgEz6zzbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6931324"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6931324"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:51:16 -0800
X-CSE-ConnectionGUID: w6gwL2unRxOgcQNMXFoFgw==
X-CSE-MsgGUID: l8V5/JLDSj2dPGJOIO44UA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18592770"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:51:13 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v4 2/2] drm/xe/hwmon: Expose memory voltage
Date: Mon, 21 Dec 2026 15:22:52 +0530
Message-Id: <20261221095252.2775507-3-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221095252.2775507-1-karthik.poosa@intel.com>
References: <20261221095252.2775507-1-karthik.poosa@intel.com>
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

Expose memory voltages VCCDRQX, VCCDRQ, read from the PMT telemetry,
as in2_input to in3_input with labels, mem_vccdrqx and mem_vccdrq.

Each voltage is a 9-bit value in U1.8 format, converted to millivolts.

Supported on CRI, not on VFs.

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---

v2:
 - Change a xe_warn to xe_dbg in xe_hwmon_get_mem_voltage(). (Rodrigo)
 - Change KernelVersion to 7.6 in hwmon documentation. (Rodrigo)

v3:
 - Rebase.

v4:
 - Remove a unnecessary debug log. (Rodrigo)

 .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 18 +++++++++
 drivers/gpu/drm/xe/xe_hwmon.c                 | 39 ++++++++++++++++++-
 drivers/gpu/drm/xe/xe_vsec.c                  |  2 +
 drivers/gpu/drm/xe/xe_vsec.h                  |  4 ++
 4 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
index 255904586443..bbb75231cfa7 100644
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
index cba1e4e22b3a..0b54a23c39cc 100644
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
@@ -2049,6 +2056,28 @@ static void xe_hwmon_get_voltage(struct xe_hwmon *hwmon, int channel, long *valu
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
@@ -2478,6 +2507,8 @@ xe_hwmon_in_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 	switch (attr) {
 	case hwmon_in_input:
 	case hwmon_in_label:
+		if (channel >= IN_MEM_VCCDRQX && channel <= IN_MEM_VCCDRQ)
+			return !xe_hwmon_get_mem_voltage(hwmon, channel, NULL) ? 0444 : 0;
 		return xe_reg_is_valid(xe_hwmon_get_reg(hwmon, REG_GT_PERF_STATUS,
 				       channel)) ? 0444 : 0;
 	default:
@@ -2490,6 +2521,8 @@ xe_hwmon_in_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
 {
 	switch (attr) {
 	case hwmon_in_input:
+		if (channel >= IN_MEM_VCCDRQX && channel <= IN_MEM_VCCDRQ)
+			return xe_hwmon_get_mem_voltage(hwmon, channel, val);
 		xe_hwmon_get_voltage(hwmon, channel, val);
 		return 0;
 	default:
@@ -2975,6 +3008,10 @@ static int xe_hwmon_read_label(struct device *dev,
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

