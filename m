Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC874606A33A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CFtMufjV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70A0810E0D7;
	Wed, 23 Dec 2026 11:22:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64A0910F147
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024958; x=1829560958;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=qlrER5Ofdrokt0U4EkuqmQtg3T5QSUq82+VRzuv0L/A=;
 b=CFtMufjVRkGSojOFp9o2xNH3kthoXYkoro7GKowv0/fW6yW3VnTpTpBi
 7ncl9/vv5nnxIOzXgWTiSeiTm+BRaBAvBJX2R6B5wNjoE82cN5FTMHVP4
 97m6y132/wZshIzE3Xrzx9Xqiuvo37nKZQ71JgAZRCydclcv2lXeEQHph
 i8iKq6a3CNmqMv+PGzgqpF7Xv+IT7nKb6BuC6jAdu29bQlFC4UwxsW19L
 NGJ15O/X3ibTtOCw4xFOmS9iJ3vbHKnDaccFI2eLBRIUXWns8GxJH+UqQ
 ltD/p9tBDaMkNq5du1gOqQb76mUzGIQbLMV8qM47nzbewoutWpZA8ZaMf w==;
X-CSE-ConnectionGUID: JbgV24vYSyy0dKTyNJwntA==
X-CSE-MsgGUID: +vX8nFvfQ3mVVsNYux83gg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179124"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179124"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:27 -0800
X-CSE-ConnectionGUID: 5z1sABrGSbm2lBvhAAcm+g==
X-CSE-MsgGUID: Ythmi6R3R0KlqLJr5MgVdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215231"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:58 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 16/19] drm/xe/pf: Notify VFs about new bad pages in their
 LMEM
Date: Wed, 23 Dec 2026 16:49:14 +0530
Message-ID: <20261223111900.1055181-37-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
the immediate status the VF replies with. The master mutex is held while
sending, so the VF LMEM can't be reprovisioned meanwhile. Only VFs that
negotiated ABI 1.1 are notified; others pick the page up from
VF2PF_QUERY_BAD_PAGES on their next init. If the notification fails, for
example while the GuC is being reset, it is retried later.

A page is reported as pending until the VF knows about it. Pages returned
by VF2PF_QUERY_BAD_PAGES are considered retired and are not notified
again, since the VF retires them at init and reports only failures. This
also resets a stale status after the VF was reset or reloaded.

Also handle VF2PF_PAGE_OFFLINE_DONE, which requires the PF to dispatch
relay events coming from VFs. The VF sends it when a pending page is
finally retired or failed, and at init when a page obtained with
VF2PF_QUERY_BAD_PAGES can't be retired. The event shall be relayed by the
primary GuC of the tile, and a page is matched by the VF, that tile and
the VF PFN. Only a pending page can become retired, while any page can
fail.

The status reported by the VF is RAS telemetry only; the PF takes no
policy decision based on it, as the VF is not trusted.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   2 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 210 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |   3 +
 .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |   4 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c   |  36 +++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h   |   9 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   2 +
 drivers/gpu/drm/xe/xe_guc_relay.c             |   2 +
 8 files changed, 264 insertions(+), 4 deletions(-)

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
index f04e4fd798e3..6b6d953b03fa 100644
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
@@ -14,9 +17,28 @@
 #include "xe_gt_sriov_pf_config.h"
 #include "xe_gt_sriov_pf_helpers.h"
 #include "xe_gt_sriov_printk.h"
+#include "xe_guc_relay.h"
+#include "xe_pm.h"
 #include "xe_res_cursor.h"
+#include "xe_sriov_pf_service.h"
 #include "xe_ttm_vram_mgr.h"
 
+#define PF_BAD_PAGES_RETRY_DELAY	HZ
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
+
 static struct list_head *pf_bad_pages_list(struct xe_gt *gt, unsigned int vfid)
 {
 	return &gt->sriov.pf.vfs[vfid].bad_pages.list;
@@ -78,6 +100,8 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
 
 	new->vf_pfn = offset >> XE_PTE_SHIFT;
 	new->addr = addr;
+	/* not retired until the VF knows about it */
+	new->status = GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING;
 
 	if (pf_find_bad_page(gt, vfid, new->vf_pfn)) {
 		xe_gt_sriov_notice(gt, "VF%u bad page %#x reported again\n", vfid, new->vf_pfn);
@@ -125,10 +149,14 @@ int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
 	scoped_guard(mutex, xe_gt_sriov_pf_master_mutex(gt))
 		err = pf_add_bad_page(gt, bo, addr, new);
 
-	if (err)
+	if (err) {
 		kfree(new);
+		return err;
+	}
+
+	mod_delayed_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_pages, 0);
 
-	return err;
+	return 0;
 }
 
 static void pf_free_bad_pages(struct xe_gt *gt, unsigned int vfid)
@@ -180,6 +208,10 @@ void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid)
  * @pfns: placeholder for VF-relative PFNs (in 4K units), in ascending order
  * @remaining: placeholder for the number of pages above the last copied one
  *
+ * The VF retires the returned pages at init and reports only failures with
+ * VF2PF_PAGE_OFFLINE_DONE, so they are considered retired and the VF is not
+ * notified about them again.
+ *
  * This function can only be called on PF.
  *
  * Return: number of copied entries.
@@ -195,21 +227,178 @@ int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
 	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
 		if (page->vf_pfn < start)
 			continue;
-		if (count < limit)
+		if (count < limit) {
+			page->status = GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
+			page->notified = true;
 			pfns[count++] = page->vf_pfn;
-		else
+		} else {
 			left++;
+		}
 	}
 
 	*remaining = left;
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
+	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
+
+	/* VF is not running or doesn't support it, it will query us at init */
+	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), vfid, 1, 1))
+		return -ENOLINK;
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
+/* Return: true if the VF has to be notified again later. */
+static bool pf_notify_vf(struct xe_gt *gt, unsigned int vfid)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+	int ret;
+
+	/* held while sending, so the VF LMEM can't be reprovisioned meanwhile */
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
+		if (page->notified)
+			continue;
+
+		ret = pf_send_offline_page(gt, vfid, page->vf_pfn);
+		if (ret == -ENOLINK) {
+			/* the VF will query the page at its next init */
+			page->notified = true;
+			continue;
+		}
+		if (ret < 0) {
+			xe_gt_sriov_dbg(gt, "Failed to notify VF%u about bad page %#x (%pe)\n",
+					vfid, page->vf_pfn, ERR_PTR(ret));
+			return true;
+		}
+
+		page->notified = true;
+		page->status = ret;
+		xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
+				 vfid, page->vf_pfn, status_to_string(ret));
+	}
+
+	return false;
+}
+
+static void pf_bad_pages_notify_func(struct work_struct *w)
+{
+	struct xe_gt *gt = container_of(to_delayed_work(w), typeof(*gt),
+					sriov.pf.workers.bad_pages);
+	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
+	bool retry = false;
+
+	guard(xe_pm_runtime)(gt_to_xe(gt));
+
+	for (n = 1; n <= totalvfs; n++)
+		retry |= pf_notify_vf(gt, n);
+
+	/* e.g. the VF didn't reply in time or the GuC is being reset */
+	if (retry)
+		queue_delayed_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_pages,
+				   PF_BAD_PAGES_RETRY_DELAY);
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
+	if (unlikely(!xe_device_has_vram_page_offline(gt_to_xe(gt))))
+		return -EOPNOTSUPP;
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
+		return -EPROTO;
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
 	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
 
+	/* pf_fini_workers() is not registered yet if the probe fails early */
+	xe_gt_sriov_pf_bad_pages_stop(gt);
+
 	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
 
 	for (n = 1; n <= totalvfs; n++)
@@ -231,5 +420,18 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
 	for (n = 1; n <= totalvfs; n++)
 		INIT_LIST_HEAD(pf_bad_pages_list(gt, n));
 
+	INIT_DELAYED_WORK(&gt->sriov.pf.workers.bad_pages, pf_bad_pages_notify_func);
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
+	disable_delayed_work_sync(&gt->sriov.pf.workers.bad_pages);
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
index cdb5b6051de1..d113d76154f9 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
@@ -23,6 +23,10 @@ struct xe_gt_sriov_pf_bad_page {
 	u64 addr;
 	/** @vf_pfn: 4K page number within the VF's LMEM on this tile */
 	u32 vf_pfn;
+	/** @status: last known retirement status (see GUC_RELAY_OFFLINE_PAGE_STATUS) */
+	u32 status;
+	/** @notified: the VF was notified or will learn about the page at its init */
+	bool notified;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
index fa3a7019de6d..d8d78bffcb16 100644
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
@@ -449,6 +450,41 @@ int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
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
index a0b0e7f9a6ef..3f0bcc961c89 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
@@ -45,6 +45,8 @@ struct xe_gt_sriov_metadata {
 struct xe_gt_sriov_pf_workers {
 	/** @restart: worker that executes actions post GT reset */
 	struct work_struct restart;
+	/** @bad_pages: worker that notifies VFs about new bad pages in their LMEM */
+	struct delayed_work bad_pages;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
index fdfb5ad65559..c3af4128ad72 100644
--- a/drivers/gpu/drm/xe/xe_guc_relay.c
+++ b/drivers/gpu/drm/xe/xe_guc_relay.c
@@ -705,6 +705,8 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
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

