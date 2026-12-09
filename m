Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A93F606A334
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 13:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QvYeSfHP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BBB010EBDD;
	Wed,  9 Dec 2026 13:43:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C95C10E81D;
 Wed,  9 Dec 2026 13:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796823787; x=1828359787;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=q5Cc02pMHIxVin/aMfKPobTmTCGiNWbFNln3sKnyZ24=;
 b=QvYeSfHPVPnfb1wCARpDo+0/Kz7Q37fQHTnnYH0WLMiD1WHHD+Rh8EPd
 SFu30G3QX4O/OBHVZu2oHaIWHCF3Imcb0figG8Bj/OeNYu6xsyUwIszkh
 Iva/1ZfQpJyPJCiGaYrY6GdZ60m4j8K7UXQv844s+O6wwqgCJ0Ox7nkrY
 sj2ShpLGXgUp7+2driPVRF+O2T7ldHslvFyxaulUMFuRFqr8nNglFV06y
 c9/+vJemZydoCvzI3jwvyvBwF+7qAM2D54EXayM6JIu6GlhNYIsAzM6Qr
 oMf/IfA2KE4evSxzUuuASIU1W2yHkT/1kM4lZHXQHCgl2shAtiI9GZ44z g==;
X-CSE-ConnectionGUID: tNvvHhTxRJqC8dsyqb/62A==
X-CSE-MsgGUID: 1SnjnfPATbmiv4GDPBAw5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5777087"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5777087"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:43:07 -0800
X-CSE-ConnectionGUID: Iei+Ae6uTjiBnr9+nzf+3A==
X-CSE-MsgGUID: F4cEXXkkQbuoUDj3F0hXlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16894539"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 05:43:05 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH v2 2/2] drm/xe: remove final compat i915 header
Date: Wed,  9 Dec 2026 15:42:55 +0200
Message-ID: <20261209134255.1713973-2-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209134255.1713973-1-jani.nikula@intel.com>
References: <20261209134255.1713973-1-jani.nikula@intel.com>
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

Now that the last compat header user has been removed, remove the final
i915_reg_defs.h compat header, and all references to the subdirectory.

This is a small victory in the long saga of making display independent
of the i915 and xe core drivers. Yay! \o/

v2: Also remove compat-i915-headers from MAINTAINERS (Sashiko)

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 MAINTAINERS                                            | 1 -
 drivers/gpu/drm/xe/Makefile                            | 3 +--
 drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h | 6 ------
 3 files changed, 1 insertion(+), 9 deletions(-)
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 0c117eac98c5..dd13a1e16ab3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -13390,7 +13390,6 @@ L:	intel-xe@lists.freedesktop.org
 S:	Supported
 F:	drivers/gpu/drm/i915/display/
 F:	drivers/gpu/drm/xe/display/
-F:	drivers/gpu/drm/xe/compat-i915-headers
 F:	include/drm/intel/
 
 INTEL DRM I915 DRIVER (Meteor Lake, DG2 and older excluding Poulsbo, Moorestown and derivative)
diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index acd32476356c..3bfffdf5cbf6 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -216,7 +216,6 @@ endif
 
 # i915 Display compat #defines and #includes
 subdir-ccflags-$(CONFIG_DRM_XE_DISPLAY) += \
-	-I$(src)/compat-i915-headers \
 	-I$(srctree)/drivers/gpu/drm/i915/display/
 
 # Rule to build display code shared with i915
@@ -391,7 +390,7 @@ endif
 # header test
 hdrtest_find_args := -not -path xe_rtp_helpers.h
 ifneq ($(CONFIG_DRM_XE_DISPLAY),y)
-	hdrtest_find_args += -not -path display/\* -not -path compat-i915-headers/\* -not -path xe_display.h
+	hdrtest_find_args += -not -path display/\* -not -path xe_display.h
 endif
 
 always-$(CONFIG_DRM_XE_WERROR) += \
diff --git a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h b/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
deleted file mode 100644
index 723279c975b1..000000000000
--- a/drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h
+++ /dev/null
@@ -1,6 +0,0 @@
-/* SPDX-License-Identifier: MIT */
-/*
- * Copyright © 2023 Intel Corporation
- */
-
-#include "../../i915/i915_reg_defs.h"
-- 
2.47.3

