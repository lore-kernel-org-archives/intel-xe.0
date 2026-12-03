Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECBB606A32C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=di+IMmfu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C54641128C1;
	Thu,  3 Dec 2026 13:31:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DEBE1128BE;
 Thu,  3 Dec 2026 13:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796304685; x=1827840685;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ZlPOv5u/M4caUafQSyYcRBfURmhoXXj+9kNwzZFajSI=;
 b=di+IMmfuZ2teYj2oBP3C+JcYTkst1Eoc+MuW6mSYqhxdZyAG1I7teLD8
 flOpmucrVkvs2d0RPk1b1Z4OeMhVZ3UOkPUa56ScW2X0RTOrxjMBTbxOr
 0dUrxs8tJqZmtrq0Q1To0f1iL6KdqaYgq3I8HinLVS0iPy0PdwFfAQrEc
 +dy53MiXwta5ttBSJxPV7qAS3hlB0UorWHpZuiouX+AxIkP5s5vtcad5a
 0eeQbvvbL/GAIiZCQePoUB9ufQMkOsK/yd3JIR/uQW6qCYyWKuAkxwlzU
 j23Ol9DU0ePfcBSSAsKB5Tc63CeXRIiUB4bOb7r3wuWKYjk5joiMvGaIu Q==;
X-CSE-ConnectionGUID: Eszaa1w8RmGkED8ttBJ+aQ==
X-CSE-MsgGUID: H+nIyfxuT0G66ng53cwMdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="17971"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="17971"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:24 -0800
X-CSE-ConnectionGUID: evLyBNkbTEK/mY43BdUoIQ==
X-CSE-MsgGUID: gXQMyGNlS9GdhCS965xrow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13735065"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.132])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:22 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 3/8] drm/xe/display: remove xe display kunit tests
Date: Thu,  3 Dec 2026 15:30:55 +0200
Message-ID: <51da7e0cbdbf61e8a5671e0085cc16b7bcdea97b.1796304421.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796304421.git.jani.nikula@intel.com>
References: <cover.1796304421.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In preparation for creating a dedicated display module, remove the
display kunit tests from xe. They were duplicated between i915 and xe,
and still remain in i915 after this, and will be migrated from i915 to
the dedicated module in subsequent changes.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp_link_caps.c   |  7 -------
 .../gpu/drm/i915/display/intel_dp_link_training.c   |  7 -------
 drivers/gpu/drm/xe/Makefile                         |  3 ---
 drivers/gpu/drm/xe/display/tests/Makefile           | 13 -------------
 4 files changed, 30 deletions(-)
 delete mode 100644 drivers/gpu/drm/xe/display/tests/Makefile

diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_caps.c b/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
index abec3e2519ca..f8b7a23987b7 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_caps.c
@@ -1306,13 +1306,6 @@ const struct intel_dp_link_caps_test_ops i915_display_dp_link_caps_test_ops = {
 };
 EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_link_caps_test_ops);
 
-#else
-
-const struct intel_dp_link_caps_test_ops intel_display_dp_link_caps_test_ops = {
-	INTEL_DP_LINK_CAPS_TEST_OPS_INIT
-};
-EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_link_caps_test_ops);
-
 #endif	/* I915 */
 
 #undef INTEL_DP_LINK_CAPS_TEST_OPS_INIT
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 1efc78b329a6..5b84694f7f82 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -2841,13 +2841,6 @@ const struct intel_dp_link_training_test_ops i915_display_dp_link_training_test_
 };
 EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_link_training_test_ops);
 
-#else
-
-const struct intel_dp_link_training_test_ops intel_display_dp_link_training_test_ops = {
-	INTEL_DP_LINK_TRAINING_TEST_OPS_INIT
-};
-EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_link_training_test_ops);
-
 #endif	/* I915 */
 
 #undef INTEL_DP_LINK_TRAINING_TEST_OPS_INIT
diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index acd32476356c..481f037df053 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -384,9 +384,6 @@ xe-$(CONFIG_DRM_XE_DP_TUNNEL) += \
 
 obj-$(CONFIG_DRM_XE) += xe.o
 obj-$(CONFIG_DRM_XE_KUNIT_TEST) += tests/
-ifeq ($(CONFIG_DRM_XE_DISPLAY),y)
-	obj-$(CONFIG_DRM_XE_KUNIT_TEST) += display/tests/
-endif
 
 # header test
 hdrtest_find_args := -not -path xe_rtp_helpers.h
diff --git a/drivers/gpu/drm/xe/display/tests/Makefile b/drivers/gpu/drm/xe/display/tests/Makefile
deleted file mode 100644
index c71686458072..000000000000
--- a/drivers/gpu/drm/xe/display/tests/Makefile
+++ /dev/null
@@ -1,13 +0,0 @@
-# SPDX-License-Identifier: GPL-2.0
-
-subdir-ccflags-$(CONFIG_DRM_XE_DISPLAY) += \
-	-I$(srctree)/drivers/gpu/drm/i915/display/
-
-# Rule to build display code shared with i915
-$(obj)/i915-display/tests/%.o: $(srctree)/drivers/gpu/drm/i915/display/tests/%.c FORCE
-	$(call cmd,force_checksrc)
-	$(call if_changed_rule,cc_o_c)
-
-obj-$(CONFIG_DRM_XE_KUNIT_TEST) += xe_display_test.o
-xe_display_test-y = \
-		i915-display/tests/intel_dp_link_test.o
-- 
2.47.3

