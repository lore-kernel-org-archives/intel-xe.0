Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32E5606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 01:14:54 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E3B810E45B;
	Wed,  2 Dec 2026 01:14:54 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4357F10E416;
 Wed,  2 Dec 2026 01:14:53 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Reduce_duplicate_code_for?=
 =?utf-8?q?_simple_configfs_attributes?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Matt Roper" <matthew.d.roper@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 02 Dec 2026 01:14:53 -0000
Message-ID: <179617409327.22304.16011906105649740948@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261201-configfs_simplify-v1-0-c90660854833@intel.com>
In-Reply-To: <20261201-configfs_simplify-v1-0-c90660854833@intel.com>
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: intel-xe@lists.freedesktop.org
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: Reduce duplicate code for simple configfs attributes
URL   : https://patchwork.freedesktop.org/series/180220/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
3009867cd31863246e4afc138520a7a8bd37bb11
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 7ab039e22d311ee154021131ba2a66947c456f86
Author: Matt Roper <matthew.d.roper@intel.com>
Date:   Tue Dec 1 16:23:49 2026 -0800

    drm/xe/configfs: Consolidate duplicated configfs lookup boilerplate
    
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
+ /mt/dim checkpatch 51fc35d2a44b7a10d2cc97e229b8d2c8f737f337 drm-intel
5c7070d25e2e drm/xe/configfs: Reduce attribute getters/setters duplication via macros
-:240: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'name' - possible side-effects?
#240: FILE: drivers/gpu/drm/xe/xe_configfs.c:1065:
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

-:240: CHECK:MACRO_ARG_PRECEDENCE: Macro argument 'name' may be better as '(name)' to avoid precedence issues
#240: FILE: drivers/gpu/drm/xe/xe_configfs.c:1065:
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

total: 0 errors, 0 warnings, 2 checks, 261 lines checked
7ab039e22d31 drm/xe/configfs: Consolidate duplicated configfs lookup boilerplate
-:41: WARNING:MACRO_WITH_FLOW_CONTROL: Macros with flow control statements should be avoided
#41: FILE: drivers/gpu/drm/xe/xe_configfs.c:929:
+#define _XE_SIMPLE_CONFIGFS_LOOKUP_NODEV_DEFAULT(name) {			\
+	if (!dev)								\
+		return device_defaults.name;					\
+}

-:46: WARNING:MACRO_WITH_FLOW_CONTROL: Macros with flow control statements should be avoided
#46: FILE: drivers/gpu/drm/xe/xe_configfs.c:934:
+#define _XE_SIMPLE_CONFIGFS_LOOKUP_NODEV_DEBUG(name) {				\
+	if (!dev || !IS_ENABLED(CONFIG_DRM_XE_DEBUG)) {				\
+		if (dev)							\
+			config_group_put(&dev->group);				\
+		return device_defaults.name;					\
+	}									\
+}

-:54: CHECK:MACRO_ARG_REUSE: Macro argument reuse 'name' - possible side-effects?
#54: FILE: drivers/gpu/drm/xe/xe_configfs.c:942:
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

total: 0 errors, 2 warnings, 1 checks, 141 lines checked


