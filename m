Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EF7606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gug6Uadb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05A4F1132F7;
	Fri, 11 Dec 2026 10:14:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CBAC1132C0
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 10:14:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796984088; x=1828520088;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=z1qmPtcGY+as/4GKpL7LizT3JoK4ZsMNxea22X0GAJY=;
 b=gug6UadbXOMVFEIWCY74rlMXcsY4e6oR4KYBTo4UO3Qw7Lja4/1i2zzI
 fJmJ89wl01/fQcRbx6AMbaKbceg2vwrMYYsBt32d2cpCO/wjPSIkb8c8d
 vOWa76dWRb26Wqh19KiecYyIcQjzP/IaVdVCUG+ED3iZ+CVNpYMPTLnoM
 pAHBwh/9/Fc0+lsdstFI8rrLMhebIUzKQmrol0rOjy906br3XrsKgmyMG
 tw+8PHlopZgXIU0kk/QrZxerhnYeHOS/6JEsA0Lvy50GGfC37lK9UzRbV
 KZr690ka2KchikX91R2Fls7sqMqnP2hdKGQoNHpqE7SbeOU0Ngn6ctBfA A==;
X-CSE-ConnectionGUID: RstL016zT0emiAp+uTnKzA==
X-CSE-MsgGUID: J9oWsOmvRW6ZF8cdAA6eXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5951424"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5951424"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:14:48 -0800
X-CSE-ConnectionGUID: g2xbjHMmQEOJ/7zU0Rp/Lg==
X-CSE-MsgGUID: eT0SVW8STnWlITS4MtRE3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15948209"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:14:46 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: michal.winiarski@intel.com, piotr.piorkowski@intel.com,
 tejas.upadhyay@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 5/7] drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE
Date: Fri, 11 Dec 2026 11:12:36 +0100
Message-ID: <20261211101318.3556727-6-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101318.3556727-1-lukasz.laguna@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

So far the VF rejected all relay requests sent by the PF. Add a VF
service that processes them, and use it to handle PF2VF_OFFLINE_PAGE.

On PF2VF_OFFLINE_PAGE, reserve the reported page and reply with the
retirement status: RETIRED if the page was reserved, FAILED otherwise.

Reporting PENDING is not supported. The existing implementation doesn't
distinguish deferred reservations and treats such pages as retired.
Follow the same flow on the VF.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/Makefile                   |  1 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 58 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  4 ++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 +++++
 drivers/gpu/drm/xe/xe_guc_relay.c             |  7 ++-
 6 files changed, 139 insertions(+), 3 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h

diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index b669cdb4c976..a0533d1c4583 100644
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
index dfe925e44ca4..186e35d2c948 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
@@ -135,3 +135,61 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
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
+ * Reserve the bad page reported by the PF and reply with the page retirement
+ * status.
+ *
+ * This function is for VF use only.
+ *
+ * Return: length of the response message or a negative error code on failure.
+ */
+int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
+					     u32 *response, u32 resp_size)
+{
+	struct xe_device *xe = gt_to_xe(gt);
+	enum guc_relay_offline_page_status status;
+	u32 tile_id, pfn;
+	int err;
+
+	/* this action is available from ABI 1.1 */
+	if (!xe_gt_sriov_vf_is_negotiated(gt, 1, 1))
+		return -EACCES;
+
+	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
+		return -EMSGSIZE;
+	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
+		return -EPROTO;
+	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
+		return -EINVAL;
+
+	if (unlikely(FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, msg[0]) ||
+		     FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_MBZ, msg[1])))
+		return -EPFNOSUPPORT;
+
+	if (unlikely(!IS_DGFX(xe)))
+		return -EOPNOTSUPP;
+
+	tile_id = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_TILE, msg[1]);
+	pfn = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN, msg[2]);
+
+	if (unlikely(tile_id >= xe->info.tile_count))
+		return -EINVAL;
+
+	err = vf_reserve_bad_page(xe->tiles[tile_id].primary_gt, pfn);
+	status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
+		       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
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
index e528d95ba7fe..cb390088662d 100644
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
@@ -691,12 +692,12 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
 	type = FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
 	relay_assert(relay, guc_hxg_type_is_action(type));
 
-	if (IS_SRIOV_PF(relay_to_xe(relay))) {
-		if (type == GUC_HXG_TYPE_REQUEST)
+	if (type == GUC_HXG_TYPE_REQUEST) {
+		if (IS_SRIOV_PF(relay_to_xe(relay)))
 			ret = xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
 								     response, size);
 		else
-			ret = -EOPNOTSUPP;
+			ret = xe_gt_sriov_vf_service_process_request(gt, msg, len, response, size);
 	} else {
 		ret = -EOPNOTSUPP;
 	}
-- 
2.43.0

