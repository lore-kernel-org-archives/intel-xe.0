Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFED606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 08:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DbT7bHOl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB27210E5E3;
	Tue, 15 Dec 2026 08:33:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 089C310E5E3
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 08:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797323601; x=1828859601;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=CVrh+XZq7QWaGOzzH93sQnhyuLyFWUWJLavNz7srOZo=;
 b=DbT7bHOl7D02qNAddhcRJdyoVRTKNAyKzeyT40pA3R3OVMqMdTf9uUZY
 GASErX1czUbjiYi9wyMAgJgmBiBGzNsFLPhNSd29u5ykhwGooueZu8Nce
 HPaMqu6/gBKccqQkDBjQn1t4y9shU3Nh3gnReJT0darg+EA6vvkUBz0Ra
 CAjZ5jAoBSe0WvhlzirbMx4Me5R880ai0shp9Rgkm3JxGH5S8M1oO5Cgn
 TcBfO7Mkf/64AKLRishr+C+CYgh6P4TPwm68cKuliy1HwMi2Tby070Azp
 KTAoYlBiPR5hY+lESZd/MMd9JbUGZBjFLARWy08QJJcJbac0OWRbI8uJI g==;
X-CSE-ConnectionGUID: 5eYSCdoiQOOJAx7JZ5vWFw==
X-CSE-MsgGUID: qybdRZ/6RTCGHKhZ4SVEFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6284221"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6284221"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:33:14 -0800
X-CSE-ConnectionGUID: yrEZDoKXTHOqmntJj00Xiw==
X-CSE-MsgGUID: 5I+mIEjAQNqRArfubOhFBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16834900"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa006.jf.intel.com with ESMTP; 15 Dec 2026 00:33:11 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v4 1/1] drm/xe/cper: Add KUnit tests for CPER GUID mappings
Date: Tue, 15 Dec 2026 14:02:37 +0530
Message-ID: <20261215083235.2577669-4-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215083235.2577669-3-mallesh.koujalagi@intel.com>
References: <20261215083235.2577669-3-mallesh.koujalagi@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Verify that CRI PCI IDs and CPER GUID entries remain
in sync and detect stale mappings.

Cc: Badal Nilawar <badal.nilawar@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Reviewed-by: Badal Nilawar <badal.nilawar@intel.com>
---
v2:
- Select UEFI_CPER properly. (Sashiko)

v3:
- Use IS_BUILTIN. (Sashiko)

v4:
- Remove select from Kconfing.debug. (Badal)
---
 drivers/gpu/drm/xe/tests/xe_cper_kunit.c | 76 ++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_cper.c             |  4 ++
 2 files changed, 80 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_cper_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_cper_kunit.c b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
new file mode 100644
index 000000000000..63a329ad7044
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include <drm/intel/pciids.h>
+
+/*
+ * PCI IDs for platforms that support CPER records.
+ * Must stay in sync with the xe PCI driver table.
+ */
+#define CPER_TEST_PCI_ID(id) (id)
+static const u16 cper_test_pci_ids[] = {
+	INTEL_CRI_IDS(CPER_TEST_PCI_ID),
+};
+
+#undef CPER_TEST_PCI_ID
+
+static bool cper_test_pci_id_known(u16 device_id)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(cper_test_pci_ids); i++)
+		if (cper_test_pci_ids[i] == device_id)
+			return true;
+
+	return false;
+}
+
+static const struct xe_device_guid_entry *cper_test_guid_entry(u16 device_id)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(xe_device_guids); i++)
+		if (xe_device_guids[i].device_id == device_id)
+			return &xe_device_guids[i];
+
+	return NULL;
+}
+
+static void cper_test_pci_ids_has_guid(struct kunit *test)
+{
+	unsigned int i;
+
+	KUNIT_ASSERT_GT(test, ARRAY_SIZE(cper_test_pci_ids), 0);
+
+	for (i = 0; i < ARRAY_SIZE(cper_test_pci_ids); i++)
+		KUNIT_EXPECT_NOT_NULL_MSG(test, cper_test_guid_entry(cper_test_pci_ids[i]),
+					  "PCI ID %#06x has no entry in xe_device_guids[]",
+					  cper_test_pci_ids[i]);
+}
+
+static void cper_test_guids_has_pci_id(struct kunit *test)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(xe_device_guids); i++)
+		KUNIT_EXPECT_TRUE_MSG(test, cper_test_pci_id_known(xe_device_guids[i].device_id),
+				      "xe_device_guids[%u] PCI ID %#06x is not a known platform PCI ID",
+				      i, xe_device_guids[i].device_id);
+}
+
+static struct kunit_case xe_cper_test_cases[] = {
+	KUNIT_CASE(cper_test_pci_ids_has_guid),
+	KUNIT_CASE(cper_test_guids_has_pci_id),
+	{}
+};
+
+static struct kunit_suite xe_cper_suite = {
+	.name = "xe_cper",
+	.test_cases = xe_cper_test_cases,
+};
+
+kunit_test_suites(&xe_cper_suite);
diff --git a/drivers/gpu/drm/xe/xe_cper.c b/drivers/gpu/drm/xe/xe_cper.c
index 10a4085d47f0..3dcbceb04c46 100644
--- a/drivers/gpu/drm/xe/xe_cper.c
+++ b/drivers/gpu/drm/xe/xe_cper.c
@@ -620,3 +620,7 @@ int xe_cper_sysfs_init(struct xe_device *xe)
 {
 	return devm_device_add_group(xe->drm.dev, &cper_group);
 }
+
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_cper_kunit.c"
+#endif
-- 
2.48.1

