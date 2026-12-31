Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA082606A31F
	for <intel-xe@archiver.kernel.org>; Thu, 31 Dec 2026 23:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GEszix4n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A02DC10E8AA;
	Thu, 31 Dec 2026 23:12:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 993A910E8AA
 for <intel-xe@lists.freedesktop.org>; Thu, 31 Dec 2026 23:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798758767; x=1830294767;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=0L89JM9OlbmFDgEgcteUMczGC76ElWdXkqnnmTXqTbI=;
 b=GEszix4ntKN0BibPME0I68Ua8NTZNhVHnn0gaoHCIF+my40NvFNEwzSg
 o3K9990HTqujklKZ7ePMI0OOHXu0CWdGL8Ob56+56yD09SNHGAlp6dN8r
 R0+QrFbp/t8MOyefEfa4PHa84G8tq5vcJ43mP2QGPwXXv//ZZUKcrcWwv
 Sx/13YzF4Brd58zmWCYqLDJ59xT2lUYjZxeVSObgln/vnViISqj5PTwlX
 uvEab55vDRV3hXPy3UL8Z900on+FY4dRDS8qkzokscbrWzsUeZIKSg+Gl
 JeUxNtMnLUiLCh7d3cCA1jXBmMwqEssJjmsQes5MuiOS8ULtJv6rXvZ6f g==;
X-CSE-ConnectionGUID: hV/+AAGRQbiKbXNWXKi+yQ==
X-CSE-MsgGUID: dFYAUwVBQACrLG+sbGmJjA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7668257"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7668257"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 15:12:46 -0800
X-CSE-ConnectionGUID: fB/qosIDQuy3N9j4Jf384Q==
X-CSE-MsgGUID: o0Eemc42QC2fek4T5onVcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; d="scan'208";a="21029858"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 15:12:45 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>
Subject: [PATCH] drm/xe/guc: Stop using the workqueue for parallel submissions
Date: Thu, 31 Dec 2026 23:12:32 +0000
Message-ID: <20261231231231.1634160-2-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GuC supports parallel submissions without the workqueue since 70.57,
but we didn't switch to using this approach when it was introduced to
avoid having to support both the old and the new flow. However, the
workqueue usage is now officially deprecated on the GuC side and will be
removed when the next major version bump happens, so we need to add
support for the new flow in preparation for that.

When not using the workqueue, a parallel submission is identical to a
normal submission, with the kernel owning the tail update, so we can
re-use the same codepath.
The workqueue snapshot structures have also been renamed to make it
clear that they only apply when the WQ is in use and not in all parallel
submission cases.

To avoid having to test with all the older GuC releases, we enable the
new flow only for the latest published GuC and newer.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c       | 76 +++++++++++++++---------
 drivers/gpu/drm/xe/xe_guc_submit_types.h | 20 +++----
 2 files changed, 57 insertions(+), 39 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2d4134a2c4e0..6925698f2439 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -725,6 +725,24 @@ struct guc_ctxt_registration_info {
 	xe_map_wr_field(xe_, &map_, 0, struct guc_submit_parallel_scratch, \
 			field_, val_)
 
+static bool exec_queue_needs_wq(struct xe_exec_queue *q)
+{
+	struct xe_guc *guc = exec_queue_to_guc(q);
+
+	/*
+	 * GuC has been supporting parallel submissions without using the WQ
+	 * since 70.57, but we didn't add code for that to keep things common
+	 * between older and newer GuC versions. However, the WQ method is now
+	 * officially deprecated and will be removed in the next major bump, so
+	 * we need do need to add support for the new flow. To avoid having to
+	 * test with all the GuC versions that we published that have support
+	 * for the new flow, instead of enabling the support from 70.57 we
+	 * enable it from the current version at the time of coding, which is
+	 * 70.83.0 (submit version 1.46.0).
+	 */
+	return xe_exec_queue_is_parallel(q) && GUC_SUBMIT_VER(guc) < MAKE_GUC_VER(1, 46, 0);
+}
+
 /**
  * DOC: Multi Queue Group GuC interface
  *
@@ -1056,7 +1074,7 @@ static void register_exec_queue(struct xe_exec_queue *q, int ctx_type)
 		xe_lrc_set_cgp_gfxaddress(lrc, info.cgp_lo);
 	}
 
-	if (xe_exec_queue_is_parallel(q)) {
+	if (exec_queue_needs_wq(q)) {
 		u64 ggtt_addr = xe_lrc_parallel_ggtt_addr(lrc);
 		struct iosys_map map = xe_lrc_parallel_map(lrc);
 
@@ -1192,11 +1210,11 @@ static void wq_item_append(struct xe_exec_queue *q)
 static void submit_exec_queue(struct xe_exec_queue *q, struct xe_sched_job *job)
 {
 	struct xe_guc *guc = exec_queue_to_guc(q);
-	struct xe_lrc *lrc = q->lrc[0];
 	u32 action[3];
 	u32 g2h_len = 0;
 	u32 num_g2h = 0;
 	int len = 0;
+	int i;
 	bool extra_submit = false;
 
 	xe_gt_assert(guc_to_gt(guc), exec_queue_registered(q));
@@ -1207,11 +1225,11 @@ static void submit_exec_queue(struct xe_exec_queue *q, struct xe_sched_job *job)
 		 * publish its ring tail. After a reset the context comes back
 		 * disabled with that postamble gone, so publish it here.
 		 */
-		if (xe_exec_queue_is_parallel(q))
+		if (exec_queue_needs_wq(q))
 			wq_item_append(q);
-		else if (!xe_sched_job_ulls_is_chained(job) ||
-			 !exec_queue_enabled(q))
-			xe_lrc_set_ring_tail(lrc, lrc->ring.tail);
+		else if (!xe_sched_job_ulls_is_chained(job) || !exec_queue_enabled(q))
+			for (i = 0; i < q->width; ++i)
+				xe_lrc_set_ring_tail(q->lrc[i], q->lrc[i]->ring.tail);
 		job->last_replay = false;
 	}
 
@@ -1228,7 +1246,7 @@ static void submit_exec_queue(struct xe_exec_queue *q, struct xe_sched_job *job)
 		return;
 
 	if (xe_sched_job_ulls_is_chained(job))
-		xe_lrc_set_ulls_semaphore(lrc, xe_sched_job_lrc_seqno(job));
+		xe_lrc_set_ulls_semaphore(q->lrc[0], xe_sched_job_lrc_seqno(job));
 
 	if (!exec_queue_enabled(q)) {
 		action[len++] = XE_GUC_ACTION_SCHED_CONTEXT_MODE_SET;
@@ -1236,7 +1254,7 @@ static void submit_exec_queue(struct xe_exec_queue *q, struct xe_sched_job *job)
 		action[len++] = GUC_CONTEXT_ENABLE;
 		g2h_len = G2H_LEN_DW_SCHED_CONTEXT_MODE_SET;
 		num_g2h = 1;
-		if (xe_exec_queue_is_parallel(q))
+		if (exec_queue_needs_wq(q))
 			extra_submit = true;
 
 		q->guc->resume_time = RESUME_PENDING;
@@ -3118,7 +3136,7 @@ static void guc_exec_queue_pause(struct xe_guc *guc, struct xe_exec_queue *q)
 
 	guc_exec_queue_revert_pending_state_change(guc, q);
 
-	if (xe_exec_queue_is_parallel(q)) {
+	if (exec_queue_needs_wq(q)) {
 		/* Pairs with WRITE_ONCE in __xe_exec_queue_init  */
 		struct xe_lrc *lrc = READ_ONCE(q->lrc[0]);
 
@@ -3936,17 +3954,17 @@ guc_exec_queue_wq_snapshot_capture(struct xe_exec_queue *q,
 
 	snapshot->guc.wqi_head = q->guc->wqi_head;
 	snapshot->guc.wqi_tail = q->guc->wqi_tail;
-	snapshot->parallel.wq_desc.head = parallel_read(xe, map, wq_desc.head);
-	snapshot->parallel.wq_desc.tail = parallel_read(xe, map, wq_desc.tail);
-	snapshot->parallel.wq_desc.status = parallel_read(xe, map,
+	snapshot->parallel_wq.desc.head = parallel_read(xe, map, wq_desc.head);
+	snapshot->parallel_wq.desc.tail = parallel_read(xe, map, wq_desc.tail);
+	snapshot->parallel_wq.desc.status = parallel_read(xe, map,
 							  wq_desc.wq_status);
 
-	if (snapshot->parallel.wq_desc.head !=
-	    snapshot->parallel.wq_desc.tail) {
-		for (i = snapshot->parallel.wq_desc.head;
-		     i != snapshot->parallel.wq_desc.tail;
+	if (snapshot->parallel_wq.desc.head !=
+	    snapshot->parallel_wq.desc.tail) {
+		for (i = snapshot->parallel_wq.desc.head;
+		     i != snapshot->parallel_wq.desc.tail;
 		     i = (i + sizeof(u32)) % WQ_SIZE)
-			snapshot->parallel.wq[i / sizeof(u32)] =
+			snapshot->parallel_wq.wq[i / sizeof(u32)] =
 				parallel_read(xe, map, wq[i / sizeof(u32)]);
 	}
 }
@@ -3958,18 +3976,18 @@ guc_exec_queue_wq_snapshot_print(struct xe_guc_submit_exec_queue_snapshot *snaps
 	int i;
 
 	drm_printf(p, "\tWQ head: %u (internal), %d (memory)\n",
-		   snapshot->guc.wqi_head, snapshot->parallel.wq_desc.head);
+		   snapshot->guc.wqi_head, snapshot->parallel_wq.desc.head);
 	drm_printf(p, "\tWQ tail: %u (internal), %d (memory)\n",
-		   snapshot->guc.wqi_tail, snapshot->parallel.wq_desc.tail);
-	drm_printf(p, "\tWQ status: %u\n", snapshot->parallel.wq_desc.status);
+		   snapshot->guc.wqi_tail, snapshot->parallel_wq.desc.tail);
+	drm_printf(p, "\tWQ status: %u\n", snapshot->parallel_wq.desc.status);
 
-	if (snapshot->parallel.wq_desc.head !=
-	    snapshot->parallel.wq_desc.tail) {
-		for (i = snapshot->parallel.wq_desc.head;
-		     i != snapshot->parallel.wq_desc.tail;
+	if (snapshot->parallel_wq.desc.head !=
+	    snapshot->parallel_wq.desc.tail) {
+		for (i = snapshot->parallel_wq.desc.head;
+		     i != snapshot->parallel_wq.desc.tail;
 		     i = (i + sizeof(u32)) % WQ_SIZE)
 			drm_printf(p, "\tWQ[%zu]: 0x%08x\n", i / sizeof(u32),
-				   snapshot->parallel.wq[i / sizeof(u32)]);
+				   snapshot->parallel_wq.wq[i / sizeof(u32)]);
 	}
 }
 
@@ -4022,10 +4040,10 @@ xe_guc_exec_queue_snapshot_capture(struct xe_exec_queue *q)
 	snapshot->schedule_state = atomic_read(&q->guc->state);
 	snapshot->exec_queue_flags = q->flags;
 
-	if (xe_exec_queue_is_parallel(q)) {
+	if (exec_queue_needs_wq(q)) {
 		guard(spinlock)(&q->lrc_lookup_lock);
-		snapshot->parallel_execution = !!q->lrc[0];
-		if (snapshot->parallel_execution)
+		snapshot->parallel_wq_execution = !!q->lrc[0];
+		if (snapshot->parallel_wq_execution)
 			guc_exec_queue_wq_snapshot_capture(q, snapshot);
 	}
 
@@ -4091,7 +4109,7 @@ xe_guc_exec_queue_snapshot_print(struct xe_guc_submit_exec_queue_snapshot *snaps
 	drm_printf(p, "\tSchedule State: 0x%x\n", snapshot->schedule_state);
 	drm_printf(p, "\tFlags: 0x%lx\n", snapshot->exec_queue_flags);
 
-	if (snapshot->parallel_execution)
+	if (snapshot->parallel_wq_execution)
 		guc_exec_queue_wq_snapshot_print(snapshot, p);
 
 	if (snapshot->multi_queue.valid) {
diff --git a/drivers/gpu/drm/xe/xe_guc_submit_types.h b/drivers/gpu/drm/xe/xe_guc_submit_types.h
index 8271702e692e..e75e80a8f57c 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_submit_types.h
@@ -112,24 +112,24 @@ struct xe_guc_submit_exec_queue_snapshot {
 	} guc;
 
 	/**
-	 * @parallel_execution: Indication if the failure was during parallel
-	 * execution
+	 * @parallel_wq_execution: Indication if the failure was during parallel
+	 * execution via GuC Workqueue
 	 */
-	bool parallel_execution;
-	/** @parallel: snapshot of the useful parallel scratch */
+	bool parallel_wq_execution;
+	/** @parallel_wq: snapshot of the useful GuC WQ for parallel exec */
 	struct {
-		/** @parallel.wq_desc: Workqueue description */
+		/** @parallel_wq.desc: Workqueue description */
 		struct {
-			/** @parallel.wq_desc.head: Workqueue Head */
+			/** @parallel_wq.desc.head: Workqueue Head */
 			u32 head;
-			/** @parallel.wq_desc.tail: Workqueue Tail */
+			/** @parallel_wq.desc.tail: Workqueue Tail */
 			u32 tail;
-			/** @parallel.wq_desc.status: Workqueue Status */
+			/** @parallel_wq.desc.status: Workqueue Status */
 			u32 status;
-		} wq_desc;
+		} desc;
 		/** @wq: Workqueue Items */
 		u32 wq[WQ_SIZE / sizeof(u32)];
-	} parallel;
+	} parallel_wq;
 
 	/** @multi_queue: snapshot of the multi queue information */
 	struct {
-- 
2.53.0

