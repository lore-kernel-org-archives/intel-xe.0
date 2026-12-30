Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69252606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 23:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=azRQyXID
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2700D10E035;
	Wed, 30 Dec 2026 23:21:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B45CB10E035
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 23:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798672886; x=1830208886;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=4WH32VRjRIzHiM4bi+6XgEbgtHOTASpj2yUYm/EEXac=;
 b=azRQyXID70vFWwsq7FfFO7+xqXid7nBZNdNgpGAc1602QDMYbahBCZZ2
 gfQuY1rKHBW97JFNsF0o9fpVmv/AsixQT7pPhN+lOl+s46XUxA9+guUeV
 Xwdi6wmp1DvuoAQGCn+lq3/AmhWRyXXOhY3ucJbMsmJaG3cL4bg6y2rhH
 rBIwAoxGgXVK8i1UsYtVkdO4qv9mrc9bAMqjWy1f1M9QH0ylOBHmqylhY
 GPaDwbCupz6CU4jC23GClC3NAwSmY7AYfjau+qKJDQ2cJNeHUyn87f9+b
 BCvnq3WsTdFcuiM08L7SsghZpmChnRQj49hVZ9SaqfkacVoIdKneb6/Eh g==;
X-CSE-ConnectionGUID: 2MccRJ0kS7Wm/ZrVbxx9rA==
X-CSE-MsgGUID: OGLbEc2ERuOfU16VQzpc4w==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7637534"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7637534"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 15:21:26 -0800
X-CSE-ConnectionGUID: P4SjXxElRaeL3bavnuHGmw==
X-CSE-MsgGUID: //c0y402ScSusksWYYyfhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20826571"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by fmviesa005.fm.intel.com with ESMTP; 30 Dec 2026 15:21:25 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Fei Yang <fei.yang@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH] drm/xe/guc: Complete pending TLB invalidations when stopping
 CT
Date: Wed, 30 Dec 2026 15:21:23 -0800
Message-ID: <20261230232123.784125-1-zongyao.bai@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit c20678d43df7 ("drm/xe/guc: Reset TLB invalidation state in submit
fini") resets the TLB invalidation state after stopping CT in
guc_submit_fini(), but the suspend path, xe_uc_suspend() -> xe_uc_stop(),
still stops CT without doing so. Done messages for invalidations still in
flight are then lost, and the fences only complete when the TDR fires,
which reports a timeout and captures a devcoredump of a healthy device.

Call xe_tlb_inval_reset() from xe_guc_ct_stop() so every CT stop
completes pending invalidations, and drop the now redundant calls in
its callers.

Fixes: c20678d43df7 ("drm/xe/guc: Reset TLB invalidation state in submit fini")
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Fei Yang <fei.yang@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
---
 drivers/gpu/drm/xe/xe_gt.c          | 4 ----
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 2 --
 drivers/gpu/drm/xe/xe_guc_ct.c      | 6 +++++-
 drivers/gpu/drm/xe/xe_guc_submit.c  | 2 --
 4 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
index a4c2e7b6a7bd..58fa2fa0771d 100644
--- a/drivers/gpu/drm/xe/xe_gt.c
+++ b/drivers/gpu/drm/xe/xe_gt.c
@@ -928,7 +928,6 @@ void xe_gt_flr_prepare(struct xe_gt *gt)
 
 	xe_uc_flr_prepare(&gt->uc);
 	xe_pagefault_reset(gt_to_xe(gt), gt);
-	xe_tlb_inval_reset(&gt->tlb_inval);
 }
 
 /**
@@ -992,8 +991,6 @@ static void gt_reset_worker(struct work_struct *w)
 
 	xe_uc_stop(&gt->uc);
 
-	xe_tlb_inval_reset(&gt->tlb_inval);
-
 	err = do_gt_reset(gt);
 	if (err)
 		goto err_out;
@@ -1240,7 +1237,6 @@ static void gt_wedge_worker(struct work_struct *w)
 	struct xe_gt *gt = container_of(w, typeof(*gt), wedge.worker);
 
 	xe_uc_wedge_declare(&gt->uc);
-	xe_tlb_inval_reset(&gt->tlb_inval);
 	xe_pm_runtime_put(gt_to_xe(gt));
 }
 
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index f28af714e784..70edec1d742a 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -38,7 +38,6 @@
 #include "xe_sriov_vf.h"
 #include "xe_sriov_vf_ccs.h"
 #include "xe_tile_sriov_vf.h"
-#include "xe_tlb_inval.h"
 #include "xe_uc_fw.h"
 #include "xe_wa.h"
 #include "xe_wedge.h"
@@ -1377,7 +1376,6 @@ static bool vf_post_migration_shutdown(struct xe_gt *gt)
 
 	xe_guc_ct_flush_and_stop(&gt->uc.guc.ct);
 	xe_guc_submit_pause_vf(&gt->uc.guc);
-	xe_tlb_inval_reset(&gt->tlb_inval);
 
 	return false;
 }
diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
index 121955ac4abf..120f333d62e0 100644
--- a/drivers/gpu/drm/xe/xe_guc_ct.c
+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
@@ -36,6 +36,7 @@
 #include "xe_pm.h"
 #include "xe_sleep.h"
 #include "xe_sriov_vf.h"
+#include "xe_tlb_inval.h"
 #include "xe_trace_guc.h"
 #include "xe_wedge.h"
 
@@ -830,7 +831,9 @@ void xe_guc_ct_flush_and_stop(struct xe_guc_ct *ct)
  * xe_guc_ct_stop - Set GuC to stopped state
  * @ct: the &xe_guc_ct
  *
- * Set GuC CT to stopped state, stop g2h handler, and clear any outstanding g2h
+ * Set GuC CT to stopped state, stop g2h handler, and clear any outstanding g2h.
+ * Outstanding TLB invalidations are completed too, as their done messages can no
+ * longer be received.
  */
 void xe_guc_ct_stop(struct xe_guc_ct *ct)
 {
@@ -839,6 +842,7 @@ void xe_guc_ct_stop(struct xe_guc_ct *ct)
 
 	guc_ct_change_state(ct, XE_GUC_CT_STATE_STOPPED);
 	stop_g2h_handler(ct);
+	xe_tlb_inval_reset(&ct_to_gt(ct)->tlb_inval);
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2d4134a2c4e0..3921b37793de 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -48,7 +48,6 @@
 #include "xe_ring_ops_types.h"
 #include "xe_sched_job.h"
 #include "xe_sleep.h"
-#include "xe_tlb_inval.h"
 #include "xe_trace.h"
 #include "xe_uc_fw.h"
 #include "xe_vm.h"
@@ -267,7 +266,6 @@ static void guc_submit_fini(void *arg)
 
 	/* Forcefully kill any remaining exec queues */
 	xe_guc_ct_stop(&guc->ct);
-	xe_tlb_inval_reset(&guc_to_gt(guc)->tlb_inval);
 	guc_submit_reset_prepare(guc);
 	xe_guc_softreset(guc);
 	xe_guc_submit_stop(guc);

base-commit: 956b03b2ecdd6305e204079df5d78236c049da40
-- 
2.43.0

