Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F168606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 09:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eMr7xHvp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 260FD10E52F;
	Thu,  3 Dec 2026 09:05:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4E99112133
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 09:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796288753; x=1827824753;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=rfhR7RW5NYE873hmo84CKlFt+hI4l3FU3zVn7sk3ifw=;
 b=eMr7xHvpJbXcRbcxnXVrJiir4dkgDORCoc7PTcVj/cwlOifgPwwXGt69
 XrB5qgwZXKaJOS4fNxPAExzxxuIax5qUehrq4TmPNKcR8B9gbvf4b2oH5
 AaKRiiwa37uz5vkBhR+OHQO4z8xsiYJgDEm6BRfg83awCLK/4wgRYv0Ms
 tFQDoGvHAGaGvfrVBoEybHAnn+kG4iuQW1UovsOUfUQ6aumcipfjgkKSo
 /RO8RXPfrdyDes5VhDJPhKx3fSfkQ6l6m0qPH5kx86AZVDITTAR13wiSv
 lImPnpUtQicwHoE0Mla/F/WN6Cuv5mvXiL1wdv7Hz12H1m/VbTaUU30P5 g==;
X-CSE-ConnectionGUID: Ixq8Y4/7S9KmXkhG2NSIKA==
X-CSE-MsgGUID: RqXqP8ntTOy6YMU8P7OdUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5254283"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5254283"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 01:05:49 -0800
X-CSE-ConnectionGUID: ePcZMCiJTBqnlwhOcF3Qjw==
X-CSE-MsgGUID: KIDEK08QQce5YMxPW4s8ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="15730411"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 01:05:46 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 Karthik Poosa <karthik.poosa@intel.com>,
 Badal Nilawar <Badal.Nilawar@intel.com>
Subject: [PATCH v11 10/11] drm/xe/hwmon: Refresh fan data after late binding
Date: Thu,  3 Dec 2026 14:37:04 +0530
Message-Id: <20261203090705.2500610-11-karthik.poosa@intel.com>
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

Refresh cached stock fan tables and maximum RPM for registered fans after
fan-control firmware loads. Keep the previous stock table if a complete
table cannot be read, and keep the previous maximum RPM if its read fails.
Re-program user tables for fans in manual or full-speed mode.

Serialize refresh with hwmon registration and teardown. Protect cached
fan data reads against concurrent late-binding updates. Unregister hwmon
outside registration_lock to avoid deadlocking sysfs callbacks with
late-binding work. Use drmm for hwmon state shared with the late-binding
worker so it remains valid until DRM device release.

Acked-by: Badal Nilawar <Badal.Nilawar@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---

v2:
 - Compare lbfw->id with XE_LB_FW_FAN_CONTROL. (Soham)
 - Use xe already in scope. (Soham)
 - Spell out "late binding" in warnings. (Soham)
 - Start fans enabled after late binding in automatic mode.

v3:
 - Serialize the refresh with hwmon registration and teardown. Flush
   late binding work before releasing hwmon state, and protect
   fanN_max reads against concurrent max_rps updates.

v4:
 - Keep the previous stock table if the refresh does not read a
   complete one.
 - Re-program user tables of fans in manual or full-speed mode after
   late binding.
 - Unregister the hwmon device outside registration_lock, so sysfs
   callbacks resuming the device cannot deadlock with late binding work.
 - Keep the previous max RPM if the refresh read fails.

v5:
 - Fix xe_hwmon_fan_late_binding_update() kernel-doc; it does not read
   the number of fans. (sashiko)
 - Drop a v2 note that does not belong to this patch. (sashiko)
 - Use "late binding" consistently and rename
   xe_hwmon_fan_update_post_lb() to xe_hwmon_fan_late_binding_update().
   (Soham)
 - Use guards for hwmon_lock. (Soham)

v6:
 - Move late-binding status polling and fan-data refresh into hwmon-owned
   delayed work. (Badal)
 - Poll V1_FAN_PROVISIONED after hwmon registration and resume; avoid
   waking a runtime-suspended GPU and cancel the work during unregister.
 - Remove the direct dependency from xe_late_bind_fw.c to
   xe_hwmon.c. (Badal)
 - Read maximum RPM into a temporary value and publish it only after
   success, preserving the previous cache on mailbox read failure.
 - Allocate shared hwmon state and locks with drmm so they remain valid
   until DRM device release.
 - Protect fan cache visibility checks with hwmon_lock.

v7:
 - Address review comments form sashiko.
 - Gate fan provisioning polling on the fan late-binding capability.
 - Cancel polling synchronously before suspend/FLR state snapshots.
 - Restart polling before the D3hot resume early return.
 - Delay the first resume check and retry inactive runtime-PM acquisitions
   within the existing retry limit; release only acquired PM references.
 - Replace deprecated system_wq with system_dfl_wq.
 - Remove the stale acquire/release pairing comment and use WRITE_ONCE()
   to publish xe->hwmon.
 - Add few debug logs in fan late binding flow.

v8:
 - Avoid fan late-binding refreshes on D3hot resume. (Rodrigo)
   Add fan_late_bind_refresh_pending flag for this.

v9:
 - Rename fan post late-bind worker fields, helpers, and poll constants to
   consistently describe post-late-bind fan refresh handling. (Badal)

   fan_late_bind_work -> fan_post_lb_work
   fan_late_bind_poll_count -> fan_worker_poll_count
   fan_late_bind_refresh_pending -> fan_refresh_pending
   xe_hwmon_fan_late_bind_work() -> fan_post_lb_worker()
   xe_hwmon_fan_late_bind_restart() -> restart_fan_refresh()
   XE_FAN_LATE_BIND_POLL_INTERVAL -> XE_FAN_WORKER_POLL_INTERVAL
   XE_FAN_LATE_BIND_POLL_RETRIES -> XE_FAN_WORKER_POLL_RETRIES

 drivers/gpu/drm/xe/xe_device.c |   3 +
 drivers/gpu/drm/xe/xe_hwmon.c  | 202 +++++++++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_hwmon.h  |   2 +
 drivers/gpu/drm/xe/xe_pm.c     |   1 +
 4 files changed, 200 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index fd7b0cedfd21..30710e3aff2a 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1163,6 +1163,8 @@ void xe_device_shutdown(struct xe_device *xe)
 
 	drm_dbg(&xe->drm, "Shutting down device\n");
 
+	xe_hwmon_unregister(xe);
+
 	xe_display_shutdown(xe);
 
 	xe_irq_suspend(xe);
@@ -1479,6 +1481,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 err_display:
 	xe_display_pm_resume(xe);
 	xe_pxp_pm_resume(xe->pxp);
+	xe_hwmon_suspend_abort(xe);
 	return err;
 }
 
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 236df4c039c7..a414561dac3f 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -9,6 +9,7 @@
 #include <linux/overflow.h>
 #include <linux/types.h>
 #include <linux/units.h>
+#include <linux/workqueue.h>
 
 #include <drm/drm_managed.h>
 #include "regs/xe_gt_regs.h"
@@ -16,6 +17,7 @@
 #include "regs/xe_pcode_regs.h"
 #include "xe_device.h"
 #include "xe_hwmon.h"
+#include "xe_late_bind_fw_types.h"
 #include "xe_log.h"
 #include "xe_mmio.h"
 #include "xe_pcode.h"
@@ -190,6 +192,9 @@ enum fan_table_type {
 /* Maximum number of fan control points supported by each fan. */
 #define MAX_FAN_CONTROL_POINTS	10
 
+#define XE_FAN_WORKER_POLL_INTERVAL	msecs_to_jiffies(1000)
+#define XE_FAN_WORKER_POLL_RETRIES	30
+
 /* Minimum number of points required for a user fan table. */
 #define MIN_FAN_CONTROL_POINTS	2
 
@@ -276,6 +281,8 @@ struct xe_hwmon {
 	struct device *hwmon_dev;
 	/** @xe: Xe device */
 	struct xe_device *xe;
+	/** @registration_lock: serialize registration with late binding updates */
+	struct mutex registration_lock;
 	/** @hwmon_lock: lock for rw attributes*/
 	struct mutex hwmon_lock;
 	/** @scl_shift_power: pkg power unit */
@@ -300,6 +307,12 @@ struct xe_hwmon {
 	struct xe_hwmon_thermal_info temp;
 	/** @tjmax_fan_control_state: saved TjMax fan-control state */
 	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
+	/** @fan_post_lb_work: polls for fan firmware provisioning */
+	struct delayed_work fan_post_lb_work;
+	/** @fan_worker_poll_count: polls since the fan firmware check was queued */
+	u8 fan_worker_poll_count;
+	/** @fan_refresh_pending: fan firmware may have been reloaded */
+	bool fan_refresh_pending;
 	/** @curve_sda: fan curve sensor attributes */
 	struct sensor_device_attribute curve_sda[XE_CURVE_ATTRS];
 	/** @curve_names: names of the fan curve sensor attributes */
@@ -1710,6 +1723,8 @@ static umode_t xe_hwmon_curve_attributes_visible(struct kobject *kobj,
 	struct xe_hwmon *hwmon = dev_get_drvdata(dev);
 	u32 fan = index / XE_CURVE_ATTRS_PER_FAN;
 
+	guard(mutex)(&hwmon->hwmon_lock);
+
 	/* Manual mode, and thus curve writes, need a stock table, as for pwmN_enable. */
 	if (!hwmon->xe->info.has_fan_control || !IS_FAN_ENABLED(hwmon, fan) ||
 	    hwmon->fi[fan].fan_table[STOCK_FAN_TABLE].point_count < MIN_FAN_CONTROL_POINTS)
@@ -2379,7 +2394,10 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 	case hwmon_fan_input:
 		return IS_FAN_ENABLED(hwmon, channel) ? 0444 : 0;
 	case hwmon_fan_max:
+	{
+		guard(mutex)(&hwmon->hwmon_lock);
 		return IS_FAN_ENABLED(hwmon, channel) && hwmon->fi[channel].max_rps ? 0444 : 0;
+	}
 	default:
 		return 0;
 	}
@@ -2388,6 +2406,8 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 static umode_t
 xe_hwmon_pwm_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 {
+	guard(mutex)(&hwmon->hwmon_lock);
+
 	/* Manual control starts from the stock table, so it needs a usable curve. */
 	if (!hwmon->xe->info.has_fan_control || !IS_FAN_ENABLED(hwmon, channel) ||
 	    hwmon->fi[channel].fan_table[STOCK_FAN_TABLE].point_count < MIN_FAN_CONTROL_POINTS)
@@ -2448,7 +2468,9 @@ xe_hwmon_fan_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
 	case hwmon_fan_input:
 		return xe_hwmon_fan_input_read(hwmon, channel, val);
 	case hwmon_fan_max:
-		*val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
+		scoped_guard(mutex, &hwmon->hwmon_lock) {
+			*val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
+		}
 		return 0;
 	default:
 		return -EOPNOTSUPP;
@@ -2890,6 +2912,8 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
 	return xe_hwmon_init_temp_info(hwmon);
 }
 
+static void fan_post_lb_worker(struct work_struct *work);
+
 int xe_hwmon_register(struct xe_device *xe)
 {
 	struct device *dev = xe->drm.dev;
@@ -2905,23 +2929,32 @@ int xe_hwmon_register(struct xe_device *xe)
 	if (IS_SRIOV_VF(xe))
 		return 0;
 
-	hwmon = devm_kzalloc_obj(dev, *hwmon);
+	/* drmm keeps this state alive until late binding work is gone at device release. */
+	hwmon = drmm_kzalloc(&xe->drm, sizeof(*hwmon), GFP_KERNEL);
 	if (!hwmon)
 		return -ENOMEM;
 
+	INIT_DELAYED_WORK(&hwmon->fan_post_lb_work, fan_post_lb_worker);
+
 	hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
 
 	/* Zero is XE_FAN_PWM_FULL_SPEED; stay unset until the stock table is read. */
 	for (fan = 0; fan < FAN_MAX; fan++)
 		hwmon->fi[fan].pwm_enable_mode = XE_FAN_PWM_UNINITIALIZED;
 
-	ret = devm_mutex_init(dev, &hwmon->hwmon_lock);
+	ret = drmm_mutex_init(&xe->drm, &hwmon->hwmon_lock);
 	if (ret)
 		return ret;
 
+	ret = drmm_mutex_init(&xe->drm, &hwmon->registration_lock);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&hwmon->registration_lock);
+
 	/* There's only one instance of hwmon per device */
 	hwmon->xe = xe;
-	xe->hwmon = hwmon;
+	WRITE_ONCE(xe->hwmon, hwmon);
 
 	ret = xe_hwmon_get_preregistration_info(hwmon);
 	if (ret)
@@ -2944,11 +2977,17 @@ int xe_hwmon_register(struct xe_device *xe)
 		xe_log_err(xe, HWMON, ret, "Failed to register xe hwmon\n");
 		goto err_null_hwmon;
 	}
+	if (xe->info.has_fan_control &&
+	    (xe->info.late_bind_mask & BIT(XE_LB_FW_FAN_CONTROL))) {
+		hwmon->fan_worker_poll_count = 0;
+		xe_dbg(xe, "queue fan firmware provisioning check\n");
+		mod_delayed_work(system_dfl_wq, &hwmon->fan_post_lb_work, 0);
+	}
 
 	return 0;
 
 err_null_hwmon:
-	xe->hwmon = NULL;
+	WRITE_ONCE(xe->hwmon, NULL);
 	return ret;
 }
 
@@ -2961,11 +3000,27 @@ int xe_hwmon_register(struct xe_device *xe)
  */
 void xe_hwmon_unregister(struct xe_device *xe)
 {
-	if (!xe->hwmon)
+	struct xe_hwmon *hwmon;
+
+	hwmon = READ_ONCE(xe->hwmon);
+	if (!hwmon)
+		return;
+
+	/* An in-flight late binding update finishes before xe->hwmon is cleared. */
+	mutex_lock(&hwmon->registration_lock);
+	if (READ_ONCE(xe->hwmon) != hwmon) {
+		mutex_unlock(&hwmon->registration_lock);
 		return;
+	}
+	WRITE_ONCE(xe->hwmon, NULL);
+	mutex_unlock(&hwmon->registration_lock);
+	cancel_delayed_work_sync(&hwmon->fan_post_lb_work);
 
-	hwmon_device_unregister(xe->hwmon->hwmon_dev);
-	xe->hwmon = NULL;
+	/*
+	 * Sysfs callbacks may wait on hwmon_lock held by a late-bind update
+	 * that needs registration_lock.
+	 */
+	hwmon_device_unregister(hwmon->hwmon_dev);
 }
 
 /**
@@ -2983,6 +3038,12 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
 	if (!hwmon || !xe->info.has_fan_control)
 		return;
 
+	cancel_delayed_work_sync(&hwmon->fan_post_lb_work);
+
+	scoped_guard(mutex, &hwmon->registration_lock) {
+		hwmon->fan_refresh_pending = !runtime || xe->d3cold.allowed;
+	}
+
 	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
 	if (runtime && !xe->d3cold.allowed) {
 		xe_dbg(xe, "d3cold not allowed, skipping fan state snapshot\n");
@@ -3033,6 +3094,36 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
 	}
 }
 
+static void restart_fan_refresh(struct xe_hwmon *hwmon)
+{
+	struct xe_device *xe = hwmon->xe;
+
+	mutex_lock(&hwmon->registration_lock);
+	if (READ_ONCE(xe->hwmon) == hwmon &&
+	    hwmon->fan_refresh_pending &&
+	    (xe->info.late_bind_mask & BIT(XE_LB_FW_FAN_CONTROL))) {
+		hwmon->fan_worker_poll_count = 0;
+		xe_dbg(xe, "restart fan firmware provisioning checks\n");
+		mod_delayed_work(system_dfl_wq, &hwmon->fan_post_lb_work,
+				 XE_FAN_WORKER_POLL_INTERVAL);
+	}
+	mutex_unlock(&hwmon->registration_lock);
+}
+
+/**
+ * xe_hwmon_suspend_abort - Restart fan provisioning checks after failed suspend
+ * @xe: xe device instance
+ */
+void xe_hwmon_suspend_abort(struct xe_device *xe)
+{
+	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
+
+	if (!hwmon || !xe->info.has_fan_control)
+		return;
+
+	restart_fan_refresh(hwmon);
+}
+
 /**
  * xe_hwmon_resume - Restore hwmon state after resume
  * @xe: xe device instance
@@ -3048,6 +3139,8 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
 	if (!hwmon || !xe->info.has_fan_control)
 		return;
 
+	restart_fan_refresh(hwmon);
+
 	if (runtime && !xe->d3cold.allowed) {
 		xe_dbg(xe, "d3cold not allowed, skipping fan state restore\n");
 		return;
@@ -3094,4 +3187,97 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
 	}
 }
 
+static void xe_hwmon_refresh_fan_data(struct xe_hwmon *hwmon)
+{
+	struct xe_device *xe = hwmon->xe;
+	int fan;
+
+	guard(mutex)(&hwmon->registration_lock);
+	if (READ_ONCE(xe->hwmon) != hwmon)
+		return;
+
+	guard(mutex)(&hwmon->hwmon_lock);
+
+	if (xe_hwmon_read_fan_control_info(hwmon))
+		xe_warn(hwmon->xe, "failed to read stock fan tables after late binding\n");
+
+	for (fan = 0; fan < FAN_MAX; fan++) {
+		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
+		int ret;
+
+		if (!IS_FAN_ENABLED(hwmon, fan) ||
+		    (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
+		     fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED))
+			continue;
+
+		ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
+						       fi->pwm_enable_mode == XE_FAN_PWM_FULL_SPEED,
+						       USER_FAN_TABLE);
+		if (ret)
+			xe_warn(hwmon->xe,
+				"failed to restore fan %d user table after late binding, ret=%d\n",
+				fan, ret);
+	}
+}
+
+static void fan_post_lb_worker(struct work_struct *work)
+{
+	struct xe_hwmon *hwmon = container_of(to_delayed_work(work),
+						      struct xe_hwmon, fan_post_lb_work);
+	struct xe_device *xe = hwmon->xe;
+	const char *retry_reason;
+	u32 status = 0;
+	bool active;
+	int ret = 0;
+
+	active = xe_pm_runtime_get_if_active(xe);
+	if (!active) {
+		retry_reason = "device is not runtime active";
+		goto retry;
+	}
+
+	ret = xe_pcode_read(xe_device_get_root_tile(xe),
+			    PCODE_MBOX(PCODE_LATE_BINDING, GET_CAPABILITY_STATUS, 0),
+			    &status, NULL);
+	if (ret) {
+		retry_reason = "failed to read fan firmware provisioning status";
+		goto retry;
+	}
+
+	if (!(status & V1_FAN_SUPPORTED)) {
+		xe_dbg(xe, "fan firmware does not support fan control (status=%#x)\n", status);
+		mutex_lock(&hwmon->registration_lock);
+		hwmon->fan_refresh_pending = false;
+		mutex_unlock(&hwmon->registration_lock);
+		goto out;
+	}
+
+	if (status & V1_FAN_PROVISIONED) {
+		xe_dbg(xe, "fan firmware provisioned (status=%#x); refreshing fan data\n", status);
+		mutex_lock(&hwmon->registration_lock);
+		hwmon->fan_refresh_pending = false;
+		mutex_unlock(&hwmon->registration_lock);
+		xe_hwmon_refresh_fan_data(hwmon);
+		goto out;
+	}
+
+	retry_reason = "fan firmware not provisioned yet";
+retry:
+	mutex_lock(&hwmon->registration_lock);
+	if (READ_ONCE(xe->hwmon) == hwmon &&
+	    ++hwmon->fan_worker_poll_count < XE_FAN_WORKER_POLL_RETRIES) {
+		xe_dbg(xe, "retry fan firmware provisioning check: %s (ret=%d, status=%#x, poll %u/%u)\n",
+		       retry_reason, ret, status, hwmon->fan_worker_poll_count,
+		       XE_FAN_WORKER_POLL_RETRIES);
+		mod_delayed_work(system_dfl_wq, &hwmon->fan_post_lb_work,
+				 XE_FAN_WORKER_POLL_INTERVAL);
+	} else if (READ_ONCE(xe->hwmon) == hwmon) {
+		xe_dbg(xe, "timed out waiting for fan firmware provisioning\n");
+	}
+	mutex_unlock(&hwmon->registration_lock);
+out:
+	if (active)
+		xe_pm_runtime_put(xe);
+}
+
 MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
index 50874b6b6527..4eba2bbcc469 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.h
+++ b/drivers/gpu/drm/xe/xe_hwmon.h
@@ -14,11 +14,13 @@ struct xe_device;
 int xe_hwmon_register(struct xe_device *xe);
 void xe_hwmon_unregister(struct xe_device *xe);
 void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
+void xe_hwmon_suspend_abort(struct xe_device *xe);
 void xe_hwmon_resume(struct xe_device *xe, bool runtime);
 #else
 static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
 static inline void xe_hwmon_unregister(struct xe_device *xe) { }
 static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
+static inline void xe_hwmon_suspend_abort(struct xe_device *xe) {}
 static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
 #endif
 
diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
index f9fd1f5400ab..51e020fbf9a6 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -612,6 +612,7 @@ int xe_pm_runtime_suspend(struct xe_device *xe)
 	xe_pm_update_pme_enabled(xe, false);
 	xe_display_pm_runtime_resume(xe);
 	xe_pxp_pm_resume(xe->pxp);
+	xe_hwmon_suspend_abort(xe);
 out:
 	xe_rpm_lockmap_release(xe);
 	xe_pm_write_callback_task(xe, NULL);
-- 
2.34.1

