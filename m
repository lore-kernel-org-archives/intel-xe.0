Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752FB606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=An5aZu3+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C52F10F44A;
	Mon, 14 Dec 2026 10:01:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5901010F43C;
 Mon, 14 Dec 2026 10:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242485; x=1828778485;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4DiRlrSR++1vQ6rHBF6SJkGlttSb6bwC+Jg3jQ3bCg4=;
 b=An5aZu3+Opj47ZyqjR2Q3VjTkkYFytlu8+T62TtHwRtyHGeIJ9xc6/pI
 PE9ybwMVFdHWGxJjGflUCZRXXDaNoVUpPfIAO/DUBk+ckVsD2dytfUOrY
 hAgpky4/0UlXxX33mNjbIiMD1bhb30vnab5cVRVqBSzLEKAhCGzukmGQ5
 YQlBxv7qxX4sMPlGG42eiPkBmo36bgU2Ms0+mgrJLDlCJLzHPMPi5ThGj
 DPbC7IMqTrNbRHCp0l0O8lYqJoQKT4ZjFe9qWawnvhc7S5mFgK8sm7Flq
 njzIq0oGf+Hb2jvfQ//mXm1VSvul8NK5f4nuad6h0jVBPXzsdMU/74AV+ Q==;
X-CSE-ConnectionGUID: m+o3OhaCRRKM1LtfMgYERA==
X-CSE-MsgGUID: 5NFznIO0TpagUar4tR33/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275691"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275691"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:24 -0800
X-CSE-ConnectionGUID: 5Kwrs9VXQ6yEsX2j5d1+hg==
X-CSE-MsgGUID: vBWDB+nqTr24mXAa3BguCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193634"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:23 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 02/16] drm/i915/kunit: Export the MSA placement WA Data M/N
 helper for testing
Date: Mon, 14 Dec 2026 15:08:13 +0530
Message-ID: <20261214093829.2227331-3-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The KUnit tests added by a follow-up change need to call
intel_dp_msa_wa_compute_m_n(), which is otherwise used only within
intel_dp.c.

Export it through a test ops table instead of exporting the helper
directly, as done for the link caps and link training helpers. The
shared display code is built into both i915 and xe, so a single exported
symbol name would collide.

Name the table intel_dp_msa_wa_test_ops, not intel_dp_test_ops, as the
latter could be mistaken for part of the DP compliance test code in
intel_dp_test.c. The members are generated from a single list, so
exporting more intel_dp.c functions later is a matter of adding to it,
generalizing the name if they are unrelated to the MSA WA.

No functional changes.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 31 +++++++++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_dp.h | 26 +++++++++++++++++++++
 2 files changed, 57 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index e9ce38152455..9fb284c7d5d4 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -39,6 +39,8 @@
 #include <linux/types.h>
 #include <asm/byteorder.h>
 
+#include <kunit/visibility.h>
+
 #include <drm/display/drm_dp_helper.h>
 #include <drm/display/drm_dp_tunnel.h>
 #include <drm/display/drm_dsc_helper.h>
@@ -8262,3 +8264,32 @@ void intel_dp_link_cleanup(struct intel_dp *intel_dp)
 	intel_dp_link_caps_cleanup(intel_dp->link.caps);
 	intel_dp_link_training_cleanup(intel_dp->link.training);
 }
+
+#if IS_ENABLED(CONFIG_KUNIT)
+
+#define __INIT_MEMBER(__name, __fn) \
+	.__name = __fn,
+
+#define INTEL_DP_MSA_WA_TEST_OPS_INIT \
+	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__INIT_MEMBER)
+
+#ifdef I915
+
+const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops = {
+	INTEL_DP_MSA_WA_TEST_OPS_INIT
+};
+EXPORT_SYMBOL_IF_KUNIT(i915_display_dp_msa_wa_test_ops);
+
+#else
+
+const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops = {
+	INTEL_DP_MSA_WA_TEST_OPS_INIT
+};
+EXPORT_SYMBOL_IF_KUNIT(intel_display_dp_msa_wa_test_ops);
+
+#endif	/* I915 */
+
+#undef INTEL_DP_MSA_WA_TEST_OPS_INIT
+#undef __INIT_MEMBER
+
+#endif	/* CONFIG_KUNIT */
diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
index 3265d8424b30..873f717e8eb6 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -256,4 +256,30 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
 				int link_rate, int lane_count, int link_bpp_x16,
 				bool dsc, struct intel_link_m_n *m_n);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+
+#define INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__X) \
+	__X(msa_wa_compute_m_n,	intel_dp_msa_wa_compute_m_n)
+
+#define __DECLARE_MEMBER(__name, __fn) \
+	typeof(__fn) *__name;
+
+#define INTEL_DP_MSA_WA_TEST_OPS_DECLARE \
+	INTEL_DP_MSA_WA_TEST_OPS_MEMBERS(__DECLARE_MEMBER)
+
+struct intel_dp_msa_wa_test_ops {
+	INTEL_DP_MSA_WA_TEST_OPS_DECLARE
+};
+
+#undef INTEL_DP_MSA_WA_TEST_OPS_DECLARE
+#undef __DECLARE_MEMBER
+
+#ifdef I915
+extern const struct intel_dp_msa_wa_test_ops i915_display_dp_msa_wa_test_ops;
+#else
+extern const struct intel_dp_msa_wa_test_ops intel_display_dp_msa_wa_test_ops;
+#endif	/* I915 */
+
+#endif	/* CONFIG_KUNIT */
+
 #endif /* __INTEL_DP_H__ */
-- 
2.50.1

