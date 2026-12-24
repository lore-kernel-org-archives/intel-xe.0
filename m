Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C35606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 00:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZAHfH1R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE06D88BE3;
	Thu, 24 Dec 2026 00:37:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F49C88BE3
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 00:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798072643; x=1829608643;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=MEOOPvuqCiIv4q+TV+RCjYw4TvQwHzL4Ouoy/wo62QI=;
 b=kZAHfH1RXkyEVFzOX8HB9Yef0MVKCC8tyolF9ojcEbojpwklCN6VkFM+
 9pvgUtudXfC6rIApOODvHfXO4yM2lvoywb0+qraAKfFq7zQ1Nw+2tO1Q0
 sGZ8nb/E+TFOpLN2KMWC/YOpFLsphxF0605nEsSyQ6GwRrd4JkKB/hoDF
 ah5BI02Vp328I/646J32BxVwJydDAg1w5qyJt5brDZ61gp4anCEceVd5V
 6Pu/riXsRwT5kflgdZNQpwXnxOfRVo+Wb3X6bsiVG4C/kHBBL0LG6k/j1
 fqyvRNTM6Zz/CWyaADMxjxNgKThMu7fYCZntJBSQTZYTFx5IAddc5Hm8Y w==;
X-CSE-ConnectionGUID: F6E89uaHShq9w1kE34/Oog==
X-CSE-MsgGUID: lIcnmgx4SFCk4qCN+x4ytQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7127823"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7127823"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 16:37:23 -0800
X-CSE-ConnectionGUID: N9b67909R/61k7oPYPO53A==
X-CSE-MsgGUID: xyD21U6FSQ674GV2I5No9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19714737"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 16:37:22 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>
Subject: [PATCH v2] drm/xe/ggtt: Defer GGTT node removal across system suspend
Date: Wed, 23 Dec 2026 16:37:19 -0800
Message-ID: <20261224003719.143798-1-zongyao.bai@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Work items that are not frozen can still free BOs after
xe_device_suspend() has returned. The GGTT node removal then accesses a
powered off device, flooding the log with "MMIO unreliable" errors and
hitting a WARN in xe_force_wake_get(). Runtime PM can't wake the device
here, as the PM core disables it during system suspend.

Mark the GGTT suspended once the GTs are stopped. While suspended, queue
removed nodes without touching the HW, keeping their ranges allocated.
Finish the removals on resume once the HW is accessible, before restoring
BOs and reinitializing the GTs. At GGTT teardown, free them without HW
access.

This covers every user of xe_device_suspend()/xe_device_resume(): s2idle,
S3, S4 and the FLR reset path. Runtime suspend doesn't need it, as the
removal worker can still resume the device there.

Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
---
v2:
- Drop the TLB invalidation in xe_ggtt_resume_early(): TLBs are cold there
  and GuC is reset and reloaded in xe_gt_resume().
- Read ggtt->flags under ggtt->lock in __xe_ggtt_insert_bo_at().

 drivers/gpu/drm/xe/xe_device.c |  15 +++++
 drivers/gpu/drm/xe/xe_ggtt.c   | 117 +++++++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_ggtt.h   |   2 +
 3 files changed, 122 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index 0f3309c7a3f1..c1568b158ec0 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1428,6 +1428,7 @@ void xe_device_exit(void)
  */
 int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 {
+	struct xe_tile *tile;
 	struct xe_gt *gt;
 	u8 id;
 	int err;
@@ -1466,6 +1467,13 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 	for_each_gt(gt, xe, id)
 		xe_force_wake_assert_settled(gt_to_fw(gt));
 
+	/*
+	 * From here on the HW may be powered off at any time, while deferred
+	 * teardown work can still run: stop touching the HW from GGTT removals.
+	 */
+	for_each_tile(tile, xe, id)
+		xe_ggtt_suspend(tile->mem.ggtt);
+
 	xe_irq_suspend(xe);
 
 	if (flr) {
@@ -1508,6 +1516,13 @@ int xe_device_resume(struct xe_device *xe, bool flr)
 	for_each_tile(tile, xe, id)
 		xe_wa_apply_tile_workarounds(tile);
 
+	/*
+	 * Once the HW is accessible, before restoring BOs and reinitializing
+	 * the GTs, complete the GGTT node removals deferred by suspend.
+	 */
+	for_each_tile(tile, xe, id)
+		xe_ggtt_resume_early(tile->mem.ggtt);
+
 	if (flr) {
 		err = xe_bo_restore_map(xe);
 		if (err)
diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index 065247ed358b..a65de9564406 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -72,6 +72,7 @@
 
 #define XE_GGTT_FLAGS_64K	BIT(0)
 #define XE_GGTT_FLAGS_ONLINE	BIT(1)
+#define XE_GGTT_FLAGS_SUSPENDED	BIT(2)
 
 #define XE_GGTT_NUM_4M_CHUNKS	(SZ_4G / SZ_4M)
 
@@ -90,6 +91,12 @@ struct xe_ggtt_node {
 	struct work_struct delayed_removal_work;
 	/** @invalidate_on_remove: If it needs invalidation upon removal */
 	bool invalidate_on_remove;
+	/**
+	 * @pending_link: Link in &xe_ggtt.pending_clear, used for nodes whose
+	 * removal was requested while the device was system suspended.
+	 * Protected by &xe_ggtt.lock.
+	 */
+	struct list_head pending_link;
 };
 
 /**
@@ -129,6 +136,8 @@ struct xe_ggtt {
 	 * - %XE_GGTT_FLAGS_64K - if PTE size is 64K. Otherwise, regular is 4K.
 	 * - %XE_GGTT_FLAGS_ONLINE - is GGTT online, protected by ggtt->lock
 	 *   after init
+	 * - %XE_GGTT_FLAGS_SUSPENDED - device is system suspended (HW must not
+	 *   be touched), protected by ggtt->lock
 	 */
 	unsigned int flags;
 	/** @scratch: Internal object allocation used as a scratch page */
@@ -152,6 +161,12 @@ struct xe_ggtt {
 	unsigned int access_count;
 	/** @wq: Dedicated unordered work queue to process node removals */
 	struct workqueue_struct *wq;
+	/**
+	 * @pending_clear: Nodes removed while %XE_GGTT_FLAGS_SUSPENDED was set.
+	 * They stay allocated in @mm, so their range can't be reused, until
+	 * xe_ggtt_resume_early() scrubs the PTEs. Protected by @lock.
+	 */
+	struct list_head pending_clear;
 #ifdef CONFIG_PCI_IOV
 	/** @shareable_size: Size of the GGTT range reserved for sharing with VFs */
 	u64 shareable_size;
@@ -508,6 +523,8 @@ static void ggtt_init_generic(struct xe_ggtt *ggtt, u64 start, u64 size)
 {
 	struct xe_device *xe = tile_to_xe(ggtt->tile);
 
+	INIT_LIST_HEAD(&ggtt->pending_clear);
+
 	if (IS_SRIOV_PF(xe))
 		ggtt_init_shared(ggtt, start, size);
 	else if (IS_SRIOV_VF(xe) && ggtt_needs_low_4m_wa(ggtt))
@@ -567,13 +584,28 @@ static bool ggtt_vf_low_4m_usable(struct xe_ggtt *ggtt, u64 start, u64 size)
 	return true;
 }
 
+static bool ggtt_node_remove_locked(struct xe_ggtt_node *node);
+
 static void dev_fini_ggtt(void *arg)
 {
 	struct xe_ggtt *ggtt = arg;
+	struct xe_ggtt_node *node, *tmp;
 
+	/*
+	 * Leave the suspended state too: the device may be unbound without ever
+	 * having resumed, and nothing would complete later deferred removals.
+	 */
 	scoped_guard(mutex, &ggtt->lock)
-		ggtt->flags &= ~XE_GGTT_FLAGS_ONLINE;
+		ggtt->flags &= ~(XE_GGTT_FLAGS_ONLINE | XE_GGTT_FLAGS_SUSPENDED);
 	drain_workqueue(ggtt->wq);
+
+	/* Drop removals deferred by a system suspend; no HW access at teardown. */
+	scoped_guard(mutex, &ggtt->lock) {
+		list_for_each_entry_safe(node, tmp, &ggtt->pending_clear, pending_link) {
+			list_del(&node->pending_link);
+			ggtt_node_remove_locked(node);
+		}
+	}
 }
 
 /**
@@ -881,13 +913,15 @@ static void ggtt_node_fini(struct xe_ggtt_node *node)
 	kfree(node);
 }
 
-static void ggtt_node_remove(struct xe_ggtt_node *node)
+/* Release @node and return whether the GGTT TLBs need to be invalidated */
+static bool ggtt_node_remove_locked(struct xe_ggtt_node *node)
 {
 	struct xe_ggtt *ggtt = node->ggtt;
-	bool bound;
+	bool bound = ggtt->flags & XE_GGTT_FLAGS_ONLINE;
+	bool invalidate = bound && node->invalidate_on_remove;
+
+	lockdep_assert_held(&ggtt->lock);
 
-	mutex_lock(&ggtt->lock);
-	bound = ggtt->flags & XE_GGTT_FLAGS_ONLINE;
 	if (bound) {
 		xe_ggtt_clear(ggtt, xe_ggtt_node_addr(node), xe_ggtt_node_size(node));
 		/* Return a released VF range's low-4MB PTEs to the PF dummy page */
@@ -897,14 +931,33 @@ static void ggtt_node_remove(struct xe_ggtt_node *node)
 	}
 	drm_mm_remove_node(&node->base);
 	node->base.size = 0;
-	if (bound && node->invalidate_on_remove) {
+	ggtt_node_fini(node);
+
+	return invalidate;
+}
+
+static void ggtt_node_remove(struct xe_ggtt_node *node)
+{
+	struct xe_ggtt *ggtt = node->ggtt;
+
+	guard(mutex)(&ggtt->lock);
+
+	if (ggtt->flags & XE_GGTT_FLAGS_SUSPENDED) {
+		/*
+		 * The device is suspended or being reset and its MMIO may be
+		 * gone, with no way to wake it through runtime PM. Keep the
+		 * node allocated so the range is not reused with a stale PTE,
+		 * and scrub it on resume.
+		 */
+		list_add_tail(&node->pending_link, &ggtt->pending_clear);
+		return;
+	}
+
+	if (ggtt_node_remove_locked(node)) {
 		xe_ggtt_invalidate(ggtt);
 		/* Drain engine TLBs so a recycled range can't hit a stale entry. */
 		xe_ggtt_invalidate_engine(ggtt);
 	}
-	mutex_unlock(&ggtt->lock);
-
-	ggtt_node_fini(node);
 }
 
 static void ggtt_node_remove_work_func(struct work_struct *work)
@@ -943,6 +996,45 @@ void xe_ggtt_node_remove(struct xe_ggtt_node *node, bool invalidate)
 	}
 }
 
+/**
+ * xe_ggtt_suspend - Stop touching the HW on GGTT node removal
+ * @ggtt: the &xe_ggtt
+ *
+ * To be called once the GT is stopped and before the device is powered off.
+ * Node removals requested afterwards are deferred until xe_ggtt_resume_early().
+ */
+void xe_ggtt_suspend(struct xe_ggtt *ggtt)
+{
+	guard(mutex)(&ggtt->lock);
+	ggtt->flags |= XE_GGTT_FLAGS_SUSPENDED;
+}
+
+/**
+ * xe_ggtt_resume_early - Complete the node removals deferred by suspend
+ * @ggtt: the &xe_ggtt
+ *
+ * To be called once the HW is accessible, before restoring BOs and
+ * reinitializing the GTs, so that a failure in those steps doesn't leave
+ * removals piling up.
+ */
+void xe_ggtt_resume_early(struct xe_ggtt *ggtt)
+{
+	struct xe_ggtt_node *node, *tmp;
+
+	guard(mutex)(&ggtt->lock);
+
+	ggtt->flags &= ~XE_GGTT_FLAGS_SUSPENDED;
+
+	/*
+	 * No TLB invalidation needed: as for xe_ggtt_resume(), TLBs are cold
+	 * and GuC is reset and reloaded in xe_gt_resume().
+	 */
+	list_for_each_entry_safe(node, tmp, &ggtt->pending_clear, pending_link) {
+		list_del(&node->pending_link);
+		ggtt_node_remove_locked(node);
+	}
+}
+
 /**
  * xe_ggtt_init - Regular non-early GGTT initialization
  * @ggtt: the &xe_ggtt to be initialized
@@ -1414,9 +1506,6 @@ static int __xe_ggtt_insert_bo_at(struct xe_ggtt *ggtt, struct xe_bo *bo,
 	u8 tile_id = ggtt->tile->id;
 	int err;
 
-	if (xe_bo_is_vram(bo) && ggtt->flags & XE_GGTT_FLAGS_64K)
-		alignment = SZ_64K;
-
 	if (XE_WARN_ON(bo->ggtt_node[tile_id])) {
 		/* Someone's already inserted this BO in the GGTT */
 		xe_tile_assert(ggtt->tile, bo->ggtt_node[tile_id]->base.size == xe_bo_size(bo));
@@ -1437,6 +1526,10 @@ static int __xe_ggtt_insert_bo_at(struct xe_ggtt *ggtt, struct xe_bo *bo,
 	}
 
 	mutex_lock(&ggtt->lock);
+
+	if (xe_bo_is_vram(bo) && ggtt->flags & XE_GGTT_FLAGS_64K)
+		alignment = SZ_64K;
+
 	/*
 	 * When inheriting the initial framebuffer, the framebuffer is
 	 * physically located at VRAM address 0, and usually at GGTT address 0 too.
diff --git a/drivers/gpu/drm/xe/xe_ggtt.h b/drivers/gpu/drm/xe/xe_ggtt.h
index 22cf19d2b8eb..6089731e3f69 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.h
+++ b/drivers/gpu/drm/xe/xe_ggtt.h
@@ -17,6 +17,8 @@ struct xe_ggtt *xe_ggtt_alloc(struct xe_tile *tile);
 int xe_ggtt_init_early(struct xe_ggtt *ggtt);
 int xe_ggtt_init_kunit(struct xe_ggtt *ggtt, u32 reserved, u32 size);
 int xe_ggtt_init(struct xe_ggtt *ggtt);
+void xe_ggtt_suspend(struct xe_ggtt *ggtt);
+void xe_ggtt_resume_early(struct xe_ggtt *ggtt);
 void xe_ggtt_resume(struct xe_ggtt *ggtt);
 bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt);
 
-- 
2.43.0

