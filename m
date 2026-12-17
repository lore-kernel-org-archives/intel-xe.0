Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B36606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 00:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d123DqcN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CBFE4112BC8;
	Thu, 17 Dec 2026 00:25:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79A99112BC8
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 00:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797467120; x=1829003120;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Dle+IF0yto3ZZ2o7A+wHn0nba5kSnp4G1c0ar67jM4Y=;
 b=d123DqcNJy8gvhtuwthtOwFGSoFpVOMjM9iaOZvFUfC+0Y6AIShvZ5Yg
 HxaxqEcT/micBjY8LQjaCepC5+NrODQURUdU3A3k8yXkGiQMFn8uKh0H9
 wkWq1ikuHivpCLufMOFqfsmI1jFBx5mPz2g1V2hUMEks5HGMekJWudMJt
 jeGJY/NuaRX1JsZgNLduulDgwtQeDupOjA73MGrSiheOGXRHsY7oiEyBF
 +0GnK+WiEetp1OZZlcFmZjSEy/aFgiaCVM6mMDhDQMPc3lmUPndokKhOE
 rcunw5PdmDR0Dk1GyTvOGHoo6aZooEn1XQlhoosaY8TUzsNPJphP0XvMI w==;
X-CSE-ConnectionGUID: XrSTnCxMSqC7Fffpi6hoqg==
X-CSE-MsgGUID: Cl4BlWJtTVqyITqtVfFzIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6454787"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6454787"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 16:25:10 -0800
X-CSE-ConnectionGUID: Te0o+h0hSEC3ghgV2IEemA==
X-CSE-MsgGUID: DCNcagETQKmqzPU8rrOywg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17562979"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 16:25:09 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com,
 matthew.brost@intel.com, umesh.nerlige.ramappa@intel.com,
 gustavo.sousa@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com, shuicheng.lin@intel.com,
 fei.yang@intel.com, Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 6/7] drm/xe: Migrate existing debug configfs entries to params
 infrastructure
Date: Thu, 17 Dec 2026 00:25:10 +0000
Message-ID: <20261217002505.916684-15-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217002505.916684-9-stuart.summers@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/xe/xe_configfs.c              |  19 +-
 drivers/gpu/drm/xe/xe_configfs_debug.c        | 289 +++---------------
 drivers/gpu/drm/xe/xe_configfs_debug_params.c |   1 +
 drivers/gpu/drm/xe/xe_configfs_debug_params.h |  17 +-
 drivers/gpu/drm/xe/xe_configfs_types.h        |   8 +-
 5 files changed, 67 insertions(+), 267 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 55d9c46d90d0..47774a3559e5 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -129,13 +129,10 @@ const struct xe_config_device xe_configfs_device_defaults = {
 	.debug = {
 		.engines_allowed = U64_MAX,
 		.gt_types_allowed = U64_MAX,
-		.guc_log_level = XE_GUC_LOG_LEVEL_UNSET,
-		.migrate_ulls_period_ms = 5,
-		.guc_log_target = XE_DEFAULT_GUC_LOG_TARGET,
-		.enable_multi_queue = true,
-		.enable_psmi = false,
 		.enable_vram_page_offline = true,
-		.force_ocode_load = false,
+		.params = {
+			XE_CONFIGFS_DEBUG_PARAMS_DEFAULTS
+		},
 	},
 #endif
 	.sriov = {
@@ -587,13 +584,11 @@ static void dump_custom_dev_config(struct pci_dev *pdev,
 #if IS_ENABLED(CONFIG_DRM_XE_DEBUG)
 	PRI_CUSTOM_ATTR("%llx", debug.engines_allowed);
 	PRI_CUSTOM_ATTR("%llx", debug.gt_types_allowed);
-	PRI_CUSTOM_ATTR("%d", debug.guc_log_level);
-	PRI_CUSTOM_ATTR("%u", debug.migrate_ulls_period_ms);
-	PRI_CUSTOM_ATTR("%u", debug.guc_log_target);
-	PRI_CUSTOM_ATTR("%d", debug.enable_multi_queue);
-	PRI_CUSTOM_ATTR("%d", debug.enable_psmi);
 	PRI_CUSTOM_ATTR("%d", debug.enable_vram_page_offline);
-	PRI_CUSTOM_ATTR("%d", debug.force_ocode_load);
+#define _XE_PARAM_DUMP(_T, _name, _def, _val, _vis) \
+	PRI_CUSTOM_ATTR(XE_PARAM_FMT_##_T, debug.params._name);
+	XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DUMP)
+#undef _XE_PARAM_DUMP
 #endif
 	PRI_CUSTOM_ATTR("%u", sriov.admin_only_pf);
 
diff --git a/drivers/gpu/drm/xe/xe_configfs_debug.c b/drivers/gpu/drm/xe/xe_configfs_debug.c
index 6da6c3454be0..45e7d4c7f616 100644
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
@@ -1139,86 +964,54 @@ static ssize_t enable_vram_page_offline_store(struct config_item *item,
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
+	do { \
+		if (attr == &attr_##_name) \
+			return _vis(item); \
+	} while (0);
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
index e118d4f85a99..cdc6d78fb2b6 100644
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
index 0f2a2348ec49..7c2e08cb1ac6 100644
--- a/drivers/gpu/drm/xe/xe_configfs_types.h
+++ b/drivers/gpu/drm/xe/xe_configfs_types.h
@@ -9,6 +9,7 @@
 #include <linux/mutex.h>
 #include <linux/types.h>
 
+#include "xe_configfs_debug_params.h"
 #include "xe_hw_engine_types.h"
 #include "xe_pci_types.h"
 #include "xe_sriov_types.h"
@@ -40,13 +41,8 @@ struct xe_config_group_device {
 			struct wa_bb ctx_restore_post_bb[XE_ENGINE_CLASS_MAX];
 			u64 engines_allowed;
 			u64 gt_types_allowed;
-			int guc_log_level;
-			u32 migrate_ulls_period_ms;
-			u8 guc_log_target;
-			bool enable_multi_queue;
-			bool enable_psmi;
 			bool enable_vram_page_offline;
-			bool force_ocode_load;
+			struct xe_configfs_debug_params params;
 		} debug;
 #endif
 		struct {
-- 
2.43.0

