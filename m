Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90913606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 04:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nOJbcayq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5703610E5DA;
	Tue, 15 Dec 2026 04:51:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3B9F10E5DA
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 04:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797310260; x=1828846260;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=R6TqXGKf2IEMf+rKIrn4yR5vEyA07D6/mnONXdp4LPg=;
 b=nOJbcayqipOyzb57jCJZhVnCcazr7/A9yL27ImzwUAgBKdJBpvl9QihU
 D+piY6AAet7EPvutex5gSk84Wd/88PP2/S/vZOhQsEA7XFs+MMmFjrQ+o
 ixBHj0/IdyQBhcQ2KxOWetd/wHIAkVo595OEF+huW+eCFv0GMcIJAqCqW
 VgfHCEeukaerqKWWfwaMs2eoFjv/4rntFgLoM/8JNIlBNRZku+k3CA62u
 UkdsgDlgTZv61EIxI9iNaJSnnHx//F6M2LWNK6e1cS5apViGH81zwgBQB
 st9aZ1UpC0gEJtW6euKTSEC4FVcfNjM+QQHE4rqEa/2spqe9lIXp4BSI3 g==;
X-CSE-ConnectionGUID: 1wydcCmaRmKjnWhgAMvQAA==
X-CSE-MsgGUID: hmkaevlsTFCZNa7cqN7ELQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6206121"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6206121"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:51:00 -0800
X-CSE-ConnectionGUID: D1IktcmoQ7q0KGtfh/QPBQ==
X-CSE-MsgGUID: mwIRTmOISIK/2PMJbBkQWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="18593880"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:50:57 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v2 2/2] drm/xe/hwmon: Expose memory voltage
Date: Tue, 15 Dec 2026 10:22:37 +0530
Message-Id: <20261215045237.3924302-3-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215045237.3924302-1-karthik.poosa@intel.com>
References: <20261215045237.3924302-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose memory voltages VCCDRQX, VCCDRQ, read from the PMT telemetry,
as in2_input to in3_input with labels, mem_vccdrqx and mem_vccdrq.

Each voltage is a 9-bit value in U1.8 format, converted to millivolts.

Supported on CRI, not on VFs.

Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---

v2:
 - Change a xe_warn to xe_dbg in xe_hwmon_get_mem_voltage(). (Rodrigo)
 - Change KernelVersion to 7.6 in hwmon documentation. (Rodrigo)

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
index b146266d9cf7..aa5f19a8fa73 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -863,6 +863,8 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_VR_TEMP_2]			= XE_PMT_SAMPLE(29, 32, 0, 31),
 	[XE_PMT_VR_TEMP_3]			= XE_PMT_SAMPLE(29, 32, 32, 63),
 	[XE_PMT_COMPOSITE_TEMP]			= XE_PMT_SAMPLE(34, 32, 0, 31),
+	[XE_PMT_VOLTAGE_VCCDDRQX]		= XE_PMT_SAMPLE(7, 9, 32, 40),
+	[XE_PMT_VOLTAGE_VCCDDRQ]		= XE_PMT_SAMPLE(7, 9, 50, 58),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index c07aceb99175..c8d1bc0dc2f5 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -31,6 +31,8 @@ struct xe_device;
  * @XE_PMT_VR_TEMP_2: VR temperature 2
  * @XE_PMT_VR_TEMP_3: VR temperature 3
  * @XE_PMT_COMPOSITE_TEMP: composite temperature
+ * @XE_PMT_VOLTAGE_VCCDDRQX: voltage of VCCDDRQX
+ * @XE_PMT_VOLTAGE_VCCDDRQ: voltage of VCCDDRQ
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -58,6 +60,8 @@ enum xe_pmt_sample {
 	XE_PMT_VR_TEMP_2,
 	XE_PMT_VR_TEMP_3,
 	XE_PMT_COMPOSITE_TEMP,
+	XE_PMT_VOLTAGE_VCCDDRQX,
+	XE_PMT_VOLTAGE_VCCDDRQ,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.34.1

