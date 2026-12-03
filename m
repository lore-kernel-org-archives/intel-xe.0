Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FAA606A337
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P1AOrhuE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88F8D10E741;
	Thu,  3 Dec 2026 13:31:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B2351128B8;
 Thu,  3 Dec 2026 13:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796304710; x=1827840710;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=9BXa1KqKFqT2MOOC5TShEzzvz0FNIPp8cm93X3VuC/4=;
 b=P1AOrhuEMgqThqh3dzs0Fqf3G02axvMkbdhyE3AmiEkCSbhepiSr5ISm
 t3cvajLque2GI4Hxube6b/v936omS5mpuMfHuHM4V754xNMh5h3CtjcZE
 //E2xGgNGLabBqhOjDMNSNoUUVoScblLyZFZ4BvMqJBi5qLZXuD0wjq00
 4zt47RgMbF5jqprnTbrwOgv6pKCZI6c1m/E0RYANgJmDg8jmjR8Zn6XBv
 3hY0LVV0qEQuraSBoWXRWOvCj40GicEVJfRJl7WRBrewmF3Oh4qmrRex4
 jyJhvYBg1t2i6MCNR4bZps8iJgo+n13Bi+qqtUlVShBP/OKzIrQs1TGGq w==;
X-CSE-ConnectionGUID: BWONL/pOQty43cd7vo189Q==
X-CSE-MsgGUID: H1pt68FqSMS6iFN2oqIbTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5151771"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5151771"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:44 -0800
X-CSE-ConnectionGUID: 4bBVHmrzQ0KNDh/pfZLBtg==
X-CSE-MsgGUID: aoZRzJHsSBa1lP4NoUhWYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="14015106"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.132])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:43 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 8/8] drm/xe: remove compat i915 headers
Date: Thu,  3 Dec 2026 15:31:00 +0200
Message-ID: <c37070196cd9b3843350669addb0ae7b4b4ac160.1796304421.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796304421.git.jani.nikula@intel.com>
References: <cover.1796304421.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/xe/Makefile                            | 3 +--
 drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h | 6 ------
 2 files changed, 1 insertion(+), 8 deletions(-)
 delete mode 100644 drivers/gpu/drm/xe/compat-i915-headers/i915_reg_defs.h

diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index 3c06c3a5bc99..f766e5965172 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -216,7 +216,6 @@ endif
 
 # i915 Display compat #defines and #includes
 subdir-ccflags-$(CONFIG_DRM_XE_DISPLAY) += \
-	-I$(src)/compat-i915-headers \
 	-I$(srctree)/drivers/gpu/drm/i915/display/
 
 # Display code specific to xe
@@ -253,7 +252,7 @@ obj-$(CONFIG_DRM_XE_KUNIT_TEST) += tests/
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

