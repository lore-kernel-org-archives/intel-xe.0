Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32549606A332
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SXSiSxAQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DBE1510F4C7;
	Mon, 21 Dec 2026 10:00:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6088B10E352
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797847230; x=1829383230;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=42tLhF5gThABpITvfn6AeWlJ5vQDLHrHf26EqMin/fY=;
 b=SXSiSxAQnetO3rhCsKHDik4kJQOogM+I9pWLwXT4nEQ6Kz13tPj6dFLm
 I8nGOHBJHb/f/0fZYLswOWqVtL0in3dbeGa6u0JeXgVluaL34CMEQaqr2
 +FHJKB1DaDk/z5yt9jt2JlF0cynG1y9QazfklHr2TIkm0tTJe65sNt5AG
 bQhKqOm3hRZGQQ11TB7mtv70W2EpjTfjFTwFK2UNEVcVUV18W/Pc25BJb
 cqVe+5Ah+0IRbdzXJE/X8Y2XQa2qg84G9aF6QM0K5MuICDd/LPCaIQT5A
 Y2f3jbdX/A6EEQuHJjHCrS6J28h8JH9UoA6lnIAl9BjlpIATC5bJFaUie Q==;
X-CSE-ConnectionGUID: ZnU8w8bfToCKmCK65YaNDQ==
X-CSE-MsgGUID: VL/TmjHpQWKQgBazpu30dg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6932298"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6932298"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:30 -0800
X-CSE-ConnectionGUID: ceWfL6pZR36Gl/KfWkTfoA==
X-CSE-MsgGUID: VFDYtzi8QCepbYVflgJvRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18595072"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:28 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH 3/6] drm/xe/pf: Notify VFs about new bad pages in their LMEM
Date: Mon, 21 Dec 2026 15:30:08 +0530
Message-ID: <20261221100005.980988-11-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261221100005.980988-8-tejas.upadhyay@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VF2PF_QUERY_BAD_PAGES only lets a VF learn about bad pages when it
initializes. A page that goes bad while the VF is running stays in use
by the VF until its next probe, reset or FLR.

Push newly recorded bad pages to the owning VF with PF2VF_OFFLINE_PAGE
and the RESERVE flag, from a worker outside of the RAS path, and record
the immediate status the VF replies with. Only VFs that negotiated ABI
1.1 are notified; others pick the page up from VF2PF_QUERY_BAD_PAGES on
their next init. If the notification fails, it is retried on the next
new bad page.

Also handle VF2PF_PAGE_OFFLINE_DONE, which requires the PF to dispatch
relay events coming from VFs. The VF sends it when a pending page is
finally retired or failed, and at init when a page obtained with
VF2PF_QUERY_BAD_PAGES can't be retired. The event shall be relayed by the
primary GuC of the tile, and a page is matched by the VF, that tile and
the VF PFN. Only a pending page can become retired, while any page can
fail; pages are considered retired unless the VF reports otherwise.

The status reported by the VF is RAS telemetry only; the PF takes no
policy decision based on it, as the VF is not trusted.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   2 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 200 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |   3 +
 .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |   4 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c   |  36 ++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h   |   9 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   2 +
 drivers/gpu/drm/xe/xe_guc_relay.c             |   2 +
 8 files changed, 256 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
index 4652cb51d8df..ba5b00cb2176 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
@@ -63,6 +63,8 @@ static void pf_fini_workers(struct xe_gt *gt)
 		/* release an rpm reference taken on the worker's behalf */
 		xe_pm_runtime_put(gt_to_xe(gt));
 	}
+
+	xe_gt_sriov_pf_bad_pages_stop(gt);
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
index 1fc0212ab803..3ba129532be2 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
@@ -3,10 +3,13 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include <linux/bitfield.h>
 #include <linux/slab.h>
 
 #include <drm/drm_managed.h>
 
+#include "abi/guc_relay_actions_abi.h"
+
 #include "xe_bo.h"
 #include "xe_device.h"
 #include "xe_gt.h"
@@ -14,7 +17,24 @@
 #include "xe_gt_sriov_pf_config.h"
 #include "xe_gt_sriov_pf_helpers.h"
 #include "xe_gt_sriov_printk.h"
+#include "xe_guc_relay.h"
+#include "xe_pm.h"
 #include "xe_res_cursor.h"
+#include "xe_sriov_pf_service.h"
+
+static const char *status_to_string(u32 status)
+{
+	switch (status) {
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED:
+		return "retired";
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING:
+		return "pending";
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED:
+		return "failed";
+	default:
+		return "<invalid>";
+	}
+}
 
 static struct list_head *pf_bad_pages_list(struct xe_gt *gt, unsigned int vfid)
 {
@@ -82,6 +102,7 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
 	}
 
 	list_add_tail(&new->link, pf_bad_pages_list(gt, vfid));
+	new->status = GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
 	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);
 
 	return 0;
@@ -117,10 +138,14 @@ int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
 	scoped_guard(mutex, xe_gt_sriov_pf_master_mutex(gt))
 		err = pf_add_bad_page(gt, bo, addr, new);
 
-	if (err)
+	if (err) {
 		kfree(new);
+		return err;
+	}
 
-	return err;
+	queue_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_pages);
+
+	return 0;
 }
 
 /**
@@ -181,6 +206,164 @@ int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
 	return count;
 }
 
+/* Return: page status reported by the VF or a negative error code on failure. */
+static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn)
+{
+	u32 request[PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN];
+	u32 response[PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN];
+	u32 status;
+	int ret;
+
+	/* VF is not running or doesn't support it, it will query us at init */
+	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), vfid, 1, 1))
+		return -ENODEV;
+
+	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
+		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
+		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
+				GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE) |
+		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS,
+				PF2VF_OFFLINE_PAGE_FLAG_RESERVE);
+	request[1] = FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, vf_pfn);
+
+	ret = xe_guc_relay_send_to_vf(&gt->uc.guc.relay, vfid,
+				      request, ARRAY_SIZE(request),
+				      response, ARRAY_SIZE(response));
+	if (ret < 0)
+		return ret;
+	if (ret != PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN)
+		return -EPROTO;
+
+	status = FIELD_GET(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, response[0]);
+	if (status > GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED)
+		return -EPROTO;
+
+	return status;
+}
+
+static bool pf_next_to_notify(struct xe_gt *gt, unsigned int vfid, u32 *vf_pfn)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
+		if (!page->notified) {
+			*vf_pfn = page->vf_pfn;
+			return true;
+		}
+	}
+
+	return false;
+}
+
+static void pf_mark_notified(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn, int status)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	/* the VF LMEM might have been released in the meantime */
+	page = pf_find_bad_page(gt, vfid, vf_pfn);
+	if (!page)
+		return;
+
+	page->notified = true;
+	if (status >= 0)
+		page->status = status;
+}
+
+static void pf_notify_vf(struct xe_gt *gt, unsigned int vfid)
+{
+	u32 vf_pfn;
+	int ret;
+
+	while (pf_next_to_notify(gt, vfid, &vf_pfn)) {
+		ret = pf_send_offline_page(gt, vfid, vf_pfn);
+		if (ret < 0 && ret != -ENODEV) {
+			/* retried on the next bad page, or queried by the VF at its next init */
+			xe_gt_sriov_dbg(gt, "Failed to notify VF%u about bad page %#x (%pe)\n",
+					vfid, vf_pfn, ERR_PTR(ret));
+			return;
+		}
+
+		pf_mark_notified(gt, vfid, vf_pfn, ret);
+		if (ret >= 0)
+			xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
+					 vfid, vf_pfn, status_to_string(ret));
+	}
+}
+
+static void pf_bad_pages_notify_func(struct work_struct *w)
+{
+	struct xe_gt *gt = container_of(w, typeof(*gt), sriov.pf.workers.bad_pages);
+	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
+
+	guard(xe_pm_runtime)(gt_to_xe(gt));
+
+	for (n = 1; n <= totalvfs; n++)
+		pf_notify_vf(gt, n);
+}
+
+/**
+ * xe_gt_sriov_pf_bad_pages_process_done() - Handle VF2PF_PAGE_OFFLINE_DONE.
+ * @gt: the &xe_gt that received the event
+ * @origin: VF number that sent the event
+ * @msg: event message
+ * @msg_len: length of the event message (in dwords)
+ *
+ * The event shall be relayed by the primary GuC of the tile. Only a pending
+ * page can become retired, while any page can fail. The reported status is
+ * used for telemetry only, as the VF is not trusted.
+ *
+ * This function can only be called on PF.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
+					  const u32 *msg, u32 msg_len)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+	u32 status, vf_pfn;
+
+	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), origin, 1, 1))
+		return -EACCES;
+
+	if (unlikely(!xe_gt_is_main_type(gt)))
+		return -EPROTO;
+
+	if (unlikely(msg_len > VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN))
+		return -EMSGSIZE;
+	if (unlikely(msg_len < VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN))
+		return -EPROTO;
+
+	status = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS, msg[0]);
+	vf_pfn = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN, msg[1]);
+
+	if (status != GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED &&
+	    status != GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED)
+		return -EINVAL;
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	page = pf_find_bad_page(gt, origin, vf_pfn);
+	if (!page) {
+		xe_gt_sriov_dbg(gt, "VF%u reported unknown bad page %#x\n",
+				origin, vf_pfn);
+		return 0;
+	}
+
+	if (status == GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED &&
+	    page->status != GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING)
+		return 0;
+
+	page->status = status;
+	xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
+			 origin, vf_pfn, status_to_string(status));
+
+	return 0;
+}
+
 static void pf_bad_pages_fini(struct drm_device *drm, void *arg)
 {
 	struct xe_gt *gt = arg;
@@ -207,5 +390,18 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
 	for (n = 1; n <= totalvfs; n++)
 		INIT_LIST_HEAD(pf_bad_pages_list(gt, n));
 
+	INIT_WORK(&gt->sriov.pf.workers.bad_pages, pf_bad_pages_notify_func);
+
 	return drmm_add_action_or_reset(&gt_to_xe(gt)->drm, pf_bad_pages_fini, gt);
 }
+
+/**
+ * xe_gt_sriov_pf_bad_pages_stop() - Stop notifying VFs about new bad pages.
+ * @gt: the &xe_gt
+ *
+ * This function can only be called on PF.
+ */
+void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt)
+{
+	disable_work_sync(&gt->sriov.pf.workers.bad_pages);
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
index 56cfe6c8194a..b811d2feb40b 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
@@ -14,10 +14,13 @@ struct xe_gt;
 
 #ifdef CONFIG_PCI_IOV
 int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
+void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt);
 int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr);
 void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid);
 int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
 				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
+int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
+					  const u32 *msg, u32 msg_len);
 #else
 static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
 {
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
index e799e0e99ef3..10cb4ce5aa39 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
@@ -20,6 +20,10 @@ struct xe_gt_sriov_pf_bad_page {
 	struct list_head link;
 	/** @vf_pfn: 4K page number within the VF's LMEM on this tile */
 	u32 vf_pfn;
+	/** @status: last status reported by the VF (see GUC_RELAY_OFFLINE_PAGE_STATUS) */
+	u32 status;
+	/** @notified: the VF was notified or will learn about the page at its init */
+	bool notified;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
index f9e9ffd3e7b5..efb25cd0fa4d 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
@@ -13,6 +13,7 @@
 #include "xe_assert.h"
 #include "xe_gt.h"
 #include "xe_mmio.h"
+#include "xe_gt_sriov_pf_bad_pages.h"
 #include "xe_gt_sriov_printk.h"
 #include "xe_gt_sriov_pf_config.h"
 #include "xe_gt_sriov_pf_service.h"
@@ -450,6 +451,41 @@ int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
 	return ret;
 }
 
+/**
+ * xe_gt_sriov_pf_service_process_event - Service GT level SR-IOV event message from the VF.
+ * @gt: the &xe_gt that provides the service
+ * @origin: VF number that sent the event
+ * @msg: event message
+ * @msg_len: length of the event message (in dwords)
+ *
+ * This function processes `Relay Message`_ event from the VF.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_service_process_event(struct xe_gt *gt, u32 origin,
+					 const u32 *msg, u32 msg_len)
+{
+	u32 action;
+	int ret;
+
+	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
+	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) == GUC_HXG_TYPE_EVENT);
+
+	action = FIELD_GET(GUC_HXG_EVENT_MSG_0_ACTION, msg[0]);
+	xe_gt_sriov_dbg_verbose(gt, "service event %#x from VF%u\n", action, origin);
+
+	switch (action) {
+	case GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE:
+		ret = xe_gt_sriov_pf_bad_pages_process_done(gt, origin, msg, msg_len);
+		break;
+	default:
+		ret = -EOPNOTSUPP;
+		break;
+	}
+
+	return ret;
+}
+
 /**
  * xe_gt_sriov_pf_service_print_runtime - Print PF runtime data shared with VFs.
  * @gt: the &xe_gt
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h
index 10b02c9b651c..394dc42075b6 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h
@@ -21,6 +21,8 @@ int xe_gt_sriov_pf_service_print_runtime(struct xe_gt *gt, struct drm_printer *p
 int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
 					   const u32 *msg, u32 msg_len,
 					   u32 *response, u32 resp_size);
+int xe_gt_sriov_pf_service_process_event(struct xe_gt *gt, u32 origin,
+					 const u32 *msg, u32 msg_len);
 #else
 static inline int
 xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
@@ -29,6 +31,13 @@ xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
 {
 	return -EPROTO;
 }
+
+static inline int
+xe_gt_sriov_pf_service_process_event(struct xe_gt *gt, u32 origin,
+				     const u32 *msg, u32 msg_len)
+{
+	return -EPROTO;
+}
 #endif
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
index a0b0e7f9a6ef..49fcad439ff2 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
@@ -45,6 +45,8 @@ struct xe_gt_sriov_metadata {
 struct xe_gt_sriov_pf_workers {
 	/** @restart: worker that executes actions post GT reset */
 	struct work_struct restart;
+	/** @bad_pages: worker that notifies VFs about new bad pages in their LMEM */
+	struct work_struct bad_pages;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index d09c110356c4..cf7ea72f7797 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -707,6 +707,8 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
 			ret = xe_gt_sriov_vf_service_process_request(gt, msg, len, response, size);
 		else
 			ret = -EOPNOTSUPP;
+	} else if (type == GUC_HXG_TYPE_EVENT && IS_SRIOV_PF(relay_to_xe(relay))) {
+		ret = xe_gt_sriov_pf_service_process_event(gt, origin, msg, len);
 	} else {
 		ret = -EOPNOTSUPP;
 	}
-- 
2.52.0

