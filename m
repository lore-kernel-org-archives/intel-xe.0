Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED0A606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qpr3YohV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42E80112178;
	Wed,  9 Dec 2026 10:52:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B09E5112154;
 Wed,  9 Dec 2026 10:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796813535; x=1828349535;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=CJVxI2K0mbq38lVtInHQ0S1BUT3fxqSUZVsWwOLPPzI=;
 b=Qpr3YohVyGj4kfsliwFyXMeHmyJ37qjRpxWTvJeWhaGWdLnRJy9+1mfF
 FOVY2d6z4u0h1xrTI13jWFRlY9GN/ul25Pao0j85p6qj8u1aIUD3QU8sU
 3tRgoR/Uc8xVFD8aq+xjF3XVni8ebRcCPL4YdQFa+jCr9iK30Ltdk06jb
 pDpHbuuCHI2tPe980SfsXYLbRvI9olYNcxAYtWW27VUD5vkAkVi7LKS9S
 5DhgmNM8xFcYSr0UICrjx7RM8Z0uHugicgpdr9PzNfDANASO3vBg3ndyc
 Fy92F2/B9+YuFUYzJi4rzYEU69YGGEXsCnY8q+JCUIEbxT39ImMKLKyFj g==;
X-CSE-ConnectionGUID: Wul+xSLtSFuhw/nxTzZcMA==
X-CSE-MsgGUID: 6LaorUWATJCWEfdwh1/6ww==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5790001"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5790001"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:52:15 -0800
X-CSE-ConnectionGUID: XT0u1SxTRu6JrlRuSiN+Ow==
X-CSE-MsgGUID: 1y9tVuDPR6aBV9uvD2U+uQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15193740"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:52:13 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 1/2] drm/i915: add shared register definition file
Date: Wed,  9 Dec 2026 12:52:08 +0200
Message-ID: <20261209105209.1546943-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The last direct i915 core file include from display is i915_reg_defs.h
for the i915_reg_t type and _MMIO() macro. Add a shared reg_type.h file
for them. Call the type __intel_reg_t, and typedef in each user to avoid
using the wrong types.

It would be preferrable for i915 and display each have their own types
and macros, but due to the GVT display register usage and all the
includes, it gets a bit complicated. This is the easiest way out for the
time being.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 .../gpu/drm/i915/display/intel_display_reg_defs.h |  7 +++++--
 drivers/gpu/drm/i915/i915_reg_defs.h              |  8 +++-----
 include/drm/intel/reg_type.h                      | 15 +++++++++++++++
 3 files changed, 23 insertions(+), 7 deletions(-)
 create mode 100644 include/drm/intel/reg_type.h

diff --git a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h b/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
index d50bcebd58e5..e9bb3966c70b 100644
--- a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
+++ b/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
@@ -6,9 +6,12 @@
 #ifndef __INTEL_DISPLAY_REG_DEFS_H__
 #define __INTEL_DISPLAY_REG_DEFS_H__
 
-#include "i915_reg_defs.h"
+#include <drm/intel/pick.h>
+#include <drm/intel/reg_bits.h>
+#include <drm/intel/reg_type.h>
 
-typedef i915_reg_t intel_reg_t;
+/* FIXME: drop the dependency on reg_type.h */
+typedef __intel_reg_t intel_reg_t;
 
 #define INTEL_REG_INVALID _MMIO(0)
 
diff --git a/drivers/gpu/drm/i915/i915_reg_defs.h b/drivers/gpu/drm/i915/i915_reg_defs.h
index e897d3ccbf9e..2885a7d65d14 100644
--- a/drivers/gpu/drm/i915/i915_reg_defs.h
+++ b/drivers/gpu/drm/i915/i915_reg_defs.h
@@ -8,12 +8,10 @@
 
 #include <drm/intel/pick.h>
 #include <drm/intel/reg_bits.h>
+#include <drm/intel/reg_type.h>
 
-typedef struct {
-	u32 reg;
-} i915_reg_t;
-
-#define _MMIO(r) ((const i915_reg_t){ .reg = (r) })
+/* FIXME: drop the dependency on reg_type.h */
+typedef __intel_reg_t i915_reg_t;
 
 typedef struct {
 	u32 reg;
diff --git a/include/drm/intel/reg_type.h b/include/drm/intel/reg_type.h
new file mode 100644
index 000000000000..784b81af76bf
--- /dev/null
+++ b/include/drm/intel/reg_type.h
@@ -0,0 +1,15 @@
+/* SPDX-License-Identifier: MIT */
+/* Copyright © 2026 Intel Corporation */
+
+#ifndef __DRM_INTEL_REG_TYPE_H__
+#define __DRM_INTEL_REG_TYPE_H__
+
+#include <linux/types.h>
+
+typedef struct {
+	u32 reg;
+} __intel_reg_t;
+
+#define _MMIO(r) ((const __intel_reg_t){ .reg = (r) })
+
+#endif
-- 
2.47.3

