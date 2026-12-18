Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE890606A337
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mG8WL0hD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD6C0113A2D;
	Fri, 18 Dec 2026 19:29:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C3FB113A2D
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797622185; x=1829158185;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=K3dWB+pFzeqXJBW5sZSCs+5mVmjzVvhu0dAfAeB1KNo=;
 b=mG8WL0hDwfUSBxHRWQSMF91ePVGWxK5BeDYF+QGlV5bbddC3RUKgKeAh
 kxWlOPXcihLLG5OAy58kWgDMkD91BgAqc6QyrUBpc3i7MuvkjFYYTXM81
 VWtE6gmIkc99qnxMwP4n0sW1D223pJX6UbrbQXO2iY/dfVvk4ktD/wU4h
 9h2HC94i5MeuE8dGtOTOKW/Y6kgRmzYla7u6HWyPdNRKt93kMmmos7oik
 FY4zYw4iqDyvBTRw2bDCnZTVd+J1+Ilj1/FwLeL3ijJw+Vvm6rI/Obd3u
 jpFl8L+5PW80h54uHXrC+gz/xrLf6GdDAcMf/TV5pQgWhDQYtmpUco+c2 Q==;
X-CSE-ConnectionGUID: 9gCXTtFbQXWdf7eftHxi+w==
X-CSE-MsgGUID: h65DXZsLQtyuzYi9ZvxdtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6807307"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6807307"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
X-CSE-ConnectionGUID: Z9c519MJT8mnVImKXcLtlw==
X-CSE-MsgGUID: qcToRGoZR5e4OBUmLRY6Kw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="17989552"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH 3/5] drm/xe/eu_stall: Apply and revert EU stall workarounds in
 open and close
Date: Fri, 18 Dec 2026 11:29:26 -0800
Message-ID: <ca300994ff0dda6555247a261b5ab3d8824f39d2.1797621892.git.harish.chegondi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797621892.git.harish.chegondi@intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Apply the workarounds in open() instead of enable(). Revert the
workarounds in close() instead of disable(). WA 14027054324 should
be reverted only after all the EU stall data has been written to the
memory buffer. Since EU stall data can be written to the memory buffer
even after EU stall has been disabled, revert WA 14027054324 in close()
Similarly, move WA 22016596838 to keep the workarounds together.

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
---
 drivers/gpu/drm/xe/xe_eu_stall.c | 56 +++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
index 7cb5ed51c95f..b6ef43b75623 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -694,22 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
 	u16 group, instance;
 	int xecore, ret = 0;
 
-	if (XE_GT_WA(gt, 14027054324)) {
-		/* Request the firmware to apply the workaround and wait for an ACK */
-		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
-		ret = xe_mmio_wait32(&gt->mmio, SWF_SCRATCHPAD(0), SWF_EUSTALL_MASK,
-				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
-		if (ret) {
-			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
-			xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
-			xe_pm_runtime_put(gt_to_xe(gt));
-			return ret;
-		}
-	}
-	if (XE_GT_WA(gt, 22016596838))
-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
-					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
-
 	for_each_dss_steering(xecore, gt, group, instance) {
 		write_ptr_reg = xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, group, instance);
 		/* Clear any drop bits set and not cleared in the previous session. */
@@ -761,6 +745,26 @@ static void eu_stall_data_buf_poll_work_fn(struct work_struct *work)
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
@@ -770,7 +774,7 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
 	xe_dss_mask_t all_xecores;
 	u16 group, instance;
 	u32 vaddr_offset;
-	int ret;
+	int ret = 0;
 
 	bitmap_or(all_xecores, gt->fuse_topo.g_dss_mask, gt->fuse_topo.c_dss_mask,
 		  XE_MAX_DSS_FUSE_BITS);
@@ -813,7 +817,13 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
 		xe_eu_stall_data_buf_destroy(stream);
 		return -ETIMEDOUT;
 	}
-	return 0;
+	ret = xe_eu_stall_apply_was(gt);
+	if (ret) {
+		xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
+		xe_pm_runtime_put(gt_to_xe(gt));
+		xe_eu_stall_data_buf_destroy(stream);
+	}
+	return ret;
 }
 
 static __poll_t xe_eu_stall_stream_poll_locked(struct xe_eu_stall_data_stream *stream,
@@ -876,6 +886,13 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 
 	cancel_delayed_work_sync(&stream->buf_poll_work);
 
+	return ret;
+}
+
+static int xe_eu_stall_revert_was(struct xe_gt *gt)
+{
+	int ret = 0;
+
 	if (XE_GT_WA(gt, 22016596838))
 		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
 					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
@@ -887,7 +904,6 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 		if (ret)
 			xe_gt_err(gt, "Timeout polling for EU stall disable ACK from firmware\n");
 	}
-
 	return ret;
 }
 
@@ -898,6 +914,7 @@ static int xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
 
 	xe_eu_stall_disable_locked(stream);
 	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
+	ret = xe_eu_stall_revert_was(gt);
 
 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
 	xe_pm_runtime_put(gt_to_xe(gt));
@@ -1003,6 +1020,7 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
 
 err_destroy:
 	xe_eu_stall_data_buf_destroy(stream);
+	xe_eu_stall_revert_was(gt);
 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
 	xe_pm_runtime_put(gt_to_xe(gt));
 err_free:
-- 
2.43.0

