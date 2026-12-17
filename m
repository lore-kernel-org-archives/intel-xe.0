Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451AA606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 00:37:28 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BCEF10E96B;
	Thu, 17 Dec 2026 00:37:28 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40DB110E2F5;
 Thu, 17 Dec 2026 00:37:27 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_Add_new_debug_infrastruct?=
 =?utf-8?q?ure_for_configfs_=28rev12=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 17 Dec 2026 00:37:27 -0000
Message-ID: <179746784726.16207.16726502759430806639@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261217002505.916684-9-stuart.summers@intel.com>
In-Reply-To: <20261217002505.916684-9-stuart.summers@intel.com>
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

Series: Add new debug infrastructure for configfs (rev12)
URL   : https://patchwork.freedesktop.org/series/165879/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
f56d643d727e9ff0d3bb67916b2e0ac33290c04c
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 25e8729bebe42c092414bc264933b9dfe45db894
Author: Stuart Summers <stuart.summers@intel.com>
Date:   Thu Dec 17 00:25:11 2026 +0000

    drm/xe: Taint kernel when debug configfs parameters are set
    
    Writing any debug configfs attribute indicates the system is running
    in a non-standard configuration that may mask bugs or produce misleading
    behaviour. Taint the kernel with TAINT_TEST on each successful write so
    bug reports clearly reflect when debug settings were active.
    
    Signed-off-by: Stuart Summers <stuart.summers@intel.com>
+ /mt/dim checkpatch 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e drm-intel
782afbc86a31 drm/xe: Drop redundant CONFIG_CONFIGFS_FS check from xe_configfs_debug.h
d63cde20bccd drm/xe: Move debug configfs entries to xe_configfs_debug.c
-:1801: WARNING:LONG_LINE: line length of 102 exceeds 100 columns
#1801: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:244:
+	{ .cls = "vcs", .mask = XE_HW_ENGINE_VCS_MASK, .engine_class = XE_ENGINE_CLASS_VIDEO_DECODE },

-:1802: WARNING:LONG_LINE: line length of 105 exceeds 100 columns
#1802: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:245:
+	{ .cls = "vecs", .mask = XE_HW_ENGINE_VECS_MASK, .engine_class = XE_ENGINE_CLASS_VIDEO_ENHANCE },

-:1815: CHECK:LINE_SPACING: Please don't use multiple blank lines
#1815: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:258:
+
+

-:2330: WARNING:LINE_SPACING: Missing a blank line after declarations
#2330: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:773:
+	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item);
+	char *buf __free(kfree) = kstrdup(page, GFP_KERNEL);

-:2620: CHECK:LINE_SPACING: Please use a blank line after function/struct/union/enum declarations
#2620: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:1063:
+};
+static bool xe_configfs_debug_is_visible(struct config_item *item,

total: 0 errors, 3 warnings, 2 checks, 2758 lines checked
ea0a0478552c drm/xe/guc: Add configfs support for guc_log_level
d8bfec1f90b7 drm/xe/guc: Add support for NPK as a GuC log target
75258aa7b40f drm/xe: Add infrastructure for debug configfs parameters
-:67: WARNING:FILE_PATH_CHANGES: added, moved or deleted file(s), does MAINTAINERS need updating?
#67: 
new file mode 100644

-:110: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_name' - possible side-effects?
#110: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.c:39:
+#define _XE_PARAM_DEFINE_OPS_NUMERIC(_T, _name, _kstrto, _fmt, _validator) \
+static ssize_t _name##_show(struct config_item *item, char *page) \
+{ \
+	struct xe_config_device *dev = xe_configfs_subgroup_to_device(item); \
+	return sprintf(page, _fmt "\n", dev->debug.params._name); \
+} \
+static ssize_t _name##_store(struct config_item *item, const char *page, size_t len) \
+{ \
+	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item); \
+	XE_PARAM_TYPE_##_T val; \
+	int ret = _kstrto(page, 0, &val); \
+	if (ret) \
+		return ret; \
+	ret = _validator(val); \
+	if (ret) \
+		return ret; \
+	guard(mutex)(&dev->lock); \
+	if (xe_configfs_is_bound(dev)) \
+		return -EBUSY; \
+	dev->config.debug.params._name = val; \
+	return len; \
+}

-:143: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_name' - possible side-effects?
#143: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.c:72:
+#define _XE_PARAM_DEFINE_OPS_bool(_name, _validator) \
+static ssize_t _name##_show(struct config_item *item, char *page) \
+{ \
+	struct xe_config_device *dev = xe_configfs_subgroup_to_device(item); \
+	return sprintf(page, "%d\n", dev->debug.params._name); \
+} \
+static ssize_t _name##_store(struct config_item *item, const char *page, size_t len) \
+{ \
+	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item); \
+	bool val; \
+	int ret = kstrtobool(page, &val); \
+	if (ret) \
+		return ret; \
+	ret = _validator(val); \
+	if (ret) \
+		return ret; \
+	guard(mutex)(&dev->lock); \
+	if (xe_configfs_is_bound(dev)) \
+		return -EBUSY; \
+	dev->config.debug.params._name = val; \
+	return len; \
+}

-:166: WARNING:MACRO_ARG_UNUSED: Argument '_def' is not used in function-like macro
#166: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.c:95:
+#define _XE_PARAM_DEFINE_OPS(_T, _name, _def, _validator, _vis) \
+	_XE_PARAM_DEFINE_OPS_##_T(_name, _validator)

-:166: WARNING:MACRO_ARG_UNUSED: Argument '_vis' is not used in function-like macro
#166: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.c:95:
+#define _XE_PARAM_DEFINE_OPS(_T, _name, _def, _validator, _vis) \
+	_XE_PARAM_DEFINE_OPS_##_T(_name, _validator)

-:174: WARNING:MACRO_ARG_UNUSED: Argument '_T' is not used in function-like macro
#174: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.c:103:
+#define _XE_PARAM_DEFINE_ATTR(_T, _name, _def, _val, _vis) \
+struct configfs_attribute attr_##_name = {                              \
+	.ca_name	= __stringify(_name),                           \
+	.ca_owner	= THIS_MODULE,                                  \
+	.ca_mode	= 0644,                                         \
+	.show		= _name##_show,                                 \
+	.store		= _name##_store,                                \
+};

-:174: WARNING:MACRO_ARG_UNUSED: Argument '_def' is not used in function-like macro
#174: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.c:103:
+#define _XE_PARAM_DEFINE_ATTR(_T, _name, _def, _val, _vis) \
+struct configfs_attribute attr_##_name = {                              \
+	.ca_name	= __stringify(_name),                           \
+	.ca_owner	= THIS_MODULE,                                  \
+	.ca_mode	= 0644,                                         \
+	.show		= _name##_show,                                 \
+	.store		= _name##_store,                                \
+};

-:174: WARNING:MACRO_ARG_UNUSED: Argument '_val' is not used in function-like macro
#174: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.c:103:
+#define _XE_PARAM_DEFINE_ATTR(_T, _name, _def, _val, _vis) \
+struct configfs_attribute attr_##_name = {                              \
+	.ca_name	= __stringify(_name),                           \
+	.ca_owner	= THIS_MODULE,                                  \
+	.ca_mode	= 0644,                                         \
+	.show		= _name##_show,                                 \
+	.store		= _name##_store,                                \
+};

-:174: WARNING:MACRO_ARG_UNUSED: Argument '_vis' is not used in function-like macro
#174: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.c:103:
+#define _XE_PARAM_DEFINE_ATTR(_T, _name, _def, _val, _vis) \
+struct configfs_attribute attr_##_name = {                              \
+	.ca_name	= __stringify(_name),                           \
+	.ca_owner	= THIS_MODULE,                                  \
+	.ca_mode	= 0644,                                         \
+	.show		= _name##_show,                                 \
+	.store		= _name##_store,                                \
+};

-:174: WARNING:TRAILING_SEMICOLON: macros should not use a trailing semicolon
#174: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.c:103:
+#define _XE_PARAM_DEFINE_ATTR(_T, _name, _def, _val, _vis) \
+struct configfs_attribute attr_##_name = {                              \
+	.ca_name	= __stringify(_name),                           \
+	.ca_owner	= THIS_MODULE,                                  \
+	.ca_mode	= 0644,                                         \
+	.show		= _name##_show,                                 \
+	.store		= _name##_store,                                \
+};

-:237: WARNING:MACRO_ARG_UNUSED: Argument '_v' is not used in function-like macro
#237: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:48:
+#define XE_PARAM_VALIDATE_NONE(_v)		(0)

-:278: WARNING:MACRO_ARG_UNUSED: Argument '_def' is not used in function-like macro
#278: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:89:
+#define _XE_PARAM_MEMBER(_T, _name, _def, _val, _vis) XE_PARAM_TYPE_##_T _name;

-:278: WARNING:MACRO_ARG_UNUSED: Argument '_val' is not used in function-like macro
#278: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:89:
+#define _XE_PARAM_MEMBER(_T, _name, _def, _val, _vis) XE_PARAM_TYPE_##_T _name;

-:278: WARNING:MACRO_ARG_UNUSED: Argument '_vis' is not used in function-like macro
#278: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:89:
+#define _XE_PARAM_MEMBER(_T, _name, _def, _val, _vis) XE_PARAM_TYPE_##_T _name;

-:278: WARNING:TRAILING_SEMICOLON: macros should not use a trailing semicolon
#278: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:89:
+#define _XE_PARAM_MEMBER(_T, _name, _def, _val, _vis) XE_PARAM_TYPE_##_T _name;

-:292: WARNING:MACRO_ARG_UNUSED: Argument '_T' is not used in function-like macro
#292: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:103:
+#define _XE_PARAM_DEFAULT_INIT(_T, _name, _def, _val, _vis)	._name = (_def),

-:292: WARNING:MACRO_ARG_UNUSED: Argument '_val' is not used in function-like macro
#292: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:103:
+#define _XE_PARAM_DEFAULT_INIT(_T, _name, _def, _val, _vis)	._name = (_def),

-:292: WARNING:MACRO_ARG_UNUSED: Argument '_vis' is not used in function-like macro
#292: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:103:
+#define _XE_PARAM_DEFAULT_INIT(_T, _name, _def, _val, _vis)	._name = (_def),

-:305: WARNING:MACRO_ARG_UNUSED: Argument '_T' is not used in function-like macro
#305: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:116:
+#define _XE_PARAM_DECLARE_ATTR(_T, _name, _def, _val, _vis) \
+	extern struct configfs_attribute attr_##_name;

-:305: WARNING:MACRO_ARG_UNUSED: Argument '_def' is not used in function-like macro
#305: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:116:
+#define _XE_PARAM_DECLARE_ATTR(_T, _name, _def, _val, _vis) \
+	extern struct configfs_attribute attr_##_name;

-:305: WARNING:MACRO_ARG_UNUSED: Argument '_val' is not used in function-like macro
#305: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:116:
+#define _XE_PARAM_DECLARE_ATTR(_T, _name, _def, _val, _vis) \
+	extern struct configfs_attribute attr_##_name;

-:305: WARNING:MACRO_ARG_UNUSED: Argument '_vis' is not used in function-like macro
#305: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:116:
+#define _XE_PARAM_DECLARE_ATTR(_T, _name, _def, _val, _vis) \
+	extern struct configfs_attribute attr_##_name;

-:305: WARNING:TRAILING_SEMICOLON: macros should not use a trailing semicolon
#305: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:116:
+#define _XE_PARAM_DECLARE_ATTR(_T, _name, _def, _val, _vis) \
+	extern struct configfs_attribute attr_##_name;

-:314: ERROR:COMPLEX_MACRO: Macros with complex values should be enclosed in parentheses
#314: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:125:
+#define XE_PARAM_ATTR_PTR(_T, _name, _def, _val, _vis) &attr_##_name,

BUT SEE:

   do {} while (0) advice is over-stated in a few situations:

   The more obvious case is macros, like MODULE_PARM_DESC, invoked at
   file-scope, where C disallows code (it must be in functions).  See
   $exceptions if you have one to add by name.

   More troublesome is declarative macros used at top of new scope,
   like DECLARE_PER_CPU.  These might just compile with a do-while-0
   wrapper, but would be incorrect.  Most of these are handled by
   detecting struct,union,etc declaration primitives in $exceptions.

   Theres also macros called inside an if (block), which "return" an
   expression.  These cannot do-while, and need a ({}) wrapper.

   Enjoy this qualification while we work to improve our heuristics.

-:314: WARNING:MACRO_ARG_UNUSED: Argument '_T' is not used in function-like macro
#314: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:125:
+#define XE_PARAM_ATTR_PTR(_T, _name, _def, _val, _vis) &attr_##_name,

-:314: WARNING:MACRO_ARG_UNUSED: Argument '_def' is not used in function-like macro
#314: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:125:
+#define XE_PARAM_ATTR_PTR(_T, _name, _def, _val, _vis) &attr_##_name,

-:314: WARNING:MACRO_ARG_UNUSED: Argument '_val' is not used in function-like macro
#314: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:125:
+#define XE_PARAM_ATTR_PTR(_T, _name, _def, _val, _vis) &attr_##_name,

-:314: WARNING:MACRO_ARG_UNUSED: Argument '_vis' is not used in function-like macro
#314: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:125:
+#define XE_PARAM_ATTR_PTR(_T, _name, _def, _val, _vis) &attr_##_name,

-:331: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_name' - possible side-effects?
#331: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:142:
+#define XE_CONFIGFS_DEBUG_PARAM_GET(_pdev, _name) ({				\
+	struct xe_config_group_device *__dev =					\
+		xe_configfs_find_group_device(_pdev);				\
+	typeof_member(struct xe_configfs_debug_params, _name) __val;		\
+										\
+	if (__dev) {								\
+		scoped_guard(mutex, &__dev->lock)				\
+			__val = __dev->config.debug.params._name;		\
+		config_group_put(&__dev->group);				\
+	} else {								\
+		__val = xe_configfs_device_defaults.debug.params._name;		\
+	}									\
+	__val;									\
+})

total: 1 errors, 25 warnings, 3 checks, 278 lines checked
a2280895db69 drm/xe: Migrate existing debug configfs entries to params infrastructure
-:53: WARNING:MACRO_ARG_UNUSED: Argument '_def' is not used in function-like macro
#53: FILE: drivers/gpu/drm/xe/xe_configfs.c:588:
+#define _XE_PARAM_DUMP(_T, _name, _def, _val, _vis) \
+	PRI_CUSTOM_ATTR(XE_PARAM_FMT_##_T, debug.params._name);

-:53: WARNING:MACRO_ARG_UNUSED: Argument '_val' is not used in function-like macro
#53: FILE: drivers/gpu/drm/xe/xe_configfs.c:588:
+#define _XE_PARAM_DUMP(_T, _name, _def, _val, _vis) \
+	PRI_CUSTOM_ATTR(XE_PARAM_FMT_##_T, debug.params._name);

-:53: WARNING:MACRO_ARG_UNUSED: Argument '_vis' is not used in function-like macro
#53: FILE: drivers/gpu/drm/xe/xe_configfs.c:588:
+#define _XE_PARAM_DUMP(_T, _name, _def, _val, _vis) \
+	PRI_CUSTOM_ATTR(XE_PARAM_FMT_##_T, debug.params._name);

-:53: WARNING:TRAILING_SEMICOLON: macros should not use a trailing semicolon
#53: FILE: drivers/gpu/drm/xe/xe_configfs.c:588:
+#define _XE_PARAM_DUMP(_T, _name, _def, _val, _vis) \
+	PRI_CUSTOM_ATTR(XE_PARAM_FMT_##_T, debug.params._name);

-:398: WARNING:MACRO_ARG_UNUSED: Argument '_item' is not used in function-like macro
#398: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:991:
+#define XE_PARAM_VISIBLE_ALWAYS(_item) \
+	(true)

-:413: WARNING:MACRO_ARG_UNUSED: Argument '_T' is not used in function-like macro
#413: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:1002:
+#define _XE_PARAM_VIS_CHECK(_T, _name, _def, _val, _vis) \
+	do { \
+		if (attr == &attr_##_name) \
+			return _vis(item); \
+	} while (0);

-:413: WARNING:MACRO_ARG_UNUSED: Argument '_def' is not used in function-like macro
#413: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:1002:
+#define _XE_PARAM_VIS_CHECK(_T, _name, _def, _val, _vis) \
+	do { \
+		if (attr == &attr_##_name) \
+			return _vis(item); \
+	} while (0);

-:413: WARNING:MACRO_ARG_UNUSED: Argument '_val' is not used in function-like macro
#413: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:1002:
+#define _XE_PARAM_VIS_CHECK(_T, _name, _def, _val, _vis) \
+	do { \
+		if (attr == &attr_##_name) \
+			return _vis(item); \
+	} while (0);

-:413: WARNING:DO_WHILE_MACRO_WITH_TRAILING_SEMICOLON: do {} while (0) macros should not be semicolon terminated
#413: FILE: drivers/gpu/drm/xe/xe_configfs_debug.c:1002:
+#define _XE_PARAM_VIS_CHECK(_T, _name, _def, _val, _vis) \
+	do { \
+		if (attr == &attr_##_name) \
+			return _vis(item); \
+	} while (0);

-:461: CHECK:MACRO_ARG_REUSE: Macro argument reuse '_v' - possible side-effects?
#461: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:55:
+#define XE_PARAM_VALIDATE_GUC_LOG_LEVEL(_v) \
+	((((_v) < 0) || ((_v) <= GUC_LOG_LEVEL_MAX)) ? 0 : -EINVAL)

-:474: WARNING:LONG_LINE: line length of 131 exceeds 100 columns
#474: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:96:
+	param(int,  guc_log_level,          XE_GUC_LOG_LEVEL_UNSET,    XE_PARAM_VALIDATE_GUC_LOG_LEVEL,  XE_PARAM_VISIBLE_ALWAYS) \

-:475: WARNING:LONG_LINE: line length of 131 exceeds 100 columns
#475: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:97:
+	param(u32,  migrate_ulls_period_ms, 5,                         XE_PARAM_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS) \

-:476: WARNING:LONG_LINE: line length of 131 exceeds 100 columns
#476: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:98:
+	param(u8,   guc_log_target,         XE_DEFAULT_GUC_LOG_TARGET, XE_PARAM_VALIDATE_GUC_LOG_TARGET, XE_PARAM_VISIBLE_ALWAYS) \

-:477: WARNING:LONG_LINE: line length of 131 exceeds 100 columns
#477: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:99:
+	param(bool, enable_multi_queue,     true,                      XE_PARAM_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS) \

-:478: WARNING:LONG_LINE: line length of 131 exceeds 100 columns
#478: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:100:
+	param(bool, enable_psmi,            false,                     XE_PARAM_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS) \

-:479: WARNING:LONG_LINE: line length of 129 exceeds 100 columns
#479: FILE: drivers/gpu/drm/xe/xe_configfs_debug_params.h:101:
+	param(bool, force_ocode_load,       false,                     XE_PARAM_VALIDATE_NONE,           XE_PARAM_VISIBLE_ALWAYS)

total: 0 errors, 15 warnings, 1 checks, 454 lines checked
25e8729bebe4 drm/xe: Taint kernel when debug configfs parameters are set


