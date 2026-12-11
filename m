Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DF7606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 18:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BGIX+HaQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B77E210EE87;
	Fri, 11 Dec 2026 18:40:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64ADD10EE90
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 18:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797014417; x=1828550417;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=iaDp6CCYbilfJsw3VwoN5tPcqY9wrpiHapUO9dcXbZg=;
 b=BGIX+HaQaAzkocojjcW+kdVdlr0JcvQilnDKTCpyFkGtqeVk1EUj7y5T
 +l29o0eouEZ01IvlFa2RTWBMhlnKk7VZL8gMpuI6aJr2hkX9BMmqYUKbA
 3RKtFn7c50bEanqcHta7dQ8k7ydQ86axgHajyhgVHqemm3DfVg64RKhAE
 8zUoV85WFY6C3t2GLnEAL4tcvNYy+FcbhaOUCj3lMGXI0LkOmic4oOkYh
 2d9MYVkqHGKe7gBcwr8cvED2XkEMaZSp5L7SFG8O08jZHl++JKWFjw/JW
 iGOr/QwJaxQEfVQ8WA+nxQ0iqoTaq0v7MN/cdhg3zmEmFpfQ6GFrd8Icb w==;
X-CSE-ConnectionGUID: sCiOFp6rRdeRY6+IlFa0VA==
X-CSE-MsgGUID: tAS4GKcNSvKIiDckVz9zLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="105842"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="105842"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
X-CSE-ConnectionGUID: iAtogqWFRVC7g1k+uWpfEQ==
X-CSE-MsgGUID: bQTGYMqDQrWX9G1ewA6tDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15831195"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Date: Fri, 11 Dec 2026 10:40:01 -0800
Subject: [PATCH v2 5/5] drm/xe: Assign media engine logical IDs by SCMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-engines_per_scmi-v2-5-ded0c1b7b363@intel.com>
References: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
In-Reply-To: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3018;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=iaDp6CCYbilfJsw3VwoN5tPcqY9wrpiHapUO9dcXbZg=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrHEOFpX6gC9kKczeOVlkAs6qZcxDe9YseDMLo5
 3idakUo0PeJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaxxDhQAKCRBNeSQFyHKQ
 BDIZD/9OmHuctg8SmHJPOy7Z/FeA0m+LfNGOnK9mlHy2tlsakyUndbCYYXC8gEfy92Lw5wKJ44k
 bNYjrhkqEJDAUpxbFdDpxjiRjwEqa1mjMRGJfXqO6rr/2RmDZLsv7IJCK/bdO2soAiDm0tgxRVB
 lEq3AXNtSw3eMawsQ6Mu6KaFGhttJXsK4rDIdaIO6RdpY3BBBk7sCca9TR3Aneq1gT22Uwsfr9Z
 e5MiV3W79fS0saJhLAGusWy2ztrBIpye+gV1Wum102Y990+90KAcQzHbAB8tPSRBnCOpUAO7MDx
 fLJDG/lsw3Nou9dSHLTBrUqOoKKSlnL6EE8q4mgeYLJDF7mI0hv/tEk7O0tMxWEP5EPqQ0GjMnJ
 yVP6qrj6XVQ00sTUfQf9pH3p6jvKZ/E/4Pey6wN0x6DNj/52YBneKpHRh6QzvmcmLiXW7SD73v7
 crrykGKwkVRMM78dEC/Sgw/jFDTkZa6NPdVXT/4UE5/BRCzXXOSk/CjpywXnUIXNEGpFMPTacaw
 z52qS4L1T2pBOuxM7kFIbEEd0smZ/ac7wgSOwQCuv3WYeFsmC+l+UPgg10Brk/gRR7uQ4Xkjy5r
 kxeTHm9+z3ZaDV+YWA9ozn5hdJ2QT/jeOPKttb4L44ntkx5XP5pMO3BqSTxObUJM1zdEKpZQPeq
 EbLE3sJjCwN3zGA==
X-Developer-Key: i=matthew.d.roper@intel.com; a=openpgp;
 fpr=C267C309447FEB4F3F216DAC4D792405C8729004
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

Media engine multi-lrc operation (i.e., parallel exec_queues with
width > 1) requires that the engines involved be logically contiguous.
Apparently there's also a requirement (undocumented?) that the engines
come from separate SCMIs.  Xe's current assigns logical IDs in a
depth-first manner; change this assignment to a breadth-first assignment
so that consecutive logical IDs are more likely to be suitable partners
for multi-lrc execution.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_hw_engine.c | 43 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index 959661ecb1a2..c792102a12bc 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -742,6 +742,40 @@ static int hw_engine_init(struct xe_gt *gt, struct xe_hw_engine *hwe,
 	return err;
 }
 
+/*
+ * Assign VCS/VECS logical IDs by interleaving across SCMIs: the first engine
+ * of each SCMI, then the second engine of each SCMI, and so on.  Engines that
+ * are fused off are simply skipped.
+ */
+static void __setup_media_logical_order(struct xe_gt *gt,
+					unsigned long id_mask,
+					unsigned long type_present_mask,
+					int num_per_scmi)
+{
+	struct xe_hw_engine *hwe;
+	int total_scmi = DIV_ROUND_UP(hweight_long(id_mask), num_per_scmi);
+	int id, next_logical = 0;
+	int logical[8] = {};
+
+	for (int scmi_hwe = 0; scmi_hwe < num_per_scmi; scmi_hwe++) {
+		for (int scmi = 0; scmi < total_scmi; scmi++) {
+			int instance = scmi * num_per_scmi + scmi_hwe;
+
+			if (type_present_mask & BIT(instance))
+				logical[instance] = next_logical++;
+		}
+	}
+
+	for_each_hw_engine(hwe, gt, id)
+		if (test_bit(id, &id_mask))
+			hwe->logical_instance = logical[hwe->instance];
+}
+
+#define SETUP_MEDIA_LOGICAL_ORDER(gt, type, num_per_scmi) \
+	__setup_media_logical_order(gt, XE_HW_ENGINE_##type##_MASK, \
+				    type##_INSTANCES(gt), \
+				    num_per_scmi)
+
 static int hw_engine_setup_logical_and_paging_mapping(struct xe_gt *gt)
 {
 	struct xe_device *xe = gt_to_xe(gt);
@@ -795,10 +829,19 @@ static int hw_engine_setup_logical_and_paging_mapping(struct xe_gt *gt)
 	 */
 	reserved_logical_bcs_start = num_copy_engines - num_paging_engines;
 
+	if (VCS_INSTANCES(gt))
+		SETUP_MEDIA_LOGICAL_ORDER(gt, VCS, gt->info.physical_vd_per_scmi);
+	if (VECS_INSTANCES(gt))
+		SETUP_MEDIA_LOGICAL_ORDER(gt, VECS, gt->info.physical_ve_per_scmi);
+
 	/* FIXME: Doing a simple logical mapping that works for most hardware */
 	for (class = 0; class < XE_ENGINE_CLASS_MAX; ++class) {
 		int logical_instance = 0;
 
+		if (class == XE_ENGINE_CLASS_VIDEO_DECODE ||
+		    class == XE_ENGINE_CLASS_VIDEO_ENHANCE)
+			continue;
+
 		for_each_hw_engine(hwe, gt, id) {
 			if (hwe->class == class) {
 				hwe->logical_instance = logical_instance++;

-- 
2.43.0

