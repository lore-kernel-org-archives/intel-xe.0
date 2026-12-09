Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F73606A323
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cD8r4/qZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3EFF10ECFC;
	Wed,  9 Dec 2026 23:53:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24A9B112766
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:53:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796860383; x=1828396383;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=hegp4UCYQjU4Qet9iT81HQkg6BDn+5xEpj3wBtJjE/E=;
 b=cD8r4/qZ+tnwnbtN44hg5o8zBiceom8o4YXSCo0vekDJXybtwpqgHzS7
 WMyWQ9A+nCL1gZ0GJAyzsjpaMjGC7V7R4F3o4LMoEUC4555QAgMa1EKpP
 4/NfJfmYvsUqUcTbvN2Yx59DXKmImMNOIVTb4233D3zFm2psj93zro60O
 ihpQAQ95EJP4mY6eDA0Y75GCoZHaLVyoTfZWGL6Ppw0ULwjxfHDdDhLM2
 jSG6mlVD6qK8Gw/l4jO8lw6ExAcUSgtOKPt4yinpHaJdh3zfCnKzOpK++
 cPUhdEtFgWUFebfLtVjz0ALRuAJXc5aDlpoQYsyPeQO8mwKCGpyZbyLtq g==;
X-CSE-ConnectionGUID: rtTWeWEvQRSVcOzBUe53Ug==
X-CSE-MsgGUID: o8uosVL4TN2u/VLryXlMPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5861380"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5861380"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:52:52 -0800
X-CSE-ConnectionGUID: Z7NtK/ZIToeFqQPsqahYcw==
X-CSE-MsgGUID: iNXqyre6R1yt5g1BOyrx+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15219259"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:52:53 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Date: Wed, 09 Dec 2026 15:52:45 -0800
Subject: [PATCH 5/5] drm/xe: Assign media engine logical IDs by SCMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-engines_per_scmi-v1-5-727f612b7bc0@intel.com>
References: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
In-Reply-To: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3018;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=iaDp6CCYbilfJsw3VwoN5tPcqY9wrpiHapUO9dcXbZg=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrGenTn2nNxVGaYUwrzCZ+AbD8Dw//eizayowMg
 4ofWdZ3anOJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaxnp0wAKCRBNeSQFyHKQ
 BLesEACuJU3XFhi3heUi2Bzi9+9HMNe+iT+JEcMYzJ1CfNTNS8eKIcBvRdWBsMpKylpkknGpd9W
 R7SF7UoqvRR5KR6tmBqIJGy1NTI25s9aj0zVWAOL52caS0PaElsEd5ieOqhkKdnq3hPZSFMhhfq
 0TK4HAhsiu5+/W9kHxyCNqCGOEdBQrgyq1d/THkZbWQYllgbAEbcOHwUFOzL1VkSFsr93FahQjv
 jD6HbCurwmeb5npEWJU8Au3cvl4NXcl/HBtQ4JGzfgKoK74CwNcW8nG+Wy1ihgQaD73A7rgX2o4
 xBuMkjCyGbozXgsca3XMGZh5xDjwU8XFWFPakGCPb+27h1o7dNd+jIYiOS3wJ0vwbLCalDhCtBm
 VX/AeeVZBqFAqeK/Rb7YfO0Gm8XNrxq1vk6juzb0vzUHpjygqiZrMNYoRv12TxggGux1m0d6Huk
 BI8pOCTXVlS4sXky1dGQeBZ9wisLwNrkVcbfI/NTJapy1OAlR1RxNcJ/C9CI66ADHne5BjhmQsc
 4OhlxRa/nDdc6Dd16vRSRebggD/zg3Uq0iRjtWzzS9txSB3PRUCv/vH/m2bjUa6exSN0JKU5JMj
 wNwNJkgc7B8dVzVkAbEqt9z7ganOMaOPgrFxFv7N8xc5oA2fNFKXoLD+92N+nJC1nmXUCTA5WCQ
 iY+cY/pjZCoiKhA==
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

