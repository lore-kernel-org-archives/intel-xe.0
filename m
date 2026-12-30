Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37790606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 00:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dPtaJ1+v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECF5310E5CA;
	Wed, 30 Dec 2026 00:17:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C91C410E5CA
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 00:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798589825; x=1830125825;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=3tqZ2YQyHwHmSeIzjDldHstLaUE0xWgyWPiVwK5yl9A=;
 b=dPtaJ1+v7oF+H+jEueS40vxujb6wDFJU/4e48BGe3mos7irrJGW7XWHg
 FiCKxw3Sx7/kQpJfHO8469MVjIYA6FgJckqaKS8fo/s2vRoeV5nT9LMlb
 kiHG8OltVBVieWVtVXCA9BJ9SOveTqUeV16vwHlEwliXH3muodgV7nyA1
 ZpDE4b5zuP1NaGEcnQ4b/yp8YtAFMTygDAoCwoW5SSraNvj+s3a80URH2
 owTEgMnXD8hKmXINJhmRYTqsh0vw/2FYc3mxM9g4XTTllkewWBPH5A8OF
 qeflCZCjKTXI8Q4zfbH8iid9b3Q/G5xgTMAgWwnRap4g3U7L/nyOU8Kw2 Q==;
X-CSE-ConnectionGUID: /yd3dnR2TKWjgf4Kyff62w==
X-CSE-MsgGUID: tfy2rrHETtqkSJWGHeGeIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7373836"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7373836"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 16:17:04 -0800
X-CSE-ConnectionGUID: 2XYS4sdNRxyxrGeGAJTYUw==
X-CSE-MsgGUID: EiaQKyg7SzKOJjIcmX1Xgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="20892506"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 16:17:04 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Stuart Summers <stuart.summers@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Gustavo Sousa <gustavo.sousa@intel.com>
Subject: [PATCH v2] drm/xe: Add GuC FW path configfs overrides
Date: Wed, 30 Dec 2026 00:16:49 +0000
Message-ID: <20261230001654.1221665-2-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some platforms (e.g. NVL-P) use different GuC binaries for the primary
and media GTs, which means that the guc_firmware_path modparam that we
use to override the FW on all GTs for testing can't be used on those
platforms.
This patch adds separate configfs overrides for the 2 GTs, which can be
used to tweak their GuC FW paths independently. Note that the modparam
is still supported and takes precedence over the configfs.
Since the allocation containing the user-provided config is only
guaranteed to exist while we hold a reference to the config group, we
need to take a copy instead of pointing uc_fw->path directly to it. To
keep things simple on the cleanup side, we use a drmm allocation.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Stuart Summers <stuart.summers@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Gustavo Sousa <gustavo.sousa@intel.com>
---
v2: rework trailing character handling, taint when the override is set,
improve FW path documentation (Gustavo), limit string size, fail the
probe if the allocation fails, print guc log overrides (Sashiko),
rebase, rename variables, minor cleanups
---
 drivers/gpu/drm/xe/xe_configfs.c       | 184 ++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_configfs.h       |   2 +
 drivers/gpu/drm/xe/xe_configfs_types.h |   2 +
 drivers/gpu/drm/xe/xe_uc_fw.c          |  29 +++-
 4 files changed, 208 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 3a05e1cd9dda..930f27941c1b 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -12,6 +12,9 @@
 #include <linux/pci.h>
 #include <linux/string.h>
 
+#include <drm/drm_managed.h>
+#include <drm/drm_print.h>
+
 #include "instructions/xe_mi_commands.h"
 #include "xe_configfs.h"
 #include "xe_configfs_debug.h"
@@ -64,6 +67,8 @@
  *	    ├── engines_allowed
  *	    ├── force_ocode_load
  *	    ├── gt_types_allowed
+ *	    ├── guc_override_media_gt
+ *	    ├── guc_override_primary_gt
  *	    ├── migrate_ulls_period_ms
  *	    └── survivability_mode
  *
@@ -247,6 +252,31 @@
  *
  *	# echo '' > /sys/kernel/config/xe/0000:03:00.0/gt_types_allowed
  *
+ * GuC firmware override
+ * ---------------------
+ *
+ * Override the GuC firmware path for the primary and/or media GT. This is
+ * useful for testing a different GuC firmware version without having to update
+ * the driver, but it's not intended for normal execution and will taint the
+ * kernel with TAINT_TEST when used.
+ * The specified path must be relative to one of the paths the kernel
+ * uses to search for firmware, typically /lib/firmware; the full list of
+ * possible base paths is available at
+ * Documentation/driver-api/firmware/fw_search_path.rst::
+ *
+ *	# echo 'path/to/guc_firmware' > /sys/kernel/config/xe/0000:03:00.0/guc_override_primary_gt
+ *	# echo 'path/to/guc_firmware' > /sys/kernel/config/xe/0000:03:00.0/guc_override_media_gt
+ *
+ * Writing an empty string disables the override::
+ *
+ *	# echo '' > /sys/kernel/config/xe/0000:03:00.0/guc_override_primary_gt
+ *	# echo '' > /sys/kernel/config/xe/0000:03:00.0/guc_override_media_gt
+ *
+ * Note that the path is not sanity-checked, so it is possible to enter an
+ * invalid path and cause a firmware fetch failure.
+ * A modparam is also available to override the GuC firmware path for all GTs,
+ * which takes precedence over the configfs override.
+ *
  * Migrate ULLS Period (ms)
  * ------------------------
  *
@@ -310,6 +340,8 @@
 static const struct xe_config_device device_defaults = {
 	.engines_allowed = U64_MAX,
 	.gt_types_allowed = U64_MAX,
+	.guc_override_media_gt = NULL,
+	.guc_override_primary_gt = NULL,
 	.migrate_ulls_period_ms = 5,
 	.survivability_mode = 0,
 	.enable_multi_queue = true,
@@ -939,6 +971,135 @@ static ssize_t gt_types_allowed_store(struct config_item *item, const char *page
 	return len;
 }
 
+static ssize_t __guc_override_show(struct xe_config_group_device *dev,
+				   char **override, char *page)
+{
+	guard(mutex)(&dev->lock);
+
+	return sprintf(page, "%s\n", *override ? *override : "no override");
+}
+
+static ssize_t __guc_override_store(struct xe_config_group_device *dev,
+				    char **override, const char *page, size_t len)
+{
+	size_t path_len;
+	char *path;
+
+	/*
+	 * This is a relative path, so the maximum length is PATH_MAX reduced
+	 * by the base path length. Given that there are multiple possible
+	 * base paths, instead of doing an exact calculation, we simply limit
+	 * the relative path to 2K bytes, which should be more than enough for
+	 * any use-case and is well below PATH_MAX.
+	 */
+	if (!len || len > SZ_2K)
+		return -EINVAL;
+
+	guard(mutex)(&dev->lock);
+	if (is_bound(dev))
+		return -EBUSY;
+
+	/*
+	 * Some bash commands can add a trailing '\n' or '\0'. We use path_len
+	 * as the normalized length to remove every character from the first
+	 * '\0' onwards, then check for a trailing '\n'.
+	 */
+	path_len = strnlen(page, len);
+	if (path_len && (page[path_len - 1] == '\n'))
+		path_len--;
+
+	/* An empty string disables the override. */
+	if (!path_len) {
+		kfree(*override);
+		*override = NULL;
+	} else {
+		path = krealloc(*override, path_len + 1, GFP_KERNEL);
+		if (!path)
+			return -ENOMEM;
+
+		memcpy(path, page, path_len);
+
+		path[path_len] = '\0';
+
+		*override = path;
+
+		add_taint(TAINT_TEST, LOCKDEP_STILL_OK);
+	}
+
+	return len;
+}
+
+static ssize_t guc_override_primary_gt_show(struct config_item *item, char *page)
+{
+	struct xe_config_group_device *dev = to_xe_config_group_device(item);
+
+	return __guc_override_show(dev, &dev->config.guc_override_primary_gt, page);
+}
+
+static ssize_t guc_override_primary_gt_store(struct config_item *item, const char *page, size_t len)
+{
+	struct xe_config_group_device *dev = to_xe_config_group_device(item);
+
+	return __guc_override_store(dev, &dev->config.guc_override_primary_gt, page, len);
+}
+
+static ssize_t guc_override_media_gt_show(struct config_item *item, char *page)
+{
+	struct xe_config_group_device *dev = to_xe_config_group_device(item);
+
+	return __guc_override_show(dev, &dev->config.guc_override_media_gt, page);
+}
+
+static ssize_t guc_override_media_gt_store(struct config_item *item, const char *page, size_t len)
+{
+	struct xe_config_group_device *dev = to_xe_config_group_device(item);
+
+	return __guc_override_store(dev, &dev->config.guc_override_media_gt, page, len);
+}
+
+/**
+ * xe_configfs_get_guc_override - get configfs guc override path
+ * @pdev: pci device
+ * @gt_type: type of the GT for which to get the guc override path
+ *
+ * Return: NULL if no override is set, a new drmm-managed allocation containing
+ * the path to the specified GT guc override if set, ERR_PTR(-ENOMEM) if the
+ * memory allocation to store the path fails.
+ */
+const char *xe_configfs_get_guc_override(struct pci_dev *pdev, enum xe_gt_type gt_type)
+{
+	struct drm_device *drm = pci_get_drvdata(pdev);
+	struct xe_config_group_device *dev;
+	const char *override, *path = NULL;
+
+	if (!drm)
+		return NULL;
+
+	dev = find_xe_config_group_device(pdev);
+	if (!dev)
+		return NULL;
+
+	scoped_guard(mutex, &dev->lock) {
+		if (gt_type == XE_GT_TYPE_MAIN)
+			override = dev->config.guc_override_primary_gt;
+		else if (gt_type == XE_GT_TYPE_MEDIA)
+			override = dev->config.guc_override_media_gt;
+		else
+			override = NULL;
+
+		if (override) {
+			path = drmm_kstrdup(drm, override, GFP_KERNEL);
+			if (!path) {
+				drm_err(drm, "Failed to allocate memory for guc override path\n");
+				path = ERR_PTR(-ENOMEM);
+			}
+		}
+	}
+
+	config_group_put(&dev->group);
+	return path;
+}
+
 /**
  * xe_configfs_get_migrate_ulls_period_ms - get configfs migrate_ulls_period_ms setting
  * @pdev: pci device
@@ -1280,6 +1441,8 @@ CONFIGFS_ATTR(, ctx_restore_mid_bb);
 CONFIGFS_ATTR(, ctx_restore_post_bb);
 CONFIGFS_ATTR(, engines_allowed);
 CONFIGFS_ATTR(, gt_types_allowed);
+CONFIGFS_ATTR(, guc_override_media_gt);
+CONFIGFS_ATTR(, guc_override_primary_gt);
 CONFIGFS_ATTR(, migrate_ulls_period_ms);
 CONFIGFS_ATTR(, survivability_mode);
 CONFIGFS_ATTR(, enable_multi_queue);
@@ -1293,6 +1456,8 @@ static struct configfs_attribute *xe_config_device_attrs[] = {
 	&attr_ctx_restore_post_bb,
 	&attr_engines_allowed,
 	&attr_gt_types_allowed,
+	&attr_guc_override_media_gt,
+	&attr_guc_override_primary_gt,
 	&attr_migrate_ulls_period_ms,
 	&attr_survivability_mode,
 	&attr_enable_multi_queue,
@@ -1311,6 +1476,8 @@ static void xe_config_device_release(struct config_item *item)
 
 	kfree(dev->config.ctx_restore_mid_bb[0].cs);
 	kfree(dev->config.ctx_restore_post_bb[0].cs);
+	kfree(dev->config.guc_override_media_gt);
+	kfree(dev->config.guc_override_primary_gt);
 	kfree(dev);
 }
 
@@ -1585,6 +1752,8 @@ static void dump_custom_dev_config(struct pci_dev *pdev,
 
 	PRI_CUSTOM_ATTR("%llx", engines_allowed);
 	PRI_CUSTOM_ATTR("%llx", gt_types_allowed);
+	PRI_CUSTOM_ATTR("%s", guc_override_primary_gt);
+	PRI_CUSTOM_ATTR("%s", guc_override_media_gt);
 	PRI_CUSTOM_ATTR("%u", migrate_ulls_period_ms);
 	PRI_CUSTOM_ATTR("%u", survivability_mode);
 	PRI_CUSTOM_ATTR("%d", enable_multi_queue);
@@ -1611,10 +1780,17 @@ void xe_configfs_check_device(struct pci_dev *pdev)
 	if (!dev)
 		return;
 
-	/* memcmp here is safe as both are zero-initialized */
-	if (memcmp(&dev->config, &device_defaults, sizeof(dev->config))) {
-		pci_info(pdev, "Found custom settings in configfs\n");
-		dump_custom_dev_config(pdev, dev);
+	/*
+	 * Some of the custom settings are dynamically (re-)allocated, so we
+	 * need to hold the lock while checking and printing them to make sure
+	 * they are not concurrently modified.
+	 */
+	scoped_guard(mutex, &dev->lock) {
+		/* memcmp here is safe as both are zero-initialized */
+		if (memcmp(&dev->config, &device_defaults, sizeof(dev->config))) {
+			pci_info(pdev, "Found custom settings in configfs\n");
+			dump_custom_dev_config(pdev, dev);
+		}
 	}
 
 	config_group_put(&dev->group);
diff --git a/drivers/gpu/drm/xe/xe_configfs.h b/drivers/gpu/drm/xe/xe_configfs.h
index a55eeb3def17..1860ca5d5161 100644
--- a/drivers/gpu/drm/xe/xe_configfs.h
+++ b/drivers/gpu/drm/xe/xe_configfs.h
@@ -11,6 +11,7 @@
 
 #include "xe_configfs_types.h"
 #include "xe_defaults.h"
+#include "xe_gt_types.h"
 #include "xe_hw_engine_types.h"
 #include "xe_module.h"
 
@@ -39,6 +40,7 @@ ssize_t xe_configfs_get_ctx_restore_post_bb(struct pci_dev *pdev,
 u64 xe_configfs_get_engines_allowed(struct pci_dev *pdev);
 bool xe_configfs_primary_gt_allowed(struct pci_dev *pdev);
 bool xe_configfs_media_gt_allowed(struct pci_dev *pdev);
+const char *xe_configfs_get_guc_override(struct pci_dev *pdev, enum xe_gt_type gt_type);
 u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev);
 u8 xe_configfs_get_survivability_mode(struct pci_dev *pdev);
 bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev);
diff --git a/drivers/gpu/drm/xe/xe_configfs_types.h b/drivers/gpu/drm/xe/xe_configfs_types.h
index 8b8ed294186c..071f9ffe71bd 100644
--- a/drivers/gpu/drm/xe/xe_configfs_types.h
+++ b/drivers/gpu/drm/xe/xe_configfs_types.h
@@ -36,6 +36,8 @@ struct xe_config_group_device {
 		struct wa_bb ctx_restore_post_bb[XE_ENGINE_CLASS_MAX];
 		u64 engines_allowed;
 		u64 gt_types_allowed;
+		char *guc_override_media_gt;
+		char *guc_override_primary_gt;
 		u32 migrate_ulls_period_ms;
 		u8 survivability_mode;
 		bool enable_multi_queue;
diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
index 64b1e51c02ab..1aca4058b548 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw.c
+++ b/drivers/gpu/drm/xe/xe_uc_fw.c
@@ -10,7 +10,9 @@
 #include <drm/drm_managed.h>
 
 #include "regs/xe_guc_regs.h"
+#include "xe_any.h"
 #include "xe_bo.h"
+#include "xe_configfs.h"
 #include "xe_device_types.h"
 #include "xe_force_wake.h"
 #include "xe_gsc.h"
@@ -289,16 +291,29 @@ uc_fw_auto_select(struct xe_device *xe, struct xe_uc_fw *uc_fw)
 	}
 }
 
-static void
-uc_fw_override(struct xe_uc_fw *uc_fw)
+static int uc_fw_override(struct xe_uc_fw *uc_fw)
 {
-	char *path_override = NULL;
+	struct xe_gt *gt = uc_fw_to_gt(uc_fw);
+	const char *path_override = NULL;
 
 	/* empty string disables, but it's not allowed for GuC */
 	switch (uc_fw->type) {
 	case XE_UC_FW_TYPE_GUC:
-		if (xe_modparam.guc_firmware_path && *xe_modparam.guc_firmware_path)
+		/*
+		 * an empty string override is ignored. Note that we don't want
+		 * an empty string in the modparam to cause the configfs to be
+		 * ignored, so we check those independently.
+		 */
+		if (xe_modparam.guc_firmware_path && *xe_modparam.guc_firmware_path) {
 			path_override = xe_modparam.guc_firmware_path;
+		} else {
+			path_override = xe_configfs_get_guc_override(xe_any_to_pdev(gt),
+								     gt->info.type);
+			if (IS_ERR(path_override))
+				return PTR_ERR(path_override);
+			if (path_override && !*path_override)
+				path_override = NULL;
+		}
 		break;
 	case XE_UC_FW_TYPE_HUC:
 		path_override = xe_modparam.huc_firmware_path;
@@ -314,6 +329,8 @@ uc_fw_override(struct xe_uc_fw *uc_fw)
 		uc_fw->path = path_override;
 		uc_fw->user_overridden = true;
 	}
+
+	return 0;
 }
 
 /**
@@ -738,7 +755,9 @@ static int uc_fw_request(struct xe_uc_fw *uc_fw, const struct firmware **firmwar
 		return 0;
 	}
 
-	uc_fw_override(uc_fw);
+	err = uc_fw_override(uc_fw);
+	if (err)
+		return err;
 
 	xe_uc_fw_change_status(uc_fw, uc_fw->path ?
 			       XE_UC_FIRMWARE_SELECTED :
-- 
2.53.0

