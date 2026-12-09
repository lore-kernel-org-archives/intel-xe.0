Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88975606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RmX6QNu9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FB7310ECFC;
	Wed,  9 Dec 2026 23:25:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3471310ED06
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796858743; x=1828394743;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=tx45U8vCjTqLZIIyt49kiVMnkDc1QlJLOGKLezBxIEg=;
 b=RmX6QNu9X8/U9Ra5mWn446bgQq5zu0HqC4ZM0kAUlTrZpeZoWNcsg17v
 afUOGTgRPcDahuYhysqc2V1ZPK222V4Q1FsjWqee1JrFI+7TjBvii1a7m
 6gVSMNjKFhC3YwKkbUWVvjkINpJEdZ+JRVAV1I96p0fCbDYwyaRDG0G/h
 LhyfGqtK4VLMlSHu6v7WaxzCiRT5S9w2i/zYAI1ZB2WqoAYWlVgASkoow
 wXy6nFYXgACN7ROlI+AAH9ay1CsnrPxnZnMh/eWmnvtymRywaqZWBxGQs
 Y7EUGOcTAXr7w0X9T2tNaNcAEANUtCFgIwqaZBJneQM9x+lzznt51tvgx Q==;
X-CSE-ConnectionGUID: mc4391HeSBe1bwv+oEG4Bg==
X-CSE-MsgGUID: x+74kMoRTySghyQA3c1+JA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5756722"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5756722"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:25:37 -0800
X-CSE-ConnectionGUID: FrgAeYYCRTytos+nbvMQ3A==
X-CSE-MsgGUID: hQiWvzOATACpEEZ60I9fRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15212314"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:25:36 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: balasubramani.vivekanandan@intel.com, gustavo.sousa@intel.com,
 matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v4 2/3] drm/xe/eu_stall: Disable TDL clk gating during EU
 stall sampling
Date: Wed,  9 Dec 2026 15:25:30 -0800
Message-ID: <0e376431800ddf6cfe6f6072ffae2606dd82ee3d.1796858140.git.harish.chegondi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f21b047f78b40ee8a44be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com>
References: <f21b047f78b40ee8a44be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com>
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

BSpec recently included a missing programming note for EU stall.
As per the update, disable TDL clock gating during EU stall sampling.

Bspec: 60997
Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
Fixes: 9a0b11d4cf3b ("drm/xe/eustall: Add support to init, enable and disable EU stall sampling")
---
v4: Address feedback from Sashiko bot:
    1. Return from toggle_tdl_clk_gating() if forcewake fails
    2. Acquire runtime PM reference before forcewake
    https://sashiko.dev/#/patchset/4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com?part=2
 drivers/gpu/drm/xe/regs/xe_gt_regs.h |  1 +
 drivers/gpu/drm/xe/xe_eu_stall.c     | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)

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
index c918fe3851c4..c728f8f4f25e 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -40,6 +40,9 @@
 #define REQ_EUSTALL_DISABLE	REG_BIT(6)
 #define ACK_EUSTALL_DISABLE	0
 
+#define ENABLE_TDL_CLK_GATING	true
+#define DISABLE_TDL_CLK_GATING	false
+
 static size_t per_xecore_buf_size = SZ_512K;
 
 struct per_xecore_buf {
@@ -686,6 +689,21 @@ static int xe_eu_stall_data_buf_alloc(struct xe_eu_stall_data_stream *stream,
 	return 0;
 }
 
+static void toggle_tdl_clk_gating(struct xe_gt *gt, bool enable)
+{
+	guard(xe_pm_runtime)(gt_to_xe(gt));
+	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_RENDER);
+	if (!xe_force_wake_ref_has_domain(fw_ref.domains, XE_FW_RENDER)) {
+		xe_gt_err(gt, "Failed to acquire render forcewake.\n");
+		return;
+	}
+
+	if (enable)
+		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, TDLUNIT_CLKGATE_DIS, 0);
+	else
+		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, 0, TDLUNIT_CLKGATE_DIS);
+}
+
 static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
 {
 	u32 write_ptr_reg, write_ptr, read_ptr_reg, reg_value;
@@ -928,6 +946,7 @@ static int xe_eu_stall_stream_close(struct inode *inode, struct file *file)
 	xe_eu_stall_disable_locked(stream);
 	xe_eu_stall_data_buf_destroy(stream);
 	xe_eu_stall_stream_free(stream);
+	toggle_tdl_clk_gating(gt, ENABLE_TDL_CLK_GATING);
 	mutex_unlock(&gt->eu_stall->stream_lock);
 
 	drm_dev_put(&gt->tile->xe->drm);
@@ -980,6 +999,7 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
 		goto err_destroy;
 	}
 
+	toggle_tdl_clk_gating(gt, DISABLE_TDL_CLK_GATING);
 	/* Take a reference on the driver that will be kept with stream_fd
 	 * until its release.
 	 */
-- 
2.43.0

