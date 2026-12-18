Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D4F606A336
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ORph6OQu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BA34113A33;
	Fri, 18 Dec 2026 19:29:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 54AFF113945
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797622180; x=1829158180;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5aGYXMmT34Zf6/KOiqlTJcvqFB8HQUqYagWiTqzo8u8=;
 b=ORph6OQu2w0DDXbfNTZgDtnRk+puwwUDlGHrCj6bB3Bgvk4cGGg/0Qsd
 sjKhOV0Og4r33YvZRGmfsPnF3jZ7Ks5p6clz5apw1doFAnYze2q1uzjhs
 vaymWjX5/G9X5SYOnEpmQ2x5aql/nUoYaUyeYWORSsNFOvfjAHkzFgqW5
 e/xaWIvNBTEf/liovjrOqak3yHOuPivA9bd3L2ccUJCi6zP9q3BKuFe0g
 zwv2qfHHKPdxil420bhG/YZfa3TxUSuVXt/7lsIxXjb8aLz87pDHL4SSQ
 HpLpRi50yGoKJnIUwZzUj3lMDKkXSd44/YPeoWCyBUQz+W+JnOU6PkQ0h g==;
X-CSE-ConnectionGUID: Q9AJ+4ClShqA1qWkpQlJ3g==
X-CSE-MsgGUID: UvxET9w9QHS0tZWTMR71wA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6807305"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6807305"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
X-CSE-ConnectionGUID: g9QDnKMPQbqLwcV6Cnfd9w==
X-CSE-MsgGUID: uoiu3+GkSm+WbYRTQcWThA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="17989545"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH 1/5] drm/xe/mcr: Add a function for multicast Read-Modify-Write
Date: Fri, 18 Dec 2026 11:29:24 -0800
Message-ID: <f26d2920eaa52dd61ad2271f589de91512cde0fd.1797621892.git.harish.chegondi@intel.com>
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

