Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F36606A32D
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 06:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B/PNgK8H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE32E10E36F;
	Thu,  3 Dec 2026 06:06:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC42C10E36F
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 06:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796277990; x=1827813990;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=pXCEBMaNQKP5hxMRdMtL0HNblI3F5uuLVfcwj69WRDo=;
 b=B/PNgK8HF3bxgyAsjWqt8AnIhh09uA/X6pd6U2hmICWY3z0ZTF/u6n9J
 +Jsf2I/vUjzQdU83XelNIQJIw9FnBzRxT7FMXE2anc/EMAhAG34Sl6nIS
 wyeLNelEtanCazvFbKr8H1EVxJUociIPg3sgXQBA2AGvgSNUX1+jfsCkJ
 H0dk/88vBHEerG1nXzddiDQ+YRVCr1HWUqi9zNvWdn4BTB2JgmIbi2SmC
 gE4I0MMtTK3+uc/2igLACV9/gbj5FbvzTywE9SZAqs0yS5Lu7Um95cfl4
 eBhTLbxvALNhVjbf6ss2SexY+gZjzPSxtKPfS7EOxzikjmbizmLOmOr85 Q==;
X-CSE-ConnectionGUID: BvluGWPdQbeG2PQxcMf1jA==
X-CSE-MsgGUID: YWgwYgYtSs6+afGU9cc0mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5227244"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5227244"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:06:30 -0800
X-CSE-ConnectionGUID: bGbhg62IRzK3CRIVqqLMlA==
X-CSE-MsgGUID: QtKvSy7PQeqyl+9G9h3xuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13935964"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:06:29 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: balasubramani.vivekanandan@intel.com, gustavo.sousa@intel.com,
 Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v2 1/1] drm/xe/eu_stall: Disable TDL clk gating during EU
 stall sampling
Date: Wed,  2 Dec 2026 22:06:17 -0800
Message-ID: <65d5cce4fb7fa8f2ed2b0b3982cf76114050cb1b.1796277820.git.harish.chegondi@intel.com>
X-Mailer: git-send-email 2.43.0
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

As per the recent BSpec update, disable TDL clock gating during
EU stall sampling.

Bspec: 60997
Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
---
v2: Disable clock gating for all GPUs, not just CRI

 drivers/gpu/drm/xe/regs/xe_gt_regs.h |  1 +
 drivers/gpu/drm/xe/xe_eu_stall.c     | 11 +++++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/xe/regs/xe_gt_regs.h b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
index 06d45b1f2218..973901feb09c 100644
--- a/drivers/gpu/drm/xe/regs/xe_gt_regs.h
+++ b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
@@ -378,6 +378,7 @@
 
 #define SUBSLICE_UNIT_LEVEL_CLKGATE2		XE_REG_MCR(0x9528)
 #define   CPSSUNIT_CLKGATE_DIS			REG_BIT(9)
+#define   TDLUNIT_CLKGATE_DIS			REG_BIT(0)
 
 #define SSMCGCTL9530				XE_REG_MCR(0x9530)
 #define   RTFUNIT_CLKGATE_DIS			REG_BIT(18)
diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
index c918fe3851c4..c384a95f4c88 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -719,6 +719,11 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
 		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
 					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
 
+	/* Disable TDL clock gating */
+	reg_value = xe_gt_mcr_unicast_read_any(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2);
+	reg_value |= TDLUNIT_CLKGATE_DIS;
+	xe_gt_mcr_multicast_write(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, reg_value);
+
 	for_each_dss_steering(xecore, gt, group, instance) {
 		write_ptr_reg = xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, group, instance);
 		/* Clear any drop bits set and not cleared in the previous session. */
@@ -864,6 +869,7 @@ static int xe_eu_stall_enable_locked(struct xe_eu_stall_data_stream *stream)
 static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 {
 	struct xe_gt *gt = stream->gt;
+	u32 reg_value;
 	int ret = 0;
 
 	if (!stream->enabled)
@@ -875,6 +881,11 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 
 	cancel_delayed_work_sync(&stream->buf_poll_work);
 
+	/* Enable TDL clock gating */
+	reg_value = xe_gt_mcr_unicast_read_any(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2);
+	reg_value &= ~TDLUNIT_CLKGATE_DIS;
+	xe_gt_mcr_multicast_write(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, reg_value);
+
 	if (XE_GT_WA(gt, 22016596838))
 		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
 					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
-- 
2.43.0

