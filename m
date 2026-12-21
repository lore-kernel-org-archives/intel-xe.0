Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E8C606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DTnvMkEY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCDD510F4C4;
	Mon, 21 Dec 2026 10:00:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 697DF10E8C5
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797847234; x=1829383234;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=vM7lQtpNbnvpkOKMFrhmCbIww4w4Kd+PbvT97uKM/Jo=;
 b=DTnvMkEY8Cb+wzxxKr/LSBjtzSaMy9x0uhsO3UQdG88NeX2betqXszGc
 n0VP5Gpdh3antDNQcV2nQaUETimvlKYALeeqiY2o1hVPq756NeKGcGhTB
 vBWA/GhMchGd2EoKcL1VPRIsWSQs7oJgmlHSgds409YHUutxxPsLEzrWr
 zl4DvS5q1tijuymrxBqH/RS9K6gsfQBnQUI+ljyHxnKTKatyrjUEMTLNU
 H8UwAKL/gMtxUG+KAZhHkv3M4JDQiLgUq/92X9vomsJzNFvv1f9afED/i
 yL54tYd7wJFAWa5LlFRQiDnmmmVicQUa7Q3iVripwz/VNjoU3syDT0R3P g==;
X-CSE-ConnectionGUID: uagfzfJwQcaV6JXP601s/w==
X-CSE-MsgGUID: aJX3uWWkSD29KdbiG/5fkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6932308"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6932308"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:34 -0800
X-CSE-ConnectionGUID: OKf2hrMaQsW/lMulykBGtA==
X-CSE-MsgGUID: KSl0mbnHSfyxtwBpUEtySw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18595092"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:32 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH 5/6] drm/xe/pf: Restore decayed soft-offlined pages in VF LMEM
Date: Mon, 21 Dec 2026 15:30:10 +0530
Message-ID: <20261221100005.980988-13-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261221100005.980988-8-tejas.upadhyay@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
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

PF-owned soft-offlined pages are reinstated once they are not reported
again within the bad page decay interval, but VF-owned bad pages stay
retired in the VF forever.

Apply the same policy to the bad pages tracked for VFs. Record when a
page was reported, mark a page reported again, or loaded from the
firmware permanent list, as permanent, and run a decay worker that sends
PF2VF_OFFLINE_PAGE with the RESTORE flag for expired soft-offlined pages.

Once the restore request was sent to the VF through the GuC relay, the
PF drops the page if it is still eligible for restore, without waiting
for the VF to act on it. The reply, its absence, or a failure reply
doesn't change the PF tracking and is only logged. If the request
couldn't be sent, including when the VF isn't running, the page is kept
and retried on the next decay check. Permanent pages are never restored
and the firmware permanent list isn't touched.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 156 ++++++++++++++++--
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |   6 +-
 .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |   4 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   2 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |  12 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |   1 +
 6 files changed, 162 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
index 3ba129532be2..e5f4341f365b 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
@@ -21,6 +21,8 @@
 #include "xe_pm.h"
 #include "xe_res_cursor.h"
 #include "xe_sriov_pf_service.h"
+#include "xe_ttm_vram_mgr.h"
+#include "xe_vram_types.h"
 
 static const char *status_to_string(u32 status)
 {
@@ -31,6 +33,8 @@ static const char *status_to_string(u32 status)
 		return "pending";
 	case GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED:
 		return "failed";
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED:
+		return "restored";
 	default:
 		return "<invalid>";
 	}
@@ -41,6 +45,22 @@ static struct list_head *pf_bad_pages_list(struct xe_gt *gt, unsigned int vfid)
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
@@ -80,6 +100,7 @@ static int pf_lmem_offset(struct xe_bo *bo, u64 addr, u64 *offset)
 static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
 			   struct xe_gt_sriov_pf_bad_page *new)
 {
+	struct xe_gt_sriov_pf_bad_page *page;
 	unsigned int vfid;
 	u64 offset;
 	int err;
@@ -96,13 +117,16 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
 
 	new->vf_pfn = offset >> XE_PTE_SHIFT;
 
-	if (pf_find_bad_page(gt, vfid, new->vf_pfn)) {
+	page = pf_find_bad_page(gt, vfid, new->vf_pfn);
+	if (page) {
+		page->permanent = true;
 		xe_gt_sriov_notice(gt, "VF%u bad page %#x reported again\n", vfid, new->vf_pfn);
 		return -EEXIST;
 	}
 
 	list_add_tail(&new->link, pf_bad_pages_list(gt, vfid));
 	new->status = GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
+	new->last_seen = jiffies;
 	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);
 
 	return 0;
@@ -113,9 +137,12 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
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
@@ -123,7 +150,8 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
  * was already recorded, -ENOENT if @bo no longer backs any VF LMEM, or a
  * negative error code on failure.
  */
-int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
+int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
+				 bool permanent)
 {
 	struct xe_gt_sriov_pf_bad_page *new;
 	int err;
@@ -134,6 +162,7 @@ int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
 	new = kzalloc_obj(*new);
 	if (!new)
 		return -ENOMEM;
+	new->permanent = permanent;
 
 	scoped_guard(mutex, xe_gt_sriov_pf_master_mutex(gt))
 		err = pf_add_bad_page(gt, bo, addr, new);
@@ -144,6 +173,8 @@ int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
 	}
 
 	queue_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_pages);
+	if (!permanent && pf_decay_interval(gt))
+		pf_arm_decay(gt);
 
 	return 0;
 }
@@ -207,35 +238,38 @@ int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
 }
 
 /* Return: page status reported by the VF or a negative error code on failure. */
-static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn)
+static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn, u32 flags,
+				bool *sent)
 {
 	u32 request[PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN];
 	u32 response[PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN];
 	u32 status;
 	int ret;
 
+	if (sent)
+		*sent = false;
+
 	/* VF is not running or doesn't support it, it will query us at init */
 	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), vfid, 1, 1))
-		return -ENODEV;
+		return -ENOLINK;
 
 	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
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
+	if (status > GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED)
 		return -EPROTO;
 
 	return status;
@@ -279,8 +313,8 @@ static void pf_notify_vf(struct xe_gt *gt, unsigned int vfid)
 	int ret;
 
 	while (pf_next_to_notify(gt, vfid, &vf_pfn)) {
-		ret = pf_send_offline_page(gt, vfid, vf_pfn);
-		if (ret < 0 && ret != -ENODEV) {
+		ret = pf_send_offline_page(gt, vfid, vf_pfn, PF2VF_OFFLINE_PAGE_FLAG_RESERVE, NULL);
+		if (ret < 0 && ret != -ENOLINK) {
 			/* retried on the next bad page, or queried by the VF at its next init */
 			xe_gt_sriov_dbg(gt, "Failed to notify VF%u about bad page %#x (%pe)\n",
 					vfid, vf_pfn, ERR_PTR(ret));
@@ -305,6 +339,98 @@ static void pf_bad_pages_notify_func(struct work_struct *w)
 		pf_notify_vf(gt, n);
 }
 
+static bool pf_next_to_restore(struct xe_gt *gt, unsigned int vfid, unsigned long decay,
+			       u32 *vf_pfn, unsigned long *last_seen)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
+		if (page->permanent || time_before(jiffies, page->last_seen + decay))
+			continue;
+		*vf_pfn = page->vf_pfn;
+		*last_seen = page->last_seen;
+		return true;
+	}
+
+	return false;
+}
+
+static void pf_forget_restored(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn,
+			       unsigned long last_seen)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	/* the page may have been reported again or the VF LMEM reprovisioned */
+	page = pf_find_bad_page(gt, vfid, vf_pfn);
+	if (!page || page->permanent || page->last_seen != last_seen)
+		return;
+
+	list_del(&page->link);
+	kfree(page);
+}
+
+static bool pf_has_soft_pages(struct xe_gt *gt, unsigned int vfid)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link)
+		if (!page->permanent)
+			return true;
+
+	return false;
+}
+
+static void pf_restore_vf(struct xe_gt *gt, unsigned int vfid, unsigned long decay)
+{
+	unsigned long last_seen;
+	u32 vf_pfn;
+	bool sent;
+	int ret;
+
+	while (pf_next_to_restore(gt, vfid, decay, &vf_pfn, &last_seen)) {
+		/* the reply, or its absence, doesn't change the PF tracking */
+		ret = pf_send_offline_page(gt, vfid, vf_pfn, PF2VF_OFFLINE_PAGE_FLAG_RESTORE,
+					   &sent);
+		if (!sent) {
+			xe_gt_sriov_dbg(gt, "Failed to send restore of VF%u bad page %#x (%pe)\n",
+					vfid, vf_pfn, ERR_PTR(ret));
+			return;
+		}
+
+		pf_forget_restored(gt, vfid, vf_pfn, last_seen);
+		xe_gt_sriov_info(gt, "VF%u bad page %#x decayed, restore %s\n", vfid, vf_pfn,
+				 ret < 0 ? "not acknowledged" : status_to_string(ret));
+	}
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
+	for (n = 1; n <= totalvfs; n++) {
+		pf_restore_vf(gt, n, decay);
+		rearm |= pf_has_soft_pages(gt, n);
+	}
+
+	if (rearm)
+		pf_arm_decay(gt);
+}
+
 /**
  * xe_gt_sriov_pf_bad_pages_process_done() - Handle VF2PF_PAGE_OFFLINE_DONE.
  * @gt: the &xe_gt that received the event
@@ -391,12 +517,13 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
 		INIT_LIST_HEAD(pf_bad_pages_list(gt, n));
 
 	INIT_WORK(&gt->sriov.pf.workers.bad_pages, pf_bad_pages_notify_func);
+	INIT_DELAYED_WORK(&gt->sriov.pf.workers.bad_pages_decay, pf_bad_pages_decay_func);
 
 	return drmm_add_action_or_reset(&gt_to_xe(gt)->drm, pf_bad_pages_fini, gt);
 }
 
 /**
- * xe_gt_sriov_pf_bad_pages_stop() - Stop notifying VFs about new bad pages.
+ * xe_gt_sriov_pf_bad_pages_stop() - Stop notifying VFs about bad pages.
  * @gt: the &xe_gt
  *
  * This function can only be called on PF.
@@ -404,4 +531,5 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
 void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt)
 {
 	disable_work_sync(&gt->sriov.pf.workers.bad_pages);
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
index 10cb4ce5aa39..7c711d3d9ee4 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
@@ -22,8 +22,12 @@ struct xe_gt_sriov_pf_bad_page {
 	u32 vf_pfn;
 	/** @status: last status reported by the VF (see GUC_RELAY_OFFLINE_PAGE_STATUS) */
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
index 49fcad439ff2..e0cde645f4ec 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
@@ -47,6 +47,8 @@ struct xe_gt_sriov_pf_workers {
 	struct work_struct restart;
 	/** @bad_pages: worker that notifies VFs about new bad pages in their LMEM */
 	struct work_struct bad_pages;
+	/** @bad_pages_decay: worker that restores expired soft-offlined VF pages */
+	struct delayed_work bad_pages_decay;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index ea596d5ecabf..3a485de8f60d 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -255,7 +255,6 @@ static void xe_ttm_vram_release_queued_page(struct xe_ttm_vram_mgr *mgr,
  *
  * Called with @mgr->lock held.
  */
-static unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr);
 
 static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
 {
@@ -388,7 +387,13 @@ static const struct ttm_resource_manager_func xe_ttm_vram_mgr_func = {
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
@@ -1017,7 +1022,8 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 
 	/* Deferred put outside lock to avoid recursive deadlock */
 	if (vf_pbo) {
-		ret = xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo, addr);
+		ret = xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo, addr,
+						   permanent);
 		xe_bo_put(vf_pbo);
 		return ret;
 	}
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index f78261c07d64..20020389784d 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -36,6 +36,7 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
 int xe_ttm_vram_restore_page(struct xe_device *xe, u64 addr);
 int xe_ttm_vram_inject_fault(struct xe_device *xe);
 int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
+unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr);
 
 static inline struct xe_ttm_vram_mgr_resource *
 to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
-- 
2.52.0

