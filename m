Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19F9606A6A1
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 10:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k58zk9Bz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99C1510E046;
	Mon, 30 Nov 2026 10:29:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4188F10E046
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 10:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796034540; x=1827570540;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=dE0iq0HS0cVPeaLCEcT4UJlBQqDoLIfYadWF9EBolEU=;
 b=k58zk9BzvYfic6cc7qd9wKTU+sekMeyLckWYTyZ1TWVPyQpHV3kedRlV
 lC81UJWOybi6FGiHOs7TKnlGJEAlL4emQjA8Ro/KG93xL+yNj9HfDkzrz
 ruEK8LEfK0sJfLxzdz69Rj8FtEIRtr5IyG2KQfNTMNxDtYg4OSE83YinI
 DP2oNPvjTIujVIkjM+QKZgvoPS4D+4aWcFreRkjK8W2Gt6IzQH07BCOBT
 Mo5SyJAZstBSHwxlCrnURHHeFLMAT/PAMfey+bjMcXliCDa8wyUlyUIzb
 vTS5i3n/2i7JlRbdc+loHnigA/xd4Aa+BOoXmzSzqPJms1vTmpnOpshOC w==;
X-CSE-ConnectionGUID: BwxTqoomSxqY4pWXyhtmcg==
X-CSE-MsgGUID: 2BR/F2UCQPqR2GY0szrXrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4758862"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4758862"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:28:59 -0800
X-CSE-ConnectionGUID: DLldBn8xQi+Y0A5wvxP1eA==
X-CSE-MsgGUID: e91aw6rRQTaiROVr/ehykg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4420842"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:28:59 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com,
	Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH] drm/xe: Hold VM reference in preempt rebind worker
Date: Mon, 30 Nov 2026 15:58:38 +0530
Message-ID: <20261130102837.4056493-2-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vm_destroy_work_func() runs on a WQ_MEM_RECLAIM workqueue and currently
flushes vm->preempt.rebind_work, which is queued on the non-reclaim
rebind_wq. This triggers a workqueue flush dependency warning:

  workqueue: WQ_MEM_RECLAIM xe-destroy-wq:vm_destroy_work_func [xe] is flushing !WQ_MEM_RECLAIM xe-ordered-wq:preempt_rebind_work_func [xe]
  WARNING: kernel/workqueue.c:3921 at check_flush_dependency.part.0+0xd9/0x110

Take a VM reference when queuing vm->preempt.rebind_work and drop it
when preempt_rebind_work_func() exits. Since the VM cannot be destroyed
while rebind_work is pending or running, drop the redundant flush_work()
from vm_destroy_work_func().

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c | 11 +++++------
 drivers/gpu/drm/xe/xe_vm.h |  5 +++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index ab138d495f3f..547d2c2980a7 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -586,14 +586,14 @@ static void preempt_rebind_work_func(struct work_struct *w)
 	if (xe_vm_is_closed_or_banned(vm)) {
 		up_write(&vm->lock);
 		trace_xe_vm_rebind_worker_exit(vm);
-		return;
+		goto out_put_vm;
 	}
 
 	if (!try_wait_for_completion(&vm->xe->pm_block) && vm_suspend_rebind_worker(vm)) {
 		up_write(&vm->lock);
 		/* We don't actually block but don't make progress. */
 		xe_pm_might_block_on_suspend();
-		return;
+		goto out_put_vm;
 	}
 
 	if (xe_vm_userptr_check_repin(vm)) {
@@ -669,7 +669,7 @@ static void preempt_rebind_work_func(struct work_struct *w)
 		free_preempt_fences(&preempt_fences);
 		xe_vm_queue_rebind_worker(vm);
 		trace_xe_vm_rebind_worker_exit(vm);
-		return;
+		goto out_put_vm;
 	}
 
 	xe_vm_rebind_worker_reset_inject(vm);
@@ -683,6 +683,8 @@ static void preempt_rebind_work_func(struct work_struct *w)
 	free_preempt_fences(&preempt_fences);
 
 	trace_xe_vm_rebind_worker_exit(vm);
+out_put_vm:
+	xe_vm_put(vm);
 }
 
 /**
@@ -2109,9 +2111,6 @@ static void vm_destroy_work_func(struct work_struct *w)
 	/* xe_vm_close_and_put was not called? */
 	xe_assert(xe, !vm->size);
 
-	if (xe_vm_in_preempt_fence_mode(vm))
-		flush_work(&vm->preempt.rebind_work);
-
 	mutex_destroy(&vm->snap_mutex);
 
 	if (vm->flags & XE_VM_FLAG_LR_MODE)
diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
index ed590bad892c..1917deca4679 100644
--- a/drivers/gpu/drm/xe/xe_vm.h
+++ b/drivers/gpu/drm/xe/xe_vm.h
@@ -262,8 +262,9 @@ int xe_vm_validate_protected(struct xe_vm *vm);
 static inline void xe_vm_queue_rebind_worker(struct xe_vm *vm)
 {
 	xe_assert(vm->xe, xe_vm_in_preempt_fence_mode(vm));
-	queue_work_node(dev_to_node(vm->xe->drm.dev), vm->xe->rebind_wq,
-			&vm->preempt.rebind_work);
+	if (queue_work_node(dev_to_node(vm->xe->drm.dev), vm->xe->rebind_wq,
+			    &vm->preempt.rebind_work))
+		xe_vm_get(vm);
 }
 
 /**
-- 
2.52.0

