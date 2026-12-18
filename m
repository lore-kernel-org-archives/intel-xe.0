Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3AC606A336
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hvltcSe3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FA7B10E960;
	Fri, 18 Dec 2026 19:29:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83F6E10E960
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797622180; x=1829158180;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2gdeNAmjlsEpfUjUeorZ+e1XtLO2QB7Wnhwnbez0ejQ=;
 b=hvltcSe3EUC2eJTK5DzwGaD1/eXJ3KfEMqc/qF8gQtn1/RZXxKFftrEa
 99D8jd1BBDFzTD7KnNfOTo2bCZrfvQYD8MBF0Ap/ihrRr9JOmWKYj8aZN
 TCCRv5ykPXLgNXuPWuj5g58Di91v9rDz7JnJJOBTHvH0caRMIo8JIIQU2
 hSySYsLIpGA3sbjHFC7W7jefaFnvzuR6WZpbrfxKIrV9X3cWJfAHNTN7W
 gJowDElJ3Qfof05lQMQzxsFYtoOa/1e6c+w0XnmOtB+/Z5ni+co5aNo2k
 LYIKvEkJ7BsvW+T4KBjF3/O9bs2kMR0arl1eqxz+ocNJ4Ir91WPXilksK A==;
X-CSE-ConnectionGUID: tCh0GX02QYK9srAxt3R/cw==
X-CSE-MsgGUID: YMO4KfC8TC65FDYdWbQR9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6807306"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6807306"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
X-CSE-ConnectionGUID: zl659blIQ02GNznrbUJC1A==
X-CSE-MsgGUID: YrKQhDZzRp2W5r8XBkSVag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="17989549"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH 2/5] drm/xe/eu_stall: Don't clear the buffer address when
 disabling EU stall
Date: Fri, 18 Dec 2026 11:29:25 -0800
Message-ID: <72181cfa0f459a0f85086fb7ede1e93b1e1b84fe.1797621892.git.harish.chegondi@intel.com>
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

Do not clear the EU stall data buffer base address when disabling
EU stall sampling. There can be memory writes to the EU stall buffer
in progress when EU stall is disabled. Clearing the buffer address in
the register can cause any in progress memory writes to error.

Instead clear the buffer address and size during close(). This would
require forcewake and PM runtime to be released after the base address
is cleared in close(). Similarly, acquire the forcewake and PM runtime
in open() instead of when enabling EU stall sampling.

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
---
 drivers/gpu/drm/xe/xe_eu_stall.c | 44 ++++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
index c918fe3851c4..7cb5ed51c95f 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -694,15 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
 	u16 group, instance;
 	int xecore, ret = 0;
 
-	/* Take runtime pm ref and forcewake to disable RC6 */
-	xe_pm_runtime_get(gt_to_xe(gt));
-	stream->fw_ref = xe_force_wake_get(gt_to_fw(gt), XE_FW_RENDER);
-	if (!xe_force_wake_ref_has_domain(stream->fw_ref, XE_FW_RENDER)) {
-		xe_gt_err(gt, "Failed to get RENDER forcewake\n");
-		xe_pm_runtime_put(gt_to_xe(gt));
-		return -ETIMEDOUT;
-	}
-
 	if (XE_GT_WA(gt, 14027054324)) {
 		/* Request the firmware to apply the workaround and wait for an ACK */
 		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
@@ -812,6 +803,16 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
 		vaddr_offset = xecore * stream->per_xecore_buf_size;
 		xecore_buf->vaddr = stream->bo->vmap.vaddr + vaddr_offset;
 	}
+
+	/* Take runtime pm ref and forcewake to disable RC6 */
+	xe_pm_runtime_get(gt_to_xe(gt));
+	stream->fw_ref = xe_force_wake_get(gt_to_fw(gt), XE_FW_RENDER);
+	if (!xe_force_wake_ref_has_domain(stream->fw_ref, XE_FW_RENDER)) {
+		xe_gt_err(gt, "Failed to get RENDER forcewake\n");
+		xe_pm_runtime_put(gt_to_xe(gt));
+		xe_eu_stall_data_buf_destroy(stream);
+		return -ETIMEDOUT;
+	}
 	return 0;
 }
 
@@ -871,7 +872,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 
 	stream->enabled = false;
 
-	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
+	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
 
 	cancel_delayed_work_sync(&stream->buf_poll_work);
 
@@ -887,9 +888,23 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 			xe_gt_err(gt, "Timeout polling for EU stall disable ACK from firmware\n");
 	}
 
+	return ret;
+}
+
+static int xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
+{
+	struct xe_gt *gt = stream->gt;
+	int ret = 0;
+
+	xe_eu_stall_disable_locked(stream);
+	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
+
 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
 	xe_pm_runtime_put(gt_to_xe(gt));
 
+	xe_eu_stall_data_buf_destroy(stream);
+	xe_eu_stall_stream_free(stream);
+
 	return ret;
 }
 
@@ -923,16 +938,15 @@ static int xe_eu_stall_stream_close(struct inode *inode, struct file *file)
 {
 	struct xe_eu_stall_data_stream *stream = file->private_data;
 	struct xe_gt *gt = stream->gt;
+	int ret;
 
 	mutex_lock(&gt->eu_stall->stream_lock);
-	xe_eu_stall_disable_locked(stream);
-	xe_eu_stall_data_buf_destroy(stream);
-	xe_eu_stall_stream_free(stream);
+	ret = xe_eu_stall_stream_cleanup(stream);
 	mutex_unlock(&gt->eu_stall->stream_lock);
 
 	drm_dev_put(&gt->tile->xe->drm);
 
-	return 0;
+	return ret;
 }
 
 static const struct file_operations fops_eu_stall = {
@@ -989,6 +1003,8 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
 
 err_destroy:
 	xe_eu_stall_data_buf_destroy(stream);
+	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
+	xe_pm_runtime_put(gt_to_xe(gt));
 err_free:
 	xe_eu_stall_stream_free(stream);
 	return ret;
-- 
2.43.0

