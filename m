Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59975606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 07:14:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E1PPnuJ7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20D0F10FFAF;
	Wed,  9 Dec 2026 07:14:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9A2110FF99
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 07:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796800487; x=1828336487;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=pr0+6bAPiBPWUooKtzFPZbZawVXdIzuT1Vzhz8OQIIs=;
 b=E1PPnuJ7ydAY2+7k2hTPmASk4dw4UUZUqKZ8ZkPJhUe+y4DjGc7FE7bP
 9MqINC9B6jVfM880p0FTCF7skhZWIjvcc9eNqMFwpLObyEvP3kbnK26zr
 70sGH7MIcuL9sBJ50VD12pUDPWtxmRh2NCIiHmoSqrNypCOzdMBPBvxko
 mCd9Jqt8CO9uVTvDxUphP2onVeeBQf0VTq20xhXw4co9es/BkP4mjmIw6
 rkTLNK43iQ7/MsW7zYDwsZ/swCWvoWNT5dJfbGFY4Xx5m11kuBcRxFCoJ
 ObXZtbk+gNcu8dLJoZkmMkW6R1UqvZ0+vbrKqUsoXvVfsqv1gSkII0CGS g==;
X-CSE-ConnectionGUID: oS0CSjFTT2SpI9U1P/tGpw==
X-CSE-MsgGUID: rZyG8GxpQMKhDv+QcUdchg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5805345"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5805345"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:14:47 -0800
X-CSE-ConnectionGUID: ztHX9ax0ReGXzjUm5oZ8qA==
X-CSE-MsgGUID: izEgKHcbSYeNrxA5nECGXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14987132"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:14:46 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: balasubramani.vivekanandan@intel.com, gustavo.sousa@intel.com,
 matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v3 1/3] drm/xe/mcr: Add a function for multicast
 Read-Modify-Write
Date: Tue,  8 Dec 2026 23:14:33 -0800
Message-ID: <4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a function xe_gt_mcr_multicast_rmw() to support reading
from a non-terminated instance of an MCR register, update the
value and write the updated value to all instances of the
MCR register while MCR lock is held. This function should be
used to prevent race conditions in the driver when RMW
operations are performed on a register.

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_mcr.c | 37 ++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_mcr.h |  3 +++
 2 files changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.c b/drivers/gpu/drm/xe/xe_gt_mcr.c
index 1949bf7d370a..ff2586922656 100644
--- a/drivers/gpu/drm/xe/xe_gt_mcr.c
+++ b/drivers/gpu/drm/xe/xe_gt_mcr.c
@@ -894,6 +894,43 @@ void xe_gt_mcr_multicast_write(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
 	mcr_unlock(gt);
 }
 
+/**
+ * xe_gt_mcr_multicast_rmw - read a non-terminated instance of an MCR register,
+ *			     update the value based on the @set and @clr masks,
+ *			     and write the updated value to all instances of
+ *			     the MCR register.
+ * @gt: GT structure
+ * @reg_mcr: register to modify
+ * @clr: mask of bits to clear
+ * @set: mask of bits to set
+ *
+ * This function should be used only for those registers for which all the
+ * instances have the same value. This function assumes the caller is already
+ * holding any necessary forcewake domains.
+ */
+void xe_gt_mcr_multicast_rmw(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
+			     u32 clr, u32 set)
+{
+	const struct xe_reg reg = to_xe_reg(reg_mcr);
+	u8 group, instance;
+	bool steer;
+	u32 val;
+
+	xe_gt_assert(gt, !IS_SRIOV_VF(gt_to_xe(gt)));
+
+	steer = xe_gt_mcr_get_nonterminated_steering(gt, reg_mcr,
+						     &group, &instance);
+	mcr_lock(gt);
+	if (steer)
+		val = rw_with_mcr_steering(gt, reg_mcr, MCR_OP_READ,
+					   group, instance, 0);
+	else
+		val = xe_mmio_read32(&gt->mmio, reg);
+	val = (val & ~clr) | set;
+	xe_mmio_write32(&gt->mmio, reg, val);
+	mcr_unlock(gt);
+}
+
 void xe_gt_mcr_steering_dump(struct xe_gt *gt, struct drm_printer *p)
 {
 	for (int i = 0; i < NUM_STEERING_TYPES; i++) {
diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.h b/drivers/gpu/drm/xe/xe_gt_mcr.h
index 75374662f10d..a8eaa8748b87 100644
--- a/drivers/gpu/drm/xe/xe_gt_mcr.h
+++ b/drivers/gpu/drm/xe/xe_gt_mcr.h
@@ -26,6 +26,9 @@ void xe_gt_mcr_unicast_write(struct xe_gt *gt, struct xe_reg_mcr mcr_reg,
 void xe_gt_mcr_multicast_write(struct xe_gt *gt, struct xe_reg_mcr mcr_reg,
 			       u32 value);
 
+void xe_gt_mcr_multicast_rmw(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
+			     u32 clr, u32 set);
+
 bool xe_gt_mcr_check_reg(struct xe_gt *gt, struct xe_reg reg);
 bool xe_gt_mcr_get_nonterminated_steering(struct xe_gt *gt,
 					  struct xe_reg_mcr reg_mcr,
-- 
2.43.0

