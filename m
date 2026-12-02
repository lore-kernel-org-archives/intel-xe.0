Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A3B2606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 00:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oEPq6c5q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60E7010FE52;
	Wed,  2 Dec 2026 00:24:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8138010FE64
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 00:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796171067; x=1827707067;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=RW3aNYZGp5DHYmdW6vGCrA5B86vf863/69USFcuHBgc=;
 b=oEPq6c5qDm64Jh3hXXnIBO13bHV/xyrjAqS0rEk+M4Khy60yLsFePWuY
 XlTZntYZQCqjJ5T0fJALY0oT+A5uBJbVLdTY4lebebMsz+FWjhaPCx6wW
 KH31zR88AbeDX1Kpv2ifR+sf0Nua2zFBmecIxu3+K0biXhR5PJiGPgtjH
 2uMHfgFoJZxa53anMlSYEY6NgXn6fFPH36pw4lOHU4iFUenBO99t5vnZP
 /tKFCqBg0scgOQ2ZgOA/jFbHcSqSZIUEFf2jWc5khGnwG1WxL91+YNYgI
 KWa58pQWj8XbMw/Il79PWdIz0lbLOXM2FJDbSegh5a4CJ3+vWLY0LSMio A==;
X-CSE-ConnectionGUID: 2WNsxGWVR8+B0xgvu/3s6g==
X-CSE-MsgGUID: BUzC6ceNQpet1lr/vle4Gg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5013881"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5013881"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 16:24:21 -0800
X-CSE-ConnectionGUID: T7BaWWwaR7eyEiVAm0u1XA==
X-CSE-MsgGUID: W9huSOXkRjS9mqgo5JQhGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="15349784"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 16:24:21 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Date: Tue, 01 Dec 2026 16:23:48 -0800
Subject: [PATCH 1/2] drm/xe/configfs: Reduce attribute getters/setters
 duplication via macros
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-configfs_simplify-v1-1-c90660854833@intel.com>
References: <20261201-configfs_simplify-v1-0-c90660854833@intel.com>
In-Reply-To: <20261201-configfs_simplify-v1-0-c90660854833@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Stuart Summers <stuart.summers@intel.com>, 
 Matt Roper <matthew.d.roper@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9085;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=39+wKsotBpN/iauREu0zAIrmIxlARyqTYNzBZr7S8p8=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrD2U046R2F76A7WlBt697EdFGGaJww2sDAmilp
 XfC0IjZuwaJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaw9lNAAKCRBNeSQFyHKQ
 BOhvD/4pZcrAzc0QzoIawaoH85Ac3V1gsjjjWN4RK1a7V3s3ArhxTt4T2Hq6OtvsBz7Nx+cFD30
 xhT2yObn1PL6VtYBtqwoMg1iJrTYmHD/SPaAVfjqRdb/SrKzZbzRd5lDYMO7iJMPeHV+tQXx9aZ
 604WPgnAi8vatHE+GWVJXvo1cGgj9sI2DjjsD6fQBtRlKIp1TpTgE6a5YsWcqrPJeqOOupKCMSv
 dp9QFjYtQBrfTYe/C0+TCvkAZbc5640Y4QR4l29pdewNKJw+zPUwf+TZVaevON3VDNHNgBo8ZCM
 zUBZsaZxTNsISsom64KPdT/PK9y+lim6ic38l3tL36Vjr0UMmddMX3JLJIORyspoxCGs235zKEA
 CnliF3Zv61LFPJf1a2zTYKL41K+KXJhGuJmIJiG8DDIMc+fZoS+p1A1md2AuzRQJW0m0x8Y4jk6
 bbdFin6+NL6lzh2eyU30lNA+Nnm5bqox6GriNNRR7/j9ULbOD6X+QyUrdRtnffG0OX/LUa6W7Hp
 NgJQ48o9iluFjYCLnG6gwl/wKBcBVm11S6L17W+a50CJquI5O7bgZf8LjfW+QoihzvglGI9Q10I
 KKVcU/pacsie1R+aNqyok0UP7zun6Lq1WAO7I6J2/Xaxk4N97PZTtgidLELUzjBM/Y0I+qu1cLl
 3WXhAkciJS2jiMA==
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

Many (but not all) of our configfs attributes today are tracking simple
integer or boolean values.  The getter/setter boilerplate functions we
have to write for each attribute wind up being nearly identical with
just minor changes to the structure field being accessed and the exact
value type being used.  Since we expect many more debug-focused configfs
attributes to be showing up in the near future, let's try to simplify
the code a bit by using macros to generate the nearly-identical
boilerplate for all of the "simple" attributes.  More complex attributes
(e.g., engine lists, workaround batchbuffers, etc.) remain unchanged.

There's just one very small behavioral change introduced here:  although
most of our boolean configfs attributes printed out as 0/1 values,
enable_vram_page_offline previously broke from the pattern by passing
the value through str_yes_no() to print "yes" or "no" strings instead.
It's probably best to have all boolean attributes behave in a consistent
manner (either numbers or strings) so for now this attribute will change
to reading back as 0/1 like the others.

Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_configfs.c | 213 ++++++++++-----------------------------
 1 file changed, 51 insertions(+), 162 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 14de6abc3e24..dffa4c37ec8f 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -947,33 +947,6 @@ u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev)
 	return ret;
 }
 
-static ssize_t migrate_ulls_period_ms_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = to_xe_config_device(item);
-
-	return sprintf(page, "%u\n", dev->migrate_ulls_period_ms);
-}
-
-static ssize_t migrate_ulls_period_ms_store(struct config_item *item,
-					    const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = to_xe_config_group_device(item);
-	u32 val;
-	int ret;
-
-	ret = kstrtou32(page, 0, &val);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&dev->lock);
-	if (is_bound(dev))
-		return -EBUSY;
-
-	dev->config.migrate_ulls_period_ms = val;
-
-	return len;
-}
-
 /**
  * xe_configfs_get_survivability_mode - get configfs survivability mode attribute
  * @pdev: pci device
@@ -995,35 +968,6 @@ u8 xe_configfs_get_survivability_mode(struct pci_dev *pdev)
 	return mode;
 }
 
-static ssize_t survivability_mode_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = to_xe_config_device(item);
-
-	return sprintf(page, "%u\n", dev->survivability_mode);
-}
-
-static ssize_t survivability_mode_store(struct config_item *item, const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = to_xe_config_group_device(item);
-	u8 survivability_mode;
-	int ret;
-
-	ret = kstrtou8(page, 0, &survivability_mode);
-	if (ret)
-		return ret;
-
-	if (survivability_mode & ~XE_CONFIGFS_SURVIVABILITY_MASK)
-		return -EINVAL;
-
-	guard(mutex)(&dev->lock);
-	if (is_bound(dev))
-		return -EBUSY;
-
-	dev->config.survivability_mode = survivability_mode;
-
-	return len;
-}
-
 /**
  * xe_configfs_get_enable_multi_queue - get configfs enable_multi_queue setting
  * @pdev: pci device
@@ -1046,33 +990,6 @@ bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev)
 	return ret;
 }
 
-static ssize_t enable_multi_queue_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = to_xe_config_device(item);
-
-	return sprintf(page, "%d\n", dev->enable_multi_queue);
-}
-
-static ssize_t enable_multi_queue_store(struct config_item *item, const char *page,
-					size_t len)
-{
-	struct xe_config_group_device *dev = to_xe_config_group_device(item);
-	bool val;
-	int ret;
-
-	ret = kstrtobool(page, &val);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&dev->lock);
-	if (is_bound(dev))
-		return -EBUSY;
-
-	dev->config.enable_multi_queue = val;
-
-	return len;
-}
-
 /**
  * xe_configfs_get_psmi_enabled - get configfs enable_psmi setting
  * @pdev: pci device
@@ -1094,32 +1011,6 @@ bool xe_configfs_get_psmi_enabled(struct pci_dev *pdev)
 	return ret;
 }
 
-static ssize_t enable_psmi_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = to_xe_config_device(item);
-
-	return sprintf(page, "%d\n", dev->enable_psmi);
-}
-
-static ssize_t enable_psmi_store(struct config_item *item, const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = to_xe_config_group_device(item);
-	bool val;
-	int ret;
-
-	ret = kstrtobool(page, &val);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&dev->lock);
-	if (is_bound(dev))
-		return -EBUSY;
-
-	dev->config.enable_psmi = val;
-
-	return len;
-}
-
 /**
  * xe_configfs_get_enable_vram_page_offline - get configfs enable_vram_page_offline setting
  * @pdev: pci device
@@ -1141,33 +1032,6 @@ bool xe_configfs_get_enable_vram_page_offline(struct pci_dev *pdev)
 	return ret;
 }
 
-static ssize_t enable_vram_page_offline_show(struct config_item *item, char *page)
-{
-	struct xe_config_device *dev = to_xe_config_device(item);
-
-	return sprintf(page, "%s\n", str_yes_no(dev->enable_vram_page_offline));
-}
-
-static ssize_t enable_vram_page_offline_store(struct config_item *item,
-					      const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = to_xe_config_group_device(item);
-	bool val;
-	int ret;
-
-	ret = kstrtobool(page, &val);
-	if (ret)
-		return ret;
-
-	guard(mutex)(&dev->lock);
-	if (is_bound(dev))
-		return -EBUSY;
-
-	dev->config.enable_vram_page_offline = val;
-
-	return len;
-}
-
 bool xe_configfs_get_force_ocode_load(struct pci_dev *pdev)
 {
 	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
@@ -1186,42 +1050,67 @@ bool xe_configfs_get_force_ocode_load(struct pci_dev *pdev)
 	return force_load;
 }
 
-static ssize_t force_ocode_load_show(struct config_item *item, char *page)
+static bool check_survivability_mode(u8 val)
 {
-	struct xe_config_device *dev = to_xe_config_device(item);
-
-	return sprintf(page, "%d\n", dev->force_ocode_load);
+	return !(val & ~XE_CONFIGFS_SURVIVABILITY_MASK);
 }
 
-static ssize_t force_ocode_load_store(struct config_item *item, const char *page, size_t len)
-{
-	struct xe_config_group_device *dev = to_xe_config_group_device(item);
-	bool force_load;
-	int ret;
-
-	ret = kstrtobool(page, &force_load);
-	if (ret)
-		return ret;
+#define _GET_VAL_u8(page, val)   kstrtou8(page, 0, &(val))
+#define _GET_VAL_u32(page, val)  kstrtou32(page, 0, &(val))
+#define _GET_VAL_bool(page, val) kstrtobool(page, &(val))
+#define _FORMAT_u8 "%u\n"
+#define _FORMAT_u32 "%u\n"
+#define _FORMAT_bool "%d\n"
 
-	guard(mutex)(&dev->lock);
-	if (is_bound(dev))
-		return -EBUSY;
+#define _XE_SIMPLE_CONFIGFS_ATTR(name, type, validate)				\
+	static ssize_t name##_show(struct config_item *item, char *page)	\
+	{									\
+		struct xe_config_device *dev = to_xe_config_device(item);	\
+										\
+		return sprintf(page, _FORMAT_##type, dev->name);		\
+	}									\
+										\
+	static ssize_t name##_store(struct config_item *item,			\
+				    const char *page, size_t len)		\
+	{									\
+		struct xe_config_group_device *dev = to_xe_config_group_device(item); \
+		type val;							\
+		int ret;							\
+										\
+		ret = _GET_VAL_##type(page, val);				\
+		if (ret)							\
+			return ret;						\
+										\
+		if (!(validate))						\
+			return -EINVAL;						\
+										\
+		guard(mutex)(&dev->lock);					\
+		if (is_bound(dev))						\
+			return -EBUSY;						\
+										\
+		dev->config.name = val;						\
+										\
+		return len;							\
+	}									\
+										\
+	CONFIGFS_ATTR(, name)
 
-	dev->config.force_ocode_load = force_load;
-
-	return len;
-}
+#define XE_SIMPLE_CONFIGFS_ATTR(name, type) \
+	_XE_SIMPLE_CONFIGFS_ATTR(name, type, true)
+#define XE_SIMPLE_CONFIGFS_ATTR_WITH_VALIDATION(name, type, val_func) \
+	_XE_SIMPLE_CONFIGFS_ATTR(name, type, val_func(val))
 
 CONFIGFS_ATTR(, ctx_restore_mid_bb);
 CONFIGFS_ATTR(, ctx_restore_post_bb);
 CONFIGFS_ATTR(, engines_allowed);
 CONFIGFS_ATTR(, gt_types_allowed);
-CONFIGFS_ATTR(, migrate_ulls_period_ms);
-CONFIGFS_ATTR(, survivability_mode);
-CONFIGFS_ATTR(, enable_multi_queue);
-CONFIGFS_ATTR(, enable_psmi);
-CONFIGFS_ATTR(, enable_vram_page_offline);
-CONFIGFS_ATTR(, force_ocode_load);
+XE_SIMPLE_CONFIGFS_ATTR(migrate_ulls_period_ms, u32);
+XE_SIMPLE_CONFIGFS_ATTR_WITH_VALIDATION(survivability_mode, u8,
+					check_survivability_mode);
+XE_SIMPLE_CONFIGFS_ATTR(enable_multi_queue, bool);
+XE_SIMPLE_CONFIGFS_ATTR(enable_psmi, bool);
+XE_SIMPLE_CONFIGFS_ATTR(enable_vram_page_offline, bool);
+XE_SIMPLE_CONFIGFS_ATTR(force_ocode_load, bool);
 
 static struct configfs_attribute *xe_config_device_attrs[] = {
 	&attr_ctx_restore_mid_bb,

-- 
2.43.0

