Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698FB606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SWwY4oFN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2AEE310E5D4;
	Mon, 30 Nov 2026 04:56:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 91D2A10E3CC;
 Mon, 30 Nov 2026 04:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014561; x=1827550561;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=P0Gt27dbnguGN/yshfNDe6RhuxrkZLEFu9EWNFdleq0=;
 b=SWwY4oFNEhnAuz0qhmf31GhKyNLh2ggjQDPtuD/aXgdh76gq79SGrQKt
 twRho91vI1NakK3W/6lcY8as9edZglo9FpxnWOWvAKFdTzOVf2dtAOTpX
 ORXKWdlJppmN+/blXJnzU6AUeQIQbEt1ALWj89iE07Wqa/a4bx2DNfVua
 /Gwn2SfhKIoVpp2atiuZq/zH9+RRE7GQrJgaAyaszlboyxmpxussK6yER
 P4JywK8SBWuJ9dUz1Dg7Apu2iccatvUthEhG4K/seBg0KkzEcJvGCHygP
 Ef5VJVYVQIC+GbCH6ywlNHQCc7t/OutQnBjGRBk5HNlWHmGPtlhkDY4t4 w==;
X-CSE-ConnectionGUID: MoYUoqKPSR6WE5+glDg6Qw==
X-CSE-MsgGUID: lI0CGNB3RuqE0R+8Ol5iRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829590"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829590"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:01 -0800
X-CSE-ConnectionGUID: E4f6PIWDSRKOI1ckirV9Bw==
X-CSE-MsgGUID: Gxo4K6DnTW2Px9bXl518HQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839519"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:00 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 02/14] drm/i915/kunit: Export the MSA placement WA Data M/N
 helper for testing
Date: Mon, 30 Nov 2026 10:02:35 +0530
Message-ID: <20261130043253.2165877-3-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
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
index bd79de7df049..396518ea8d66 100644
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
@@ -8199,3 +8201,32 @@ void intel_dp_link_cleanup(struct intel_dp *intel_dp)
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
index 4deb7acf39eb..71a505df647a 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.h
+++ b/drivers/gpu/drm/i915/display/intel_dp.h
@@ -254,4 +254,30 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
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

