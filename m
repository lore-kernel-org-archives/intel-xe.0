Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A514606A327
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 14:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PhzAaMq0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DE6A10F0C0;
	Mon, 30 Nov 2026 14:08:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A5C310F0C0
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 14:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796047710; x=1827583710;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Ooa2ZS22nKdUore1xLhbXnEl5DJ6EHV5AXKmY1FaqNQ=;
 b=PhzAaMq01xjYDeFk11bRndOtjrpD1/fDxNA1Lt5/ukFFfa6thcqPrBbL
 ZACe2JRoK1T1Mal8719Fjqw3bvral6uW5L0jT+1OF3x4MlTBi7Dlok+89
 ytzczH95DeO6oHvt4oETZMNj9Vj795l6mivk5Rzjumi2i6XX8mSj+q/oy
 Mr9tlIJBNuCLcCmM/N87p+qhtdJZxmd5zzc75BJotucfNy3sZx7yXmchL
 61QMzF2bVZxg3AHmwpGqhFwUXdk9C4boM7XDz0K87yOmfBR//Yn96qJOE
 U8jVB2d4t9JntCmuHIIqU2Ad1k5cJFT84eQDT0nFP9sFpXFd1RIxvriTJ w==;
X-CSE-ConnectionGUID: hFd/NN1ORoOkh7dNuE1Uzg==
X-CSE-MsgGUID: GlxWJr9ZQXiIUvfHzEG3Pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4781028"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4781028"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 06:08:30 -0800
X-CSE-ConnectionGUID: tmSo5iamTmiwkQqI5OKRoA==
X-CSE-MsgGUID: WLUxT4aURQaQ05ifzSu8Qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12976763"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa006.jf.intel.com with ESMTP; 30 Nov 2026 06:08:27 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2 2/4] drm/xe/cper: Add KUnit tests for GUID uniqueness
Date: Mon, 30 Nov 2026 19:38:18 +0530
Message-ID: <20261130140815.2227101-8-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
References: <20261130140815.2227101-6-mallesh.koujalagi@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Verify that CPER GUID entries have unique PCI IDs and
platform GUIDs.

Cc: Badal Nilawar <badal.nilawar@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_cper_kunit.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/xe/tests/xe_cper_kunit.c b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
index 6376f9e91d7e..c28df26cc10e 100644
--- a/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_cper_kunit.c
@@ -62,9 +62,30 @@ static void cper_test_guids_have_pci_id(struct kunit *test)
 				      i, xe_device_guids[i].device_id);
 }
 
+static void cper_test_guids_unique(struct kunit *test)
+{
+	unsigned int i, j;
+
+	for (i = 0; i < ARRAY_SIZE(xe_device_guids); i++) {
+		for (j = i + 1; j < ARRAY_SIZE(xe_device_guids); j++) {
+			KUNIT_EXPECT_NE_MSG(test, xe_device_guids[i].device_id,
+					    xe_device_guids[j].device_id,
+					    "duplicate PCI ID %#06x at [%u] and [%u]",
+					    xe_device_guids[i].device_id, i, j);
+			KUNIT_EXPECT_FALSE_MSG(test, guid_equal(&xe_device_guids[i].guid,
+								&xe_device_guids[j].guid),
+					       "duplicate GUID %pUl for PCI IDs %#06x and %#06x",
+					       &xe_device_guids[i].guid,
+					       xe_device_guids[i].device_id,
+					       xe_device_guids[j].device_id);
+		}
+	}
+}
+
 static struct kunit_case xe_cper_test_cases[] = {
 	KUNIT_CASE(cper_test_pci_ids_have_guid),
 	KUNIT_CASE(cper_test_guids_have_pci_id),
+	KUNIT_CASE(cper_test_guids_unique),
 	{}
 };
 
-- 
2.48.1

