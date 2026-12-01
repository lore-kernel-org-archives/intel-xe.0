Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC706606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 19:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e/YJ2WQG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A655D10FC5E;
	Tue,  1 Dec 2026 19:28:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B921110FC56;
 Tue,  1 Dec 2026 19:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796153296; x=1827689296;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=eL+jpiiUKK1Vu8YQ5u/wHrFBwxvCfWzYoOdviNKYiRk=;
 b=e/YJ2WQGNXdFQtdhqW0RYAvP5a4JUIAhpav8e/nafpZHZfBomQ9fDHnW
 LQzPR0oeVgSIMc2XgmO+k33+DT0eJOQSVN0f1yd3O0XSLfTi87I8tTEfJ
 QhvlwslSm7klYoq/vXb4f/zrEUIL7GmxLqqlhzOBMMxpL9qY8EaEuV5v9
 k1yillFwyacEv43OCsbpxycKG7s4bAp2h/XT4glDtE+Mf5qQY/CHUq7U/
 97Tv12IXY2Y6t3OKb1yMwzhRBUaPTzx+q1TQxyj3HvAb4J5PC6Quh+8oj
 854yIVUZf+u9URnjgwVYaC+rS2bcWPu8Pgz96puWLoExn+6reJk82IQW/ w==;
X-CSE-ConnectionGUID: 4DlzdlWQQoyg/i3juCixoA==
X-CSE-MsgGUID: BhOXk9VoTuearv748IPedg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4956916"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4956916"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:28:15 -0800
X-CSE-ConnectionGUID: SE9miW1tQGy37JYBuM1NJA==
X-CSE-MsgGUID: gPQ+onuDSOCweXHPCyI5yQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="15288317"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost)
 ([10.245.244.250])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 11:28:14 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org,
	Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH v2 6/7] drm/xe: Nuke the compat uncore stuff
Date: Tue,  1 Dec 2026 21:27:36 +0200
Message-ID: <20261201192737.13451-7-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
References: <20261201192737.13451-1-ville.syrjala@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

The display code no longer uses any uncore stuff, so nuke the
compatibility layer from xe.

v2: Rebase due to xe uncore.lock removal
    Also nuke intel_uncore_trace.h (Jani)
    Remove the doc "private:" thing (Jani)

Reviewed-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 .../drm/xe/compat-i915-headers/intel_uncore.h | 66 -------------------
 .../compat-i915-headers/intel_uncore_trace.h  |  6 --
 drivers/gpu/drm/xe/xe_device_types.h          | 14 ----
 3 files changed, 86 deletions(-)
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/intel_uncore.h
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/intel_uncore_trace.h

diff --git a/drivers/gpu/drm/xe/compat-i915-headers/intel_uncore.h b/drivers/gpu/drm/xe/compat-i915-headers/intel_uncore.h
deleted file mode 100644
index 707f7ad0378d..000000000000
--- a/drivers/gpu/drm/xe/compat-i915-headers/intel_uncore.h
+++ /dev/null
@@ -1,66 +0,0 @@
-/* SPDX-License-Identifier: MIT */
-/*
- * Copyright © 2023 Intel Corporation
- */
-
-#ifndef __INTEL_UNCORE_H__
-#define __INTEL_UNCORE_H__
-
-#include "i915_reg_defs.h"
-#include "xe_device.h"
-#include "xe_device_types.h"
-#include "xe_mmio.h"
-
-static inline struct intel_uncore *to_intel_uncore(struct drm_device *drm)
-{
-	return &to_xe_device(drm)->uncore;
-}
-
-static inline struct xe_mmio *__compat_uncore_to_mmio(struct intel_uncore *uncore)
-{
-	struct xe_device *xe = container_of(uncore, struct xe_device, uncore);
-
-	return xe_root_tile_mmio(xe);
-}
-
-static inline u8 intel_uncore_read8(struct intel_uncore *uncore,
-				    i915_reg_t i915_reg)
-{
-	struct xe_reg reg = XE_REG(i915_mmio_reg_offset(i915_reg));
-
-	return xe_mmio_read8(__compat_uncore_to_mmio(uncore), reg);
-}
-
-static inline void intel_uncore_write8(struct intel_uncore *uncore,
-				       i915_reg_t i915_reg, u8 val)
-{
-	struct xe_reg reg = XE_REG(i915_mmio_reg_offset(i915_reg));
-
-	xe_mmio_write8(__compat_uncore_to_mmio(uncore), reg, val);
-}
-
-static inline u16 intel_uncore_read16(struct intel_uncore *uncore,
-				      i915_reg_t i915_reg)
-{
-	struct xe_reg reg = XE_REG(i915_mmio_reg_offset(i915_reg));
-
-	return xe_mmio_read16(__compat_uncore_to_mmio(uncore), reg);
-}
-
-static inline u32 intel_uncore_read_fw(struct intel_uncore *uncore,
-				       i915_reg_t i915_reg)
-{
-	struct xe_reg reg = XE_REG(i915_mmio_reg_offset(i915_reg));
-
-	return xe_mmio_read32(__compat_uncore_to_mmio(uncore), reg);
-}
-
-static inline void intel_uncore_write_fw(struct intel_uncore *uncore,
-					 i915_reg_t i915_reg, u32 val)
-{
-	struct xe_reg reg = XE_REG(i915_mmio_reg_offset(i915_reg));
-
-	xe_mmio_write32(__compat_uncore_to_mmio(uncore), reg, val);
-}
-
-#endif /* __INTEL_UNCORE_H__ */
diff --git a/drivers/gpu/drm/xe/compat-i915-headers/intel_uncore_trace.h b/drivers/gpu/drm/xe/compat-i915-headers/intel_uncore_trace.h
deleted file mode 100644
index d429d421ac70..000000000000
--- a/drivers/gpu/drm/xe/compat-i915-headers/intel_uncore_trace.h
+++ /dev/null
@@ -1,6 +0,0 @@
-/* SPDX-License-Identifier: MIT */
-/*
- * Copyright © 2023 Intel Corporation
- */
-
-#define trace_i915_reg_rw(a...) do { } while (0)
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index e4e2fba44c8e..5652e10ac4c5 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -649,20 +649,6 @@ struct xe_device {
 	/** @g2g_test_count: for testing G2G communications */
 	atomic_t g2g_test_count;
 #endif
-
-	/* private: */
-
-#if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
-	/*
-	 * Any fields below this point are the ones used by display.
-	 * They are temporarily added here so xe_device can be desguised as
-	 * drm_i915_private during build. After cleanup these should go away,
-	 * migrating to the right sub-structs
-	 */
-
-	struct intel_uncore {
-	} uncore;
-#endif
 };
 
 /**
-- 
2.56.1

