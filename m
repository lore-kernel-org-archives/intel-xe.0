Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E943606A628
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 19:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h7AVSTF8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 31E8410E9EE;
	Mon, 21 Dec 2026 19:14:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F411D10EA04
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 19:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797880483; x=1829416483;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=L8DK8hM+Lb0ss30I5JJ2YIvKQMeA0yTAVaMkNH+UoTY=;
 b=h7AVSTF8FuFNAJulS5tpO2B9uA4Aoayfhpoen0TDAWKNxvRog9aX6X9P
 mwmBzaMIWf7RLnfBXckobiQPCYdUJXRFivKNutkP5mReCmYQd1jYRnnjq
 eeOKVSloVQbgb/5wLSn9lWbZK0Pu0zCPiYY3FUuRLE8ONvKrMYYlUwf9V
 gVJqewyCgE/oso4xoqsggyZr70JHyjaPq1cRHZGhhei1xmzGnT6tStHUW
 mtif29TH29wc71uavJLP2yXAFito8jjV84RBddQy7ydpuWsumXlC/Fv2l
 Es6eR7w9WXQ/o7zvKO8xox4X/fry1psD3oUPnwIUcHeryPkEeExe53VNB w==;
X-CSE-ConnectionGUID: P2W66KomRF+c1T8HLJQc1w==
X-CSE-MsgGUID: qYn4qyWyRH6e3uBjbZDuyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6581385"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6581385"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 11:14:37 -0800
X-CSE-ConnectionGUID: cKlcG3fIQ32SRk3x4EIQDg==
X-CSE-MsgGUID: rimmlqghTMySx99FvJaAjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18747471"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 11:14:37 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: harish.chegondi@intel.com
Subject: [PATCH 2/2] drm/xe/eu_stall: Don't clear the buffer address when
 disabling EU stall
Date: Mon, 21 Dec 2026 11:14:34 -0800
Message-ID: <20261221191431.2636020-6-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221191431.2636020-4-umesh.nerlige.ramappa@intel.com>
References: <20261221191431.2636020-4-umesh.nerlige.ramappa@intel.com>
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

From: Harish Chegondi <harish.chegondi@intel.com>

Do not clear the EU stall data buffer base address when disabling
EU stall sampling. There can be memory writes to the EU stall buffer
in progress when EU stall is disabled. Clearing the buffer address in
the register can cause any in progress memory writes to error.

Instead clear the buffer address and size during close(). This would
require forcewake and PM runtime to be released after the base address
is cleared in close(). Similarly, acquire the forcewake and PM runtime
in open() instead of when enabling EU stall sampling.

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
Fixes: 9a0b11d4cf3b ("drm/xe/eustall: Add support to init, enable and disable EU stall sampling")
Reviewed-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
 drivers/gpu/drm/xe/xe_eu_stall.c | 47 +++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
index c918fe3851c4..b687d0168e96 100644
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
@@ -710,8 +701,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
 				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
 		if (ret) {
 			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
-			xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
-			xe_pm_runtime_put(gt_to_xe(gt));
 			return ret;
 		}
 	}
@@ -812,7 +801,22 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
 		vaddr_offset = xecore * stream->per_xecore_buf_size;
 		xecore_buf->vaddr = stream->bo->vmap.vaddr + vaddr_offset;
 	}
+
+	/* Take runtime pm ref and forcewake to disable RC6 */
+	xe_pm_runtime_get(gt_to_xe(gt));
+	stream->fw_ref = xe_force_wake_get(gt_to_fw(gt), XE_FW_RENDER);
+	if (!xe_force_wake_ref_has_domain(stream->fw_ref, XE_FW_RENDER)) {
+		xe_gt_err(gt, "Failed to get RENDER forcewake\n");
+		ret = -ETIMEDOUT;
+		goto err_fw;
+	}
 	return 0;
+err_fw:
+	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
+	xe_pm_runtime_put(gt_to_xe(gt));
+	xe_eu_stall_data_buf_destroy(stream);
+
+	return ret;
 }
 
 static __poll_t xe_eu_stall_stream_poll_locked(struct xe_eu_stall_data_stream *stream,
@@ -871,7 +875,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 
 	stream->enabled = false;
 
-	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
+	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
 
 	cancel_delayed_work_sync(&stream->buf_poll_work);
 
@@ -887,10 +891,21 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 			xe_gt_err(gt, "Timeout polling for EU stall disable ACK from firmware\n");
 	}
 
+	return ret;
+}
+
+static void xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
+{
+	struct xe_gt *gt = stream->gt;
+
+	xe_eu_stall_disable_locked(stream);
+	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
+
 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
 	xe_pm_runtime_put(gt_to_xe(gt));
 
-	return ret;
+	xe_eu_stall_data_buf_destroy(stream);
+	xe_eu_stall_stream_free(stream);
 }
 
 static long xe_eu_stall_stream_ioctl_locked(struct xe_eu_stall_data_stream *stream,
@@ -925,9 +940,7 @@ static int xe_eu_stall_stream_close(struct inode *inode, struct file *file)
 	struct xe_gt *gt = stream->gt;
 
 	mutex_lock(&gt->eu_stall->stream_lock);
-	xe_eu_stall_disable_locked(stream);
-	xe_eu_stall_data_buf_destroy(stream);
-	xe_eu_stall_stream_free(stream);
+	xe_eu_stall_stream_cleanup(stream);
 	mutex_unlock(&gt->eu_stall->stream_lock);
 
 	drm_dev_put(&gt->tile->xe->drm);
@@ -988,6 +1001,8 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
 	return stream_fd;
 
 err_destroy:
+	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
+	xe_pm_runtime_put(gt_to_xe(gt));
 	xe_eu_stall_data_buf_destroy(stream);
 err_free:
 	xe_eu_stall_stream_free(stream);
-- 
2.55.0

