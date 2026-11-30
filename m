Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CDC606A325
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 14:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYAfRcI0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DBB710F090;
	Mon, 30 Nov 2026 14:08:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5ABFF10F0A3
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 14:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796047708; x=1827583708;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=oIB29mrySlEd4uSXLjjFZnEGcrrQVvCDF3CnjRqcWQ8=;
 b=IYAfRcI0Y5HoemSOxA9h8G0No12VAz7oglmK/v9tducQdCA1z5gnpY0C
 q24C/JYg1JfGO5myFrBQtLc8ZSjpyYQw0PXUeIo+1m8bVO/Po3bGI1FV9
 Z2AmwsIIBVcESA58w1k7WGdbNQmZU6pY0csrsbJGlsStu3TyuT9HqQGnJ
 YDiCg/XmPEaIdw/Lx+5Vy1gi/Dbn1X3kQB/M1RYpdkk0eTGJiMvimuf/X
 qkwYfnJggaNpAtQbObF0FPZVMcj+TXQT4Fn635lntJCcxj7QtXLi7+hiV
 nJq9UUpTRLqgdthf+FlWwrn1vwVP4nbU6rIInts+U2Bsu/Bv15dNeZeP6 A==;
X-CSE-ConnectionGUID: tcRnYKDSRuuril7VRgYuEg==
X-CSE-MsgGUID: EfI1vKvMRjyMmKGKAODK5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4781025"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4781025"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:08:27 -0800
X-CSE-ConnectionGUID: 3E57PmgHRyWlw3RbTCnnPA==
X-CSE-MsgGUID: 3alkp31dRWujM4+d+xea7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12976751"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa006.jf.intel.com with ESMTP; 30 Nov 2026 06:08:24 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2 1/4] drm/xe/cper: Add KUnit tests for CPER GUID mappings
Date: Mon, 30 Nov 2026 19:38:17 +0530
Message-ID: <20261130140815.2227101-7-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
References: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Verify that CRI PCI IDs and CPER GUID entries remain
in sync and detect stale mappings.

Cc: Badal Nilawar <badal.nilawar@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
v2:
- Select UEFI_CPER properly. (Sashiko)
---
 drivers/gpu/drm/xe/Kconfig.debug         |  1 +
 drivers/gpu/drm/xe/tests/xe_cper_kunit.c | 76 ++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_cper.c             |  4 ++
 3 files changed, 81 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_cper_kunit.c

diff --git a/drivers/gpu/drm/xe/Kconfig.debug b/drivers/gpu/drm/xe/Kconfig.debug
index 79118d9efd93..c55f90c494f1 100644
--- a/drivers/gpu/drm/xe/Kconfig.debug
+++ b/drivers/gpu/drm/xe/Kconfig.debug
@@ -77,6 +77,7 @@ config DRM_XE_KUNIT_TEST
         tristate "KUnit tests for the drm xe driver" if !KUNIT_ALL_TESTS
 	depends on DRM_XE && KUNIT && DEBUG_FS
 	default KUNIT_ALL_TESTS
+	select UEFI_CPER if !X86 || ACPI
 	select DRM_EXPORT_FOR_TESTS if m
 	help
 	  Choose this option to allow the driver to perform selftests under
diff --git a/drivers/gpu/drm/xe/tests/xe_cper_kunit.c b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
new file mode 100644
index 000000000000..6376f9e91d7e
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
+static void cper_test_pci_ids_have_guid(struct kunit *test)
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
+static void cper_test_guids_have_pci_id(struct kunit *test)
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
+	KUNIT_CASE(cper_test_pci_ids_have_guid),
+	KUNIT_CASE(cper_test_guids_have_pci_id),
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
index 10a4085d47f0..cef9b2ce0999 100644
--- a/drivers/gpu/drm/xe/xe_cper.c
+++ b/drivers/gpu/drm/xe/xe_cper.c
@@ -620,3 +620,7 @@ int xe_cper_sysfs_init(struct xe_device *xe)
 {
 	return devm_device_add_group(xe->drm.dev, &cper_group);
 }
+
+#if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_cper_kunit.c"
+#endif
-- 
2.48.1

