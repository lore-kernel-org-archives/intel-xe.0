Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2651606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NAkFbXKC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BDA71128BC;
	Thu,  3 Dec 2026 13:31:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78C251128C3;
 Thu,  3 Dec 2026 13:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796304701; x=1827840701;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+FJJv954FKcK1Dn/32BtZcxSurSH9kMdIsR5B9QqZ9A=;
 b=NAkFbXKC59R1vim8CVlg7saU4HzZu19oxAl3N+FmvnuDw5CgJCo/RWxv
 SISCwUjxlmgtImrcHTOyUJhb2JnTZzErNmy7l1s3sCPpyhsRA8MeAIPGr
 cOo0oyiGOd3v1N1IYeBOmDMdkJjLzbJAxlNpgDfJ0T+n1iBx0h9VfFR14
 U9W/mFDCDZeAsjbERZil2ohoi7msak/Rw1Mq1+rFBEcob7ZNGPbahfYtH
 vpxmI+FEIj6dwek63aFu2DzdfuNvaAGozvUOJW1HkTGMBHZbRS/qiNKi9
 fAILVGTWbOb6yK8GAfc//GzghKCEpzxE4CjClplyWVmvdoGOUNbSA+oln A==;
X-CSE-ConnectionGUID: tH/GxXK+QNGJnBBlUS0ipQ==
X-CSE-MsgGUID: R/F6YKZvQsqLFX4meQNNrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5183692"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5183692"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:40 -0800
X-CSE-ConnectionGUID: 6ArclKTeQ9K9hL3w2TBeKQ==
X-CSE-MsgGUID: sUEXOEwmShWrC1mzsZ0bCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="15564962"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.132])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:39 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 7/8] drm/i915/display: highlight the places that still include
 from i915
Date: Thu,  3 Dec 2026 15:30:59 +0200
Message-ID: <291d26366bc565bac0a296d351d200cd36acf667.1796304421.git.jani.nikula@intel.com>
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

Not to be merged.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/Makefile                 | 4 ----
 drivers/gpu/drm/i915/display/intel_display_reg_defs.h | 2 +-
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/Makefile b/drivers/gpu/drm/i915/display/Makefile
index ef5a1492cae5..4038b259d0c8 100644
--- a/drivers/gpu/drm/i915/display/Makefile
+++ b/drivers/gpu/drm/i915/display/Makefile
@@ -1,10 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 # Copyright © 2026 Intel Corporation
 
-# FIXME: Remove this.
-subdir-ccflags-y += \
-	-I$(srctree)/drivers/gpu/drm/i915/
-
 # modesetting core code
 intel-display-y += \
 	hsw_ips.o \
diff --git a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h b/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
index d50bcebd58e5..88d67795b6bd 100644
--- a/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
+++ b/drivers/gpu/drm/i915/display/intel_display_reg_defs.h
@@ -6,7 +6,7 @@
 #ifndef __INTEL_DISPLAY_REG_DEFS_H__
 #define __INTEL_DISPLAY_REG_DEFS_H__
 
-#include "i915_reg_defs.h"
+#include "../i915_reg_defs.h" /* FIXME */
 
 typedef i915_reg_t intel_reg_t;
 
-- 
2.47.3

