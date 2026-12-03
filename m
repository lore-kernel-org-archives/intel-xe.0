Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE6DD606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 03:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GCp4fyBI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 750FA10E9E8;
	Thu,  3 Dec 2026 03:43:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 857B210E446
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 03:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796269388; x=1827805388;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=NXlGzZnhdF1UhlfgTvRH1MHek1AbzQ7kdEipJSq0SJE=;
 b=GCp4fyBItrrFEYs4QAjax+vd8s5Jrxa/r9pacmh0sJ4QZn0Hv3oDT1rk
 djM1qIIP4UPFRwtdTC3F2cgbf+oTWhysUJpvhy6bxM8MzacuVYHP3DLUs
 RhMJxm9Ma3VcLxYbXUagfF6HD7jxBHHVfJSI8EqAT8OXLgx7wE6n0IYN5
 piWywNM2FtJq1A15fQTv4tcQgHBOFEY5nOt8AGiZXaioqR8ozOtcCu+pP
 iomXtU97NrM1nboKrRo6Q29aNcxSHjccHnJ0G/1ivVJEK0lq6+AONCXg6
 BdBYHTy9UvHucf5aW0JZ1cI0lxuFY5muC1L+1KhkjNlwi8rPwa+lbN7R/ Q==;
X-CSE-ConnectionGUID: 2Na7lv1tQqmmrMjyBe/Meg==
X-CSE-MsgGUID: PPiHHBk5TQ2ULnIkTBrAeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5231660"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5231660"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:43:08 -0800
X-CSE-ConnectionGUID: a+4anWTRQC2ScTThiOyDIA==
X-CSE-MsgGUID: dz/7rMFMQjGFojFJDDVLEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13791349"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:43:07 -0800
From: Varun Gupta <varun.gupta@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matthew Roper <matthew.d.roper@intel.com>,
 Gustavo Sousa <gustavo.sousa@intel.com>,
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>,
 Piotr Piorkowski <piotr.piorkowski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [PATCH v3 2/2] drm/xe/guc: Enable the KLV for Wa_14028597154
Date: Thu,  3 Dec 2026 09:12:52 +0530
Message-ID: <20261203034249.908987-6-varun.gupta@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203034249.908987-4-varun.gupta@intel.com>
References: <20261203034249.908987-4-varun.gupta@intel.com>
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

Wa_14028597154 requires enabling the dedicated GuC feature KLV
(GUC_FEATURE_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64) when
multi-queue is enabled.

Add the KLV definition and enable it in the GuC ADS workaround list on
GuC 70.81 or newer.

v3:
  Rename KLV define to GUC_FEATURE_KLV_*. (Daniele)

Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h |  1 +
 drivers/gpu/drm/xe/xe_guc_ads.c       | 12 ++++++++++++
 2 files changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
index 4103de0b1c97..20d6dc0bcf0c 100644
--- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
@@ -513,6 +513,7 @@ enum  {
  */
 enum xe_guc_klv_ids {
 	GUC_FEATURE_KLV_DISABLE_MULTI_QUEUE						= 0x5001,
+	GUC_FEATURE_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64			= 0x5002,
 	GUC_WORKAROUND_KLV_BLOCK_INTERRUPTS_WHEN_MGSR_BLOCKED				= 0x9002,
 	GUC_WORKAROUND_KLV_DISABLE_PSMI_INTERRUPTS_AT_C6_ENTRY_RESTORE_AT_EXIT		= 0x9004,
 	GUC_WORKAROUND_KLV_ID_GAM_PFQ_SHADOW_TAIL_POLLING				= 0x9005,
diff --git a/drivers/gpu/drm/xe/xe_guc_ads.c b/drivers/gpu/drm/xe/xe_guc_ads.c
index f333480f94e5..4b7d423e715c 100644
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
+					 GUC_FEATURE_KLV_DISABLE_PPHWSP_ACCESS_FOR_MULTIQ_SEM_TOKEN_64);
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

