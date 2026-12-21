Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCEA606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OXgMwrtY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 146EB10E999;
	Mon, 21 Dec 2026 15:51:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00C7510E4A7
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797868280; x=1829404280;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=hQnbnCECalGZk1jYzItCn4Mp5xQ3VgNJ8LYX7ERKVaM=;
 b=OXgMwrtYOZNJohxOByjWB6jhjZ3p5KFNalT/s06nKGcLfxM6sm6oVHxG
 f65dogj2wQW9O348qXEy16i5y1foO5qkUaLWDx0CX8DA1OhLAVMJewydj
 D3cBgZ3jHv/BZ5gP6PZyLZbIaHaOH9Ydxq5dq0a0LojY+3RfV4XawafX6
 4tvVe3vVk9Kv5yXC7sl9J3ftj5v4jArs6Rhmzn6esupVx2qiWH2sGiRr+
 HU+zngRiBG1b3kK3S7GWwwMicG4I4MjQjweC+wWuLzXObfe7kxke0vZms
 okgd4OuOXMtVNfpKxURL7KHEEa3/cdt6dFAYW/hvQUYLnLwqUQ4VHP1xB A==;
X-CSE-ConnectionGUID: p9vZytD9TPyKnj9TvLyJXg==
X-CSE-MsgGUID: K/OeTE9JSvG+6UtrSgVF5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6933864"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6933864"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:20 -0800
X-CSE-ConnectionGUID: CL8W05RaRfCDp3J8M5Q0Cg==
X-CSE-MsgGUID: ULphB+A5Q9CsdrpeWhYlDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18844833"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:19 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Mon, 21 Dec 2026 15:49:28 +0000
Subject: [PATCH 1/6] drm/xe/pagefault: drop vm->lock across -EAGAIN retries
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-numa-userptr-fault-mode-v1-1-643450ccc271@intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
In-Reply-To: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org, Matthew Auld <matthew.auld@intel.com>
X-Mailer: b4 0.14.3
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

xe_pagefault_handle_vma() currently loops in place on -EAGAIN from
xe_vma_userptr_pin_pages() and xe_vma_rebind() while holding
vma->fault_lock and vm->lock in read mode. Since commit 457a17202e25
("drm/xe/userptr: Make the repin retry loop non-fatal"), userptr repin
retries can span up to userptr_repin_timeout_ms (30s by default on NUMA
systems, or indefinitely when set to 0).

Return -EAGAIN from xe_pagefault_handle_vma() so vma->fault_lock is
released and retry from xe_pagefault_service() after dropping vm->lock,
re-checking VM closure and re-looking up the VMA on each attempt. Guard
the VMA pagefault stats and tracepoint so retries are not double-counted.

Fixes: 457a17202e25 ("drm/xe/userptr: Make the repin retry loop non-fatal")
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_pagefault.c | 114 ++++++++++++++++++++------------------
 1 file changed, 61 insertions(+), 53 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index fdc20ddfac27..038d09557041 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -146,7 +146,8 @@ static int xe_pagefault_begin(struct drm_exec *exec, struct xe_vma *vma,
 }
 
 static int xe_pagefault_handle_vma(struct xe_gt *gt, struct xe_vma *vma,
-				   struct xe_pagefault *pf, bool atomic)
+				   struct xe_pagefault *pf, bool atomic,
+				   bool retry)
 {
 	struct xe_vm *vm = xe_vma_vm(vma);
 	struct xe_tile *tile = gt_to_tile(gt);
@@ -167,11 +168,13 @@ static int xe_pagefault_handle_vma(struct xe_gt *gt, struct xe_vma *vma,
 		return -EACCES;
 	}
 
-	xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_COUNT, 1);
-	xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_KB,
-			 xe_vma_size(vma) / SZ_1K);
+	if (!retry) {
+		xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_COUNT, 1);
+		xe_gt_stats_incr(gt, XE_GT_STATS_ID_VMA_PAGEFAULT_KB,
+				 xe_vma_size(vma) / SZ_1K);
 
-	trace_xe_vma_pagefault(vma);
+		trace_xe_vma_pagefault(vma);
+	}
 
 	guard(mutex)(&vma->fault_lock);
 
@@ -183,58 +186,52 @@ static int xe_pagefault_handle_vma(struct xe_gt *gt, struct xe_vma *vma,
 		return 0;
 	}
 
-	do {
-		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
+	if (xe_vma_is_userptr(vma) &&
+	    xe_vma_userptr_check_repin(to_userptr_vma(vma))) {
+		struct xe_userptr_vma *uvma = to_userptr_vma(vma);
 
-		if (xe_vma_is_userptr(vma) &&
-		    xe_vma_userptr_check_repin(to_userptr_vma(vma))) {
-			struct xe_userptr_vma *uvma = to_userptr_vma(vma);
-
-			err = xe_vma_userptr_pin_pages(uvma);
-			if (err == -EAGAIN) {
-				cond_resched();
-				continue;
-			}
-			if (err) {
+		err = xe_vma_userptr_pin_pages(uvma);
+		if (err) {
+			if (err != -EAGAIN)
 				xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_USERPTR_PIN);
-				return err;
-			}
+			return err;
+		}
+	}
+
+	/* Lock VM and BOs dma-resv */
+	xe_validation_ctx_init(&ctx, &vm->xe->val, &exec,
+			       (struct xe_val_flags) {});
+	drm_exec_until_all_locked(&exec) {
+		struct xe_bo *bo = xe_vma_bo(vma);
+
+		err = xe_pagefault_begin(&exec, vma, tile->mem.vram,
+					 needs_vram == 1);
+		drm_exec_retry_on_contention(&exec);
+		xe_validation_retry_on_oom(&ctx, &err);
+		if (err) {
+			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_VALIDATE);
+			break;
 		}
 
-		/* Lock VM and BOs dma-resv */
-		xe_validation_ctx_init(&ctx, &vm->xe->val, &exec,
-				       (struct xe_val_flags) {});
-		drm_exec_until_all_locked(&exec) {
-			struct xe_bo *bo = xe_vma_bo(vma);
-
-			err = xe_pagefault_begin(&exec, vma, tile->mem.vram,
-						 needs_vram == 1);
-			drm_exec_retry_on_contention(&exec);
+		/* Bind VMA only to the GT that has faulted */
+		trace_xe_vma_pf_bind(vma);
+		xe_vm_set_validation_exec(vm, &exec);
+		fence = xe_vma_rebind(vm, vma, BIT(tile->id));
+		xe_vm_set_validation_exec(vm, NULL);
+		if (IS_ERR(fence)) {
+			err = PTR_ERR(fence);
 			xe_validation_retry_on_oom(&ctx, &err);
-			if (err) {
-				xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_VALIDATE);
-				break;
-			}
-
-			/* Bind VMA only to the GT that has faulted */
-			trace_xe_vma_pf_bind(vma);
-			xe_vm_set_validation_exec(vm, &exec);
-			fence = xe_vma_rebind(vm, vma, BIT(tile->id));
-			xe_vm_set_validation_exec(vm, NULL);
-			if (IS_ERR(fence)) {
-				err = PTR_ERR(fence);
-				xe_validation_retry_on_oom(&ctx, &err);
+			if (err != -EAGAIN)
 				xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_REBIND);
-				break;
-			}
-
-			if (bo) {
-				scoped_guard(spinlock, &vm->xe->ttm.lru_lock)
-					xe_bo_bump_lru_locked(bo);
-			}
+			break;
 		}
-		xe_validation_ctx_fini(&ctx);
-	} while (err == -EAGAIN);
+
+		if (bo) {
+			scoped_guard(spinlock, &vm->xe->ttm.lru_lock)
+				xe_bo_bump_lru_locked(bo);
+		}
+	}
+	xe_validation_ctx_fini(&ctx);
 
 	if (!err) {
 		/* Give hint to immediately ack faults */
@@ -280,9 +277,9 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 	struct xe_gt *gt = pf->gt;
 	struct xe_device *xe = gt_to_xe(gt);
 	struct xe_vm *vm;
-	struct xe_vma *vma = NULL;
+	struct xe_vma *vma;
 	int err;
-	bool atomic;
+	bool atomic, retry = false;
 	u32 asid = FIELD_GET(XE_PAGEFAULT_ASID_MASK, pf->consumer.id);
 
 	/* Producer flagged this fault to be nacked */
@@ -300,6 +297,10 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 
 	xe_migrate_ulls_enter(gt_to_tile(gt)->migrate);
 
+retry:
+	vma = NULL;
+	xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
+
 	down_read(&vm->lock);
 
 	if (xe_vm_is_closed(vm)) {
@@ -328,9 +329,16 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 		err = xe_svm_handle_pagefault(vm, vma, pf, gt,
 					      xe_pagefault_addr(pf), atomic);
 	else
-		err = xe_pagefault_handle_vma(gt, vma, pf, atomic);
+		err = xe_pagefault_handle_vma(gt, vma, pf, atomic, retry);
 
 unlock_vm:
+	if (err == -EAGAIN) {
+		up_read(&vm->lock);
+		retry = true;
+		cond_resched();
+		goto retry;
+	}
+
 	if (err)
 		trace_xe_pagefault_fail(xe, vm, vma, asid,
 					xe_pagefault_addr(pf),

-- 
2.56.1

