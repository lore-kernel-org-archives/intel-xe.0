Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F34E606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZxQSHkLI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2360B10F1A6;
	Wed, 23 Dec 2026 11:23:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A6B710F1A6
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024979; x=1829560979;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Bu3tQc0xsRAY6oznozz52TetdGgoe2K8zfFpRbz56go=;
 b=ZxQSHkLIn7WjXTKgfMMwKQh6QDVVJbwHf6r80r3H0nUnegxsoOmaHGkF
 0wRmLLQZKl1aqt+4rd/uY/cuyKb/seFfETFpXmPujBNQWfrBwp69arxDE
 JawxziR5PqCTG49P4utNEnjEpoLJCcXKeOtMZXC40MOzKPuAExPpczicB
 U1mehEI+LKXHkocjdIQZkiyvqfDivsTIZ8p6UaHIrYKsJV754PpFuCNuM
 z4DoWfDnFmiJgZDVmrWG2mh+rQ2zMJczrDZrW0iA0nc0AGaFWsMuBEqxQ
 Vf9NfkjIuGNQnLOt901zQwkdMnu2bS19AHZtt22mv64dwHuM07iWZlnQ/ Q==;
X-CSE-ConnectionGUID: ODhxqjIzTqijxtsIbOqbfQ==
X-CSE-MsgGUID: cYSOr0UKSSeboBTnXxPdIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179150"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179150"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:28 -0800
X-CSE-ConnectionGUID: YYNe9DuvQGy3TMr2jLvJGw==
X-CSE-MsgGUID: +4D1WIo8RHyvijPZMvPdjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215243"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:20:02 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 18/19] drm/xe/pf: Restore decayed soft-offlined pages in VF
 LMEM
Date: Wed, 23 Dec 2026 16:49:16 +0530
Message-ID: <20261223111900.1055181-39-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PF-owned soft-offlined pages are reinstated once they are not reported
again within the bad page decay interval, but VF-owned bad pages stay
retired in the VF forever.

Apply the same policy to the bad pages tracked for VFs. Record when a
page was reported, mark a page reported again, or loaded from the
firmware permanent list, as permanent, and run a decay worker that sends
PF2VF_OFFLINE_PAGE with the RESTORE flag for expired soft-offlined pages.
Permanent pages are never restored, are handed over to the PF as
permanent when the VF LMEM is released, and the firmware permanent list
isn't touched.

Once the restore request was sent to the VF through the GuC relay, the
PF drops the page without waiting for the VF to act on it. The reply,
its absence, or a failure reply doesn't change the PF tracking and is
only logged. If the request couldn't be sent, the page is kept and
retried on the next decay check. A page is dropped without a request if
the VF isn't running or never learned about it, as the VF doesn't hold
it then and a VF starting later shouldn't get an already decayed page.

The master mutex is held while sending, so the restore is serialized
with the notification of the same page and with VF LMEM reprovisioning.
Replies are only accepted with a status allowed for the request flags.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 140 ++++++++++++++++--
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |   6 +-
 .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |   4 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   2 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |  13 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |   1 +
 6 files changed, 147 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
index 6b6d953b03fa..0b734bc932ec 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
@@ -22,6 +22,7 @@
 #include "xe_res_cursor.h"
 #include "xe_sriov_pf_service.h"
 #include "xe_ttm_vram_mgr.h"
+#include "xe_vram_types.h"
 
 #define PF_BAD_PAGES_RETRY_DELAY	HZ
 
@@ -34,6 +35,8 @@ static const char *status_to_string(u32 status)
 		return "pending";
 	case GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED:
 		return "failed";
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED:
+		return "restored";
 	default:
 		return "<invalid>";
 	}
@@ -44,6 +47,22 @@ static struct list_head *pf_bad_pages_list(struct xe_gt *gt, unsigned int vfid)
 	return &gt->sriov.pf.vfs[vfid].bad_pages.list;
 }
 
+static struct xe_ttm_vram_mgr *pf_vram_mgr(struct xe_gt *gt)
+{
+	return &gt_to_tile(gt)->mem.vram->ttm;
+}
+
+static unsigned long pf_decay_interval(struct xe_gt *gt)
+{
+	return READ_ONCE(pf_vram_mgr(gt)->decay_interval_jiffies);
+}
+
+static void pf_arm_decay(struct xe_gt *gt)
+{
+	queue_delayed_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_pages_decay,
+			   xe_ttm_vram_decay_gc_period(pf_vram_mgr(gt)));
+}
+
 static struct xe_gt_sriov_pf_bad_page *pf_find_bad_page(struct xe_gt *gt, unsigned int vfid,
 							u32 vf_pfn)
 {
@@ -102,8 +121,11 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
 	new->addr = addr;
 	/* not retired until the VF knows about it */
 	new->status = GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING;
+	new->last_seen = jiffies;
 
-	if (pf_find_bad_page(gt, vfid, new->vf_pfn)) {
+	page = pf_find_bad_page(gt, vfid, new->vf_pfn);
+	if (page) {
+		page->permanent = true;
 		xe_gt_sriov_notice(gt, "VF%u bad page %#x reported again\n", vfid, new->vf_pfn);
 		return -EEXIST;
 	}
@@ -123,9 +145,12 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
  * @gt: the primary &xe_gt of the tile
  * @bo: the referenced VF LMEM &xe_bo containing the bad page
  * @addr: bad page address, relative to the tile's VRAM region
+ * @permanent: the page is already known to be permanently bad
  *
  * The PF never purges or reserves VF LMEM, it only records the page and
- * reports it to the owning VF, which retires the page on its own.
+ * reports it to the owning VF, which retires the page on its own. Unless
+ * @permanent, the page is restored to the VF if it is not reported again
+ * within the soft-offline decay interval.
  *
  * This function can only be called on PF.
  *
@@ -133,7 +158,8 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
  * was already recorded, -ENOENT if @bo no longer backs any VF LMEM, or a
  * negative error code on failure.
  */
-int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
+int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
+				 bool permanent)
 {
 	struct xe_gt_sriov_pf_bad_page *new;
 	int err;
@@ -145,6 +171,7 @@ int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
 	new = kzalloc_obj(*new);
 	if (!new)
 		return -ENOMEM;
+	new->permanent = permanent;
 
 	scoped_guard(mutex, xe_gt_sriov_pf_master_mutex(gt))
 		err = pf_add_bad_page(gt, bo, addr, new);
@@ -155,6 +182,8 @@ int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
 	}
 
 	mod_delayed_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_pages, 0);
+	if (!permanent && pf_decay_interval(gt))
+		pf_arm_decay(gt);
 
 	return 0;
 }
@@ -190,7 +219,7 @@ void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid)
 	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
 
 	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
-		err = xe_ttm_vram_reserve_vf_page(gt_to_tile(gt), page->addr, false);
+		err = xe_ttm_vram_reserve_vf_page(gt_to_tile(gt), page->addr, page->permanent);
 		if (err && err != -EEXIST)
 			xe_gt_sriov_notice(gt, "Failed to reserve VF%u bad page at %#llx (%pe)\n",
 					   vfid, page->addr, ERR_PTR(err));
@@ -240,8 +269,25 @@ int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
 	return count;
 }
 
+/* See PF2VF_OFFLINE_PAGE for the statuses the VF may reply with. */
+static bool pf_is_valid_offline_status(u32 flags, u32 status)
+{
+	switch (status) {
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED:
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING:
+		return flags == PF2VF_OFFLINE_PAGE_FLAG_RESERVE;
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED:
+		return flags == PF2VF_OFFLINE_PAGE_FLAG_RESTORE;
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /* Return: page status reported by the VF or a negative error code on failure. */
-static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn)
+static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn, u32 flags,
+				bool *sent)
 {
 	u32 request[PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN];
 	u32 response[PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN];
@@ -250,6 +296,9 @@ static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn)
 
 	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
 
+	if (sent)
+		*sent = false;
+
 	/* VF is not running or doesn't support it, it will query us at init */
 	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), vfid, 1, 1))
 		return -ENOLINK;
@@ -258,20 +307,19 @@ static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn)
 		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
 		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
 				GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE) |
-		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS,
-				PF2VF_OFFLINE_PAGE_FLAG_RESERVE);
+		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, flags);
 	request[1] = FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, vf_pfn);
 
-	ret = xe_guc_relay_send_to_vf(&gt->uc.guc.relay, vfid,
-				      request, ARRAY_SIZE(request),
-				      response, ARRAY_SIZE(response));
+	ret = xe_guc_relay_send_to_vf_sent(&gt->uc.guc.relay, vfid,
+					   request, ARRAY_SIZE(request),
+					   response, ARRAY_SIZE(response), sent);
 	if (ret < 0)
 		return ret;
 	if (ret != PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN)
 		return -EPROTO;
 
 	status = FIELD_GET(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, response[0]);
-	if (status > GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED)
+	if (!pf_is_valid_offline_status(flags, status))
 		return -EPROTO;
 
 	return status;
@@ -290,7 +338,8 @@ static bool pf_notify_vf(struct xe_gt *gt, unsigned int vfid)
 		if (page->notified)
 			continue;
 
-		ret = pf_send_offline_page(gt, vfid, page->vf_pfn);
+		ret = pf_send_offline_page(gt, vfid, page->vf_pfn, PF2VF_OFFLINE_PAGE_FLAG_RESERVE,
+					   NULL);
 		if (ret == -ENOLINK) {
 			/* the VF will query the page at its next init */
 			page->notified = true;
@@ -329,6 +378,69 @@ static void pf_bad_pages_notify_func(struct work_struct *w)
 				   PF_BAD_PAGES_RETRY_DELAY);
 }
 
+/* Return: true if there are soft-offlined pages left to restore later. */
+static bool pf_restore_vf(struct xe_gt *gt, unsigned int vfid, unsigned long decay)
+{
+	struct xe_gt_sriov_pf_bad_page *page, *next;
+	bool rearm = false;
+	bool sent;
+	int ret;
+
+	/* held while sending, against the notify worker and LMEM reprovisioning */
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	list_for_each_entry_safe(page, next, pf_bad_pages_list(gt, vfid), link) {
+		if (page->permanent)
+			continue;
+		if (time_before(jiffies, page->last_seen + decay)) {
+			rearm = true;
+			continue;
+		}
+
+		/* only a running VF that knows about the page holds it */
+		ret = -ENOLINK;
+		sent = false;
+		if (page->notified)
+			ret = pf_send_offline_page(gt, vfid, page->vf_pfn,
+						   PF2VF_OFFLINE_PAGE_FLAG_RESTORE, &sent);
+		if (ret != -ENOLINK && !sent) {
+			xe_gt_sriov_dbg(gt, "Failed to send restore of VF%u bad page %#x (%pe)\n",
+					vfid, page->vf_pfn, ERR_PTR(ret));
+			rearm = true;
+			continue;
+		}
+
+		/* the reply, or its absence, doesn't change the PF tracking */
+		xe_gt_sriov_info(gt, "VF%u bad page %#x decayed, restore %s\n", vfid, page->vf_pfn,
+				 ret == -ENOLINK ? "not needed" :
+				 ret < 0 ? "not acknowledged" : status_to_string(ret));
+		list_del(&page->link);
+		kfree(page);
+	}
+
+	return rearm;
+}
+
+static void pf_bad_pages_decay_func(struct work_struct *w)
+{
+	struct xe_gt *gt = container_of(to_delayed_work(w), typeof(*gt),
+					sriov.pf.workers.bad_pages_decay);
+	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
+	unsigned long decay = pf_decay_interval(gt);
+	bool rearm = false;
+
+	if (!decay)
+		return;
+
+	guard(xe_pm_runtime)(gt_to_xe(gt));
+
+	for (n = 1; n <= totalvfs; n++)
+		rearm |= pf_restore_vf(gt, n, decay);
+
+	if (rearm)
+		pf_arm_decay(gt);
+}
+
 /**
  * xe_gt_sriov_pf_bad_pages_process_done() - Handle VF2PF_PAGE_OFFLINE_DONE.
  * @gt: the &xe_gt that received the event
@@ -421,12 +533,13 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
 		INIT_LIST_HEAD(pf_bad_pages_list(gt, n));
 
 	INIT_DELAYED_WORK(&gt->sriov.pf.workers.bad_pages, pf_bad_pages_notify_func);
+	INIT_DELAYED_WORK(&gt->sriov.pf.workers.bad_pages_decay, pf_bad_pages_decay_func);
 
 	return drmm_add_action_or_reset(&gt_to_xe(gt)->drm, pf_bad_pages_fini, gt);
 }
 
 /**
- * xe_gt_sriov_pf_bad_pages_stop() - Stop notifying VFs about new bad pages.
+ * xe_gt_sriov_pf_bad_pages_stop() - Stop the VF bad pages workers.
  * @gt: the &xe_gt
  *
  * This function can only be called on PF.
@@ -434,4 +547,5 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
 void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt)
 {
 	disable_delayed_work_sync(&gt->sriov.pf.workers.bad_pages);
+	disable_delayed_work_sync(&gt->sriov.pf.workers.bad_pages_decay);
 }
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
index b811d2feb40b..26bc97fede8e 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
@@ -15,14 +15,16 @@ struct xe_gt;
 #ifdef CONFIG_PCI_IOV
 int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
 void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt);
-int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr);
+int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
+				 bool permanent);
 void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid);
 int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
 				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
 int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
 					  const u32 *msg, u32 msg_len);
 #else
-static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
+static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
+					       bool permanent)
 {
 	return -ENODEV;
 }
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
index d113d76154f9..54370271369b 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
@@ -25,8 +25,12 @@ struct xe_gt_sriov_pf_bad_page {
 	u32 vf_pfn;
 	/** @status: last known retirement status (see GUC_RELAY_OFFLINE_PAGE_STATUS) */
 	u32 status;
+	/** @last_seen: jiffies of the report that recorded the page */
+	unsigned long last_seen;
 	/** @notified: the VF was notified or will learn about the page at its init */
 	bool notified;
+	/** @permanent: reported again or permanently bad, never restored by decay */
+	bool permanent;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
index 3f0bcc961c89..e2f59d0db4ab 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
@@ -47,6 +47,8 @@ struct xe_gt_sriov_pf_workers {
 	struct work_struct restart;
 	/** @bad_pages: worker that notifies VFs about new bad pages in their LMEM */
 	struct delayed_work bad_pages;
+	/** @bad_pages_decay: worker that restores expired soft-offlined VF pages */
+	struct delayed_work bad_pages_decay;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 2326829d16cf..1e17cde7c55f 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -254,8 +254,6 @@ static void xe_ttm_vram_release_queued_page(struct xe_ttm_vram_mgr *mgr,
  *
  * Called with @mgr->lock held.
  */
-static unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr);
-
 static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
 {
 	struct xe_ttm_vram_offline_resource *pos, *n;
@@ -387,7 +385,13 @@ static const struct ttm_resource_manager_func xe_ttm_vram_mgr_func = {
 	.debug	= xe_ttm_vram_mgr_debug
 };
 
-static unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr)
+/**
+ * xe_ttm_vram_decay_gc_period() - Polling period for soft-offline decay.
+ * @mgr: the &xe_ttm_vram_mgr providing the decay interval
+ *
+ * Return: period in jiffies between checks for expired soft-offlined pages.
+ */
+unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr)
 {
 	unsigned long decay = mgr->decay_interval_jiffies;
 	unsigned long period = decay / 8;
@@ -1025,7 +1029,8 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 
 	/* Deferred put outside lock to avoid recursive deadlock */
 	if (vf_pbo) {
-		ret = xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo, addr);
+		ret = xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo, addr,
+						   permanent);
 		xe_bo_put(vf_pbo);
 		/* the VF LMEM was released meanwhile, the page is now PF memory */
 		if (ret == -ENOENT) {
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index fd8148265b05..7e8a07235afb 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -37,6 +37,7 @@ int xe_ttm_vram_restore_page(struct xe_device *xe, u64 addr);
 int xe_ttm_vram_reserve_vf_page(struct xe_tile *tile, u64 addr, bool permanent);
 int xe_ttm_vram_inject_fault(struct xe_device *xe);
 int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
+unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr);
 
 static inline struct xe_ttm_vram_mgr_resource *
 to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
-- 
2.52.0

