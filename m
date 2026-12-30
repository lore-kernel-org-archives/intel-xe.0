Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6461606A335
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 07:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mVI8E/st
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C86A10E206;
	Wed, 30 Dec 2026 07:59:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5331410E269
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 07:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798617558; x=1830153558;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=MUFdYn5tyK9mBYhGZz1AWykK8vZ6Ab0kBqJkwyblFec=;
 b=mVI8E/stCY96wXdJorXZ581hfrtvqxBNv15r9IgDsGLrjYxN/fxphLKD
 bKlUSYnNo3lySVRG0ezLfSCIXUSQveCuByRMdg4uUQBHi5zrzMYKCQl8E
 WqDOW6wFdw4M1UUxyZ4e3JlzAKCk9mQRHWplswke9QZffiM1HL1c66tIb
 UA+Vnm7Ryd1SvwtvYO6LCBj5xHeb3KlFMCgw0UkF3Fgh5tlLcTyjQ5qUI
 d4GHEGNaO0eHu2we7jLiehghB54UpHP88qqqbfSypWjfbsEEJtAjWonTh
 ZKiVS812qdw0I8ZjuSHPpzqLFlaKaslAOJAjx2ZV8jCrBVFB2hHNcOum7 Q==;
X-CSE-ConnectionGUID: PIjfw7YtRCuvZkBtP+bVrQ==
X-CSE-MsgGUID: gPXE5sYRQdCTPve0OsMEIw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7562452"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7562452"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 23:59:18 -0800
X-CSE-ConnectionGUID: UH9Zf0ZwQ66fBVSHVGJ0yw==
X-CSE-MsgGUID: 269rrv8SSNWrJ8it/UqmDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="17435410"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 23:59:16 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v5 2/2] drm/xe/hwmon: Expose memory voltage
Date: Wed, 30 Dec 2026 13:32:11 +0530
Message-Id: <20261230080211.1670363-3-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230080211.1670363-1-karthik.poosa@intel.com>
References: <20261230080211.1670363-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v4:
 - Remove a unnecessary debug log. (Rodrigo)

v5:
 - Use xe_hwmon_pmt_check_fw() to return -ENODATA if ocode firmware is not
   loaded during PMT accesses. (Badal)
 - Correct spelling of memory voltages adding extra D. (sashiko)

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---
 .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 18 ++++++++
 drivers/gpu/drm/xe/xe_hwmon.c                 | 43 ++++++++++++++++++-
 drivers/gpu/drm/xe/xe_vsec.c                  |  2 +
 drivers/gpu/drm/xe/xe_vsec.h                  |  4 ++
 4 files changed, 66 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
index 255904586443..8b675bab125f 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
@@ -109,6 +109,24 @@ Description:	RO. Package current voltage in millivolt.
 
 		Only supported for particular Intel Xe graphics platforms.
 
+What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/in[2-3]_input
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	intel-xe@lists.freedesktop.org
+Description:	RO. Memory voltage in millivolt: VCCDDRQX and VCCDDRQ
+		for in2 to in3 respectively.
+
+		Only supported for particular Intel Xe graphics platforms.
+
+What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/in[2-3]_label
+Date:		December 2026
+KernelVersion:	7.6
+Contact:	intel-xe@lists.freedesktop.org
+Description:	RO. Label of the memory voltage channel: "mem_vccddrqx",
+		or "mem_vccddrq" for in2 to in3 respectively.
+
+		Only supported for particular Intel Xe graphics platforms.
+
 What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp2_crit
 Date:		January 2026
 KernelVersion:	7.0
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 02e889d69bfc..b16a0bb7ebe8 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -74,6 +74,12 @@ enum xe_fan_channel {
 	FAN_MAX,
 };
 
+/* inN channels following the card and pkg voltages */
+enum xe_in_mem_channel {
+	IN_MEM_VCCDDRQX = CHANNEL_PKG + 1,
+	IN_MEM_VCCDDRQ,
+};
+
 enum xe_temp_limit {
 	TEMP_LIMIT_PKG_SHUTDOWN,
 	TEMP_LIMIT_PKG_CRIT,
@@ -1085,7 +1091,8 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
 			   HWMON_P_MAX | HWMON_P_RATED_MAX | HWMON_P_LABEL | HWMON_P_CAP |
 			   HWMON_P_CAP_MAX),
 	HWMON_CHANNEL_INFO(curr, HWMON_C_LABEL, HWMON_C_CRIT | HWMON_C_LABEL),
-	HWMON_CHANNEL_INFO(in, HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL),
+	HWMON_CHANNEL_INFO(in, HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL,
+			   HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL),
 	HWMON_CHANNEL_INFO(energy, HWMON_E_INPUT | HWMON_E_LABEL, HWMON_E_INPUT | HWMON_E_LABEL),
 	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_MAX, HWMON_F_INPUT | HWMON_F_MAX,
 			   HWMON_F_INPUT | HWMON_F_MAX),
@@ -2062,6 +2069,32 @@ static void xe_hwmon_get_voltage(struct xe_hwmon *hwmon, int channel, long *valu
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
+	ret = xe_hwmon_pmt_check_fw(hwmon);
+	if (ret)
+		return ret;
+
+	ret = xe_pmt_read_sample(hwmon->xe, channel == IN_MEM_VCCDDRQX ? XE_PMT_VOLTAGE_VCCDDRQX :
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
@@ -2491,6 +2524,8 @@ xe_hwmon_in_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 	switch (attr) {
 	case hwmon_in_input:
 	case hwmon_in_label:
+		if (channel >= IN_MEM_VCCDDRQX && channel <= IN_MEM_VCCDDRQ)
+			return 0444;
 		return xe_reg_is_valid(xe_hwmon_get_reg(hwmon, REG_GT_PERF_STATUS,
 				       channel)) ? 0444 : 0;
 	default:
@@ -2503,6 +2538,8 @@ xe_hwmon_in_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
 {
 	switch (attr) {
 	case hwmon_in_input:
+		if (channel >= IN_MEM_VCCDDRQX && channel <= IN_MEM_VCCDDRQ)
+			return xe_hwmon_get_mem_voltage(hwmon, channel, val);
 		xe_hwmon_get_voltage(hwmon, channel, val);
 		return 0;
 	default:
@@ -2988,6 +3025,10 @@ static int xe_hwmon_read_label(struct device *dev,
 			*str = "card";
 		else if (channel == CHANNEL_PKG)
 			*str = "pkg";
+		else if (type == hwmon_in && channel == IN_MEM_VCCDDRQX)
+			*str = "mem_vccddrqx";
+		else if (type == hwmon_in && channel == IN_MEM_VCCDDRQ)
+			*str = "mem_vccddrq";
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

