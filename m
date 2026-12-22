Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BE5606A336
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QzLO0fgG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB27B10FBD2;
	Tue, 22 Dec 2026 18:02:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C76E810EFE8
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962534; x=1829498534;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=zrPDgbIvqDTjeNa15hCuJWpyRFhGtDheo0eY2tN8tuc=;
 b=QzLO0fgG4AgeFGJYRc0Tx1OaLYqdKBGkRPeV2NyJq51SiRjXkiVN5GOb
 BcQPtCw3bmJ03chs74msWl/YINMG/Lzdih/LMRnAhpx7VCWwDORvljy/F
 xjZilGSf8whSdcXwAEOp/prcJ0djnAZHBaTfOcZTp7W5ZZaJRxJlSYbwa
 Gp1lO/WGojnfeUBtnU0SiFqkJobQ+Fy687QOTb2zFq7ggkdrfUUx3hxZa
 Lra44Nwk80JnLRfoJ0ezYV3vW5YYmqkW5k6QXq0pe256mpQUMQM1KoCIJ
 sQKXza49f/5V3XP/pnIKx5lGq1Qi54Npuu2F/dRGSYZh4PJCGcrl6xtwp g==;
X-CSE-ConnectionGUID: mjhyn3GsSxGW7hpq40lngg==
X-CSE-MsgGUID: JD+jLAq9TSS6l3HjWgTZDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7011537"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7011537"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:02:14 -0800
X-CSE-ConnectionGUID: /FbjcdgvRMagD5DcpTVVug==
X-CSE-MsgGUID: NSd0SbjUTgyw96fT+gHMmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="18875195"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:02:11 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
Date: Tue, 22 Dec 2026 18:59:27 +0100
Message-ID: <20261222175933.888879-11-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175933.888879-1-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=yes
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

So far the VF rejected all relay requests sent by the PF. Add a VF
service that processes them, and use it to handle PF2VF_OFFLINE_PAGE.

On PF2VF_OFFLINE_PAGE with the RESERVE flag, reserve the reported page
and reply with the retirement status: RETIRED if the page was reserved,
FAILED otherwise.

Reporting PENDING is not supported. The page reservation helper returns
success both when the page is reserved immediately and when its
reservation is deferred, so the caller has no way to identify the
deferred case and the existing flow treats both as retired. Follow the
same approach on the VF.

On PF2VF_OFFLINE_PAGE with the RESTORE flag, release the page reserved
in the VRAM manager, or cancel its reservation if it's still pending.
Reply with RESTORED, also if the page was not reserved, FAILED
otherwise.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
v2: Clarify in the commit message why PENDING is not reported (Piotr)
    Add explicit IS_SRIOV_VF() check in relay_action_handler (Piotr)
v3: Handle restoring pages
    Reject requests sent to the non-primary GT (Piotr)
    Treat wrong PFN as a malformed requests (Piotr)
v4: Check for DGFX the GT type earlier (Piotr)
v5: Use xe_device_has_vram_page_offline() instead of IS_DGFX()
    Guard the VRAM manager access with drm_dev_enter()
---
 drivers/gpu/drm/xe/Makefile                   |  1 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 97 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  4 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 +++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 +++
 drivers/gpu/drm/xe/xe_guc_relay.c             |  7 +-
 6 files changed, 179 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h

diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index 01dcdb087609..8bac6f2a14a3 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
 xe-y += \
 	xe_gt_sriov_vf.o \
 	xe_gt_sriov_vf_bad_pages.o \
+	xe_gt_sriov_vf_service.o \
 	xe_guc_relay.o \
 	xe_memirq.o \
 	xe_sriov.o \
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
index 048ad71ed010..d7bd2b2a4145 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
@@ -5,6 +5,8 @@
 
 #include <linux/bitfield.h>
 
+#include <drm/drm_drv.h>
+
 #include "abi/guc_relay_actions_abi.h"
 
 #include "xe_assert.h"
@@ -50,6 +52,24 @@ static int vf_reserve_bad_page(struct xe_tile *tile, u32 pfn)
 	return err;
 }
 
+/* Return: 0 on success, also if the page was not reserved, or a negative error code. */
+static int vf_restore_bad_page(struct xe_tile *tile, u32 pfn)
+{
+	struct xe_vram_region *vram = tile->mem.vram;
+	u64 offset = (u64)pfn << XE_PTE_SHIFT;
+	int err;
+
+	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
+	xe_tile_sriov_dbg_verbose(tile, "Restoring bad page %#x\n", pfn);
+
+	err = xe_ttm_vram_restore_page(tile_to_xe(tile),
+				       vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE));
+	if (unlikely(err))
+		xe_tile_sriov_notice(tile, "Failed to restore bad page %#x (%pe)\n",
+				     pfn, ERR_PTR(err));
+	return err;
+}
+
 /* Return: 0 on success or a negative error code on failure. */
 static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
 {
@@ -149,3 +169,80 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
 		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
 				ERR_PTR(err));
 }
+
+/**
+ * xe_gt_sriov_vf_bad_pages_process_request() - Handle PF2VF_OFFLINE_PAGE.
+ * @gt: the &xe_gt that received the request
+ * @msg: the PF2VF_OFFLINE_PAGE request message
+ * @msg_len: length of the request message (in dwords)
+ * @response: placeholder for the response message
+ * @resp_size: length of the response message buffer (in dwords)
+ *
+ * Depending on the request flags, either reserve the bad page reported by the
+ * PF and reply with the page retirement status, or release the page and reply
+ * with the page restore status.
+ *
+ * This function is for VF use only.
+ *
+ * Return: length of the response message or a negative error code on failure.
+ */
+int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
+					     u32 *response, u32 resp_size)
+{
+	struct xe_device *xe = gt_to_xe(gt);
+	u32 status;
+	u32 flags;
+	u32 pfn;
+	int err;
+	int idx;
+
+	/* this action is available from ABI 1.1 */
+	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
+		return -EACCES;
+
+	if (unlikely(!xe_device_has_vram_page_offline(xe)))
+		return -EOPNOTSUPP;
+
+	if (unlikely(!xe_gt_is_main_type(gt)))
+		return -EPROTO;
+
+	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
+		return -EMSGSIZE;
+	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
+		return -EPROTO;
+	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
+		return -EINVAL;
+
+	flags = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, msg[0]);
+	if (unlikely(flags & ~(PF2VF_OFFLINE_PAGE_FLAG_RESERVE |
+			       PF2VF_OFFLINE_PAGE_FLAG_RESTORE)))
+		return -EPFNOSUPPORT;
+	if (unlikely(flags != PF2VF_OFFLINE_PAGE_FLAG_RESERVE &&
+		     flags != PF2VF_OFFLINE_PAGE_FLAG_RESTORE))
+		return -EPROTO;
+
+	pfn = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, msg[1]);
+	if (unlikely(!vf_is_valid_pfn(gt_to_tile(gt), pfn)))
+		return -ERANGE;
+
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
+
+	if (flags == PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
+		err = vf_reserve_bad_page(gt_to_tile(gt), pfn);
+		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
+			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
+	} else {
+		err = vf_restore_bad_page(gt_to_tile(gt), pfn);
+		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
+			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
+	}
+
+	drm_dev_exit(idx);
+
+	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
+		      FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_RESPONSE_SUCCESS) |
+		      FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
+
+	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
index c62ab3e880ad..b854970a1e54 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
@@ -6,8 +6,12 @@
 #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
 #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
 
+#include <linux/types.h>
+
 struct xe_gt;
 
 void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
+int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
+					     u32 *response, u32 resp_size);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
new file mode 100644
index 000000000000..3a10bf4e061f
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
@@ -0,0 +1,56 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <linux/bitfield.h>
+
+#include "abi/guc_relay_actions_abi.h"
+
+#include "xe_assert.h"
+#include "xe_device.h"
+#include "xe_gt_sriov_printk.h"
+#include "xe_gt_sriov_vf_bad_pages.h"
+#include "xe_gt_sriov_vf_service.h"
+#include "xe_sriov.h"
+
+/**
+ * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV request message from the PF.
+ * @gt: the &xe_gt that received the request
+ * @msg: request message
+ * @msg_len: length of the request message (in dwords)
+ * @response: placeholder for the response message
+ * @resp_size: length of the response message buffer (in dwords)
+ *
+ * This function processes `Relay Message`_ request from the PF.
+ *
+ * This function is for VF use only.
+ *
+ * Return: length of the response message or a negative error code on failure.
+ */
+int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
+					   u32 *response, u32 resp_size)
+{
+	u32 action, data __maybe_unused;
+	int ret;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
+	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) == GUC_HXG_TYPE_REQUEST);
+
+	action = FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
+	data = FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
+	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n", action, data);
+
+	switch (action) {
+	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
+		ret = xe_gt_sriov_vf_bad_pages_process_request(gt, msg, msg_len,
+							       response, resp_size);
+		break;
+	default:
+		ret = -EOPNOTSUPP;
+		break;
+	}
+
+	return ret;
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
new file mode 100644
index 000000000000..d2a0864c234e
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
+#define _XE_GT_SRIOV_VF_SERVICE_H_
+
+#include <linux/types.h>
+
+struct xe_gt;
+
+int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
+					   u32 *response, u32 resp_size);
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index 774e43c5b5f9..e5d8619ce364 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -20,6 +20,7 @@
 #include "xe_device_types.h"
 #include "xe_gt_sriov_printk.h"
 #include "xe_gt_sriov_pf_service.h"
+#include "xe_gt_sriov_vf_service.h"
 #include "xe_guc.h"
 #include "xe_guc_ct.h"
 #include "xe_guc_hxg_helpers.h"
@@ -696,10 +697,12 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
 	type = FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
 	relay_assert(relay, guc_hxg_type_is_action(type));
 
-	if (IS_SRIOV_PF(relay_to_xe(relay))) {
-		if (type == GUC_HXG_TYPE_REQUEST)
+	if (type == GUC_HXG_TYPE_REQUEST) {
+		if (IS_SRIOV_PF(relay_to_xe(relay)))
 			ret = xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
 								     response, size);
+		else if (IS_SRIOV_VF(relay_to_xe(relay)))
+			ret = xe_gt_sriov_vf_service_process_request(gt, msg, len, response, size);
 		else
 			ret = -EOPNOTSUPP;
 	} else {
-- 
2.43.0

