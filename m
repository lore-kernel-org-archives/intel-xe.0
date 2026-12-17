Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DFF606A323
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ak5pLnRd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F2F81131FE;
	Thu, 17 Dec 2026 15:50:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 373341131E2
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797522633; x=1829058633;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=lgUqsXTZLcVlMBBgflsC/8HJ6MULTmnjzc8JQnF1K84=;
 b=ak5pLnRd8LDUTB7U0L4hLHNWShARXMU4Qcmme+l65lUn4uydarHOGE8R
 CE6+2xcvm6iPQIkwHJn0YGfBUyIg34YB5eRys0RW+DSEkJI+NljY8dBeN
 OqDH119MhP6JVo9IeopzqjxdOWWq+4rF8xuGjDdw+2NMRLr6Zqp/JWVWi
 620zF6Rjj1Nb5aB/5zmQVCazy40e8k1tvw9kZLI1feCqvd+hQBE/Mzcq6
 o9rfCYSQs0RsDWszIVa0Rg7xztxBANMfqdp6YV3UKmz13wmzWWxWiYjnA
 HqNGUVh+x+Y0nCPGzZ91VColc4qzGHS9IA6A/lLY4v0Lj2xVU7oUbERWj w==;
X-CSE-ConnectionGUID: SxkQNfW6TT2imlJMVuYyRA==
X-CSE-MsgGUID: Eikju5eSQyqAJs8INNUyIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6525834"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6525834"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:33 -0800
X-CSE-ConnectionGUID: 1sEQYA4iScWAGz19yQNzHg==
X-CSE-MsgGUID: CjwrBuFiQW6RfD303LhBEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17591725"
Received: from zzombora-mobl1 (HELO [192.168.0.182]) ([10.245.244.46])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:32 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Thu, 17 Dec 2026 15:49:33 +0000
Subject: [PATCH v3 2/6] drm/xe/dma-buf: keep non-p2p imported buffers in
 system memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drm-tip-v3-2-dba2e94b3d37@intel.com>
References: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
In-Reply-To: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matthew Auld <matthew.auld@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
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

When an exported buffer is mapped by a foreign device lacking peer-to-peer
DMA support (such as an integrated GPU for display offload),
xe_dma_buf_map() migrates the buffer to XE_PL_TT so that system memory
pages can be accessed by the importer.

However, since commit 5c87fee3c96c ("drm/xe: Attempt to bring bos back
to VRAM after eviction"), XE_PL_TT is marked with TTM_PL_FLAG_FALLBACK
in the buffer's placement. When DMABUF_MOVE_NOTIFY was enabled by
default (meaning dynamic attachments are no longer pinned on map), the
next xe_bo_validate() during render submission sees TT as a fallback
placement and attempts to migrate the buffer back to VRAM. This can lead
to constant ping-pong.

To fix this, introduce xe_bo_migrate_tt_sticky() which records a
temporary sticky placement in XE_PL_TT on successful migration.
Subsequent validations use this sticky placement to keep the buffer
in system memory until the non-p2p attachment is detached or memory
pressure forces a fallback to the default placement.

v2:
  - Only record sticky placement when the BO also has VRAM placements
  - Only reset sticky placement in xe_bo_migrate() when migrating to a
    non-TT placement, and update kerneldoc
  - Assert BO lock is held in xe_bo_reset_sticky_placement()
  - Also use xe_bo_migrate_tt_sticky() in xe_dma_buf_pin() when
    !allow_vram
  - Only reset sticky placement in xe_dma_buf_detach() when detaching a
    non-p2p attachment
  - Use a single ttm_bo_validate() call with XE_PL_TT primary and VRAM
    fallback placements (backed by a bool sticky_tt) to avoid retrying
    ttm_bo_validate() with a wounded ww_acquire_ctx on eviction
    contention
v3:
  - Mark non-fault-mode drm_gpuvm_bo entries evicted in
    xe_bo_reset_sticky_placement() when all sticky bits are cleared and
    the BO is still unpinned in XE_PL_TT, so subsequent submissions
    migrate it back to VRAM
  - Convert sticky_tt from a bool to a u8 bitmask with
    XE_BO_STICKY_TT_DMABUF so callers own independent sticky bits
v4:
  - Also mark non-fault-mode drm_gpuvm_bo entries evicted on the last
    unpin in xe_bo_unpin_external() when all sticky bits are cleared and
    a VRAM-capable BO is still in XE_PL_TT

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9415
Fixes: 5c87fee3c96c ("drm/xe: Attempt to bring bos back to VRAM after eviction")
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Cc: <stable@vger.kernel.org> # v6.12+
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c       | 114 ++++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_bo.h       |   6 +++
 drivers/gpu/drm/xe/xe_bo_types.h |   7 +++
 drivers/gpu/drm/xe/xe_dma_buf.c  |  23 +++++++-
 4 files changed, 146 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 82a32259a731..ac5dacdd51b2 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -3473,6 +3473,23 @@ int xe_bo_pin(struct xe_bo *bo, struct drm_exec *exec)
 	return 0;
 }
 
+static void xe_bo_mark_vram_restore(struct xe_bo *bo)
+{
+	struct drm_gpuvm_bo *vm_bo;
+
+	xe_bo_assert_held(bo);
+
+	if (bo->sticky_tt || xe_bo_is_pinned(bo) ||
+	    !(bo->flags & XE_BO_FLAG_VRAM_MASK) ||
+	    !bo->ttm.resource || !xe_bo_is_mem_type(bo, XE_PL_TT))
+		return;
+
+	drm_gem_for_each_gpuvm_bo(vm_bo, &bo->ttm.base) {
+		if (!xe_vm_in_fault_mode(gpuvm_to_vm(vm_bo->vm)))
+			drm_gpuvm_bo_evict(vm_bo, true);
+	}
+}
+
 /**
  * xe_bo_unpin_external - unpin an external BO
  * @bo: buffer object to be unpinned
@@ -3492,6 +3509,7 @@ void xe_bo_unpin_external(struct xe_bo *bo)
 	xe_assert(xe, xe_bo_is_user(bo));
 
 	xe_bo_unpin_account(bo);
+	xe_bo_mark_vram_restore(bo);
 
 	/*
 	 * FIXME: If we always use the reserve / unreserve functions for locking
@@ -3524,6 +3542,32 @@ void xe_bo_unpin(struct xe_bo *bo)
 	xe_bo_unpin_account(bo);
 }
 
+static void xe_bo_sticky_tt_placement(struct xe_bo *bo,
+				      struct ttm_place *places,
+				      struct ttm_placement *placement)
+{
+	unsigned int i, c = 0;
+
+	places[c++] = (struct ttm_place){
+		.mem_type = XE_PL_TT,
+	};
+
+	for (i = 0; i < bo->placement.num_placement; i++) {
+		if (bo->placements[i].mem_type == XE_PL_TT)
+			continue;
+
+		xe_assert(xe_bo_device(bo), c < XE_BO_MAX_PLACEMENTS);
+		places[c] = bo->placements[i];
+		places[c].flags |= TTM_PL_FLAG_FALLBACK;
+		c++;
+	}
+
+	*placement = (struct ttm_placement){
+		.num_placement = c,
+		.placement = places,
+	};
+}
+
 /**
  * xe_bo_validate() - Make sure the bo is in an allowed placement
  * @bo: The bo,
@@ -3549,11 +3593,19 @@ int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
 		.no_wait_gpu = false,
 		.gfp_retry_mayfail = true,
 	};
+	struct ttm_place sticky_places[XE_BO_MAX_PLACEMENTS];
+	struct ttm_placement sticky_placement;
+	struct ttm_placement *placement = &bo->placement;
 	int ret;
 
 	if (xe_bo_is_pinned(bo))
 		return 0;
 
+	if (bo->sticky_tt) {
+		xe_bo_sticky_tt_placement(bo, sticky_places, &sticky_placement);
+		placement = &sticky_placement;
+	}
+
 	if (vm) {
 		lockdep_assert_held(&vm->lock);
 		xe_vm_assert_held(vm);
@@ -3565,7 +3617,9 @@ int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
 	xe_vm_set_validating(vm, allow_res_evict);
 	trace_xe_bo_validate(bo);
 	xe_validation_assert_exec(xe_bo_device(bo), exec, &bo->ttm.base);
-	ret = ttm_bo_validate(&bo->ttm, &bo->placement, &ctx);
+	ret = ttm_bo_validate(&bo->ttm, placement, &ctx);
+	if (!ret && bo->sticky_tt && !xe_bo_is_mem_type(bo, XE_PL_TT))
+		xe_bo_reset_sticky_placement(bo, bo->sticky_tt);
 	xe_vm_clear_validating(vm, allow_res_evict);
 
 	return ret;
@@ -4116,6 +4170,7 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
 	};
 	struct ttm_placement placement;
 	struct ttm_place requested;
+	int ret;
 
 	xe_bo_assert_held(bo);
 	tctx = tctx ? tctx : &ctx;
@@ -4150,7 +4205,62 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
 
 	if (!tctx->no_wait_gpu)
 		xe_validation_assert_exec(xe_bo_device(bo), exec, &bo->ttm.base);
-	return ttm_bo_validate(&bo->ttm, &placement, tctx);
+	ret = ttm_bo_validate(&bo->ttm, &placement, tctx);
+	if (!ret && mem_type != XE_PL_TT)
+		xe_bo_reset_sticky_placement(bo, bo->sticky_tt);
+	return ret;
+}
+
+/**
+ * xe_bo_migrate_tt_sticky - Migrate an object to TT and record its placement as sticky
+ * @bo: The buffer object to migrate.
+ * @mask: Bitmask of XE_BO_STICKY_TT_* flags identifying the sticky owner(s).
+ * @tctx: The ttm_operation_ctx to use for migration, or NULL for default.
+ * @exec: The drm_exec transaction to use for exhaustive eviction.
+ *
+ * Like xe_bo_migrate() to XE_PL_TT, but on success records @mask in
+ * @bo->sticky_tt so that subsequent validations try to keep the object in TT
+ * instead of falling back to the default placement. The stickiness is removed
+ * if validation falls back to the default placement (e.g. under memory
+ * pressure), on any migration to a non-TT placement, or once all recorded bits
+ * are cleared via xe_bo_reset_sticky_placement().
+ *
+ * Return: 0 on success. Negative error code on failure.
+ */
+int xe_bo_migrate_tt_sticky(struct xe_bo *bo, u8 mask,
+			    struct ttm_operation_ctx *tctx,
+			    struct drm_exec *exec)
+{
+	int ret;
+
+	xe_assert(xe_bo_device(bo), mask);
+
+	ret = xe_bo_migrate(bo, XE_PL_TT, tctx, exec);
+	if (!ret && (bo->flags & XE_BO_FLAG_VRAM_MASK))
+		bo->sticky_tt |= mask;
+	return ret;
+}
+
+/**
+ * xe_bo_reset_sticky_placement - Reset sticky placement bits for an object
+ * @bo: The buffer object whose sticky placement bits should be cleared.
+ * @mask: Bitmask of XE_BO_STICKY_TT_* flags to clear.
+ *
+ * Clear @mask from any sticky placement bits recorded by
+ * xe_bo_migrate_tt_sticky(). Once all sticky bits are cleared, subsequent
+ * validations return to the default placement; if the object is currently
+ * unpinned in XE_PL_TT, mark non-fault-mode GPUVM bindings evicted so the next
+ * submission revalidates it back to its preferred placement.
+ */
+void xe_bo_reset_sticky_placement(struct xe_bo *bo, u8 mask)
+{
+	xe_bo_assert_held(bo);
+
+	if (!bo->sticky_tt)
+		return;
+
+	bo->sticky_tt &= ~mask;
+	xe_bo_mark_vram_restore(bo);
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 6a1ae07d2904..417e7587b4b2 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -435,8 +435,14 @@ uint64_t vram_region_gpu_offset(struct ttm_resource *res);
 
 bool xe_bo_can_migrate(struct xe_bo *bo, u32 mem_type);
 
+#define XE_BO_STICKY_TT_DMABUF		BIT(0)
+
 int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *ctc,
 		  struct drm_exec *exec);
+int xe_bo_migrate_tt_sticky(struct xe_bo *bo, u8 mask,
+			    struct ttm_operation_ctx *ctc,
+			    struct drm_exec *exec);
+void xe_bo_reset_sticky_placement(struct xe_bo *bo, u8 mask);
 int xe_bo_evict(struct xe_bo *bo, struct drm_exec *exec);
 
 int xe_bo_evict_pinned(struct xe_bo *bo);
diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_types.h
index beae25d3ad4b..be0ff038d446 100644
--- a/drivers/gpu/drm/xe/xe_bo_types.h
+++ b/drivers/gpu/drm/xe/xe_bo_types.h
@@ -110,6 +110,13 @@ struct xe_bo {
 	/** @ccs_cleared: true means that CCS region of BO is already cleared */
 	bool ccs_cleared;
 
+	/**
+	 * @sticky_tt: Bitmask of XE_BO_STICKY_TT_* flags keeping the BO in
+	 * XE_PL_TT across validations until cleared or forced to fall back
+	 * under memory pressure. Protected by the BO's dma-resv lock.
+	 */
+	u8 sticky_tt;
+
 	/** @bb_ccs: BB instructions of CCS read/write. Valid only for VF */
 	struct xe_mem_pool_node *bb_ccs[XE_SRIOV_VF_CCS_CTX_COUNT];
 
diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 90c9b90de552..49c6d7979e7b 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -59,6 +59,23 @@ static void xe_dma_buf_detach(struct dma_buf *dmabuf,
 			      struct dma_buf_attachment *attach)
 {
 	struct drm_gem_object *obj = attach->dmabuf->priv;
+	struct xe_bo *bo = gem_to_xe_bo(obj);
+
+	if (!attach->peer2peer) {
+		bool has_non_p2p = false;
+		struct dma_buf_attachment *a;
+
+		dma_resv_lock(dmabuf->resv, NULL);
+		list_for_each_entry(a, &dmabuf->attachments, node) {
+			if (!a->peer2peer) {
+				has_non_p2p = true;
+				break;
+			}
+		}
+		if (!has_non_p2p)
+			xe_bo_reset_sticky_placement(bo, XE_BO_STICKY_TT_DMABUF);
+		dma_resv_unlock(dmabuf->resv);
+	}
 
 	xe_pm_runtime_put(to_xe_device(obj->dev));
 }
@@ -87,7 +104,8 @@ static int xe_dma_buf_pin(struct dma_buf_attachment *attach)
 	}
 
 	if (!allow_vram) {
-		ret = xe_bo_migrate(bo, XE_PL_TT, NULL, exec);
+		ret = xe_bo_migrate_tt_sticky(bo, XE_BO_STICKY_TT_DMABUF,
+					      NULL, exec);
 		if (ret) {
 			if (ret != -EINTR && ret != -ERESTARTSYS)
 				drm_dbg(&xe->drm,
@@ -129,7 +147,8 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 
 	if (!xe_bo_is_pinned(bo)) {
 		if (!attach->peer2peer)
-			r = xe_bo_migrate(bo, XE_PL_TT, NULL, exec);
+			r = xe_bo_migrate_tt_sticky(bo, XE_BO_STICKY_TT_DMABUF,
+						    NULL, exec);
 		else
 			r = xe_bo_validate(bo, NULL, false, exec);
 		if (r)

-- 
2.56.1

