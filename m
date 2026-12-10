Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE8E606A6A1
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JTJs26PU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7515112992;
	Thu, 10 Dec 2026 10:05:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA46310E1FB
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796897138; x=1828433138;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=f2obvZoB5NzM8n6M2BcBXs9mzio7EeCQaTnvJ4EkdnE=;
 b=JTJs26PU2mTq3Od7pWyiw0J3D6/1/Cua0/+IAMI2rxoVNyUF8TSR9Cgv
 +Zheo3RWB1za4DLmf/cdNlRl680EJ0XpF/hozLz5s1iGVoHnISmZdGht8
 +7d6tdQPWzLDU/UNyX2FiBRLQXs7OrW40AF0It5zgQd1QoJmlRsEAwuI3
 1tBQu0SmgC29/v0HkrJ234pcfh8qk82qvFl2AjPyB7b4M1Sqva1tPfjXQ
 V4bZ8wadGQlEBfRkXwl8RclZTMjOkIAlS0ao1OxnOMjVOqEEeHxjkXyuK
 /hA9Bg48wB9VouvEK3ByRZQjSFVLQ4JcxOPeobxDefPFzuxMdZ5mjUJ4g g==;
X-CSE-ConnectionGUID: MTK4EAwGT7+5T5ygajhrzg==
X-CSE-MsgGUID: xDfTlQhiRHGjf+8zQLPjkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5903194"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5903194"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:05:37 -0800
X-CSE-ConnectionGUID: FW74mrjtQo2RJsycZREhvg==
X-CSE-MsgGUID: zEk+uBfZTr+xRES4t9hlqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15353220"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 02:05:36 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, aravind.iddamsetty@linux.intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2 3/5] drm/xe/tests: Update log tests for atomic logging
 support
Date: Thu, 10 Dec 2026 15:35:24 +0530
Message-ID: <20261210100520.2552419-10-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
References: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add KUnit coverage for xe_log_err_atomic() and
xe_log_err_fatal_atomic().

Cc: Badal Nilawar <badal.nilawar@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_log_kunit.c | 40 +++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/xe/tests/xe_log_kunit.c b/drivers/gpu/drm/xe/tests/xe_log_kunit.c
index bdbdec45e73d..f04ce3dd4ccf 100644
--- a/drivers/gpu/drm/xe/tests/xe_log_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_log_kunit.c
@@ -229,6 +229,44 @@ static void test_sw_cper(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, is_sw_cper(sw_cper_capture.sigid));
 }
 
+static void test_cper_atomic_err(struct kunit *test)
+{
+	struct xe_gt *gt = to_gt_safe(test->priv);
+
+	kunit_activate_static_stub(test, log_emit_cper_atomic, capture_emit_cper);
+	kunit_activate_static_stub(test, log_dmesg_vprintk, nop_dmesg_vprintk);
+	memset(&sw_cper_capture, 0, sizeof(sw_cper_capture));
+
+	xe_log_err_atomic(gt, PROBE, -ENODEV, "testing %d\n", 123);
+
+	KUNIT_ASSERT_EQ(test, sw_cper_capture.count, 1);
+	KUNIT_EXPECT_EQ(test, sw_cper_capture.cper_sev, CPER_SEV_RECOVERABLE);
+	KUNIT_EXPECT_EQ(test, (u32)sw_cper_capture.sigid, (u32)XE_LOG_COMPONENT_PROBE_SIGID);
+	KUNIT_EXPECT_EQ(test, sw_cper_capture.component, XE_LOG_COMPONENT_PROBE);
+	KUNIT_EXPECT_EQ(test, sw_cper_capture.location, xe_log_location(gt));
+	KUNIT_EXPECT_PTR_EQ(test, sw_cper_capture.data, ERR_PTR(-ENODEV));
+	KUNIT_EXPECT_EQ(test, sw_cper_capture.len, 0);
+}
+
+static void test_cper_atomic_err_fatal(struct kunit *test)
+{
+	struct xe_gt *gt = to_gt_safe(test->priv);
+
+	kunit_activate_static_stub(test, log_emit_cper_atomic, capture_emit_cper);
+	kunit_activate_static_stub(test, log_dmesg_vprintk, nop_dmesg_vprintk);
+	memset(&sw_cper_capture, 0, sizeof(sw_cper_capture));
+
+	xe_log_err_fatal_atomic(gt, PROBE, -EIO, "testing %d\n", 123);
+
+	KUNIT_ASSERT_EQ(test, sw_cper_capture.count, 1);
+	KUNIT_EXPECT_EQ(test, sw_cper_capture.cper_sev, CPER_SEV_FATAL);
+	KUNIT_EXPECT_EQ(test, (u32)sw_cper_capture.sigid, (u32)XE_LOG_COMPONENT_PROBE_SIGID);
+	KUNIT_EXPECT_EQ(test, sw_cper_capture.component, XE_LOG_COMPONENT_PROBE);
+	KUNIT_EXPECT_EQ(test, sw_cper_capture.location, xe_log_location(gt));
+	KUNIT_EXPECT_PTR_EQ(test, sw_cper_capture.data, ERR_PTR(-EIO));
+	KUNIT_EXPECT_EQ(test, sw_cper_capture.len, 0);
+}
+
 static const char *test_fatal(struct xe_device *xe)
 {
 	struct pci_dev *pdev = to_pdev_safe(xe);
@@ -641,6 +679,8 @@ static struct kunit_case xe_log_test_cases[] = {
 	KUNIT_CASE(test_cper_null_xe),
 	KUNIT_CASE_PARAM(test_dmesg, log_gen_params),
 	KUNIT_CASE_PARAM(test_sw_cper, sw_cper_gen_params),
+	KUNIT_CASE(test_cper_atomic_err),
+	KUNIT_CASE(test_cper_atomic_err_fatal),
 	KUNIT_CASE_PARAM(test_invalid, invalid_param_gen_params),
 	{}
 };
-- 
2.48.1

