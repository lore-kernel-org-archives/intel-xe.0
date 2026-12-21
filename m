Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D6F606A335
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WP+G0JQ8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE1A210EDBD;
	Mon, 21 Dec 2026 08:20:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D0C110ED7D
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797841191; x=1829377191;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5aGYXMmT34Zf6/KOiqlTJcvqFB8HQUqYagWiTqzo8u8=;
 b=WP+G0JQ8SPwNj8dALY51cL0+P3laFi1xfdgLjbHYlUTSYc3jzuH8+sq7
 l9zEmJrblIFAOlFVp4juRP6+/GPMfqOx96GZ/iL/+B3mV9+CgPI74tV1o
 NNeFNrmPP8kjKET0ua+MEF/AN6GtXv8sWIG8/Gu0+3xA/fLFzWvfRCZ76
 TJ+AXSjBkVlGwJY9KLC9F1mFLL2sORRzqOuFPcl02yLLaQxN2M8EXHtDq
 AlmPMH5CN+IBfON3emxjIZYcWYZI1HfqKqtv4GZuicXre0IWWRsBetw4r
 IjecryXLrCBnuO0AQbLDI6MZBF8X49OmbJL9duXydVO6a8/HoNeUBTISX Q==;
X-CSE-ConnectionGUID: cT9xrQ+2T4+0wc/S7kpzaQ==
X-CSE-MsgGUID: +zIXqRwgSUGHQ9zJpjC8kQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6837015"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6837015"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:45 -0800
X-CSE-ConnectionGUID: DM2Nc42KTGydaTZ/3lUEAQ==
X-CSE-MsgGUID: 2nqnuG1FTDKp4F43bSoB4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10212365"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:46 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v2 1/4] drm/xe/mcr: Add a function for multicast
 Read-Modify-Write
Date: Mon, 21 Dec 2026 00:19:35 -0800
Message-ID: <e21647948df8e1b908c5eec8c0cf8cda6e90367b.1797839857.git.harish.chegondi@intel.com>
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

Add a function xe_gt_mcr_multicast_rmw() to support reading
from a non-terminated instance of an MCR register, update the
value and write the updated value to all instances of the
MCR register while MCR lock is held. This function should be
used to prevent race conditions in the driver when RMW
operations are performed on a register.

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_mcr.c | 42 ++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_mcr.h |  3 +++
 2 files changed, 45 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.c b/drivers/gpu/drm/xe/xe_gt_mcr.c
index 1949bf7d370a..2c40727f22d7 100644
--- a/drivers/gpu/drm/xe/xe_gt_mcr.c
+++ b/drivers/gpu/drm/xe/xe_gt_mcr.c
@@ -894,6 +894,48 @@ void xe_gt_mcr_multicast_write(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
 	mcr_unlock(gt);
 }
 
+/**
+ * xe_gt_mcr_multicast_rmw - Update all instances of an MCR register via
+ *			     read-modify-write and return the old value.
+ * @gt: GT structure
+ * @reg_mcr: register to modify
+ * @clr: mask of bits to clear
+ * @set: mask of bits to set
+ *
+ * This function reads a single non-terminated instance of an MCR register,
+ * updates the value based on the @set and @clr masks, and multicast writes
+ * the updated value to all instances of the MCR register.
+ * This function should be used only for those registers for which all the
+ * instances have the same value. This function assumes the caller is already
+ * holding any necessary forcewake domains.
+ *
+ * Returns the old value read from an MCR register.
+ */
+u32 xe_gt_mcr_multicast_rmw(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
+			    u32 clr, u32 set)
+{
+	const struct xe_reg reg = to_xe_reg(reg_mcr);
+	u32 old_val, new_val;
+	u8 group, instance;
+	bool steer;
+
+	xe_gt_assert(gt, !IS_SRIOV_VF(gt_to_xe(gt)));
+
+	steer = xe_gt_mcr_get_nonterminated_steering(gt, reg_mcr,
+						     &group, &instance);
+	mcr_lock(gt);
+	if (steer)
+		old_val = rw_with_mcr_steering(gt, reg_mcr, MCR_OP_READ,
+					       group, instance, 0);
+	else
+		old_val = xe_mmio_read32(&gt->mmio, reg);
+	new_val = (old_val & ~clr) | set;
+	xe_mmio_write32(&gt->mmio, reg, new_val);
+	mcr_unlock(gt);
+
+	return old_val;
+}
+
 void xe_gt_mcr_steering_dump(struct xe_gt *gt, struct drm_printer *p)
 {
 	for (int i = 0; i < NUM_STEERING_TYPES; i++) {
diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.h b/drivers/gpu/drm/xe/xe_gt_mcr.h
index 75374662f10d..2c44d31fdac5 100644
--- a/drivers/gpu/drm/xe/xe_gt_mcr.h
+++ b/drivers/gpu/drm/xe/xe_gt_mcr.h
@@ -26,6 +26,9 @@ void xe_gt_mcr_unicast_write(struct xe_gt *gt, struct xe_reg_mcr mcr_reg,
 void xe_gt_mcr_multicast_write(struct xe_gt *gt, struct xe_reg_mcr mcr_reg,
 			       u32 value);
 
+u32 xe_gt_mcr_multicast_rmw(struct xe_gt *gt, struct xe_reg_mcr reg_mcr,
+			    u32 clr, u32 set);
+
 bool xe_gt_mcr_check_reg(struct xe_gt *gt, struct xe_reg reg);
 bool xe_gt_mcr_get_nonterminated_steering(struct xe_gt *gt,
 					  struct xe_reg_mcr reg_mcr,
-- 
2.43.0

