Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B441D606A325
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 06:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DuTiFU+8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C17410FC70;
	Wed,  2 Dec 2026 06:46:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 684E610FC36
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 06:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796193962; x=1827729962;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3oFMpXECAN5FNyPQ2msckwz/sVGeRh7j1+nlnWFhY8I=;
 b=DuTiFU+8xfB/0zNU6CU2yiRdci1faVys2ndcFqQWLcepJixwWWMRRWkO
 gVFbuZnjsr30U2xjKLQ11GH9ILvJ/F4xDqCjpqdGl8rBOU/b6hVxpHR1U
 uOUI+cOq8HGInLr3FxphhrCWOOei5ExpJcZBzP3GxbCNqCNXPbHAsa9FE
 yCToIDGszak/Vh7inPJtdlttn6CaFw7S2hy/qErQv9TT0NPqWk6GNJ+SO
 eJ7do9q7WJ7Q+nBdHA6xB7sGQ3bBqDznuBqofIFTauqrUI1NlxCk920se
 mVyqzBsFhIJiJvAeRVp5zBxZPeFBNfN/0RbEG12J9ti3rfplM5DxPsKVQ A==;
X-CSE-ConnectionGUID: 4P7XhM+USIOK1UeCIsEL9Q==
X-CSE-MsgGUID: M+975kpnRYOEHheR0cdMGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5005469"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5005469"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:46:02 -0800
X-CSE-ConnectionGUID: b/yFfIQ+TgCmenO2IQpTAQ==
X-CSE-MsgGUID: bgghwjOfSZaZHn0126JZuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13727449"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:46:00 -0800
From: Varun Gupta <varun.gupta@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, gustavo.sousa@intel.com,
 tilak.tirumalesh.tangudu@intel.com, tejas.upadhyay@intel.com,
 piotr.piorkowski@intel.com
Subject: [PATCH v2 2/2] drm/xe/guc: Enable the KLV for Wa_14028597154
Date: Wed,  2 Dec 2026 12:15:47 +0530
Message-ID: <20261202064544.15267-6-varun.gupta@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202064544.15267-4-varun.gupta@intel.com>
References: <20261202064544.15267-4-varun.gupta@intel.com>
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

From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

Wa_14028597154 requires enabling the dedicated GuC workaround KLV
(GUC_WA_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64) when
multi-queue is enabled.

Add the KLV definition and enable it in the GuC ADS workaround list on
GuC 70.81 or newer.

Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
---
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h |  1 +
 drivers/gpu/drm/xe/xe_guc_ads.c       | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
index 4103de0b1c97..37ae08849ccb 100644
--- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
@@ -513,6 +513,7 @@ enum  {
  */
 enum xe_guc_klv_ids {
 	GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE						= 0x5001,
+	GUC_WA_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64			= 0x5002,
 	GUC_WORKAROUND_KLV_BLOCK_INTERRUPTS_WHEN_MGSR_BLOCKED				= 0x9002,
 	GUC_WORKAROUND_KLV_DISABLE_PSMI_INTERRUPTS_AT_C6_ENTRY_RESTORE_AT_EXIT		= 0x9004,
 	GUC_WORKAROUND_KLV_ID_GAM_PFQ_SHADOW_TAIL_POLLING				= 0x9005,
diff --git a/drivers/gpu/drm/xe/xe_guc_ads.c b/drivers/gpu/drm/xe/xe_guc_ads.c
index f333480f94e5..4948281219f3 100644
--- a/drivers/gpu/drm/xe/xe_guc_ads.c
+++ b/drivers/gpu/drm/xe/xe_guc_ads.c
@@ -413,6 +413,18 @@ static void guc_waklv_init(struct xe_guc_ads *ads)
 				 GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE);
 	}
 
+	/* Wa_14028597154: implemented by the GuC, only needed if multi-queue can be used */
+	if (XE_GT_WA(gt, 14028597154) && xe_gt_has_multi_queue(gt)) {
+		if (GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 81)) {
+			u32 data = 1;
+
+			guc_waklv_enable(ads, &data, 1, &offset, &remain,
+					 GUC_WA_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64);
+		} else {
+			xe_gt_info(gt, "Wa_14028597154 needs GuC 70.81 or greater\n");
+		}
+	}
+
 	size = guc_ads_waklv_size(ads) - remain;
 	if (!size)
 		return;
-- 
2.43.0

