Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069E3606A320
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 00:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=egyEfsvi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB3D610FE64;
	Wed,  2 Dec 2026 00:24:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACA2110FE52
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 00:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796171067; x=1827707067;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=0N7v8V9TW0j1QZEwkoB9H6UzOspIHrKARJQJyeHOiQk=;
 b=egyEfsviSHUqBufX0ZmU1Aw1GknnrVFVpSK/71M5dYuh7NDL36POrJjt
 EuRxGC9RpVrLhk6bPaqVBXbeau+U9uQlDSI+6TDk+t+cm0uLvhBE8UGdr
 VefzeHg8r/mGXHhdXnh2hH+YtFwyznqyl9tkvYArfrNudZcIAzS1tUfcp
 9qfQ/MUnPzgqQCZdMKIYV8yx7XVTzdcdC/XUh8MdhYKd2J7kQwdzRHrIC
 Y4Zw+aVY8BsrIGsitIAHibXG6ZFXd89s7dXv+2FcAZ63b9S1JAidFHye6
 b+x4RyKCKEczGiVXXW/dFfS4rHyWxRujY0nyhG/GbVNNylsDMdLf9yZUa g==;
X-CSE-ConnectionGUID: kcb3yeA9QH27QkEI+dROJA==
X-CSE-MsgGUID: vvdx+r+qTRqJqQtKxW171w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5013882"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5013882"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 16:24:21 -0800
X-CSE-ConnectionGUID: Puc1ypThQmSX00bvb+UFBg==
X-CSE-MsgGUID: YS8DAuf7ROaGJM1djsv51w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="15349786"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 16:24:21 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Date: Tue, 01 Dec 2026 16:23:49 -0800
Subject: [PATCH 2/2] drm/xe/configfs: Consolidate duplicated configfs
 lookup boilerplate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-configfs_simplify-v1-2-c90660854833@intel.com>
References: <20261201-configfs_simplify-v1-0-c90660854833@intel.com>
In-Reply-To: <20261201-configfs_simplify-v1-0-c90660854833@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Stuart Summers <stuart.summers@intel.com>, 
 Matt Roper <matthew.d.roper@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5792;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=ZZw9BK8o9cTPRIVo7mSDh2Idnfqiu7cO2dbcbQTJl6I=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrD2U0+gfZtKFWCxLL2KIeRmJlTxWxy3VsP0jIH
 60aIRMsVYSJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaw9lNAAKCRBNeSQFyHKQ
 BCw0D/9fX5N0e4Oz49cfIBH0+S8ogKU+sKu94+GQ04IBAzoBKzwjbMQWVmuRsBfNFq3asaZhflp
 VAaC7fvGpKHX4uXuaXFdJnHiRitA8Xu0z2vvNtOkXyLdXJviHf8vjfeBmO2zdx5NuPl/0ma0Joz
 20oN1yxdS956zu3V973HX98PofhrVXb7cwv+tLaOOBBFPWN+B5GcWiCsfZoIsN1kxbH0JWzMpj9
 V72pmdQm3aBqt5u+VtzPmdpC00FI0zpiQ7XZvr+R/xxBPxGa/z95JZ0VC6fKyD9Q6LQKx/egyGZ
 UC3+pxDlbsMJOyyTE8yc7MWP4r6z8BNp/aMMbbpF5wkJs9Due8hrT7Bh24acLM+QWURi+5/rsYx
 fIZ7eMQOUhYTXrgjsST+zn2KY0eGVlukzlmQD2Go3/bHSJ9bTZ4wS7uMC3tEFzPEx+tRjzJbh5Y
 WO07XDaeVnkSD45GvQWdXXzI62wQsy1FYLTV2BNPmwXOVpCyXJonVn0TVbSKSxdfQfXzJFGV5zp
 hfKvSk89XC9TUMOgitRaay4dYE6nGfsPrjPH4eJjTTu6b2E6dCfs92DfsAg0up79H3nN6HxvVvW
 H35i361lT56liZUHnM/OsaDvCkuEKV4cZ3jkBYlezL1ANHGthxxCD/ShSqj/BFDf5sXykJ7Qg/m
 /B0P/PvqGE7jBig==
X-Developer-Key: i=matthew.d.roper@intel.com; a=openpgp;
 fpr=C267C309447FEB4F3F216DAC4D792405C8729004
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

Several of our configfs attributes have lookup functions intended to be
called from other parts of the driver.  These lookup functions handle
some non-obvious reference counting and locking before returning either
the pdev-specific value (when available) or a default value otherwise.
This code is mostly identical between several of these functions, so we
can pull the common boilerplate out to a macro that can be used to
provide the function body and avoid any accidental mistakes when adding
new attributes.

Since these functions are intended for use elsewhere in the driver, them
macros added here only generate the function body, not the entire
function, so that the functions will still be easily searchable and
discoverable via tools like cscope/ctags.  Some of these functions also
have kerneldoc which we want to preserve.

Note that the existing implementations were somewhat inconsistent in how
they implemented the "unavailable" case --- some returned the value from
device_defaults, while others returned a literal value that matched the
value from device_defaults.  The new macros always perform the lookup
from device_defaults for consistency.

There should be no functional change here, only
refactoring/consolidation.

Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_configfs.c | 101 +++++++++++++--------------------------
 1 file changed, 32 insertions(+), 69 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index dffa4c37ec8f..5d0ddfcf4bab 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -926,6 +926,32 @@ static ssize_t gt_types_allowed_store(struct config_item *item, const char *page
 	return len;
 }
 
+#define _XE_SIMPLE_CONFIGFS_LOOKUP_NODEV_DEFAULT(name) {			\
+	if (!dev)								\
+		return device_defaults.name;					\
+}
+
+#define _XE_SIMPLE_CONFIGFS_LOOKUP_NODEV_DEBUG(name) {				\
+	if (!dev || !IS_ENABLED(CONFIG_DRM_XE_DEBUG)) {				\
+		if (dev)							\
+			config_group_put(&dev->group);				\
+		return device_defaults.name;					\
+	}									\
+}
+
+#define XE_SIMPLE_CONFIGFS_LOOKUP(name, buildtype) {				\
+	struct xe_config_group_device *dev = find_xe_config_group_device(pdev); \
+	typeof(dev->config.name) ret;						\
+										\
+	_XE_SIMPLE_CONFIGFS_LOOKUP_NODEV_##buildtype(name);			\
+										\
+	scoped_guard(mutex, &dev->lock)						\
+		ret = dev->config.name;						\
+	config_group_put(&dev->group);						\
+										\
+	return ret;								\
+}
+
 /**
  * xe_configfs_get_migrate_ulls_period_ms - get configfs migrate_ulls_period_ms setting
  * @pdev: pci device
@@ -934,17 +960,7 @@ static ssize_t gt_types_allowed_store(struct config_item *item, const char *page
  */
 u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
-	u32 ret;
-
-	if (!dev)
-		return device_defaults.migrate_ulls_period_ms;
-
-	scoped_guard(mutex, &dev->lock)
-		ret = dev->config.migrate_ulls_period_ms;
-	config_group_put(&dev->group);
-
-	return ret;
+	XE_SIMPLE_CONFIGFS_LOOKUP(migrate_ulls_period_ms, DEFAULT);
 }
 
 /**
@@ -955,17 +971,7 @@ u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev)
  */
 u8 xe_configfs_get_survivability_mode(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
-	u8 mode;
-
-	if (!dev)
-		return device_defaults.survivability_mode;
-
-	scoped_guard(mutex, &dev->lock)
-		mode = dev->config.survivability_mode;
-	config_group_put(&dev->group);
-
-	return mode;
+	XE_SIMPLE_CONFIGFS_LOOKUP(survivability_mode, DEFAULT);
 }
 
 /**
@@ -977,17 +983,7 @@ u8 xe_configfs_get_survivability_mode(struct pci_dev *pdev)
  */
 bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
-	bool ret;
-
-	if (!dev)
-		return true;
-
-	scoped_guard(mutex, &dev->lock)
-		ret = dev->config.enable_multi_queue;
-	config_group_put(&dev->group);
-
-	return ret;
+	XE_SIMPLE_CONFIGFS_LOOKUP(enable_multi_queue, DEFAULT);
 }
 
 /**
@@ -998,17 +994,7 @@ bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev)
  */
 bool xe_configfs_get_psmi_enabled(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
-	bool ret;
-
-	if (!dev)
-		return false;
-
-	scoped_guard(mutex, &dev->lock)
-		ret = dev->config.enable_psmi;
-	config_group_put(&dev->group);
-
-	return ret;
+	XE_SIMPLE_CONFIGFS_LOOKUP(enable_psmi, DEFAULT);
 }
 
 /**
@@ -1019,35 +1005,12 @@ bool xe_configfs_get_psmi_enabled(struct pci_dev *pdev)
  */
 bool xe_configfs_get_enable_vram_page_offline(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
-	bool ret;
-
-	if (!dev)
-		return device_defaults.enable_vram_page_offline;
-
-	scoped_guard(mutex, &dev->lock)
-		ret = dev->config.enable_vram_page_offline;
-	config_group_put(&dev->group);
-
-	return ret;
+	XE_SIMPLE_CONFIGFS_LOOKUP(enable_vram_page_offline, DEFAULT);
 }
 
 bool xe_configfs_get_force_ocode_load(struct pci_dev *pdev)
 {
-	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
-	bool force_load;
-
-	if (!dev || !IS_ENABLED(CONFIG_DRM_XE_DEBUG)) {
-		if (dev)
-			config_group_put(&dev->group);
-		return false;
-	}
-
-	scoped_guard(mutex, &dev->lock)
-		force_load = dev->config.force_ocode_load;
-	config_group_put(&dev->group);
-
-	return force_load;
+	XE_SIMPLE_CONFIGFS_LOOKUP(force_ocode_load, DEBUG);
 }
 
 static bool check_survivability_mode(u8 val)

-- 
2.43.0

