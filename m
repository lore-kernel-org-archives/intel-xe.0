Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794E2606A32D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N/DrRMXE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BEBE10F6FA;
	Mon,  7 Dec 2026 22:36:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C08510F706
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 22:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796682981; x=1828218981;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yHZrXV3SbpVaoGroNl2NIg4uPoOZevqP8e70pccatHA=;
 b=N/DrRMXEhw3X4/9A2FBQczYN+T+m70G83q3ecszcpuZ0anl0sbL/gJSj
 7K0yS9w2wYejiUT6oOBdl/wYWaHlLefEiRU6TeX5gmPG22YCFfUMjamqs
 0MUpEHtrfHcmufN5hODMzTTP9WwqXaWeBtdjBOb5FlshT38n9nUL1Itcv
 kjgNzjq0TKutDWD2bF1IJarJm1evkayGyWU6+gM23fH0CcCC2GXnwV7uW
 07NExA8RpFDfRo0LtC5V6XiL30secMmC4Lrme5TERYM5CCQdy8Vh73tbT
 WlFFV0mPBPh44X0QG1xcYePKECuNl2rm6ZVbSCVbP4yT6wPkKVAvrJTTM w==;
X-CSE-ConnectionGUID: 1QyO1KjcSx6FgkS6BNcXvA==
X-CSE-MsgGUID: jEf7OoELS9SweP7az62p3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5528290"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5528290"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:36:06 -0800
X-CSE-ConnectionGUID: Q5TE7KzvTAOo8uEi4OW7Sw==
X-CSE-MsgGUID: bnbP3HZrQeaieNJlUL/ufg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15065467"
Received: from dut4459arlhx.fm.intel.com ([10.105.8.213])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:36:05 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com,
 matthew.brost@intel.com, umesh.nerlige.ramappa@intel.com,
 gustavo.sousa@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com, shuicheng.lin@intel.com,
 Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 6/7] drm/xe: Migrate existing debug configfs entries to params
 infrastructure
Date: Mon,  7 Dec 2026 22:36:07 +0000
Message-ID: <20261207223603.74942-15-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207223603.74942-9-stuart.summers@intel.com>
References: <20261207223603.74942-9-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the existing debug configfs entries whose semantics fit the
generic show/store template into the new parameter list.

Add validators for the guc_log_level and guc_log_target.

Keep the xe_configfs_get_*() accessors as regular functions with their
kernel-doc, implemented using XE_CONFIGFS_DEBUG_PARAM_GET().
guc_log_level still falls back to the modparam when unset.

The new parameters are intentionally longer than the normal 80
character limit for readability.

Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
 drivers/gpu/drm/xe/xe_configfs.c              |  21 +-
 drivers/gpu/drm/xe/xe_configfs_debug.c        | 287 +++---------------
 drivers/gpu/drm/xe/xe_configfs_debug_params.c |   1 +
 drivers/gpu/drm/xe/xe_configfs_debug_params.h |  17 +-
 drivers/gpu/drm/xe/xe_configfs_types.h        |   9 +-
 5 files changed, 65 insertions(+), 270 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 921d8f4255f3..985130571ff6 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -116,13 +116,9 @@ const struct xe_config_device xe_configfs_device_defaults = {
 	.debug = {
 		.engines_allowed = U64_MAX,
 		.gt_types_allowed = U64_MAX,
-		.guc_log_level = XE_GUC_LOG_LEVEL_UNSET,
-		.migrate_ulls_period_ms = 5,
-		.guc_log_target = XE_DEFAULT_GUC_LOG_TARGET,
-		.enable_multi_queue = true,
-		.enable_psmi = false,
-		.enable_vram_page_offline = true,
-		.force_ocode_load = false,
+		.params = {
+			XE_CONFIGFS_DEBUG_PARAMS_DEFAULTS
+		},
 	},
 #endif
 	.sriov = {
@@ -515,13 +511,10 @@ static void dump_custom_dev_config(struct pci_dev *pdev,
 #if IS_ENABLED(CONFIG_DRM_XE_DEBUG)
 	PRI_CUSTOM_ATTR("%llx", debug.engines_allowed);
 	PRI_CUSTOM_ATTR("%llx", debug.gt_types_allowed);
-	PRI_CUSTOM_ATTR("%d", debug.guc_log_level);
-	PRI_CUSTOM_ATTR("%u", debug.migrate_ulls_period_ms);
-	PRI_CUSTOM_ATTR("%u", debug.guc_log_target);
-	PRI_CUSTOM_ATTR("%d", debug.enable_multi_queue);
-	PRI_CUSTOM_ATTR("%d", debug.enable_psmi);
-	PRI_CUSTOM_ATTR("%d", debug.enable_vram_page_offline);
-	PRI_CUSTOM_ATTR("%d", debug.force_ocode_load);
+#define _XE_PARAM_DUMP(_T, _name, _def, _val, _vis) \
+	PRI_CUSTOM_ATTR(XE_PARAM_FMT_##_T, debug.params._name);
+	XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DUMP)
+#undef _XE_PARAM_DUMP
 #endif
 	PRI_CUSTOM_ATTR("%u", sriov.admin_only_pf);
 
diff --git a/drivers/gpu/drm/xe/xe_configfs_debug.c b/drivers/gpu/drm/xe/xe_configfs_debug.c
index 6da6c3454be0..db8b783d068b 100644
--- a/drivers/gpu/drm/xe/xe_configfs_debug.c
+++ b/drivers/gpu/drm/xe/xe_configfs_debug.c
@@ -15,6 +15,7 @@
 #include "instructions/xe_mi_commands.h"
 #include "xe_configfs.h"
 #include "xe_configfs_debug.h"
+#include "xe_configfs_debug_params.h"
 #include "xe_configfs_types.h"
 #include "xe_gt_types.h"
 #include "xe_guc_log.h"
@@ -853,48 +854,9 @@ static ssize_t gt_types_allowed_store(struct config_item *item, const char *page
  */
 int xe_configfs_get_guc_log_level(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_device(pdev);
-	int level = xe_modparam.guc_log_level;
-
-	if (!dev)
-		return level;
-
-	scoped_guard(mutex, &dev->lock) {
-		if (dev->config.debug.guc_log_level >= 0)
-			level = dev->config.debug.guc_log_level;
-	}
-	config_group_put(&dev->group);
-
-	return level;
-}
-
-static ssize_t guc_log_level_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = xe_configfs_subgroup_to_device(item);
-
-	return sprintf(page, "%d\n", dev->debug.guc_log_level);
-}
-
-static ssize_t guc_log_level_store(struct config_item *item, const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item);
-	int val;
-	int ret;
-
-	ret = kstrtoint(page, 0, &val);
-	if (ret)
-		return ret;
-
-	if (val > GUC_LOG_LEVEL_MAX)
-		return -EINVAL;
-
-	guard(mutex)(&dev->lock);
-	if (xe_configfs_is_bound(dev))
-		return -EBUSY;
+	int level = XE_CONFIGFS_DEBUG_PARAM_GET(pdev, guc_log_level);
 
-	dev->config.debug.guc_log_level = val;
-
-	return len;
+	return level >= 0 ? level : xe_modparam.guc_log_level;
 }
 
 /**
@@ -905,44 +867,7 @@ static ssize_t guc_log_level_store(struct config_item *item, const char *page, s
  */
 u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_device(pdev);
-	u32 ret;
-
-	if (!dev)
-		return xe_configfs_device_defaults.debug.migrate_ulls_period_ms;
-
-	scoped_guard(mutex, &dev->lock)
-		ret = dev->config.debug.migrate_ulls_period_ms;
-	config_group_put(&dev->group);
-
-	return ret;
-}
-
-static ssize_t migrate_ulls_period_ms_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = xe_configfs_subgroup_to_device(item);
-
-	return sprintf(page, "%u\n", dev->debug.migrate_ulls_period_ms);
-}
-
-static ssize_t migrate_ulls_period_ms_store(struct config_item *item,
-					    const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item);
-	u32 val;
-	int ret;
-
-	ret = kstrtou32(page, 0, &val);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&dev->lock);
-	if (xe_configfs_is_bound(dev))
-		return -EBUSY;
-
-	dev->config.debug.migrate_ulls_period_ms = val;
-
-	return len;
+	return XE_CONFIGFS_DEBUG_PARAM_GET(pdev, migrate_ulls_period_ms);
 }
 
 /**
@@ -953,46 +878,7 @@ static ssize_t migrate_ulls_period_ms_store(struct config_item *item,
  */
 u8 xe_configfs_get_guc_log_target(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_device(pdev);
-	u8 target;
-
-	if (!dev)
-		return xe_configfs_device_defaults.debug.guc_log_target;
-
-	scoped_guard(mutex, &dev->lock)
-		target = dev->config.debug.guc_log_target;
-	config_group_put(&dev->group);
-
-	return target;
-}
-
-static ssize_t guc_log_target_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = xe_configfs_subgroup_to_device(item);
-
-	return sprintf(page, "%u\n", dev->debug.guc_log_target);
-}
-
-static ssize_t guc_log_target_store(struct config_item *item, const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item);
-	u8 guc_log_target;
-	int ret;
-
-	ret = kstrtou8(page, 0, &guc_log_target);
-	if (ret)
-		return ret;
-
-	if (guc_log_target > GUC_LOG_TARGET_MAX)
-		return -EINVAL;
-
-	guard(mutex)(&dev->lock);
-	if (xe_configfs_is_bound(dev))
-		return -EBUSY;
-
-	dev->config.debug.guc_log_target = guc_log_target;
-
-	return len;
+	return XE_CONFIGFS_DEBUG_PARAM_GET(pdev, guc_log_target);
 }
 
 /**
@@ -1004,44 +890,7 @@ static ssize_t guc_log_target_store(struct config_item *item, const char *page,
  */
 bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_device(pdev);
-	bool ret;
-
-	if (!dev)
-		return true;
-
-	scoped_guard(mutex, &dev->lock)
-		ret = dev->config.debug.enable_multi_queue;
-	config_group_put(&dev->group);
-
-	return ret;
-}
-
-static ssize_t enable_multi_queue_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = xe_configfs_subgroup_to_device(item);
-
-	return sprintf(page, "%d\n", dev->debug.enable_multi_queue);
-}
-
-static ssize_t enable_multi_queue_store(struct config_item *item, const char *page,
-					size_t len)
-{
-	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item);
-	bool val;
-	int ret;
-
-	ret = kstrtobool(page, &val);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&dev->lock);
-	if (xe_configfs_is_bound(dev))
-		return -EBUSY;
-
-	dev->config.debug.enable_multi_queue = val;
-
-	return len;
+	return XE_CONFIGFS_DEBUG_PARAM_GET(pdev, enable_multi_queue);
 }
 
 /**
@@ -1052,43 +901,19 @@ static ssize_t enable_multi_queue_store(struct config_item *item, const char *pa
  */
 bool xe_configfs_get_psmi_enabled(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_device(pdev);
-	bool ret;
-
-	if (!dev)
-		return false;
-
-	scoped_guard(mutex, &dev->lock)
-		ret = dev->config.debug.enable_psmi;
-	config_group_put(&dev->group);
-
-	return ret;
+	return XE_CONFIGFS_DEBUG_PARAM_GET(pdev, enable_psmi);
 }
 
-static ssize_t enable_psmi_show(struct config_item *item, char *page)
+/**
+ * xe_configfs_get_force_ocode_load - get configfs force_ocode_load setting
+ * @pdev: pci device
+ *
+ * Return: true if the OCODE late-binding firmware should be loaded even when
+ * it is already reported as loaded, false otherwise (the default).
+ */
+bool xe_configfs_get_force_ocode_load(struct pci_dev *pdev)
 {
-	struct xe_config_device *dev = xe_configfs_subgroup_to_device(item);
-
-	return sprintf(page, "%d\n", dev->debug.enable_psmi);
-}
-
-static ssize_t enable_psmi_store(struct config_item *item, const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item);
-	bool val;
-	int ret;
-
-	ret = kstrtobool(page, &val);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&dev->lock);
-	if (xe_configfs_is_bound(dev))
-		return -EBUSY;
-
-	dev->config.debug.enable_psmi = val;
-
-	return len;
+	return XE_CONFIGFS_DEBUG_PARAM_GET(pdev, force_ocode_load);
 }
 
 /**
@@ -1139,86 +964,52 @@ static ssize_t enable_vram_page_offline_store(struct config_item *item,
 	return len;
 }
 
-bool xe_configfs_get_force_ocode_load(struct pci_dev *pdev)
-{
-	struct xe_config_group_device *dev = find_device(pdev);
-	bool force_load;
-
-	if (!dev)
-		return xe_configfs_device_defaults.debug.force_ocode_load;
-
-	scoped_guard(mutex, &dev->lock)
-		force_load = dev->config.debug.force_ocode_load;
-	config_group_put(&dev->group);
-
-	return force_load;
-}
-
-static ssize_t force_ocode_load_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = xe_configfs_subgroup_to_device(item);
-
-	return sprintf(page, "%d\n", dev->debug.force_ocode_load);
-}
-
-static ssize_t force_ocode_load_store(struct config_item *item, const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item);
-	bool force_load;
-	int ret;
-
-	ret = kstrtobool(page, &force_load);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&dev->lock);
-	if (xe_configfs_is_bound(dev))
-		return -EBUSY;
-
-	dev->config.debug.force_ocode_load = force_load;
-
-	return len;
-}
-
 CONFIGFS_ATTR(, ctx_restore_mid_bb);
 CONFIGFS_ATTR(, ctx_restore_post_bb);
 CONFIGFS_ATTR(, engines_allowed);
 CONFIGFS_ATTR(, gt_types_allowed);
-CONFIGFS_ATTR(, guc_log_level);
-CONFIGFS_ATTR(, migrate_ulls_period_ms);
-CONFIGFS_ATTR(, guc_log_target);
-CONFIGFS_ATTR(, enable_multi_queue);
-CONFIGFS_ATTR(, enable_psmi);
 CONFIGFS_ATTR(, enable_vram_page_offline);
-CONFIGFS_ATTR(, force_ocode_load);
 
 static struct configfs_attribute *xe_configfs_debug_attrs[] = {
 	&attr_ctx_restore_mid_bb,
 	&attr_ctx_restore_post_bb,
 	&attr_engines_allowed,
 	&attr_gt_types_allowed,
-	&attr_guc_log_level,
-	&attr_migrate_ulls_period_ms,
-	&attr_guc_log_target,
-	&attr_enable_multi_queue,
-	&attr_enable_psmi,
 	&attr_enable_vram_page_offline,
-	&attr_force_ocode_load,
+	XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(XE_PARAM_ATTR_PTR)
 	NULL,
 };
+
+/*
+ * Per-parameter visibility predicates.
+ *
+ * XE_PARAM_VISIBLE_ALWAYS - attribute is always shown.
+ *
+ * These macros are only evaluated here, where the platform descriptor is
+ * reachable. xe_configfs_debug_params.h treats them as opaque tokens.
+ */
+#define XE_PARAM_VISIBLE_ALWAYS(_item) \
+	(true)
+
 static bool xe_configfs_debug_is_visible(struct config_item *item,
 					 const struct configfs_attribute *attr, int n)
 {
 	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item);
 
-	if (attr == &attr_enable_vram_page_offline) {
-		if (!dev->desc->is_dgfx || dev->desc->platform != XE_CRESCENTISLAND)
-			return false;
-	}
+	if (attr == &attr_enable_vram_page_offline)
+		return dev->desc->is_dgfx && dev->desc->platform == XE_CRESCENTISLAND;
+
+#define _XE_PARAM_VIS_CHECK(_T, _name, _def, _val, _vis) \
+	if (attr == &attr_##_name) \
+		return _vis(item);
+	XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_VIS_CHECK)
+#undef _XE_PARAM_VIS_CHECK
 
 	return true;
 }
 
+#undef XE_PARAM_VISIBLE_ALWAYS
+
 static struct configfs_group_operations xe_configfs_debug_group_ops = {
 	.is_visible	= xe_configfs_debug_is_visible,
 };
diff --git a/drivers/gpu/drm/xe/xe_configfs_debug_params.c b/drivers/gpu/drm/xe/xe_configfs_debug_params.c
index e8f935316372..d5ac814a7988 100644
--- a/drivers/gpu/drm/xe/xe_configfs_debug_params.c
+++ b/drivers/gpu/drm/xe/xe_configfs_debug_params.c
@@ -35,6 +35,7 @@
 
 #include "xe_configfs_debug_params.h"
 #include "xe_configfs.h"
+#include "xe_configfs_debug.h"
 
 #define _XE_PARAM_DEFINE_OPS_NUMERIC(_T, _name, _kstrto, _fmt, _validator) \
 static ssize_t _name##_show(struct config_item *item, char *page) \
diff --git a/drivers/gpu/drm/xe/xe_configfs_debug_params.h b/drivers/gpu/drm/xe/xe_configfs_debug_params.h
index 2211a5b6556e..ca715e4ef566 100644
--- a/drivers/gpu/drm/xe/xe_configfs_debug_params.h
+++ b/drivers/gpu/drm/xe/xe_configfs_debug_params.h
@@ -10,6 +10,11 @@
 #include <linux/errno.h>
 #include <linux/types.h>
 
+#include "abi/guc_log_abi.h"
+#include "xe_defaults.h"
+#include "xe_guc_fwif.h"
+#include "xe_guc_log.h"
+
 /*
  * Internal type/format aliases resolved by XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH().
  *
@@ -47,6 +52,11 @@
  */
 #define XE_PARAM_VALIDATE_NONE(_v)		(0)
 
+#define XE_PARAM_VALIDATE_GUC_LOG_LEVEL(_v) \
+	((((_v) < 0) || ((_v) <= GUC_LOG_LEVEL_MAX)) ? 0 : -EINVAL)
+#define XE_PARAM_VALIDATE_GUC_LOG_TARGET(_v) \
+	(((_v) <= GUC_LOG_TARGET_MAX) ? 0 : -EINVAL)
+
 /**
  * XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH - iterate over debug configfs params
  * @param: function-like macro called as
@@ -83,7 +93,12 @@
  * at runtime if needed.
  */
 #define XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(param) \
-	/* No parameters yet - add entries above this line. */
+	param(int,  guc_log_level,          XE_GUC_LOG_LEVEL_UNSET,    XE_PARAM_VALIDATE_GUC_LOG_LEVEL,  XE_PARAM_VISIBLE_ALWAYS) \
+	param(u32,  migrate_ulls_period_ms, 5,                         XE_PARAM_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS) \
+	param(u8,   guc_log_target,         XE_DEFAULT_GUC_LOG_TARGET, XE_PARAM_VALIDATE_GUC_LOG_TARGET, XE_PARAM_VISIBLE_ALWAYS) \
+	param(bool, enable_multi_queue,     true,                      XE_PARAM_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS) \
+	param(bool, enable_psmi,            false,                     XE_PARAM_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS) \
+	param(bool, force_ocode_load,       false,                     XE_PARAM_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS)
 
 /* Generate the struct that backs all debug params in xe_config_device. */
 #define _XE_PARAM_MEMBER(_T, _name, _def, _val, _vis) XE_PARAM_TYPE_##_T _name;
diff --git a/drivers/gpu/drm/xe/xe_configfs_types.h b/drivers/gpu/drm/xe/xe_configfs_types.h
index 4e1b20fa1397..32d31b92ea3e 100644
--- a/drivers/gpu/drm/xe/xe_configfs_types.h
+++ b/drivers/gpu/drm/xe/xe_configfs_types.h
@@ -9,6 +9,7 @@
 #include <linux/mutex.h>
 #include <linux/types.h>
 
+#include "xe_configfs_debug_params.h"
 #include "xe_hw_engine_types.h"
 #include "xe_pci_types.h"
 #include "xe_sriov_types.h"
@@ -39,13 +40,7 @@ struct xe_config_group_device {
 			struct wa_bb ctx_restore_post_bb[XE_ENGINE_CLASS_MAX];
 			u64 engines_allowed;
 			u64 gt_types_allowed;
-			int guc_log_level;
-			u32 migrate_ulls_period_ms;
-			u8 guc_log_target;
-			bool enable_multi_queue;
-			bool enable_psmi;
-			bool enable_vram_page_offline;
-			bool force_ocode_load;
+			struct xe_configfs_debug_params params;
 		} debug;
 #endif
 		struct {
-- 
2.43.0

