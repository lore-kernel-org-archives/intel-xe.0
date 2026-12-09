Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C06606A690
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 13:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e/HtTUsy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F95E10EBC0;
	Wed,  9 Dec 2026 13:43:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0931210E344;
 Wed,  9 Dec 2026 13:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796823782; x=1828359782;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=lMaKXebvVtSC1O3/5/WQRWZAlNwO7CtQjwI0zhIdPXs=;
 b=e/HtTUsy8GmffOpTqn2IVGOr252BzMQhRXCbc+ShisFbi/oO/s28HakI
 +pXwfDcLkvyeTfAT5l6g7eGCVlUmZHH8yH1nmGfYA9S2NElTvm04uwWUY
 /LIzecGi6C8yc5T+LAwlbAblVeheySl07OzVCb6Q6pc0b2ksNI6N6XsxC
 AHS6Eg+UDf7lTkeE5dxAVGv6LoNvF6C8/bmWtDH7jeAVqxrwAY9IfFAM+
 V+yPPhyrX/jTef3j609okoSZOAe9SajMIf+kh2ayO60sSirW4z7F7Cjew
 FxsxFsku4rxMpoZyhDGO0F8HBwpLcYDeP1L7h6hLHDldxboa0kO569Irg A==;
X-CSE-ConnectionGUID: A84lZDlHQK+1XyExZ5VutQ==
X-CSE-MsgGUID: 192UtfW9QsWaCod9aBwSLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="310238"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="310238"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:43:01 -0800
X-CSE-ConnectionGUID: zML/lDi+SNiGAaypSjJq8g==
X-CSE-MsgGUID: 4/wcMsKRQJ6wCVELATWVyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15796853"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:43:00 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH v2 1/2] drm/i915: add shared register definition file
Date: Wed,  9 Dec 2026 15:42:54 +0200
Message-ID: <20261209134255.1713973-1-jani.nikula@intel.com>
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

