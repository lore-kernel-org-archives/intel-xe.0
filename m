Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B40606A323
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V98c1Dr5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C4AE1131E8;
	Thu, 17 Dec 2026 15:50:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C4DA1131EB
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797522636; x=1829058636;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=7b1knrVOD3r4tC1ol+muc+1T4ctMr3Sn5+k2QKjhUIg=;
 b=V98c1Dr5lfw2QvJLWMzJnT2X8PxgGbpNC3s799hZs1oOnfVpr1wM9E45
 kJpSedK2g6pJG5F/3Ke+fjeg3NS+9fNy8B4tZM+twSAnE8YtMfDdehh3y
 P3fXYYLS/9/DDfduZVTIC7twBdHoCZUHWF6E5RottUJgn5GcTE69tlZr2
 a1jT/75VARRMbDNBGgrC0NVeqZNFXSACke4Ify0GMj+iLJjmfWDHnv4aO
 t6S+TOApHwMWG5UApHTcIXQxW8vcyW4lrWpP4Ffa5tHIVQ1FDzDnax7lR
 PwHvkRvSfk5lF2pjZWz36dG1e8ooegM/gRKF26E41/N1dJXXUJuq6hFYb A==;
X-CSE-ConnectionGUID: BRsGmNv/TBm0d4dd10f7SA==
X-CSE-MsgGUID: jn0oyEalS1i2t0Zwu4WZ4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6525835"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6525835"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:34 -0800
X-CSE-ConnectionGUID: AzJUtxGTTnW+PQZASs5cUQ==
X-CSE-MsgGUID: kcUYCkerRkud9joACYDwVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17591742"
Received: from zzombora-mobl1 (HELO [192.168.0.182]) ([10.245.244.46])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:33 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Thu, 17 Dec 2026 15:49:34 +0000
Subject: [PATCH v3 3/6] drm/xe/vm: make PREFETCH to TT sticky
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drm-tip-v3-3-dba2e94b3d37@intel.com>
References: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
In-Reply-To: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Auld <matthew.auld@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When userspace explicitly requests DRM_XE_VM_BIND_OP_PREFETCH to system
memory (XE_PL_TT), xe_bo_migrate() moves the buffer object to TT.
However, because XE_PL_TT is marked with TTM_PL_FLAG_FALLBACK in the
buffer's default placement (introduced in commit 5c87fee3c96c ("drm/xe:
Attempt to bring bos back to VRAM after eviction")), any subsequent
validation during exec immediately migrates the buffer back to VRAM,
completely undoing the userspace prefetch request.

Use xe_bo_migrate_tt_sticky() with XE_BO_STICKY_TT_PREFETCH when
prefetching to XE_PL_TT so that the buffer remains resident in system
memory across subsequent validations, and unwind the prefetch sticky bit
if the VM_BIND transaction fails or retries.

v2 (Sashiko):
  - Track PREFETCH stickiness with a dedicated XE_BO_STICKY_TT_PREFETCH
    bit so xe_dma_buf_detach() cannot clear a userspace TT prefetch
  - Track newly set prefetch stickiness per-op with
    XE_VMA_OP_PREFETCH_STICKY_TT and clear it on VM_BIND failure or
    contention/OOM retry while the BO locks are still held

Reported-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Fixes: 5c87fee3c96c ("drm/xe: Attempt to bring bos back to VRAM after eviction")
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: <stable@vger.kernel.org> # v6.12+
---
 drivers/gpu/drm/xe/xe_bo.h       |  1 +
 drivers/gpu/drm/xe/xe_vm.c       | 43 ++++++++++++++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_vm_types.h |  2 ++
 3 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 417e7587b4b2..05144fa9d8b3 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -436,6 +436,7 @@ uint64_t vram_region_gpu_offset(struct ttm_resource *res);
 bool xe_bo_can_migrate(struct xe_bo *bo, u32 mem_type);
 
 #define XE_BO_STICKY_TT_DMABUF		BIT(0)
+#define XE_BO_STICKY_TT_PREFETCH	BIT(1)
 
 int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *ctc,
 		  struct drm_exec *exec);
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca556..c2df8ad29f63 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -3517,7 +3517,19 @@ static int op_lock_and_prep(struct drm_exec *exec, struct xe_vm *vm,
 				mem_type = region_to_mem_type[region];
 			}
 
-			err = xe_bo_migrate(bo, mem_type, NULL, exec);
+			if (mem_type == XE_PL_TT) {
+				bool had_sticky = bo->sticky_tt &
+						  XE_BO_STICKY_TT_PREFETCH;
+
+				err = xe_bo_migrate_tt_sticky(bo,
+							      XE_BO_STICKY_TT_PREFETCH,
+							      NULL, exec);
+				if (!err && !had_sticky &&
+				    (bo->sticky_tt & XE_BO_STICKY_TT_PREFETCH))
+					op->flags |= XE_VMA_OP_PREFETCH_STICKY_TT;
+			} else {
+				err = xe_bo_migrate(bo, mem_type, NULL, exec);
+			}
 		}
 		break;
 	}
@@ -3548,6 +3560,21 @@ static int vm_bind_ioctl_ops_prefetch_ranges(struct xe_vm *vm,
 	return 0;
 }
 
+static void vm_bind_ioctl_ops_unwind_prefetch(struct xe_vma_ops *vops)
+{
+	struct xe_vma_op *op;
+
+	list_for_each_entry(op, &vops->list, link) {
+		if (op->flags & XE_VMA_OP_PREFETCH_STICKY_TT) {
+			struct xe_vma *vma = gpuva_to_vma(op->base.prefetch.va);
+
+			xe_bo_reset_sticky_placement(xe_vma_bo(vma),
+						     XE_BO_STICKY_TT_PREFETCH);
+			op->flags &= ~XE_VMA_OP_PREFETCH_STICKY_TT;
+		}
+	}
+}
+
 static int vm_bind_ioctl_ops_lock_and_prep(struct drm_exec *exec,
 					   struct xe_vm *vm,
 					   struct xe_vma_ops *vops)
@@ -3562,16 +3589,22 @@ static int vm_bind_ioctl_ops_lock_and_prep(struct drm_exec *exec,
 	list_for_each_entry(op, &vops->list, link) {
 		err = op_lock_and_prep(exec, vm, vops, op);
 		if (err)
-			return err;
+			goto err_unwind;
 	}
 
 #ifdef TEST_VM_OPS_ERROR
 	if (vops->inject_error &&
-	    vm->xe->vm_inject_error_position == FORCE_OP_ERROR_LOCK)
-		return -ENOSPC;
+	    vm->xe->vm_inject_error_position == FORCE_OP_ERROR_LOCK) {
+		err = -ENOSPC;
+		goto err_unwind;
+	}
 #endif
 
 	return 0;
+
+err_unwind:
+	vm_bind_ioctl_ops_unwind_prefetch(vops);
+	return err;
 }
 
 static void op_trace(struct xe_vma_op *op)
@@ -3778,6 +3811,8 @@ static struct dma_fence *vm_bind_ioctl_ops_execute(struct xe_vm *vm,
 		if (IS_ERR(fence)) {
 			if (PTR_ERR(fence) == -ENODATA)
 				vm_bind_ioctl_ops_fini(vm, vops, NULL);
+			else
+				vm_bind_ioctl_ops_unwind_prefetch(vops);
 			return fence;
 		}
 
diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
index 9e11c1142c3c..7eb68f10c34f 100644
--- a/drivers/gpu/drm/xe/xe_vm_types.h
+++ b/drivers/gpu/drm/xe/xe_vm_types.h
@@ -520,6 +520,8 @@ enum xe_vma_op_flags {
 	XE_VMA_OP_PREV_COMMITTED	= BIT(1),
 	/** @XE_VMA_OP_NEXT_COMMITTED: Next VMA operation committed */
 	XE_VMA_OP_NEXT_COMMITTED	= BIT(2),
+	/** @XE_VMA_OP_PREFETCH_STICKY_TT: Prefetch set sticky TT bit */
+	XE_VMA_OP_PREFETCH_STICKY_TT	= BIT(3),
 };
 
 /** enum xe_vma_subop - VMA sub-operation */

-- 
2.56.1

