Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E83606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 00:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TXQ8CJjP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D35EC10E2F9;
	Fri, 11 Dec 2026 00:10:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2949210E2F9
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 00:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796947853; x=1828483853;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=oY497YHnssDVSZ5NuFj1J2VDu4+K93ALlJXSQsF2JW8=;
 b=TXQ8CJjP37SLlvngXJvBp4ZumXoqOSVQud/Dwzj0af3V99ieIuKzab6p
 A0MTx8LHD8ylRBWcC+OWn6aYPJNzWiweq1nniHImyZcL5pav79fFOlM8h
 R/aON7nMZaeJ9YDn4SQJZYJGHHX6+Gc6QB8H7jEWrQEdd/1cSA8PuL4H3
 kpKU3+CDDUMQ1YbErmHGV0CpL5DWF7Fa+xW4LQVPEyDCXhmfxDOVh3YwD
 5RLj80c7aT003Bcy5MCLeKE2vFkZbIcrFpONvENymghMb21h1C0tASx7k
 2EBybjoxX7d9KQih8CNzQeLC2YodRalTVkd0W+I05O/VRs5MhASBkvKa9 A==;
X-CSE-ConnectionGUID: eadTKYZfR8+pboh1jpl1Dw==
X-CSE-MsgGUID: uBVTTK4ZR/qyDKHdVZw1hA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5867143"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5867143"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 16:10:43 -0800
X-CSE-ConnectionGUID: 9t61bfiHRu+S88ziohnyzw==
X-CSE-MsgGUID: HXKJ/FguSf2WyVra6tJx5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15829067"
Received: from dut6290acmr.fm.intel.com ([10.36.24.111])
 by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 16:10:42 -0800
From: Brian Nguyen <brian3.nguyen@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com,
	Brian Nguyen <brian3.nguyen@intel.com>
Subject: [PATCH v2 3/6] drm/xe: Add a device-wide TLB invalidation list
Date: Thu, 10 Dec 2026 16:10:45 -0800
Message-ID: <20261211001041.2772922-11-brian3.nguyen@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211001041.2772922-8-brian3.nguyen@intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Keep every TLB invalidation of a device in an array as it is initialized,
using its index as an id for the client to track. Exec queues index their
TLB invalidation state by that id from an id mask, rather than the
expected tile and GT type, and binds look up TLB invalidation by id in
the array.

Page reclamation needs special handling due to PPC requirements, so a
tile's page reclaim list will only go to the job of its primary GT's id.
As that lookup relies on a primary GT, disable page reclaim when the
primary GT is disabled via configfs, the same way SR-IOV is.

GTs are still added in the same for_each_gt order, so TLB invalidations
will retain the same ordering.

Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
---
 drivers/gpu/drm/xe/xe_cpu_bind.h         |  4 ++-
 drivers/gpu/drm/xe/xe_device_types.h     | 12 +++++++
 drivers/gpu/drm/xe/xe_exec_queue.c       | 44 +++++++++---------------
 drivers/gpu/drm/xe/xe_exec_queue_types.h |  6 ++--
 drivers/gpu/drm/xe/xe_pci.c              |  4 ++-
 drivers/gpu/drm/xe/xe_pt.c               | 35 +++++++++++--------
 drivers/gpu/drm/xe/xe_tlb_inval.c        | 23 +++++++++++++
 drivers/gpu/drm/xe/xe_tlb_inval.h        |  1 +
 drivers/gpu/drm/xe/xe_tlb_inval_types.h  |  2 ++
 9 files changed, 83 insertions(+), 48 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_cpu_bind.h b/drivers/gpu/drm/xe/xe_cpu_bind.h
index 4652935d213d..826b1f17903c 100644
--- a/drivers/gpu/drm/xe/xe_cpu_bind.h
+++ b/drivers/gpu/drm/xe/xe_cpu_bind.h
@@ -8,6 +8,8 @@
 
 #include <linux/types.h>
 
+#include "xe_device_types.h"
+
 struct dma_fence;
 struct iosys_map;
 struct xe_cpu_bind;
@@ -76,7 +78,7 @@ struct xe_cpu_bind_pt_update {
 	/**
 	 * @ijobs: The TLB invalidation jobs, individual instances can be NULL
 	 */
-#define XE_CPU_BIND_INVAL_JOB_COUNT	4
+#define XE_CPU_BIND_INVAL_JOB_COUNT	XE_MAX_TLB_INVAL
 	struct xe_tlb_inval_job *ijobs[XE_CPU_BIND_INVAL_JOB_COUNT];
 };
 
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index b1674a9e6c8c..385ae873c4b2 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -48,6 +48,7 @@ struct xe_i2c;
 struct xe_mmio_gem;
 struct xe_pat_ops;
 struct xe_pxp;
+struct xe_tlb_inval;
 struct xe_ttm_stolen_mgr;
 struct xe_vram_region;
 
@@ -87,6 +88,9 @@ enum xe_page_size_alloc_ctrl_mode {
  */
 #define XE_MAX_GT_PER_TILE 2
 
+/* Most TLB invalidations of a device: one per GT */
+#define XE_MAX_TLB_INVAL	(XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE)
+
 #define XE_MAX_ASID	(BIT(20))
 
 /**
@@ -612,6 +616,14 @@ struct xe_device {
 	/** @cpu_bind: CPU bind object */
 	struct xe_cpu_bind *cpu_bind;
 
+	/** @tlb_inval: TLB invalidations of the device */
+	struct {
+		/** @tlb_inval.list: The TLB invalidations, indexed by their id */
+		struct xe_tlb_inval *list[XE_MAX_TLB_INVAL];
+		/** @tlb_inval.count: Number of TLB invalidations */
+		u8 count;
+	} tlb_inval;
+
 	/** @atomic_svm_timeslice_ms: Atomic SVM fault timeslice MS */
 	u32 atomic_svm_timeslice_ms;
 
diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
index b1a8ef66ea47..a3906d4ba8e2 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue.c
+++ b/drivers/gpu/drm/xe/xe_exec_queue.c
@@ -28,6 +28,7 @@
 #include "xe_macros.h"
 #include "xe_migrate.h"
 #include "xe_pm.h"
+#include "xe_tlb_inval.h"
 #include "xe_trace.h"
 #include "xe_uc_fw.h"
 #include "xe_vm.h"
@@ -166,38 +167,27 @@ static void __xe_exec_queue_free(struct xe_exec_queue *q)
 	kfree(q);
 }
 
-static int alloc_dep_schedulers(struct xe_device *xe, struct xe_exec_queue *q)
+static int alloc_dep_schedulers(struct xe_device *xe, struct xe_exec_queue *q,
+				u32 tlb_inval_mask)
 {
-	struct xe_tile *tile;
-	int i = 0, j;
-	u8 id;
+	unsigned int i;
 
-	for_each_tile(tile, xe, id) {
-		for (j = 0; j < (XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT + 1); ++j, ++i) {
-			struct xe_dep_scheduler *dep_scheduler;
-			struct xe_gt *gt;
-			struct workqueue_struct *wq;
+	for (i = 0; i < XE_EXEC_QUEUE_TLB_INVAL_COUNT; i++) {
+		struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
+		struct xe_dep_scheduler *dep_scheduler;
 
-			if (j == XE_EXEC_QUEUE_TLB_INVAL_PRIMARY_GT)
-				gt = tile->primary_gt;
-			else
-				gt = tile->media_gt;
-
-			if (!gt)
-				continue;
-
-			wq = gt->tlb_inval.job_wq;
+		if (!(tlb_inval_mask & BIT(i)))
+			continue;
 
 #define MAX_TLB_INVAL_JOBS	16	/* Picking a reasonable value */
-			dep_scheduler = xe_dep_scheduler_create(xe, wq, q->name,
-								MAX_TLB_INVAL_JOBS);
-			if (IS_ERR(dep_scheduler))
-				return PTR_ERR(dep_scheduler);
-
-			q->tlb_inval[i].dep_scheduler = dep_scheduler;
-		}
-	}
+		dep_scheduler = xe_dep_scheduler_create(xe, tlb_inval->job_wq,
+							q->name, MAX_TLB_INVAL_JOBS);
 #undef MAX_TLB_INVAL_JOBS
+		if (IS_ERR(dep_scheduler))
+			return PTR_ERR(dep_scheduler);
+
+		q->tlb_inval[i].dep_scheduler = dep_scheduler;
+	}
 
 	return 0;
 }
@@ -247,7 +237,7 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
 		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_NORMAL;
 
 	if (q->flags & (EXEC_QUEUE_FLAG_MIGRATE | EXEC_QUEUE_FLAG_VM)) {
-		err = alloc_dep_schedulers(xe, q);
+		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_gt_mask(xe));
 		if (err) {
 			__xe_exec_queue_free(q);
 			return ERR_PTR(err);
diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/xe/xe_exec_queue_types.h
index 44a41ddc7a05..e99f34c03a12 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
+++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
@@ -10,6 +10,7 @@
 
 #include <drm/gpu_scheduler.h>
 
+#include "xe_device_types.h"
 #include "xe_gpu_scheduler_types.h"
 #include "xe_hw_engine_types.h"
 #include "xe_hw_fence_types.h"
@@ -219,10 +220,7 @@ struct xe_exec_queue {
 		bool suspended;
 	} lr;
 
-#define XE_EXEC_QUEUE_TLB_INVAL_PRIMARY_GT	0
-#define XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT	1
-#define XE_EXEC_QUEUE_TLB_INVAL_COUNT	\
-	((XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT + 1) * 2)
+#define XE_EXEC_QUEUE_TLB_INVAL_COUNT	XE_MAX_TLB_INVAL
 
 	/** @tlb_inval: TLB invalidations exec queue state */
 	struct {
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 2af9258f74b1..bd14f883ccc1 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -840,7 +840,9 @@ static int xe_info_init_early(struct xe_device *xe,
 	xe->info.has_i2c = desc->has_i2c;
 	xe->info.has_llc = desc->has_llc;
 	xe->info.has_mert = desc->has_mert;
-	xe->info.has_page_reclaim_hw_assist = desc->has_page_reclaim_hw_assist;
+	xe->info.has_page_reclaim_hw_assist =
+		xe_configfs_primary_gt_allowed(to_pci_dev(xe->drm.dev)) &&
+		desc->has_page_reclaim_hw_assist;
 	xe->info.has_pm_pme = desc->has_pm_pme;
 	xe->info.has_pre_prod_wa = desc->has_pre_prod_wa;
 	xe->info.has_pt_mirror = desc->has_pt_mirror;
diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 0e0bf428df0f..4fce2ae0b4a4 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -2805,16 +2805,10 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
 		for_each_tlb_inval(q, i) {
 			struct xe_dep_scheduler *dep_scheduler =
 				q->tlb_inval[i].dep_scheduler;
-			struct xe_tile *tile =
-				&xe->tiles[i / XE_MAX_GT_PER_TILE];
-			struct xe_vm_pgtable_update_ops *pt_update_ops =
-				&vops->pt_update_ops[tile->id];
-			struct xe_page_reclaim_list *prl = &pt_update_ops->prl;
+			struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
 			struct xe_tlb_inval_job *ijob;
-			struct xe_gt *gt = i % XE_MAX_GT_PER_TILE ?
-				tile->media_gt : tile->primary_gt;
 
-			ijob = xe_tlb_inval_job_create(q, &gt->tlb_inval,
+			ijob = xe_tlb_inval_job_create(q, tlb_inval,
 						       dep_scheduler,
 						       vm, vops->start,
 						       vops->last, i);
@@ -2824,14 +2818,25 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
 			}
 
 			update.ijobs[i] = ijob;
+		}
 
-			/*
-			 * Only add page reclaim for the primary GT. Media GT
-			 * does not have any PPC to flush, so enabling the PPC
-			 * flush bit for media is effectively a NOP and provides
-			 * no performance benefit nor interfere with primary GT.
-			 */
-			if (xe_page_reclaim_list_valid(prl)) {
+		/*
+		 * Only add page reclaim for the primary GT. Media GT
+		 * does not have any PPC to flush, so enabling the PPC
+		 * flush bit for media is effectively a NOP and provides
+		 * no performance benefit nor interfere with primary GT.
+		 */
+		for_each_tile(tile, xe, j) {
+			struct xe_page_reclaim_list *prl =
+				&vops->pt_update_ops[j].prl;
+			struct xe_tlb_inval_job *ijob;
+
+			if (!xe_page_reclaim_list_valid(prl))
+				continue;
+
+			/* Skip if no job was created for the primary GT */
+			ijob = update.ijobs[tile->primary_gt->tlb_inval.id];
+			if (ijob) {
 				xe_tlb_inval_job_add_page_reclaim(ijob, prl);
 				/* Release ref from alloc, job will now handle it */
 				xe_page_reclaim_list_invalidate(prl);
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
index 50380b1e15e1..6b6a368fd4c4 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
@@ -5,6 +5,7 @@
 
 #include <drm/drm_managed.h>
 
+#include "xe_device.h"
 #include "xe_device_types.h"
 #include "xe_force_wake.h"
 #include "xe_gt_stats.h"
@@ -195,6 +196,10 @@ int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *x
 	if (IS_ERR(tlb_inval->timeout_wq))
 		return PTR_ERR(tlb_inval->timeout_wq);
 
+	xe_assert(xe, xe->tlb_inval.count < ARRAY_SIZE(xe->tlb_inval.list));
+	tlb_inval->id = xe->tlb_inval.count;
+	xe->tlb_inval.list[xe->tlb_inval.count++] = tlb_inval;
+
 	return drmm_add_action_or_reset(&xe->drm, tlb_inval_fini, tlb_inval);
 }
 
@@ -218,6 +223,24 @@ int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
 					 "gt-tlb-inval-job-wq");
 }
 
+/**
+ * xe_tlb_inval_gt_mask() - Mask of the GTs' TLB invalidations
+ * @xe: The xe device
+ *
+ * Return: Mask of the ids of every GT's TLB invalidation.
+ */
+u32 xe_tlb_inval_gt_mask(struct xe_device *xe)
+{
+	u32 tlb_inval_mask = 0;
+	struct xe_gt *gt;
+	u8 id;
+
+	for_each_gt(gt, xe, id)
+		tlb_inval_mask |= BIT(gt->tlb_inval.id);
+
+	return tlb_inval_mask;
+}
+
 /**
  * xe_tlb_inval_reset() - TLB invalidation reset
  * @tlb_inval: TLB invalidation client
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
index a8bb8fdf0646..d8f2bf85bf83 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.h
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
@@ -16,6 +16,7 @@ struct xe_guc;
 struct xe_vm;
 
 int xe_gt_tlb_inval_init_early(struct xe_gt *gt);
+u32 xe_tlb_inval_gt_mask(struct xe_device *xe);
 
 int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
 			     struct workqueue_struct *timeout_wq,
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval_types.h b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
index be0f8e99172e..eec95f1a8f29 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval_types.h
+++ b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
@@ -100,6 +100,8 @@ struct xe_tlb_inval {
 	struct xe_device *xe;
 	/** @ops: TLB invalidation ops */
 	const struct xe_tlb_inval_ops *ops;
+	/** @id: Index in the device's TLB invalidations */
+	u8 id;
 	/** @tlb_inval.seqno: TLB invalidation seqno, protected by CT lock */
 #define TLB_INVALIDATION_SEQNO_MAX	0x100000
 #define TLB_INVALIDATION_SEQNO_INVALID	TLB_INVALIDATION_SEQNO_MAX
-- 
2.43.0

