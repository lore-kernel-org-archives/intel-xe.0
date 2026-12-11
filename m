Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF8C606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 00:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BXInXU/x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6FDD10E11D;
	Fri, 11 Dec 2026 00:10:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F36710E151
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 00:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796947848; x=1828483848;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=F8SjFNCmZ++3gVTa5YrIqkZTmhG3t7f1t58pwCMKtt4=;
 b=BXInXU/xYDBUiBrdRL/YNEUXhSLIe1BB1IGOUgPrv3+cSPJ09W/2n1KX
 WuMtmFTy8LOwXmWq9AJKrh89yiyAiwdufaud5krd0eqMp5NAwtcHbpug0
 zCrSVLF/8Krh6/NqVepynikwgSDjXEBw4hnZZ5FTJzMVXFuKcQtzHRshm
 8gotpmHOyhQuYWBkteFqmOlN7m4kWMwNOQu2mfA8J8SffXoe4a7gVMWfD
 ywQJkfr9kR+g/GAsNphA1LRFOLRteHAzBlPnfT+Q+JroSZJqhj3yZelNh
 Vx+1AIHI9kf9GL/yfuGH4wzGYjAa6GRBmTHjKFYgq/5T/pPlZzek1o+SW Q==;
X-CSE-ConnectionGUID: 3MnwXbeOTtm5nllJiJt3pQ==
X-CSE-MsgGUID: d9Jb2F9iS72V8DVAl5A5uA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5867141"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5867141"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 16:10:43 -0800
X-CSE-ConnectionGUID: INOoGQu3Q/yxFGWnYQMh1w==
X-CSE-MsgGUID: lRitUOK+T+26K/KrVGzDGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15829061"
Received: from dut6290acmr.fm.intel.com ([10.36.24.111])
 by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 16:10:42 -0800
From: Brian Nguyen <brian3.nguyen@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com,
	Brian Nguyen <brian3.nguyen@intel.com>
Subject: [PATCH v2 1/6] drm/xe: Allow TLB invalidation clients with a non-GT
 backend
Date: Thu, 10 Dec 2026 16:10:43 -0800
Message-ID: <20261211001041.2772922-9-brian3.nguyen@intel.com>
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

The TLB invalidation frontend currently ties every client to a GT
and an associated GuC backend. However, this is a blind assumption
and shouldn't be expected.

Split out the frontend initialization of various locks and workqueues
from the initial call to the backend into a common function,
allowing for specific backends to define their own tlb_inval
initialization without being tied to a GT.

Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
---
 drivers/gpu/drm/xe/xe_tlb_inval.c | 43 +++++++++++++++++++++++--------
 drivers/gpu/drm/xe/xe_tlb_inval.h |  4 +++
 2 files changed, 36 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
index 1fd39434dc0e..a194ec7d9081 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
@@ -166,20 +166,24 @@ static void primelockdep(struct xe_tlb_inval *tlb_inval)
 }
 
 /**
- * xe_gt_tlb_inval_init_early() - Initialize TLB invalidation state
- * @gt: GT structure
+ * xe_tlb_inval_init_common() - Initialize TLB invalidation state
+ * @tlb_inval: TLB invalidation state, its backend @ops and @private set
+ * @xe: The xe device
+ * @timeout_wq: Workqueue for the fence timeouts
+ * @job_wq_name: Name of its job workqueue
  *
- * Initialize TLB invalidation state, purely software initialization, should
- * be called once during driver load.
+ * Initialize the software state required for TLB invalidation.
  *
- * Return: 0 on success, negative error code on error.
+ * Return: 0 on success, negative error code on failure.
  */
-int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
+int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
+			     struct workqueue_struct *timeout_wq,
+			     const char *job_wq_name)
 {
-	struct xe_device *xe = gt_to_xe(gt);
-	struct xe_tlb_inval *tlb_inval = &gt->tlb_inval;
 	int err;
 
+	xe_assert(xe, tlb_inval->ops);
+
 	tlb_inval->xe = xe;
 	tlb_inval->seqno = 1;
 	INIT_LIST_HEAD(&tlb_inval->pending_fences);
@@ -194,19 +198,36 @@ int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
 	primelockdep(tlb_inval);
 
 	tlb_inval->job_wq = drmm_alloc_ordered_workqueue(&xe->drm,
-							 "gt-tbl-inval-job-wq",
+							 job_wq_name,
 							 WQ_MEM_RECLAIM);
 	if (IS_ERR(tlb_inval->job_wq))
 		return PTR_ERR(tlb_inval->job_wq);
 
-	tlb_inval->timeout_wq = gt->ordered_wq;
+	tlb_inval->timeout_wq = timeout_wq;
 	if (IS_ERR(tlb_inval->timeout_wq))
 		return PTR_ERR(tlb_inval->timeout_wq);
 
+	return drmm_add_action_or_reset(&xe->drm, tlb_inval_fini, tlb_inval);
+}
+
+/**
+ * xe_gt_tlb_inval_init_early() - Initialize TLB invalidation state
+ * @gt: GT structure
+ *
+ * Initialize TLB invalidation state, purely software initialization, should
+ * be called once during driver load.
+ *
+ * Return: 0 on success, negative error code on error.
+ */
+int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
+{
+	struct xe_tlb_inval *tlb_inval = &gt->tlb_inval;
+
 	/* XXX: Blindly setting up backend to GuC */
 	xe_guc_tlb_inval_init_early(&gt->uc.guc, tlb_inval);
 
-	return drmm_add_action_or_reset(&xe->drm, tlb_inval_fini, tlb_inval);
+	return xe_tlb_inval_init_common(tlb_inval, gt_to_xe(gt), gt->ordered_wq,
+					 "gt-tlb-inval-job-wq");
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
index 665072b4b81d..a8bb8fdf0646 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.h
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
@@ -10,12 +10,16 @@
 
 #include "xe_tlb_inval_types.h"
 
+struct xe_device;
 struct xe_gt;
 struct xe_guc;
 struct xe_vm;
 
 int xe_gt_tlb_inval_init_early(struct xe_gt *gt);
 
+int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
+			     struct workqueue_struct *timeout_wq,
+			     const char *job_wq_name);
 void xe_tlb_inval_reset(struct xe_tlb_inval *tlb_inval);
 int xe_tlb_inval_all(struct xe_tlb_inval *tlb_inval,
 		     struct xe_tlb_inval_fence *fence);
-- 
2.43.0

