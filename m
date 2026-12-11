Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4B3606A325
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HSYRQJ6d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89E481132EE;
	Fri, 11 Dec 2026 10:13:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D33F91132BA
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 10:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796984018; x=1828520018;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=fd6rcRGrvAyBRM6k41Z5mWd7H2l7/YPxoG9dxIlR6ZM=;
 b=HSYRQJ6d2fPyCi/oKK+lKN9XYSPsk30iY7ccVXKJ+mLvh2e+8S/cKA6l
 Y34qk3OvQlQ38b5s+Z66r7a5/RVw0JAMKf8/FF3CUOMRNfaZGiC/YUT26
 /9C0q+0U5c0i7/KWDCDM8Kr6UgTey0la/SvGhEGRCSKAvDkKrimACl4xc
 kFg8/SME0vTyhDqEHxnpPWLqZ8LObGrV6EO0y1N8eeuYF8ive9cUeQw5X
 0k84F3QlsNRIz0PRrtidyXcLTGJCJKIGffwyH9E+bmi/cCkxPbpdlrBHh
 1vxsxjis7y8Gt/dQxPjKbCgsauz9JvKa4ZEeq2XwP4FWzFB5ax6pVRKuU A==;
X-CSE-ConnectionGUID: NobcMsWzQpK+b0WVT5ZcZw==
X-CSE-MsgGUID: SybU5qezQbGOoVIYHBHk9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891617"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5891617"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:13:38 -0800
X-CSE-ConnectionGUID: sWlvP53zRSuJh22PlPIcCw==
X-CSE-MsgGUID: 6QAh4rFgRaeWYOIGnXkffQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15629652"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:13:36 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: michal.winiarski@intel.com, piotr.piorkowski@intel.com,
 tejas.upadhyay@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 2/7] drm/xe/vf: Make VF/PF ABI version check public
Date: Fri, 11 Dec 2026 11:12:33 +0100
Message-ID: <20261211101318.3556727-3-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101318.3556727-1-lukasz.laguna@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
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

The VF/PF ABI version check will also be needed outside of
xe_gt_sriov_vf.c. Rename it to xe_gt_sriov_vf_is_negotiated()
and make it public.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 14 ++++++++++++--
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  1 +
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index f28af714e784..8e929e459d88 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -1013,7 +1013,17 @@ void xe_gt_sriov_vf_migrated_event_handler(struct xe_gt *gt)
 	vf_start_migration_recovery(gt);
 }
 
-static bool vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
+/**
+ * xe_gt_sriov_vf_is_negotiated() - Check if the VF/PF ABI version is supported.
+ * @gt: the &xe_gt
+ * @major: the major version of the VF/PF ABI
+ * @minor: the minor version of the VF/PF ABI
+ *
+ * This function is for VF use only.
+ *
+ * Return: true if the negotiated VF/PF ABI version supports @major.@minor.
+ */
+bool xe_gt_sriov_vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
 {
 	struct xe_device *xe = gt_to_xe(gt);
 
@@ -1067,7 +1077,7 @@ static int vf_query_runtime_info(struct xe_gt *gt)
 	xe_gt_assert(gt, limit);
 
 	/* this is part of the 1.0 PF/VF ABI */
-	if (!vf_is_negotiated(gt, 1, 0))
+	if (!xe_gt_sriov_vf_is_negotiated(gt, 1, 0))
 		return -ENOPKG;
 
 	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
index 89226420884a..5ce119553eee 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
@@ -21,6 +21,7 @@ void xe_gt_sriov_vf_guc_versions(struct xe_gt *gt,
 int xe_gt_sriov_vf_query_config(struct xe_gt *gt);
 void xe_gt_sriov_vf_check_multi_queue(struct xe_gt *gt);
 int xe_gt_sriov_vf_connect(struct xe_gt *gt);
+bool xe_gt_sriov_vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor);
 int xe_gt_sriov_vf_query_runtime(struct xe_gt *gt);
 void xe_gt_sriov_vf_migrated_event_handler(struct xe_gt *gt);
 
-- 
2.43.0

