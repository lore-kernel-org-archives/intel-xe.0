Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3019606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T5NpJCMQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA85A10ED79;
	Mon, 21 Dec 2026 08:20:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E89D10EDBB
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797841196; x=1829377196;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=7eFG7itCJlE4Fps6SI/GDGWcPO1ljG1NRV9f+LdQhEI=;
 b=T5NpJCMQYfWmg+B3FkY21CbLCIwjL01p5yClQmZOlrYkXDLuFO6AgdoX
 fLk1ZW4jGRR8tPoM9hnSdDQpNQN24YCC2r2JOUKzickGftU2eOL1hVu7d
 SfdmXVNtEaK39m3oS32ala1EM4D6oaNTQW0xYuNU+1z9Bv8v4ome/7t0a
 bqfOlJUtzCnjUpOzOaAruEwdecquGrJkUOTPcLzbNIbFQVGxXxSzKCamD
 UEMKBZulrIBHaJ87isrYmQaCku3H99dV2+iswtzEiaSgYYZMfIaRseeXT
 1oCWU9xokW6bCL2pV/eJvph/9QwdEM7BF1skvZ9Cvs3UpRaO1LsdJ39oi w==;
X-CSE-ConnectionGUID: C/6nbhHTSwWvzfltP7MCuA==
X-CSE-MsgGUID: Z8V0OrPzSEC99CqwSa3BUg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6837017"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6837017"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:46 -0800
X-CSE-ConnectionGUID: QNE/P3hzQ+iBDa5ZHjkZAg==
X-CSE-MsgGUID: rYw1faNkSzCWvtUDSMRalQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10212371"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:46 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v2 3/4] drm/xe/eustall: Apply and revert WA 22016596838 in
 open and close
Date: Mon, 21 Dec 2026 00:19:37 -0800
Message-ID: <c173c6bd04b02af02d613d7b6554dac4fc13ae53.1797839857.git.harish.chegondi@intel.com>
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

Apply WA 22016596838 in open() instead of enable() and revert the WA
in close() instead of disable(). Since PM runtime and forcewake
reference are acquired in open(), workarounds can be applied in open().
Similarly, revert the WA in close() before PM runtime and forcewake
reference are released.

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
Fixes: e67a35bc953a ("drm/xe/eustall: Add workaround 22016596838 which applies to PVC.")
---
v2: Split changes for WA 22016596838 into a separate patch and added
    Fixes tag.

 drivers/gpu/drm/xe/xe_eu_stall.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
index b687d0168e96..59040a365568 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -704,10 +704,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
 			return ret;
 		}
 	}
-	if (XE_GT_WA(gt, 22016596838))
-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
-					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
-
 	for_each_dss_steering(xecore, gt, group, instance) {
 		write_ptr_reg = xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, group, instance);
 		/* Clear any drop bits set and not cleared in the previous session. */
@@ -810,6 +806,9 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
 		ret = -ETIMEDOUT;
 		goto err_fw;
 	}
+	if (XE_GT_WA(gt, 22016596838))
+		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
+					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
 	return 0;
 err_fw:
 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
@@ -879,9 +878,6 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 
 	cancel_delayed_work_sync(&stream->buf_poll_work);
 
-	if (XE_GT_WA(gt, 22016596838))
-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
-					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
 	if (XE_GT_WA(gt, 14027054324)) {
 		/* Request the firmware to revert the workaround and wait for an ACK */
 		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_DISABLE);
@@ -900,6 +896,9 @@ static void xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
 
 	xe_eu_stall_disable_locked(stream);
 	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
+	if (XE_GT_WA(gt, 22016596838))
+		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
+					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
 
 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
 	xe_pm_runtime_put(gt_to_xe(gt));
-- 
2.43.0

