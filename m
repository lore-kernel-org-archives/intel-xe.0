Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141E1606A33A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P9y6WT63
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A067010F1AF;
	Wed, 23 Dec 2026 11:22:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D432210F1A6
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024973; x=1829560973;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=HLUgKCpnoAGO3GP+iAnTdwnr1ahv5nNLgJJrc82lVMo=;
 b=P9y6WT63++r7dnjU9q9HEmVFkKo6yr4DiQFRnb/fvAlhOSl+1Ml1f7XK
 +LV8iohM7huoSoET9xc6Od4CGeqz5XbLoRuz7ixprZr0va4CaCvqXd05d
 dfzOvJpht3DLjP9Kxeuj/Q8s/86ZVr5PRSU3+EwGqI78xoBYHcqTNnCCx
 tngg1A7ur0DnGhwfH1S/rljW/8RXeBz0f453H0ucCa+OFnEf8pj9bt/cf
 Q5fdc2Mv1cFe/rDNW8WJ7QS0elC1URZiPYwO+zlQfEz029LOoce++DhTe
 SrioMfFQGr87R5s6E0L6DwGFkbxVX5oV8/kONaqdET0LrvyGdQAjlm42t A==;
X-CSE-ConnectionGUID: P3d+TL9MT6y+ZlcJu3KU4Q==
X-CSE-MsgGUID: lJQSRRXTRRe2asRpA+Nn0A==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179144"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179144"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:28 -0800
X-CSE-ConnectionGUID: BWc1wDb6T0aFD2fM9HVAYw==
X-CSE-MsgGUID: VyGDkTCYQcGa+npBI4c6lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215221"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:52 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 13/19] [DO_NOT_MERGE] drm/xe/vf: Report page retirement
 status to the PF
Date: Wed, 23 Dec 2026 16:49:11 +0530
Message-ID: <20261223111900.1055181-34-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Laguna <lukasz.laguna@intel.com>

At init, the VF reserves the bad pages received from the PF, but the PF
never learns which of them could not be reserved.

Add a helper to send VF2PF_PAGE_OFFLINE_DONE and use it after the query
to report each page that failed to be retired. Pages that were reserved
are not reported, as the PF treats them as retired unless told otherwise.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 43 +++++++++++++++++--
 1 file changed, 40 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
index d7bd2b2a4145..0dff151b3dc2 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
@@ -70,6 +70,39 @@ static int vf_restore_bad_page(struct xe_tile *tile, u32 pfn)
 	return err;
 }
 
+/* Return: 0 on success or a negative error code on failure. */
+static int vf_send_page_offline_done(struct xe_gt *gt, u32 pfn, u32 status)
+{
+	u32 msg[VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN];
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+
+	/* this is part of the 1.1 PF/VF ABI */
+	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 1))
+		return -ENOPKG;
+
+	msg[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
+		 FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_EVENT) |
+		 FIELD_PREP(GUC_HXG_EVENT_MSG_0_ACTION,
+			    GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE) |
+		 FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS, status);
+	msg[1] = FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN, pfn);
+
+	return xe_guc_relay_send_to_pf(&gt->uc.guc.relay, msg, ARRAY_SIZE(msg), NULL, 0);
+}
+
+static void vf_report_page_offline_done(struct xe_gt *gt, u32 pfn, u32 status)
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
@@ -82,7 +115,7 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
 	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
 	u32 count, remaining, num, i;
 	u32 start = 0;
-	int ret;
+	int ret, err;
 
 	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
 	xe_gt_assert(gt, limit);
@@ -130,8 +163,12 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
 	if (unlikely(next + remaining > max_pages))
 		return -EPROTO;
 
-	for (i = 0; i < num; i++)
-		vf_reserve_bad_page(tile, pfns[i]);
+	for (i = 0; i < num; i++) {
+		err = vf_reserve_bad_page(tile, pfns[i]);
+		if (err)
+			vf_report_page_offline_done(gt, pfns[i],
+						    GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED);
+	}
 
 	if (remaining) {
 		/* PF must make progress, otherwise we would loop forever */
-- 
2.52.0

