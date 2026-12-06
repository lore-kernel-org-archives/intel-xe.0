Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8668A606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OteFgF++
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CD2510E8CD;
	Sun,  6 Dec 2026 10:27:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0416010E8CD
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796552830; x=1828088830;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Fei/X6zPOcJ5nv/DWH0sPWS9sBnQCH73eEsxw+XE3Ss=;
 b=OteFgF++8B2XK4P0NDIxSOt1fHee8HGA+tqaBp3GM1xf2u+7O004H60X
 w3iOke0/GMHgLQmzyCGs6btuiLJOGPkfN1yidZ0LLJhinv+wnWj8pIkjZ
 Ckndh6TLKHFHtqWKBEDgFzaBlnv9iMQyeaAWHJXZH54RUenc6G0kMqedA
 OMkXkkO1uNQX77PxqC04sUNUnU5GbpFNhOsHCq3t6JzIfXJGVI8D2LnoJ
 2Qr0ASQpKOf92MopnU6DxqVFcDzKPG22dq62TjgvpJ3GjjARhFZKSrPGF
 onNqWwmo9DVq9abx41Owr2BxkFe+18S1oR7+8HXKtppzNR85fu0zrbBL8 A==;
X-CSE-ConnectionGUID: G/BUHXa2Qsi1C8Hyd6+/bg==
X-CSE-MsgGUID: YVWZhv/xTGmm8x+Aam6WNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5483120"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5483120"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:09 -0800
X-CSE-ConnectionGUID: JTXVI8OETHugcLcbk7fUsA==
X-CSE-MsgGUID: oEscEQhpTb68kYwh4YanKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14665657"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:08 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 lukasz.laguna@intel.com, Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [RFC 6/6] drm/xe/pf: Notify VFs about new bad pages in their LMEM
Date: Sun,  6 Dec 2026 15:56:52 +0530
Message-ID: <20261206102648.274371-14-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261206102648.274371-8-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VF2PF_QUERY_BAD_PAGES only lets a VF learn about bad pages when it
initializes. A page that goes bad while the VF is running stays in use
by the VF until its next probe, reset or FLR.

Push newly recorded bad pages to the owning VF with PF2VF_OFFLINE_PAGE
from a worker, outside of the RAS path, and record the immediate status
the VF replies with. Only VFs that negotiated ABI 1.1 are notified;
others pick the page up from VF2PF_QUERY_BAD_PAGES on their next init.

Also handle VF2PF_PAGE_OFFLINE_DONE, sent by the VF once a page it had
reported as pending is finally retired or failed, which requires the PF
to dispatch relay events coming from VFs.

The status reported by the VF is used for telemetry only; the PF takes
no policy decision based on it, as the VF is not trusted.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   2 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 183 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |   3 +
 .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |   5 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c   |  36 ++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h   |   9 +
 drivers/gpu/drm/xe/xe_guc_relay.c             |   2 +
 7 files changed, 239 insertions(+), 1 deletion(-)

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
index df915fbb6d83..c0d225e54e20 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
@@ -14,8 +14,25 @@
 #include "xe_device.h"
 #include "xe_gt_sriov_pf_bad_pages.h"
 #include "xe_gt_sriov_printk.h"
+#include "xe_guc_relay.h"
+#include "xe_pm.h"
 #include "xe_res_cursor.h"
 #include "xe_sriov_pf_helpers.h"
+#include "xe_sriov_pf_service.h"
+
+static const char *status_to_string(u32 status)
+{
+	switch (status) {
+	case VFPF_PAGE_STATUS_RETIRED:
+		return "retired";
+	case VFPF_PAGE_STATUS_PENDING:
+		return "pending";
+	case VFPF_PAGE_STATUS_FAILED:
+		return "failed";
+	default:
+		return "<invalid>";
+	}
+}
 
 /* Lockless: @bo is a referenced BO, only its identity is compared. */
 static struct xe_gt *pf_lmem_owner(struct xe_device *xe, struct xe_bo *bo,
@@ -89,7 +106,7 @@ bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo)
  * @addr: bad page address, relative to the tile's VRAM region
  *
  * The PF never purges or reserves VF LMEM, it only records the page and
- * reports it to the owning VF, which retires the page on its own.
+ * relays it to the owning VF, which retires the page on its own.
  *
  * Return: 0 if the page was recorded for the first time, -EEXIST if the page
  * was already recorded (it's now permanently bad), or a negative error code.
@@ -136,10 +153,162 @@ int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo, u64 a
 	}
 
 	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);
+	queue_work(xe->sriov.wq, &bp->notify_worker);
 
 	return 0;
 }
 
+/* Return: page status reported by the VF or a negative error code on failure. */
+static int pf_send_offline_page(struct xe_gt *gt, u32 vfid, u32 vf_pfn)
+{
+	u32 request[PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN];
+	u32 response[PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN];
+	struct xe_device *xe = gt_to_xe(gt);
+	u32 status;
+	int ret;
+
+	/* VF is not running or doesn't support it, it will query us at init */
+	if (!xe_sriov_pf_service_is_negotiated(xe, vfid, 1, 1))
+		return -ENODEV;
+
+	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
+		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
+		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
+				GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE) |
+		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, 0);
+	request[1] = FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_TILE, gt_to_tile(gt)->id);
+	request[2] = FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN, vf_pfn);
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
+	if (status > VFPF_PAGE_STATUS_FAILED)
+		return -EPROTO;
+
+	return status;
+}
+
+static struct xe_gt_sriov_pf_bad_page *pf_next_to_notify(struct xe_gt_sriov_pf_bad_pages *bp)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+
+	guard(mutex)(&bp->lock);
+	list_for_each_entry(page, &bp->list, link) {
+		if (page->notified)
+			continue;
+		page->notified = true;
+		return page;
+	}
+
+	return NULL;
+}
+
+static void pf_bad_pages_notify_func(struct work_struct *w)
+{
+	struct xe_gt *gt = container_of(w, typeof(*gt), sriov.pf.bad_pages.notify_worker);
+	struct xe_gt_sriov_pf_bad_pages *bp = &gt->sriov.pf.bad_pages;
+	struct xe_gt_sriov_pf_bad_page *page;
+	int ret;
+
+	guard(xe_pm_runtime)(gt_to_xe(gt));
+
+	/* entries are never removed before the worker is disabled */
+	while ((page = pf_next_to_notify(bp))) {
+		ret = pf_send_offline_page(gt, page->vfid, page->vf_pfn);
+		if (ret < 0) {
+			xe_gt_sriov_dbg(gt, "VF%u not notified about bad page %#x (%pe)\n",
+					page->vfid, page->vf_pfn, ERR_PTR(ret));
+			continue;
+		}
+
+		scoped_guard(mutex, &bp->lock) {
+			if (page->status == VFPF_PAGE_STATUS_PENDING)
+				page->status = ret;
+		}
+
+		xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
+				 page->vfid, page->vf_pfn, status_to_string(ret));
+	}
+}
+
+static struct xe_gt_sriov_pf_bad_pages *pf_pick_tile_bad_pages(struct xe_gt *gt, u32 tile_id)
+{
+	struct xe_device *xe = gt_to_xe(gt);
+	struct xe_tile *tile;
+
+	if (tile_id >= xe->info.tile_count)
+		return NULL;
+
+	tile = &xe->tiles[tile_id];
+	if (!tile->primary_gt)
+		return NULL;
+
+	return &tile->primary_gt->sriov.pf.bad_pages;
+}
+
+/**
+ * xe_gt_sriov_pf_bad_pages_process_done() - Handle VF2PF_PAGE_OFFLINE_DONE.
+ * @gt: the &xe_gt that received the event
+ * @origin: VF number that sent the event
+ * @msg: event message
+ * @msg_len: length of the event message (in dwords)
+ *
+ * The reported status is used for telemetry only, as the VF is not trusted.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
+					  const u32 *msg, u32 msg_len)
+{
+	struct xe_gt_sriov_pf_bad_pages *bp;
+	struct xe_gt_sriov_pf_bad_page *page;
+	u32 status, tile_id, vf_pfn;
+
+	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), origin, 1, 1))
+		return -EACCES;
+
+	if (unlikely(msg_len != VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN))
+		return -EPROTO;
+	if (unlikely(FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_MBZ, msg[1])))
+		return -EPFNOSUPPORT;
+
+	status = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS, msg[0]);
+	tile_id = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_TILE, msg[1]);
+	vf_pfn = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_2_VF_PFN, msg[2]);
+
+	if (status != VFPF_PAGE_STATUS_RETIRED && status != VFPF_PAGE_STATUS_FAILED)
+		return -EINVAL;
+
+	bp = pf_pick_tile_bad_pages(gt, tile_id);
+	if (!bp)
+		return -EINVAL;
+
+	guard(mutex)(&bp->lock);
+	list_for_each_entry(page, &bp->list, link) {
+		if (page->vfid != origin || page->vf_pfn != vf_pfn)
+			continue;
+
+		/* only a pending page can become retired, any page can fail */
+		if (status == VFPF_PAGE_STATUS_RETIRED &&
+		    page->status != VFPF_PAGE_STATUS_PENDING)
+			return 0;
+
+		page->status = status;
+		xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
+				 origin, vf_pfn, status_to_string(status));
+		return 0;
+	}
+
+	xe_gt_sriov_dbg(gt, "VF%u reported unknown bad page %#x\n", origin, vf_pfn);
+	return 0;
+}
+
 /**
  * xe_gt_sriov_pf_bad_pages_query() - Get bad pages in the VF's LMEM.
  * @gt: the primary &xe_gt of the tile
@@ -210,6 +379,18 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
 		return err;
 
 	INIT_LIST_HEAD(&bp->list);
+	INIT_WORK(&bp->notify_worker, pf_bad_pages_notify_func);
 
 	return drmm_add_action_or_reset(&xe->drm, pf_bad_pages_fini, bp);
 }
+
+/**
+ * xe_gt_sriov_pf_bad_pages_stop() - Stop pushing bad pages to VFs.
+ * @gt: the &xe_gt
+ *
+ * This function can only be called on PF.
+ */
+void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt)
+{
+	disable_work_sync(&gt->sriov.pf.bad_pages.notify_worker);
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
index 28166553e981..4ceb913ed197 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
@@ -15,8 +15,11 @@ struct xe_gt;
 
 #ifdef CONFIG_PCI_IOV
 int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
+void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt);
 int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
 				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
+int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
+					  const u32 *msg, u32 msg_len);
 
 bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo);
 int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo, u64 addr);
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
index 466c46205ee9..788ecddd73df 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
@@ -9,6 +9,7 @@
 #include <linux/list.h>
 #include <linux/mutex.h>
 #include <linux/types.h>
+#include <linux/workqueue.h>
 
 /**
  * struct xe_gt_sriov_pf_bad_page - VF-owned bad page tracked by the PF.
@@ -29,6 +30,8 @@ struct xe_gt_sriov_pf_bad_page {
 	u32 status;
 	/** @permanent: page was reported again and is permanently offlined */
 	bool permanent;
+	/** @notified: runtime notification to the VF was already attempted */
+	bool notified;
 };
 
 /**
@@ -39,6 +42,8 @@ struct xe_gt_sriov_pf_bad_pages {
 	struct mutex lock;
 	/** @list: list of &xe_gt_sriov_pf_bad_page */
 	struct list_head list;
+	/** @notify_worker: pushes new bad pages to the owning VFs */
+	struct work_struct notify_worker;
 };
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
index 8df1aade44a4..595c6b7f4357 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
@@ -12,6 +12,7 @@
 
 #include "xe_assert.h"
 #include "xe_mmio.h"
+#include "xe_gt_sriov_pf_bad_pages.h"
 #include "xe_gt_sriov_printk.h"
 #include "xe_gt_sriov_pf_config.h"
 #include "xe_gt_sriov_pf_service.h"
@@ -452,6 +453,41 @@ int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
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
diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index e528d95ba7fe..41ea9dc630ac 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -695,6 +695,8 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
 		if (type == GUC_HXG_TYPE_REQUEST)
 			ret = xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
 								     response, size);
+		else if (type == GUC_HXG_TYPE_EVENT)
+			ret = xe_gt_sriov_pf_service_process_event(gt, origin, msg, len);
 		else
 			ret = -EOPNOTSUPP;
 	} else {
-- 
2.52.0

