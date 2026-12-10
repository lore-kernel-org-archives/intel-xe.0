Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98C1606A330
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZxWEXZs6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E6571129D1;
	Thu, 10 Dec 2026 10:27:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6C701129D1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796898469; x=1828434469;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sJLl1vVKUgLS8+97U7R/I2IHxiWOOvYiERbD0Xnpm90=;
 b=ZxWEXZs6+K7pasJ4QMsCjaMjeFQkSJYFq0/iX84+LozN3FTUx062fg3+
 OpsayvpNt30eNWHNfoN4skrxkYMGtRVpsviR3qrHMRbgZyqQyuWGVRRQY
 pLQnLEsw64DjjDr4HHbGaOZMlqFYzBVJWaCc87LsHPSxjid7NVts4nYug
 e8rwYgNGfZEE1EwXCcyu68bjzSB4mpbQhpSTM3v6RF/BiqUL/6AXje+aQ
 l9xPaijGqWF7uM/ilYOjs+xeW2uajs8UeJyuzN6MqK9YyYFlHmww5MQ/a
 BXIO1yj0fnEIDu/eu8puQSIAckzmedQg313v2/+deuzdRg2JS4J2GPR6K Q==;
X-CSE-ConnectionGUID: 3NnJTvUdRiCa8XZxPWrwSg==
X-CSE-MsgGUID: lAW0XxfFSxaBf0x8kcGBXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="364137"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="364137"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:27:49 -0800
X-CSE-ConnectionGUID: yaFCfjFfT+SdbC88j8xLvQ==
X-CSE-MsgGUID: tnwGFfKnQ4Kk1mrxGbQ8qQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15446485"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:27:47 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com,
	umesh.nerlige.ramappa@intel.com
Subject: [PATCH v3 3/3] drm/xe/guc: Test engine activity source selection and
 cache reset
Date: Thu, 10 Dec 2026 11:27:26 +0100
Message-ID: <20261210102727.3389940-4-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210102727.3389940-1-marcin.bernatowicz@linux.intel.com>
References: <20261210102727.3389940-1-marcin.bernatowicz@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marcin Bernatowicz <marcin.bernatowicz@intel.com>

Add KUnit tests for the per-source engine activity caches:

 - the cache and buffer are selected together: the device source is
   used only for function 0 with no function buffer registered, the
   function source otherwise, and switching back restores the untouched
   device cache;
 - a VF without an entry in the function buffer is not read from it,
   also when only some of the VFs are enabled;
 - the cache reset done when a function buffer is registered clears the
   raw caches of an engine (cached GuC records, change numbers, running
   state, quanta remainder), so a recycled change number cannot hide an
   update of the new buffer. It keeps the accumulated total and quanta
   monotonic, including the in-flight estimate already reported, and
   keeps the TSC frequency.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
v3:
 - Narrow the reset test to a single engine, check the quanta and the
   TSC frequency are kept
v2:
 - Add a test for a partial VF count
 - Test the per-engine reset, expect the folded in-flight estimate
 - Use vmalloc for the test activity groups

 .../xe/tests/xe_guc_engine_activity_kunit.c   | 122 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_engine_activity.c   |   4 +
 2 files changed, 126 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c b/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c
new file mode 100644
index 000000000000..cd61fa2b8d89
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c
@@ -0,0 +1,122 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2025 Intel Corporation
+ */
+
+#include <kunit/test.h>
+#include <linux/vmalloc.h>
+
+#define TEST_VFS	3
+
+static void engine_activity_test_vfree(void *ptr)
+{
+	vfree(ptr);
+}
+
+static void engine_activity_test_init(struct kunit *test, struct xe_guc_engine_activity *ea)
+{
+	struct engine_activity_group *eag;
+
+	/* A group is large, avoid a high-order contiguous allocation */
+	eag = vzalloc((TEST_VFS + 2) * sizeof(*eag));
+	KUNIT_ASSERT_NOT_NULL(test, eag);
+	KUNIT_ASSERT_EQ(test, 0, kunit_add_action_or_reset(test, engine_activity_test_vfree, eag));
+
+	ea->eag = eag;
+	ea->num_activity_group = TEST_VFS + 1;
+	ea->device_eag = &eag[ea->num_activity_group];
+}
+
+static void engine_activity_source_cache_test(struct kunit *test)
+{
+	struct xe_guc_engine_activity ea = {};
+
+	engine_activity_test_init(test, &ea);
+
+	/* No VFs: function 0 uses the device cache and device buffer */
+	KUNIT_EXPECT_TRUE(test, use_device_source(&ea, 0));
+	KUNIT_EXPECT_PTR_EQ(test, engine_activity_group(&ea, 0), ea.device_eag);
+	KUNIT_EXPECT_FALSE(test, use_device_source(&ea, 1));
+	KUNIT_EXPECT_PTR_EQ(test, engine_activity_group(&ea, 1), &ea.eag[1]);
+
+	/* VFs enabled: function 0 switches to its own cache */
+	ea.num_functions = TEST_VFS + 1;
+	KUNIT_EXPECT_FALSE(test, use_device_source(&ea, 0));
+	KUNIT_EXPECT_PTR_EQ(test, engine_activity_group(&ea, 0), &ea.eag[0]);
+	KUNIT_EXPECT_PTR_NE(test, engine_activity_group(&ea, 0), ea.device_eag);
+
+	/* VFs disabled again: back to the untouched device cache */
+	ea.num_functions = 0;
+	KUNIT_EXPECT_PTR_EQ(test, engine_activity_group(&ea, 0), ea.device_eag);
+}
+
+static void engine_activity_inactive_function_test(struct kunit *test)
+{
+	struct xe_guc_engine_activity ea = {};
+
+	/* No VFs: only function 0 may use a buffer, and that is the device one */
+	KUNIT_EXPECT_FALSE(test, function_inactive(&ea, 0));
+	KUNIT_EXPECT_TRUE(test, function_inactive(&ea, 1));
+	KUNIT_EXPECT_TRUE(test, function_inactive(&ea, TEST_VFS));
+
+	/* PF + 1 VF registered: the remaining VFs have no function buffer entry */
+	ea.num_functions = 2;
+	KUNIT_EXPECT_FALSE(test, function_inactive(&ea, 0));
+	KUNIT_EXPECT_FALSE(test, function_inactive(&ea, 1));
+	KUNIT_EXPECT_TRUE(test, function_inactive(&ea, 2));
+	KUNIT_EXPECT_TRUE(test, function_inactive(&ea, TEST_VFS));
+
+	/* All VFs registered */
+	ea.num_functions = TEST_VFS + 1;
+	KUNIT_EXPECT_FALSE(test, function_inactive(&ea, TEST_VFS));
+}
+
+static void engine_activity_reset_epoch_test(struct kunit *test)
+{
+	struct engine_activity ea = {};
+
+	/* Stale state from a previous function-buffer epoch */
+	ea.total = 1000;
+	ea.active = 50;
+	ea.running = true;
+	ea.quanta = 4000;
+	ea.quanta_ns = 5000;
+	ea.quanta_remainder_ns = 99;
+	ea.activity.change_num = 5;
+	ea.activity.active_ticks = 42394497;
+	ea.metadata.global_change_num = 5;
+	ea.metadata.guc_tsc_frequency_hz = 19200000;
+
+	engine_activity_reset(&ea, 12345);
+
+	/* Raw cache cleared so a recycled change number cannot hide an update */
+	KUNIT_EXPECT_EQ(test, ea.activity.change_num, 0);
+	KUNIT_EXPECT_EQ(test, ea.activity.active_ticks, 0);
+	KUNIT_EXPECT_EQ(test, ea.metadata.global_change_num, 0);
+	KUNIT_EXPECT_FALSE(test, ea.running);
+	KUNIT_EXPECT_EQ(test, ea.active, 0);
+	KUNIT_EXPECT_EQ(test, ea.quanta_remainder_ns, 0);
+	KUNIT_EXPECT_EQ(test, ea.last_cpu_ts, 12345);
+
+	/* What was already reported, in-flight estimate included, is not lost */
+	KUNIT_EXPECT_EQ(test, ea.total, 1050);
+	KUNIT_EXPECT_EQ(test, ea.quanta, 4000);
+	KUNIT_EXPECT_EQ(test, ea.quanta_ns, 5000);
+
+	/* A device constant, keeps the quanta from dropping to zero */
+	KUNIT_EXPECT_EQ(test, ea.metadata.guc_tsc_frequency_hz, 19200000);
+}
+
+static struct kunit_case engine_activity_tests[] = {
+	KUNIT_CASE(engine_activity_source_cache_test),
+	KUNIT_CASE(engine_activity_inactive_function_test),
+	KUNIT_CASE(engine_activity_reset_epoch_test),
+	{}
+};
+
+static struct kunit_suite engine_activity_suite = {
+	.name = "xe_guc_engine_activity",
+	.test_cases = engine_activity_tests,
+};
+
+kunit_test_suite(engine_activity_suite);
diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity.c b/drivers/gpu/drm/xe/xe_guc_engine_activity.c
index 0d89fee6a2f4..8ebf57dc121c 100644
--- a/drivers/gpu/drm/xe/xe_guc_engine_activity.c
+++ b/drivers/gpu/drm/xe/xe_guc_engine_activity.c
@@ -636,3 +636,7 @@ int xe_guc_engine_activity_init(struct xe_guc *guc)
 	return devm_add_action_or_reset(gt_to_xe(gt)->drm.dev, engine_activity_fini,
 					engine_activity);
 }
+
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_guc_engine_activity_kunit.c"
+#endif
-- 
2.53.0

