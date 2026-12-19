Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E92606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 15:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KkzyGpRW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A26110F32C;
	Sat, 19 Dec 2026 15:42:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 774BF10F32C
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 15:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797694914; x=1829230914;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RcmyAk5W61Yc/qisjn3RrN/Js+R3AUYIN5fWdNHBZEQ=;
 b=KkzyGpRW3iNETgNiU2q/BF58lfmL8MuKN6uyohEw9EM5pOqeP+qYVMni
 17AexE4+A/uqYW/069AiMjs/7hKDLzDyyWa+mlFdwpj459ZWAzWTYASUS
 2a85F8dqTIQuCiAhmb+k0E07L9811Xr4zpbSFtnQtnEN+H+IWmX96p3V0
 eujCTvEWzmBQc3FLzMwfON1HNn3xVtAIqfi5C+MHyk2OxEbISNakCxpLy
 F87/jRQtHUVjy2B0bYjfXDI+6X9ydnUQaemZQ9l1g77E1tdMy6Sob57W+
 /jAcDL7CIthgkO5Dxu2sXCZ5Lkf5evo4McScfaN6pq2w/zWJatITsyTTc g==;
X-CSE-ConnectionGUID: 6mNr/hgkTKeAMCYYcdoufw==
X-CSE-MsgGUID: jM2+8XX7TRiBswpPZ5DA7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6697920"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6697920"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 07:41:54 -0800
X-CSE-ConnectionGUID: iLEaJjA6STyVBpI/0U2ITg==
X-CSE-MsgGUID: +buHQ3t3TZaUIIFgr3UaJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; d="scan'208";a="18005440"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 19 Dec 2026 07:41:52 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v3 13/13] drm/xe/vf: Report page retirement status to the PF
Date: Sat, 19 Dec 2026 16:39:00 +0100
Message-ID: <20261219153903.359273-14-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219153903.359273-1-lukasz.laguna@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 43 +++++++++++++++++--
 1 file changed, 40 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
index f5ea5b4e42d4..2f65905ba17b 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
@@ -68,6 +68,39 @@ static int vf_restore_bad_page(struct xe_tile *tile, u32 pfn)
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
@@ -79,7 +112,7 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
 	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
 	u32 count, remaining, num, i;
 	u32 start = 0;
-	int ret;
+	int ret, err;
 
 	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
 	xe_gt_assert(gt, limit);
@@ -122,8 +155,12 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
 		if (unlikely(!vf_is_valid_pfn(tile, pfns[i])))
 			return -ERANGE;
 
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
2.43.0

