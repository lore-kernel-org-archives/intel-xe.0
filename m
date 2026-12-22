Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25F4606A336
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xoz4mMdR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD24F10EFDC;
	Tue, 22 Dec 2026 18:02:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3299510EFDC
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962544; x=1829498544;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=stxKTaZGlzHfnkXw7FkxhctIKWLLIO7wRl6mRKU/o50=;
 b=Xoz4mMdR16a/i8VDot0/G+NHDSdgWh77+T3OT7rneqyVZdfs4eWCxnF7
 qiFdtOcvGCej4+nKjg2NzUTuBDz1hvdkVMpSXH3rp38D3Mtqe/n6XGiC0
 sPFTbzvKABPsVkCfuOODUMek3y5Ij0ghIQO+j4SuveJRds6uhE2aH36fN
 6dy28vJzCvSdUAYWRXJ+RSDZ5Rfb3OlBlnZK64jlq9CbkAQMtihuVFK1G
 u0gZmWnZH4OMOptK+D+bDeOhLn4nMSLjaWEI+PUTA8T3QLpGaJlPNmcBA
 HMfSe3S484bsfZ/5bsrAmcC5B3dn+0pPXvrSBMvPLbCDG1L/exOPpf5K6 Q==;
X-CSE-ConnectionGUID: MxLY7rBRQm643S5+PiE7lg==
X-CSE-MsgGUID: ySokLeqES/ecOfCZwurLmg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7011551"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7011551"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:02:24 -0800
X-CSE-ConnectionGUID: H1X/AX/LRj2FKz+kI7r44Q==
X-CSE-MsgGUID: LUtTklJmTYipc/OkORUIog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="18875219"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:02:22 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 13/13] drm/xe/vf: Report page retirement status to the PF
Date: Tue, 22 Dec 2026 18:59:30 +0100
Message-ID: <20261222175933.888879-14-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175933.888879-1-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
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
2.43.0

