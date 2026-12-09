Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CF4606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cMfjZ2Yy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 759BD11216D;
	Wed,  9 Dec 2026 10:49:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BA43112173
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796813344; x=1828349344;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=aUKHi6HEkhEHXt2TkIDEZpbWlkOTTVba0j6If1XeGdw=;
 b=cMfjZ2YyjAt5HYvmD/LIt4eZADtxGx4WFzAZGXvg2WFDZZzMZgTriH7Y
 N2IaACbwJCfeeAap9XfBuwFbSJx9j4qXfESO3ETI8JJTBxVQMKmqL0N5+
 eFkr/8JmpbgZvEl/K9/5M3+A4Womy6Li0EnPvGdYlIAlEU5do0LSePxIi
 FD6FOP4FBRF2uPifq9QSi/P7wD3ySXMxigH8CtK+bkj3RlD1nOuGxnLOy
 q6i9/kAZKP2GQFoISsZwwd3/bxsQqoDvSbRnh56uwC7RkUdTvj+IcgYA6
 xnAj833V2dyQMcrx3ezs/s2p/wTex0aRpp8NOr9iVl/VFS2PY6Ghgl2LZ Q==;
X-CSE-ConnectionGUID: Ozn76737QBy748nySYu5GQ==
X-CSE-MsgGUID: 213DlYxfToy+btSxOjvxbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5761643"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5761643"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:49:04 -0800
X-CSE-ConnectionGUID: pl5/NDQXSH+m1R+uN9PWbg==
X-CSE-MsgGUID: rKDgszHPQoisMksluyHmWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15838581"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:49:03 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com,
	umesh.nerlige.ramappa@intel.com
Subject: [PATCH 3/3] drm/xe/guc: Test engine activity source selection and
 cache reset
Date: Wed,  9 Dec 2026 11:48:36 +0100
Message-ID: <20261209104837.3165248-4-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209104837.3165248-1-marcin.bernatowicz@linux.intel.com>
References: <20261209104837.3165248-1-marcin.bernatowicz@linux.intel.com>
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
 - registering a function buffer resets the raw caches of all functions
   (cached GuC records, change numbers, running state, quanta remainder),
   keeps the accumulated totals monotonic, and leaves the device cache
   alone, so a recycled change number cannot hide an update of the new
   buffer.

Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
 .../xe/tests/xe_guc_engine_activity_kunit.c   | 109 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_engine_activity.c   |   4 +
 2 files changed, 113 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c b/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c
new file mode 100644
index 000000000000..00848d39c0db
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c
@@ -0,0 +1,109 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2025 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#define TEST_VFS	2
+
+static void engine_activity_test_init(struct kunit *test, struct xe_guc_engine_activity *ea)
+{
+	struct engine_activity_group *eag;
+
+	eag = kunit_kcalloc(test, TEST_VFS + 2, sizeof(*eag), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, eag);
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
+static void engine_activity_reset_epoch_test(struct kunit *test)
+{
+	struct xe_guc_engine_activity ea = {};
+	struct engine_activity *dev, *pf, *vf;
+
+	engine_activity_test_init(test, &ea);
+
+	dev = &ea.device_eag->engine[0][0];
+	pf = &ea.eag[0].engine[0][0];
+	vf = &ea.eag[1].engine[0][0];
+
+	/* Device cache holds the pre-switch count from the reported trace */
+	dev->total = 38515173;
+	dev->activity.active_ticks = 38515173;
+	dev->activity.change_num = 7;
+	dev->metadata.global_change_num = 7;
+
+	/* Stale state from a previous function-buffer epoch */
+	pf->total = 1000;
+	pf->active = 50;
+	pf->running = true;
+	pf->quanta_remainder_ns = 99;
+	pf->activity.change_num = 5;
+	pf->activity.active_ticks = 42394497;
+	pf->metadata.global_change_num = 5;
+	pf->metadata.guc_tsc_frequency_hz = 19200000;
+	vf->activity.change_num = 3;
+	vf->metadata.global_change_num = 3;
+
+	engine_activity_reset_function_caches(&ea, TEST_VFS + 1);
+
+	/* Raw cache cleared so a recycled change number cannot hide an update */
+	KUNIT_EXPECT_EQ(test, pf->activity.change_num, 0);
+	KUNIT_EXPECT_EQ(test, pf->activity.active_ticks, 0);
+	KUNIT_EXPECT_EQ(test, pf->metadata.global_change_num, 0);
+	KUNIT_EXPECT_EQ(test, pf->metadata.guc_tsc_frequency_hz, 0);
+	KUNIT_EXPECT_EQ(test, vf->activity.change_num, 0);
+	KUNIT_EXPECT_EQ(test, vf->metadata.global_change_num, 0);
+	KUNIT_EXPECT_FALSE(test, pf->running);
+	KUNIT_EXPECT_EQ(test, pf->active, 0);
+	KUNIT_EXPECT_EQ(test, pf->quanta_remainder_ns, 0);
+	KUNIT_EXPECT_NE(test, pf->last_cpu_ts, 0);
+
+	/* Accumulators stay monotonic */
+	KUNIT_EXPECT_EQ(test, pf->total, 1000);
+
+	/* Device source is never touched by function registration */
+	KUNIT_EXPECT_EQ(test, dev->total, 38515173);
+	KUNIT_EXPECT_EQ(test, dev->activity.active_ticks, 38515173);
+	KUNIT_EXPECT_EQ(test, dev->activity.change_num, 7);
+	KUNIT_EXPECT_EQ(test, dev->metadata.global_change_num, 7);
+}
+
+static struct kunit_case engine_activity_tests[] = {
+	KUNIT_CASE(engine_activity_source_cache_test),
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
index 92e2ddde6937..2456570e759d 100644
--- a/drivers/gpu/drm/xe/xe_guc_engine_activity.c
+++ b/drivers/gpu/drm/xe/xe_guc_engine_activity.c
@@ -609,3 +609,7 @@ int xe_guc_engine_activity_init(struct xe_guc *guc)
 	return devm_add_action_or_reset(gt_to_xe(gt)->drm.dev, engine_activity_fini,
 					engine_activity);
 }
+
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_guc_engine_activity_kunit.c"
+#endif
-- 
2.53.0

