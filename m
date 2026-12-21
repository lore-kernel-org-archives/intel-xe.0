Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9106606A336
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dC+4DCIf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90AD910EDB3;
	Mon, 21 Dec 2026 08:19:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4387010EDB3
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797841186; x=1829377186;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=b2lGMnE+s3WZ3rrUtWcjQNXwS/mpD8esFvRJq5ykYnc=;
 b=dC+4DCIfiEABtyRKtZblwrXcBrxLOtIY6jArsKzDwVY0SQaD5Fqtdimg
 MBND/KBmNeeq0UQgb29iJ2cXBIr+Rc+lRxiJrp7Vs/HtbzFytfQf7GQ78
 SKQG5SEzSrA2WmeRjiWMhtOacmUSbmeye0UavhPMjBobdbg32pnsSen1i
 uhltX7cI7usscyunxTHPqevMJLyRXpkdV3qwBRw7DNMjHKz+UJdY1adft
 ibKyDK3fv3wEkm1lVe11F2vBEh/OIDu0CHhIzoeBCERokKsaNxbZlWP6t
 QXFPvPziCFszSp0ZdaTlHDekx4vnoG9TEN9c1aPWNQJnxWekPRIldPVFS g==;
X-CSE-ConnectionGUID: jHGjt+UwTQCC8D9stLPmyQ==
X-CSE-MsgGUID: AN0DuLiAQ86xSLLQRipaDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6837016"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6837016"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:46 -0800
X-CSE-ConnectionGUID: 1eUKxZOURRyFoFxoLNE2TQ==
X-CSE-MsgGUID: aNBrQUR1Txmkaca8cczEVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10212368"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:46 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v2 2/4] drm/xe/eu_stall: Don't clear the buffer address when
 disabling EU stall
Date: Mon, 21 Dec 2026 00:19:36 -0800
Message-ID: <9f14ede855f5b8c4266df777d8b3b7a4490473d6.1797839857.git.harish.chegondi@intel.com>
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
---
v2: Address review feedback from Umesh and issues reported by Sashiko bot:
    https://sashiko.dev/#/patchset/cover.1797621892.git.harish.chegondi@intel.com?part=2
 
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
2.43.0

