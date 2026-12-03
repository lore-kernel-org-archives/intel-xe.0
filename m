Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D26606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 09:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cF6BDvqs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73EFD1120FA;
	Thu,  3 Dec 2026 09:05:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 189521120FA
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 09:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796288751; x=1827824751;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ymWoqJMM/qZj9roaONF+B4+0WvCUXNGII+c/BjyYev4=;
 b=cF6BDvqsm9C0Ini3wjqaobeeBtILA/qJz4FxFFTrset4G660nWNmaJVu
 FnL+pVvWxKSpVRJuuWTViRmyrsiD3JchvKcaDCWG7Q5nwb2AeBPL5E3IC
 zW1l7LyIKfYBZ2QwpWRCAWQx/OrzYxYxW+olkkNGBqlBKRnHX3E0NTyGv
 Q3fWv2qSnrfWLH31Qnt/NjqVa5qtkZZtSa4w8/zzOCNIS4p1UkLQN/fZ8
 GPoUA4Sf2KzNGcoy0nmS7FJWM2xCeVe5Fthkpn2WXiziW/BlnRNgbK856
 qzlJ5XN7zsUnKNhnnzHLxded4caIbXHo0NiO+5mwDHHYIUFi5R7eC9Seu Q==;
X-CSE-ConnectionGUID: AIWZiv/7QXqGx7gUBIYjPg==
X-CSE-MsgGUID: vje36aCVQAyeS/QbUXhfQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5254279"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5254279"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 01:05:46 -0800
X-CSE-ConnectionGUID: WwsLsRSYTRqV9lSoPT7z5g==
X-CSE-MsgGUID: xn1ZkyPhQ4OXWopNzBX0Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="15730401"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 01:05:43 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH v11 09/11] drm/xe/hwmon: Restore fan user tables after resume
Date: Thu,  3 Dec 2026 14:37:03 +0530
Message-Id: <20261203090705.2500610-10-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203090705.2500610-1-karthik.poosa@intel.com>
References: <20261203090705.2500610-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Preserve active manual and full-speed fan tables and
tjmax_fan_control_enable across system suspend, runtime D3cold, and FLR.

On resume, restore the cached table without waiting for the late-bound
fan-control firmware, which reloads asynchronously. If restoration fails,
fall back to stock fan control.

Reviewed-by: Badal Nilawar <badal.nilawar@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---

v2: Use xe_pcode_read() instead of xe_pcode_read_timeout().

v3:
 - Use u32 for the point index. (Soham)
 - Say "user table point" in suspend warnings. (Soham)
 - Sort the xe_hwmon.h include. (Soham)
 - Call the system PM hooks from xe_device_suspend() and
   xe_device_resume() after the upstream refactor, so FLR also
   restores the table.
 - Check d3cold.allowed only for runtime PM; system suspend always
   loses the table.
 - Pass hwmon to IS_FAN_ENABLED().

v4:
 - Avoid fan-table reads during suspend. (Badal)
 - Fall back to the stock fan table on user-table restore failure.

v5:
 - Do not flush the late-binding work from xe_late_bind_pm_resume();
   it can deadlock against the MEI device resume. (sashiko)
 - Drop the duplicate stock fallback in xe_hwmon_resume(). (sashiko)

v6: Preserve fan TjMax control across suspend and resume. (Soham)

 drivers/gpu/drm/xe/xe_device.c    |   3 +
 drivers/gpu/drm/xe/xe_hwmon.c     | 145 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_hwmon.h     |   4 +
 drivers/gpu/drm/xe/xe_pcode_api.h |   6 +-
 drivers/gpu/drm/xe/xe_pm.c        |  11 ++-
 5 files changed, 163 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index af96394b4b31..fd7b0cedfd21 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1436,6 +1436,8 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 
 	xe_late_bind_pm_suspend(&xe->late_bind);
 
+	xe_hwmon_suspend(xe, false);
+
 	for_each_gt(gt, xe, id)
 		xe_gt_suspend_prepare(gt);
 
@@ -1572,6 +1574,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
 	xe_pxp_pm_resume(xe->pxp);
 
 	xe_late_bind_pm_resume(&xe->late_bind);
+	xe_hwmon_resume(xe, false);
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 1891b0006000..236df4c039c7 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -160,6 +160,18 @@ enum xe_fan_pwm_enable_mode {
 	XE_FAN_PWM_UNINITIALIZED = 0xff,
 };
 
+/**
+ * enum xe_tjmax_fan_control_state - saved TjMax fan-control state
+ */
+enum xe_tjmax_fan_control_state {
+	/** @XE_TJMAX_FAN_CONTROL_UNKNOWN: no state to restore */
+	XE_TJMAX_FAN_CONTROL_UNKNOWN,
+	/** @XE_TJMAX_FAN_CONTROL_DISABLED: state was disabled before suspend */
+	XE_TJMAX_FAN_CONTROL_DISABLED,
+	/** @XE_TJMAX_FAN_CONTROL_ENABLED: state was enabled before suspend */
+	XE_TJMAX_FAN_CONTROL_ENABLED,
+};
+
 /**
  * enum fan_table_type - fan table types tracked per fan
  */
@@ -224,6 +236,8 @@ struct xe_hwmon_fan_info {
 	u32 max_rps;
 	/** @pwm_enable_mode: current xe_fan_pwm_enable_mode */
 	u8 pwm_enable_mode;
+	/** @restore_user_table: restore user fan table on next resume */
+	bool restore_user_table;
 };
 
 /**
@@ -284,6 +298,8 @@ struct xe_hwmon {
 	u32 pl2_on_boot[CHANNEL_MAX];
 	/** @temp: Temperature info */
 	struct xe_hwmon_thermal_info temp;
+	/** @tjmax_fan_control_state: saved TjMax fan-control state */
+	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
 	/** @curve_sda: fan curve sensor attributes */
 	struct sensor_device_attribute curve_sda[XE_CURVE_ATTRS];
 	/** @curve_names: names of the fan curve sensor attributes */
@@ -2893,6 +2909,8 @@ int xe_hwmon_register(struct xe_device *xe)
 	if (!hwmon)
 		return -ENOMEM;
 
+	hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
+
 	/* Zero is XE_FAN_PWM_FULL_SPEED; stay unset until the stock table is read. */
 	for (fan = 0; fan < FAN_MAX; fan++)
 		hwmon->fi[fan].pwm_enable_mode = XE_FAN_PWM_UNINITIALIZED;
@@ -2949,4 +2967,131 @@ void xe_hwmon_unregister(struct xe_device *xe)
 	hwmon_device_unregister(xe->hwmon->hwmon_dev);
 	xe->hwmon = NULL;
 }
+
+/**
+ * xe_hwmon_suspend - Save hwmon state before suspend
+ * @xe: xe device instance
+ * @runtime: true for runtime suspend, false for system suspend or FLR prepare
+ *
+ * Save any hwmon runtime state that must survive PM suspend transitions.
+ */
+void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
+{
+	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
+	int fan;
+
+	if (!hwmon || !xe->info.has_fan_control)
+		return;
+
+	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
+	if (runtime && !xe->d3cold.allowed) {
+		xe_dbg(xe, "d3cold not allowed, skipping fan state snapshot\n");
+		return;
+	}
+
+	guard(mutex)(&hwmon->hwmon_lock);
+
+	if (!runtime || xe->d3cold.allowed) {
+		u32 val = 0;
+		int ret;
+
+		hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
+
+		ret = xe_pcode_read(xe_device_get_root_tile(xe),
+				    PCODE_MBOX(FAN_SPEED_CONTROL,
+					       FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
+				    &val, NULL);
+		if (ret) {
+			xe_warn(xe, "failed to save fan tjmax control, ret=%d\n", ret);
+		} else {
+			hwmon->tjmax_fan_control_state =
+				(val & TJMAX_FAN_CONTROL_ENABLE) ?
+				XE_TJMAX_FAN_CONTROL_ENABLED :
+				XE_TJMAX_FAN_CONTROL_DISABLED;
+		}
+	}
+
+	for (fan = 0; fan < FAN_MAX; fan++) {
+		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
+		u32 point_count = fi->fan_table[USER_FAN_TABLE].point_count;
+
+		if (!IS_FAN_ENABLED(hwmon, fan))
+			continue;
+
+		fi->restore_user_table = false;
+		if (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
+		    fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED)
+			continue;
+
+		if (point_count < MIN_FAN_CONTROL_POINTS ||
+		    point_count > MAX_FAN_CONTROL_POINTS)
+			continue;
+		fi->restore_user_table = true;
+		xe_dbg(hwmon->xe,
+		       "fan %d cached user table marked for restore, point_count=%u\n", fan,
+		       point_count);
+	}
+}
+
+/**
+ * xe_hwmon_resume - Restore hwmon state after resume
+ * @xe: xe device instance
+ * @runtime: true for runtime resume, false for system resume or FLR done
+ *
+ * Restore any hwmon runtime state that was saved across suspend.
+ */
+void xe_hwmon_resume(struct xe_device *xe, bool runtime)
+{
+	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
+	int fan;
+
+	if (!hwmon || !xe->info.has_fan_control)
+		return;
+
+	if (runtime && !xe->d3cold.allowed) {
+		xe_dbg(xe, "d3cold not allowed, skipping fan state restore\n");
+		return;
+	}
+
+	guard(mutex)(&hwmon->hwmon_lock);
+
+	if (hwmon->tjmax_fan_control_state != XE_TJMAX_FAN_CONTROL_UNKNOWN) {
+		bool enable = hwmon->tjmax_fan_control_state == XE_TJMAX_FAN_CONTROL_ENABLED;
+		int ret = xe_pcode_write(xe_device_get_root_tile(xe),
+					 PCODE_MBOX(FAN_SPEED_CONTROL,
+						    FSC_WRITE_TJMAX_FAN_CONTROL_MODE, 0),
+					 enable);
+		if (ret)
+			xe_warn(xe, "failed to restore fan tjmax control, ret=%d\n", ret);
+		else
+			hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
+	}
+
+	for (fan = 0; fan < FAN_MAX; fan++) {
+		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
+		int ret;
+
+		if (!IS_FAN_ENABLED(hwmon, fan))
+			continue;
+
+		if (!fi->restore_user_table) {
+			xe_dbg(xe, "fan %d user table restore not required\n", fan);
+			continue;
+		}
+
+		/* Re-program cached user-table settings for fans active before suspend. */
+		ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
+						       fi->pwm_enable_mode == XE_FAN_PWM_FULL_SPEED,
+						       USER_FAN_TABLE);
+		fi->restore_user_table = false;
+		if (ret) {
+			xe_warn(xe, "failed to restore fan %d user table after resume, ret=%d\n",
+				fan, ret);
+			continue;
+		}
+
+		xe_dbg(xe, "fan %d user table restored\n", fan);
+	}
+}
+
 MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
index e67e0134f02a..50874b6b6527 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.h
+++ b/drivers/gpu/drm/xe/xe_hwmon.h
@@ -13,9 +13,13 @@ struct xe_device;
 #if IS_REACHABLE(CONFIG_HWMON)
 int xe_hwmon_register(struct xe_device *xe);
 void xe_hwmon_unregister(struct xe_device *xe);
+void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
+void xe_hwmon_resume(struct xe_device *xe, bool runtime);
 #else
 static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
 static inline void xe_hwmon_unregister(struct xe_device *xe) { }
+static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
+static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
 #endif
 
 #endif /* _XE_HWMON_H_ */
diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
index a217256f9e9d..b950bb064b01 100644
--- a/drivers/gpu/drm/xe/xe_pcode_api.h
+++ b/drivers/gpu/drm/xe/xe_pcode_api.h
@@ -93,11 +93,11 @@
 #define     FSC_READ_STOCK_FAN_CONTROL_POINTS	0x5
 #define     FSC_READ_USER_FAN_CONTROL_POINTS	0x6
 #define     FSC_READ_FAN_TABLE			0x7
+#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
+#define     FSC_READ_TJMAX_FAN_CONTROL_MODE		0x9
+#define     TJMAX_FAN_CONTROL_ENABLE		REG_BIT(0)
 #define     FAN_CONTROL_POINT_TEMP_MASK		REG_GENMASK(7, 0)
 #define     FAN_CONTROL_POINT_SPEED_MASK	REG_GENMASK(15, 8)
-#define     FSC_WRITE_TJMAX_FAN_CONTROL_MODE	0x8
-#define     FSC_READ_TJMAX_FAN_CONTROL_MODE	0x9
-#define       TJMAX_FAN_CONTROL_ENABLE		REG_BIT(0)
 
 #define PCODE_SCRATCH(x)		XE_REG(0x138320 + ((x) * 4))
 /* PCODE_SCRATCH0 */
diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index e3eb4118d461..f9fd1f5400ab 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -21,6 +21,7 @@
 #include "xe_ggtt.h"
 #include "xe_gt.h"
 #include "xe_gt_idle.h"
+#include "xe_hwmon.h"
 #include "xe_i2c.h"
 #include "xe_irq.h"
 #include "xe_late_bind_fw.h"
@@ -568,6 +569,8 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
 	if (err)
 		goto out;
 
+	xe_hwmon_suspend(xe, true);
+
 	/*
 	 * Applying lock for entire list op as xe_ttm_bo_destroy and xe_bo_move_notify
 	 * also checks and deletes bo entry from user fault list.
@@ -690,12 +693,14 @@ int xe_pm_runtime_resume(struct xe_device *xe)
 
 	xe_pxp_pm_resume(xe->pxp);
 
-	if (IS_VF_CCS_READY(xe))
-		xe_sriov_vf_ccs_register_context(xe);
-
 	if (xe->d3cold.allowed)
 		xe_late_bind_pm_resume(&xe->late_bind);
 
+	xe_hwmon_resume(xe, true);
+
+	if (IS_VF_CCS_READY(xe))
+		xe_sriov_vf_ccs_register_context(xe);
+
 out:
 	xe_rpm_lockmap_release(xe);
 	xe_pm_write_callback_task(xe, NULL);
-- 
2.34.1

