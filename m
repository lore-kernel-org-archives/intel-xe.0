Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EC2606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LvnHqRR5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B1D21132C0;
	Fri, 11 Dec 2026 10:15:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCD241132C0
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 10:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796984095; x=1828520095;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=EoqrR8bU26szuw/8BIzhLBqucoluX1pF/cMHTOBmWc4=;
 b=LvnHqRR5+zuAOkn7XcfCVaXSivd0amF6eP/15KCkb9uVk4cNJfsuyfDd
 Ad0BYXhHi1SPqL3Oe0IL2bM/gmY0cevklIbc1+XGn2k4BWWVz2UL+nzXf
 k5ZsLGsNkcdeFfAhuY+yIHNWjq8K9OmMqN4q52ORq+7ZSt8hdgMxLsBpF
 am/4X72lDQife16pOSDnn2GuWGyQBu/njJMNPOpgZrpT3iHD37dY8r+l5
 rGxYVdJ4k6sOWkJoI28yMJ/BEgvi+0Tf1VAvNfSc36Uw693kUyc1baJ0f
 mFSl1eYB2wEQUVhaxFc8/OSZFA7ZilhoBqe5vhS2Ayp62FDHnuD/RAZIb A==;
X-CSE-ConnectionGUID: MJJibpUMRvWIUvrOphWzWw==
X-CSE-MsgGUID: AE49INf6RtaS4Et4lDI9ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5951436"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5951436"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:14:54 -0800
X-CSE-ConnectionGUID: fBUicZEgSyeUFvMnkOq6Bw==
X-CSE-MsgGUID: 8qDXOvqESCCrtxEvb1QhLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15948268"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:14:53 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: michal.winiarski@intel.com, piotr.piorkowski@intel.com,
 tejas.upadhyay@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 7/7] drm/xe/vf: Report page retirement status to the PF
Date: Fri, 11 Dec 2026 11:12:38 +0100
Message-ID: <20261211101318.3556727-8-lukasz.laguna@intel.com>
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

At init, the VF reserves the bad pages received from the PF, but the PF
never learns which of them could not be reserved.

Add a helper to send VF2PF_PAGE_OFFLINE_DONE and use it after the query
to report each page that failed to be retired. Pages that were reserved
are not reported, as the PF treats them as retired unless told otherwise.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 46 +++++++++++++++++--
 1 file changed, 43 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
index 186e35d2c948..45c8980c4b01 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
@@ -50,6 +50,42 @@ static int vf_reserve_bad_page(struct xe_gt *gt, u32 pfn)
 	return err;
 }
 
+/* Return: 0 on success or a negative error code on failure. */
+static int vf_send_page_offline_done(struct xe_gt *gt, u32 pfn,
+				     enum guc_relay_offline_page_status status)
+{
+	u32 msg[VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN];
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+
+	/* this is part of the 1.1 PF/VF ABI */
+	if (!xe_gt_sriov_vf_is_negotiated(gt, 1, 1))
+		return -ENOPKG;
+
+	msg[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
+		 FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_EVENT) |
+		 FIELD_PREP(GUC_HXG_EVENT_MSG_0_ACTION,
+			    GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE) |
+		 FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS, status);
+	msg[1] = FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_TILE, gt_to_tile(gt)->id);
+	msg[2] = FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_2_VF_PFN, pfn);
+
+	return xe_guc_relay_send_to_pf(&gt->uc.guc.relay, msg, ARRAY_SIZE(msg), NULL, 0);
+}
+
+static void vf_report_page_offline_done(struct xe_gt *gt, u32 pfn,
+					enum guc_relay_offline_page_status status)
+{
+	int err;
+
+	xe_gt_assert(gt, xe_gt_is_main_type(gt));
+
+	err = vf_send_page_offline_done(gt, pfn, status);
+	if (unlikely(err))
+		xe_gt_sriov_notice(gt, "Failed to report page %#x status %u (%pe)\n",
+				   pfn, status, ERR_PTR(err));
+}
+
 /* Return: 0 on success or a negative error code on failure. */
 static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
 {
@@ -59,7 +95,7 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
 	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
 	u32 count, remaining, num, i;
 	u32 start = 0;
-	int ret;
+	int ret, err;
 
 	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
 	xe_gt_assert(gt, limit);
@@ -96,8 +132,12 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
 	if (unlikely(count != num))
 		return -EPROTO;
 
-	for (i = 0; i < num; i++)
-		vf_reserve_bad_page(gt, pfns[i]);
+	for (i = 0; i < num; i++) {
+		err = vf_reserve_bad_page(gt, pfns[i]);
+		if (err)
+			vf_report_page_offline_done(gt, pfns[i],
+						    GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED);
+	}
 
 	if (remaining) {
 		/* PF must make progress, otherwise we would loop forever */
-- 
2.43.0

