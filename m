Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C7D606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bRswWGxs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC6ED10F448;
	Mon, 14 Dec 2026 10:01:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FDD210F442;
 Mon, 14 Dec 2026 10:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242486; x=1828778486;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=700JWzChATfC9Q3lD7RpE4FWf6R5cvvUVIztJF5SqC8=;
 b=bRswWGxsOCGCri4RyFjB/6et4j+VT4oHMVnPPAa6CCeCuPJ4ff6kR9Fw
 j7sXMMm80XgQTndRD/d/JXgRkiwNBwSeO8mw1QuodHzkyYzatMSvrWJLQ
 rh46tax3C4YObd+pmgvOAwhZEbbKMn/byFEvHGWoxkM0ZWgm3GhB8uRby
 9Rmk9kHy2dsc1cfejnx5TyaZgewPHAOEOHoYCT8nr5U2v6byTmeV3pOsN
 qMTSfugNfSZ7iGHR4GrWw88TuA+FMYG2jJlq6ibnPCcWVnyxY2SjdvAWR
 jX4s+yP/8pLiC+aeuaytkQBMgixfVeNgOt7oB3NUgZ0WL1e52pefpSa23 Q==;
X-CSE-ConnectionGUID: G7BvSpP1S+SVSYs6zA+FDg==
X-CSE-MsgGUID: ivc7Zs8xTKmGEU2NunQS2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275692"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275692"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:26 -0800
X-CSE-ConnectionGUID: C+sY7j3STP+rticmd/XQ+w==
X-CSE-MsgGUID: Kq0eFEOWR/qhYdKuLDSLlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193639"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:25 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 03/16] drm/i915/kunit: Add MSA placement WA Data M/N tests
Date: Mon, 14 Dec 2026 15:08:14 +0530
Message-ID: <20261214093829.2227331-4-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add KUnit tests for the MSA placement WA Data M/N computation, covering:

- shifting the data end of line right within the last TU
- shifting it right into the next TU
- shifting it left, for each of the Bspec cases
- DSC and non-DSC streams
- an H. Active not being a multiple of 4 pixels
- a line ending exactly on a TU boundary, expecting the conservative
  shift left, as the Bspec TU counting doesn't handle a full last TU
- the error cases:
  - a Data M/N above 1.0 before the shift left
  - a Data M/N above 1.0 after the shift left
  - an H. Active too small for the Audio Hblank Early programming
  - an H. Total equal to the H. Active

The expected values are computed with a reference model of the Bspec
formulas, cross-checked against exact rational arithmetic, not taken
from hardware.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/tests/Makefile   |   3 +-
 .../i915/display/tests/intel_dp_msa_wa_test.c | 189 ++++++++++++++++++
 2 files changed, 191 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/drm/i915/display/tests/intel_dp_msa_wa_test.c

diff --git a/drivers/gpu/drm/i915/display/tests/Makefile b/drivers/gpu/drm/i915/display/tests/Makefile
index ad250974160f..ebd6932beea4 100644
--- a/drivers/gpu/drm/i915/display/tests/Makefile
+++ b/drivers/gpu/drm/i915/display/tests/Makefile
@@ -4,4 +4,5 @@ subdir-ccflags-y += -I$(srctree)/drivers/gpu/drm/i915/display/
 
 obj-$(CONFIG_DRM_I915_KUNIT_TEST) += i915_display_test.o
 i915_display_test-y = \
-	intel_dp_link_test.o
+	intel_dp_link_test.o \
+	intel_dp_msa_wa_test.o
diff --git a/drivers/gpu/drm/i915/display/tests/intel_dp_msa_wa_test.c b/drivers/gpu/drm/i915/display/tests/intel_dp_msa_wa_test.c
new file mode 100644
index 000000000000..ee775b18b546
--- /dev/null
+++ b/drivers/gpu/drm/i915/display/tests/intel_dp_msa_wa_test.c
@@ -0,0 +1,189 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include <linux/errno.h>
+#include <linux/string.h>
+
+#include "intel_display_types.h"
+#include "intel_dp.h"
+
+#define MSA_WA_TEST_DATA_N	0x800000
+
+struct msa_wa_test_case {
+	const char *name;
+	int hactive;		/* pixels */
+	int htotal;		/* pixels */
+	int clock;		/* kHz */
+	int link_rate;		/* 10 kbps units */
+	int lane_count;
+	int link_bpp_x16;
+	int dsc_slice_count;	/* 0 for non-DSC, FEC is enabled with DSC */
+	int ret;
+	u32 data_m;
+	bool shift_left;
+};
+
+/*
+ * The expected values are computed with a reference model of the Bspec
+ * formulas, cross-checked against exact rational arithmetic, not taken from
+ * hardware. They include the conservative shift left for a line ending exactly
+ * on a TU boundary, which the Bspec TU counting doesn't handle.
+ */
+static const struct msa_wa_test_case msa_wa_test_cases[] = {
+	{
+		.name = "1920x1080@60, HBR2 x4, 24 bpp: shift right, same TU",
+		.hactive = 1920, .htotal = 2200, .clock = 148500,
+		.link_rate = 540000, .lane_count = 4, .link_bpp_x16 = 24 * 16,
+		.data_m = 1721740, .shift_left = false,
+	}, {
+		.name = "2560x1440@60 RB, HBR2 x4, 30 bpp: shift right, next TU",
+		.hactive = 2560, .htotal = 2720, .clock = 241500,
+		.link_rate = 540000, .lane_count = 4, .link_bpp_x16 = 30 * 16,
+		.data_m = 3490721, .shift_left = false,
+	}, {
+		.name = "1366x768@60, HBR x2, 24 bpp: H. Active not a multiple of 4",
+		.hactive = 1366, .htotal = 1792, .clock = 85500,
+		.link_rate = 270000, .lane_count = 2, .link_bpp_x16 = 24 * 16,
+		.data_m = 3959309, .shift_left = false,
+	}, {
+		.name = "1920x1080@144 RB2, HBR x4, 18 bpp: shift left, case 1",
+		.hactive = 1920, .htotal = 1960, .clock = 326551,
+		.link_rate = 270000, .lane_count = 4, .link_bpp_x16 = 18 * 16,
+		.data_m = 5812576, .shift_left = true,
+	}, {
+		.name = "640x480@60, HBR2 x4, 18 bpp: shift left, case 2",
+		.hactive = 640, .htotal = 800, .clock = 25200,
+		.link_rate = 540000, .lane_count = 4, .link_bpp_x16 = 18 * 16,
+		.data_m = 222036, .shift_left = true,
+	}, {
+		.name = "3840 wide, narrow H. Blank, RBR x2, 18 bpp: shift left, case 3",
+		.hactive = 3840, .htotal = 3876, .clock = 141629,
+		.link_rate = 162000, .lane_count = 2, .link_bpp_x16 = 18 * 16,
+		.data_m = 8328791, .shift_left = true,
+	}, {
+		.name = "3840x2160@60 RB2, HBR3 x4, DSC 12 bpp, 4 slices: shift right",
+		.hactive = 3840, .htotal = 3920, .clock = 537750,
+		.link_rate = 810000, .lane_count = 4, .link_bpp_x16 = 12 * 16,
+		.dsc_slice_count = 4,
+		.data_m = 2129367, .shift_left = false,
+	}, {
+		.name = "2560x1440@144 RB2, HBR2 x2, DSC 10 bpp, 1 slice: shift left",
+		.hactive = 2560, .htotal = 2600, .clock = 570960,
+		.link_rate = 540000, .lane_count = 2, .link_bpp_x16 = 10 * 16,
+		.dsc_slice_count = 1,
+		.data_m = 5828882, .shift_left = true,
+	}, {
+		.name = "1280x720@60, RBR x1, 18 bpp: Data M/N > 1.0",
+		.hactive = 1280, .htotal = 1650, .clock = 74250,
+		.link_rate = 162000, .lane_count = 1, .link_bpp_x16 = 18 * 16,
+		.ret = -ERANGE,
+	}, {
+		.name = "1440 wide, HBR x4, DSC 10 bpp, 8 slices: Data M/N > 1.0 after shift left",
+		.hactive = 1440, .htotal = 1519, .clock = 797511,
+		.link_rate = 270000, .lane_count = 4, .link_bpp_x16 = 10 * 16,
+		.dsc_slice_count = 8,
+		.ret = -ERANGE,
+	}, {
+		.name = "500 wide, HBR3 x4, 30 bpp: shift left with H. Active <= 512",
+		.hactive = 500, .htotal = 752, .clock = 34291,
+		.link_rate = 810000, .lane_count = 4, .link_bpp_x16 = 30 * 16,
+		.ret = -ERANGE,
+	}, {
+		.name = "1920 wide, HBR2 x4, 24 bpp, line ends on a TU boundary: shift left",
+		.hactive = 1920, .htotal = 2000, .clock = 360000,
+		.link_rate = 540000, .lane_count = 4, .link_bpp_x16 = 24 * 16,
+		.data_m = 4252559, .shift_left = true,
+	}, {
+		.name = "H. Total == H. Active: invalid",
+		.hactive = 1920, .htotal = 1920, .clock = 148500,
+		.link_rate = 540000, .lane_count = 4, .link_bpp_x16 = 24 * 16,
+		.ret = -EINVAL,
+	},
+};
+
+static void msa_wa_test_case_desc(const struct msa_wa_test_case *t, char *desc)
+{
+	strscpy(desc, t->name, KUNIT_PARAM_DESC_SIZE);
+}
+
+KUNIT_ARRAY_PARAM(msa_wa, msa_wa_test_cases, msa_wa_test_case_desc);
+
+static const struct intel_dp_msa_wa_test_ops *dp_ops;
+
+static void intel_dp_msa_wa_test_compute_m_n(struct kunit *test)
+{
+	const struct msa_wa_test_case *t = test->param_value;
+	const struct intel_link_m_n m_n_init = {
+		.tu = 64,
+		.data_m = 1, .data_n = 2,
+		.link_m = 3, .link_n = 4,
+		.msa_wa_shift_left = true,
+	};
+	struct intel_link_m_n m_n = m_n_init;
+	struct intel_crtc_state *crtc_state;
+	struct drm_display_mode *mode;
+	int ret;
+
+	crtc_state = kunit_kzalloc(test, sizeof(*crtc_state), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, crtc_state);
+
+	mode = &crtc_state->hw.adjusted_mode;
+	mode->crtc_hdisplay = t->hactive;
+	mode->crtc_htotal = t->htotal;
+	mode->crtc_clock = t->clock;
+
+	crtc_state->fec_enable = !!t->dsc_slice_count;
+	crtc_state->dsc.slice_config.pipes_per_line = 1;
+	crtc_state->dsc.slice_config.streams_per_pipe = 1;
+	crtc_state->dsc.slice_config.slices_per_stream = t->dsc_slice_count;
+
+	ret = dp_ops->msa_wa_compute_m_n(crtc_state, t->link_rate, t->lane_count,
+					 t->link_bpp_x16, t->dsc_slice_count, &m_n);
+	KUNIT_EXPECT_EQ(test, ret, t->ret);
+
+	if (ret) {
+		/* The M/N state must be left intact on failure. */
+		KUNIT_EXPECT_MEMEQ(test, &m_n, &m_n_init, sizeof(m_n));
+
+		return;
+	}
+
+	KUNIT_EXPECT_EQ(test, m_n.data_m, t->data_m);
+	KUNIT_EXPECT_EQ(test, m_n.data_n, MSA_WA_TEST_DATA_N);
+	KUNIT_EXPECT_EQ(test, m_n.msa_wa_shift_left, t->shift_left);
+
+	/* Only the Data M/N is adjusted. */
+	KUNIT_EXPECT_EQ(test, m_n.tu, m_n_init.tu);
+	KUNIT_EXPECT_EQ(test, m_n.link_m, m_n_init.link_m);
+	KUNIT_EXPECT_EQ(test, m_n.link_n, m_n_init.link_n);
+}
+
+static struct kunit_case intel_dp_msa_wa_test_cases[] = {
+	KUNIT_CASE_PARAM(intel_dp_msa_wa_test_compute_m_n, msa_wa_gen_params),
+	{}
+};
+
+static int intel_dp_msa_wa_test_suite_init(struct kunit_suite *test_suite)
+{
+#ifdef I915
+	dp_ops = &i915_display_dp_msa_wa_test_ops;
+#else
+	dp_ops = &intel_display_dp_msa_wa_test_ops;
+#endif
+
+	return 0;
+}
+
+static struct kunit_suite intel_dp_msa_wa_test_suite = {
+	.name = "intel_dp_msa_wa",
+	.suite_init = intel_dp_msa_wa_test_suite_init,
+	.test_cases = intel_dp_msa_wa_test_cases,
+};
+
+kunit_test_suites(&intel_dp_msa_wa_test_suite);
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
-- 
2.50.1

