Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445C3606A32A
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 21:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iyTxnBjd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BF9D10EEEB;
	Wed, 16 Dec 2026 21:46:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5598110EF06
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 21:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797457599; x=1828993599;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=TmjU/x+m6CS0/80BqPzZVMVJHhWp32nf5isD/tvqvSw=;
 b=iyTxnBjdsuq0WyYJEAcN7O22VpymA49tip3WT+MGOEFHH2u9yZo7pES9
 HfBbj8oVN+Ijj40rlXGkEfurgg6xv0pHczyJclzVocAuRSriEpB6+hIje
 nN4FAqOfl3vaVNR3D41q+qkkt45ihLpA5KBDQ76T8VWM5wIOoHILqCC3P
 9xIpN4B8ryH5aKi+iUjcv0c7dELcdDiWGlV31rX/dy2o+c9GwbwwySxAl
 +l9UxniYKyGV3I7kUGMTKCeAaxC0pfw9usvxSjXtNzoWpRd9ZUNj82mW8
 zNc7Ne9HwOFJ3GEkGa35j22U5b+FIfmER27wQfmr4SIh1Lai3EBDn7ARW g==;
X-CSE-ConnectionGUID: WHG2ixrzT16Kr05DDenEFQ==
X-CSE-MsgGUID: kQlW3UeGQ3yNPh5gUxffPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6489144"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6489144"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:39 -0800
X-CSE-ConnectionGUID: IIVux1JlRm2Dm2OkpchP6A==
X-CSE-MsgGUID: Gtg9oUoDRaGZtGct/zjdxQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17343839"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.146])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:38 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Wed, 16 Dec 2026 21:44:15 +0000
Subject: [PATCH 2/6] drm/xe/dma-buf: keep non-p2p imported buffers in
 system memory
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-drm-tip-v1-2-0c580467a11d@intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
In-Reply-To: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9415
Fixes: 5c87fee3c96c ("drm/xe: Attempt to bring bos back to VRAM after eviction")
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Cc: <stable@vger.kernel.org> # v6.12+
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c       | 85 +++++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_bo.h       |  3 ++
 drivers/gpu/drm/xe/xe_bo_types.h |  7 ++++
 drivers/gpu/drm/xe/xe_dma_buf.c  | 21 +++++++++-
 4 files changed, 112 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 82a32259a731..5f45054a1ce6 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -3524,6 +3524,32 @@ void xe_bo_unpin(struct xe_bo *bo)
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
@@ -3549,11 +3575,19 @@ int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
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
@@ -3565,7 +3599,9 @@ int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
 	xe_vm_set_validating(vm, allow_res_evict);
 	trace_xe_bo_validate(bo);
 	xe_validation_assert_exec(xe_bo_device(bo), exec, &bo->ttm.base);
-	ret = ttm_bo_validate(&bo->ttm, &bo->placement, &ctx);
+	ret = ttm_bo_validate(&bo->ttm, placement, &ctx);
+	if (!ret && bo->sticky_tt && !xe_bo_is_mem_type(bo, XE_PL_TT))
+		xe_bo_reset_sticky_placement(bo);
 	xe_vm_clear_validating(vm, allow_res_evict);
 
 	return ret;
@@ -4116,6 +4152,7 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
 	};
 	struct ttm_placement placement;
 	struct ttm_place requested;
+	int ret;
 
 	xe_bo_assert_held(bo);
 	tctx = tctx ? tctx : &ctx;
@@ -4150,7 +4187,51 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
 
 	if (!tctx->no_wait_gpu)
 		xe_validation_assert_exec(xe_bo_device(bo), exec, &bo->ttm.base);
-	return ttm_bo_validate(&bo->ttm, &placement, tctx);
+	ret = ttm_bo_validate(&bo->ttm, &placement, tctx);
+	if (!ret && mem_type != XE_PL_TT)
+		xe_bo_reset_sticky_placement(bo);
+	return ret;
+}
+
+/**
+ * xe_bo_migrate_tt_sticky - Migrate an object to TT and record its placement as sticky
+ * @bo: The buffer object to migrate.
+ * @tctx: The ttm_operation_ctx to use for migration, or NULL for default.
+ * @exec: The drm_exec transaction to use for exhaustive eviction.
+ *
+ * Like xe_bo_migrate() to XE_PL_TT, but on success records the resulting placement
+ * so that subsequent validations try to keep the object in TT instead of falling
+ * back to the default placement. The stickiness is removed if validation falls
+ * back to the default placement (e.g. under memory pressure), on any migration
+ * to a non-TT placement, or via an explicit call to
+ * xe_bo_reset_sticky_placement().
+ *
+ * Return: 0 on success. Negative error code on failure.
+ */
+int xe_bo_migrate_tt_sticky(struct xe_bo *bo,
+			    struct ttm_operation_ctx *tctx,
+			    struct drm_exec *exec)
+{
+	int ret;
+
+	ret = xe_bo_migrate(bo, XE_PL_TT, tctx, exec);
+	if (!ret && (bo->flags & XE_BO_FLAG_VRAM_MASK))
+		bo->sticky_tt = true;
+	return ret;
+}
+
+/**
+ * xe_bo_reset_sticky_placement - Reset sticky placement for an object
+ * @bo: The buffer object whose sticky placement should be cleared.
+ *
+ * Clear any sticky placement recorded by xe_bo_migrate_tt_sticky(),
+ * returning subsequent validations to the default placement.
+ */
+void xe_bo_reset_sticky_placement(struct xe_bo *bo)
+{
+	xe_bo_assert_held(bo);
+
+	bo->sticky_tt = false;
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 6a1ae07d2904..1f2c2ed405ac 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -437,6 +437,9 @@ bool xe_bo_can_migrate(struct xe_bo *bo, u32 mem_type);
 
 int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *ctc,
 		  struct drm_exec *exec);
+int xe_bo_migrate_tt_sticky(struct xe_bo *bo, struct ttm_operation_ctx *ctc,
+			    struct drm_exec *exec);
+void xe_bo_reset_sticky_placement(struct xe_bo *bo);
 int xe_bo_evict(struct xe_bo *bo, struct drm_exec *exec);
 
 int xe_bo_evict_pinned(struct xe_bo *bo);
diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_types.h
index beae25d3ad4b..5acd46d74eeb 100644
--- a/drivers/gpu/drm/xe/xe_bo_types.h
+++ b/drivers/gpu/drm/xe/xe_bo_types.h
@@ -110,6 +110,13 @@ struct xe_bo {
 	/** @ccs_cleared: true means that CCS region of BO is already cleared */
 	bool ccs_cleared;
 
+	/**
+	 * @sticky_tt: Keep the BO in XE_PL_TT across validations until cleared
+	 * or forced to fall back under memory pressure. Protected by the BO's
+	 * dma-resv lock.
+	 */
+	bool sticky_tt;
+
 	/** @bb_ccs: BB instructions of CCS read/write. Valid only for VF */
 	struct xe_mem_pool_node *bb_ccs[XE_SRIOV_VF_CCS_CTX_COUNT];
 
diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 90c9b90de552..b23fcfebae5b 100644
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
+			xe_bo_reset_sticky_placement(bo);
+		dma_resv_unlock(dmabuf->resv);
+	}
 
 	xe_pm_runtime_put(to_xe_device(obj->dev));
 }
@@ -87,7 +104,7 @@ static int xe_dma_buf_pin(struct dma_buf_attachment *attach)
 	}
 
 	if (!allow_vram) {
-		ret = xe_bo_migrate(bo, XE_PL_TT, NULL, exec);
+		ret = xe_bo_migrate_tt_sticky(bo, NULL, exec);
 		if (ret) {
 			if (ret != -EINTR && ret != -ERESTARTSYS)
 				drm_dbg(&xe->drm,
@@ -129,7 +146,7 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 
 	if (!xe_bo_is_pinned(bo)) {
 		if (!attach->peer2peer)
-			r = xe_bo_migrate(bo, XE_PL_TT, NULL, exec);
+			r = xe_bo_migrate_tt_sticky(bo, NULL, exec);
 		else
 			r = xe_bo_validate(bo, NULL, false, exec);
 		if (r)

-- 
2.56.1

