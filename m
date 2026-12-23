Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC463606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 02:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l15I6OB6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8369710E28A;
	Wed, 23 Dec 2026 02:41:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10F6E10E28A
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 02:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797993665; x=1829529665;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=7dBTa60W79Cuu9DrMXDYbzL81OTIQgFgM3SWWzkHXxQ=;
 b=l15I6OB6kEMmS+q1pi2j15ctmSv8dwAxlJkfAOrSEZKlbQ4fZDuY8vVN
 q3vacrZA8RaxCKJrH6kdL9TjF5VF2pvYw8ZCH0pouTG7Rk7hk8UfDA/aN
 Zlu6O8KAgkKf4LsE8NnKSIAIwPltcm/yXnwhKEoDkOljnakOm0KrkcZgZ
 albhWs/R4cUX8ttZr42C4lWQPnko9n6rrHCzxfK6bUxDC4liX/ORMYjnr
 09H9VfZ3fgiQ2Tyigo9xYKO9W5Bf2RZ3Q3dWtwjMbtM9i9DNOB6vXcH+v
 vp4HTLzQhRnqi4xc52g9AqeHTISNet5DE1rulKaAu3Z9JOIGtWjg6LZTR Q==;
X-CSE-ConnectionGUID: ITZMjmM3QqyIIduDuNXMWg==
X-CSE-MsgGUID: Ct/6xvN7RIOvgd42bnqPWw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1865612"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="1865612"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 18:41:05 -0800
X-CSE-ConnectionGUID: NZ+XNkbNRl6penjScLKyOQ==
X-CSE-MsgGUID: aao11mlkQ8Ga0K4/UBF0VA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="18950663"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa004.jf.intel.com with ESMTP; 22 Dec 2026 18:41:04 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>
Subject: [PATCH] drm/xe/ggtt: Defer GGTT node removal across system suspend
Date: Tue, 22 Dec 2026 18:41:02 -0800
Message-ID: <20261223024102.3711778-1-zongyao.bai@intel.com>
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
 drivers/gpu/drm/xe/xe_device.c |  15 +++++
 drivers/gpu/drm/xe/xe_ggtt.c   | 112 ++++++++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_ggtt.h   |   2 +
 3 files changed, 120 insertions(+), 9 deletions(-)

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
index 065247ed358b..1ecc999f2b38 100644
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
@@ -943,6 +996,47 @@ void xe_ggtt_node_remove(struct xe_ggtt_node *node, bool invalidate)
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
+	bool invalidate = false;
+
+	guard(mutex)(&ggtt->lock);
+
+	ggtt->flags &= ~XE_GGTT_FLAGS_SUSPENDED;
+
+	list_for_each_entry_safe(node, tmp, &ggtt->pending_clear, pending_link) {
+		list_del(&node->pending_link);
+		invalidate |= ggtt_node_remove_locked(node);
+	}
+
+	if (invalidate) {
+		xe_ggtt_invalidate(ggtt);
+		xe_ggtt_invalidate_engine(ggtt);
+	}
+}
+
 /**
  * xe_ggtt_init - Regular non-early GGTT initialization
  * @ggtt: the &xe_ggtt to be initialized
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

