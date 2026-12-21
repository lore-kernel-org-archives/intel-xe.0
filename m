Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E30C606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kBsqukG1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14D1210ED5B;
	Mon, 21 Dec 2026 08:20:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9C2810ED79
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797841196; x=1829377196;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=BeXIYCWn/wzvHsY5zQHNR6BWJbvghZLo+nUVr/21PF0=;
 b=kBsqukG1C238k1hTAL8H/UK+gvCUz6GNW+qqPbvdNmnNn1BpEy6y6qzK
 A3sh21DS82htfTMwEtPfPy++zlw6kS7a6pdfmHIYFYz4qZjpJimirHoR2
 a8fkOXX9qCf3s9sgEi+D7lSxdo2jEOxJyiXWMZdetpY4Z/3T3mMft30ha
 YCSiqPirCwz7bbWfi6v6w7Z0lVU7NT96AC1xqz61fUKBH1grezWnnDZ2f
 XEsn0UGw8t1s+4cxMKNDCQUkD+RljGRyKW2a0sidjfeK4W5N7lWa1fmCO
 1D7f/sKq0KA/XLcuZf3XdQmRZMmkPS8JEva8NGgQiitOJ3HEJG5Y7xVtb Q==;
X-CSE-ConnectionGUID: 5yvERBCHSVeCL1bMgLuUcQ==
X-CSE-MsgGUID: 8UYzr1ITQzScG6UhIcu7WA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6837018"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6837018"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:46 -0800
X-CSE-ConnectionGUID: +bqjrwSSTMShUx6fQskIkw==
X-CSE-MsgGUID: oO98dRRoQP+JpfoUJbdI0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10212374"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:46 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v2 4/4] drm/xe/eu_stall: Apply and revert WA 14027054324 in
 open and close
Date: Mon, 21 Dec 2026 00:19:38 -0800
Message-ID: <ee3f376ca651e2ef46d27e43a9cd9f9b8a874ac6.1797839857.git.harish.chegondi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797839857.git.harish.chegondi@intel.com>
References: <cover.1797839857.git.harish.chegondi@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply WA 14027054324 in open() instead of enable(). This WA should be
reverted only after all the EU stall data has been written to the
memory buffer. Since EU stall data can be written to the memory buffer
even after EU stall has been disabled, revert WA 14027054324 in close()

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
Fixes: a1e4e62ebc79 ("drm/xe/eustall: Add WA 14027054324 support for graphics IP 35.11")
---
v2: Addressed review comments from Umesh and issues reported by Sashiko
    https://sashiko.dev/#/patchset/cover.1797621892.git.harish.chegondi@intel.com?part=3

 drivers/gpu/drm/xe/xe_eu_stall.c | 55 +++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
index 59040a365568..dcc85b99930a 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -694,16 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
 	u16 group, instance;
 	int xecore, ret = 0;
 
-	if (XE_GT_WA(gt, 14027054324)) {
-		/* Request the firmware to apply the workaround and wait for an ACK */
-		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
-		ret = xe_mmio_wait32(&gt->mmio, SWF_SCRATCHPAD(0), SWF_EUSTALL_MASK,
-				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
-		if (ret) {
-			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
-			return ret;
-		}
-	}
 	for_each_dss_steering(xecore, gt, group, instance) {
 		write_ptr_reg = xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, group, instance);
 		/* Clear any drop bits set and not cleared in the previous session. */
@@ -755,6 +745,26 @@ static void eu_stall_data_buf_poll_work_fn(struct work_struct *work)
 				   msecs_to_jiffies(POLL_PERIOD_MS));
 }
 
+static int xe_eu_stall_apply_was(struct xe_gt *gt)
+{
+	int ret = 0;
+
+	if (XE_GT_WA(gt, 14027054324)) {
+		/* Request the firmware to apply the workaround and wait for an ACK */
+		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
+		ret = xe_mmio_wait32(&gt->mmio, SWF_SCRATCHPAD(0), SWF_EUSTALL_MASK,
+				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
+		if (ret) {
+			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
+			return ret;
+		}
+	}
+	if (XE_GT_WA(gt, 22016596838))
+		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
+					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
+	return ret;
+}
+
 static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
 				   struct eu_stall_open_properties *props)
 {
@@ -806,9 +816,11 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
 		ret = -ETIMEDOUT;
 		goto err_fw;
 	}
-	if (XE_GT_WA(gt, 22016596838))
-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
-					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
+
+	ret = xe_eu_stall_apply_was(gt);
+	if (ret)
+		goto err_fw;
+
 	return 0;
 err_fw:
 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
@@ -878,6 +890,16 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 
 	cancel_delayed_work_sync(&stream->buf_poll_work);
 
+	return ret;
+}
+
+static void xe_eu_stall_revert_was(struct xe_gt *gt)
+{
+	int ret;
+
+	if (XE_GT_WA(gt, 22016596838))
+		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
+					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
 	if (XE_GT_WA(gt, 14027054324)) {
 		/* Request the firmware to revert the workaround and wait for an ACK */
 		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_DISABLE);
@@ -886,8 +908,6 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 		if (ret)
 			xe_gt_err(gt, "Timeout polling for EU stall disable ACK from firmware\n");
 	}
-
-	return ret;
 }
 
 static void xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
@@ -896,9 +916,7 @@ static void xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
 
 	xe_eu_stall_disable_locked(stream);
 	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
-	if (XE_GT_WA(gt, 22016596838))
-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
-					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
+	xe_eu_stall_revert_was(gt);
 
 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
 	xe_pm_runtime_put(gt_to_xe(gt));
@@ -1000,6 +1018,7 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
 	return stream_fd;
 
 err_destroy:
+	xe_eu_stall_revert_was(gt);
 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
 	xe_pm_runtime_put(gt_to_xe(gt));
 	xe_eu_stall_data_buf_destroy(stream);
-- 
2.43.0

