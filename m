Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82658606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jXCa0Y6a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48EFE10FACF;
	Tue,  8 Dec 2026 13:55:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4996C10FAA4
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 13:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796738127; x=1828274127;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Sscd34w2pPBiuzMdhr2VXMLjFas8zsMTv+FR2EHodKw=;
 b=jXCa0Y6aQA51a8L4sI5UnLrHNYlDRQTN9eb6LR+BHmiOmK1pxhNdHsgO
 2c3sP8rGX5fbSxOnyVDCjTT32VoJSSNE8en7Mh51W5hRg/GHDV6GFKVcR
 z92+hWL9MKB70nHzRQN6eUDe02gLmQbNDTKHhl0pYwN9SRfindOjfEcb4
 lDaNTtUOeWe3R/1ot7id291fmuTqoA1x8gHdFudj5nkbxu/vcQ9l2NaCz
 MOB0KpdlQ+uK6GvJIfe/phJHaRryRMRmo3lMwV9fk5xA8VRr3njQLQ/9T
 F0p+u/J02SFhIvmLVISdxo+c1b9174SITh9wKYXJnZs6CSKf2tgZKHnWQ w==;
X-CSE-ConnectionGUID: LwDMsHP/QS+Jmb9JcSoCNg==
X-CSE-MsgGUID: XzHk08s2Riq9cwbG83D4wg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5659240"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5659240"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:55:08 -0800
X-CSE-ConnectionGUID: o5ZAebj6QY2dAW1RKMST4w==
X-CSE-MsgGUID: hSBT+0IoRbW+GxnXye0kHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14871555"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO fedora)
 ([10.245.244.216])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:54:58 -0800
From: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Subject: [CI] drm/xe: GPU clflush for non-coherent access (squashed)
Date: Tue,  8 Dec 2026 14:54:32 +0100
Message-ID: <20261208135432.43958-1-thomas.hellstrom@linux.intel.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Squash of:
  drm/xe/migrate: Add a GPU clflush using the copy engine
  drm/xe: GPU clflush imported dma-bufs before non-coherent access
  drm/xe: Flush CPU-cleared pages of WB bos before display scanout

Developed with the help of the GitHub Copilot CLI (Claude Opus 5.5) AI coding assistant.
---
 drivers/gpu/drm/xe/display/xe_fb_pin.c |   5 +
 drivers/gpu/drm/xe/tests/xe_bo.c       |  55 ++++
 drivers/gpu/drm/xe/tests/xe_dma_buf.c  |  31 +-
 drivers/gpu/drm/xe/tests/xe_migrate.c  | 428 +++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_bo.c             | 137 +++++++-
 drivers/gpu/drm/xe/xe_bo.h             |  17 +
 drivers/gpu/drm/xe/xe_bo_types.h       |  14 +
 drivers/gpu/drm/xe/xe_migrate.c        | 183 ++++++++++-
 drivers/gpu/drm/xe/xe_migrate.h        |   5 +
 drivers/gpu/drm/xe/xe_pat.c            |   6 +
 drivers/gpu/drm/xe/xe_pt_types.h       |   1 +
 drivers/gpu/drm/xe/xe_vm.c             |  25 ++
 drivers/gpu/drm/xe/xe_vm.h             |   2 +
 drivers/gpu/drm/xe/xe_vm_madvise.c     |  30 +-
 14 files changed, 914 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/xe/display/xe_fb_pin.c b/drivers/gpu/drm/xe/display/xe_fb_pin.c
index 1bb484254d6e..5c33c8d62ffe 100644
--- a/drivers/gpu/drm/xe/display/xe_fb_pin.c
+++ b/drivers/gpu/drm/xe/display/xe_fb_pin.c
@@ -352,6 +352,9 @@ static struct i915_vma *__xe_pin_fb_vma(struct drm_gem_object *obj, bool is_dpt,
 		else
 			ret = xe_bo_validate(bo, NULL, true, &exec);
 		drm_exec_retry_on_contention(&exec);
+		/* Scanout is not coherent with CPU caches. */
+		if (!ret)
+			ret = xe_bo_noncoh_get(bo, true);
 		xe_validation_retry_on_oom(&ctx, &ret);
 		if (!ret)
 			xe_bo_pin_account(bo);
@@ -371,6 +374,7 @@ static struct i915_vma *__xe_pin_fb_vma(struct drm_gem_object *obj, bool is_dpt,
 
 err_unpin:
 	ttm_bo_reserve(&bo->ttm, false, false, NULL);
+	xe_bo_noncoh_put(bo);
 	xe_bo_unpin_account(bo);
 	ttm_bo_unreserve(&bo->ttm);
 err:
@@ -391,6 +395,7 @@ static void __xe_unpin_fb_vma(struct i915_vma *vma)
 		xe_ggtt_node_remove(vma->node, false);
 
 	ttm_bo_reserve(&vma->bo->ttm, false, false, NULL);
+	xe_bo_noncoh_put(vma->bo);
 	xe_bo_unpin_account(vma->bo);
 	ttm_bo_unreserve(&vma->bo->ttm);
 	kfree(vma);
diff --git a/drivers/gpu/drm/xe/tests/xe_bo.c b/drivers/gpu/drm/xe/tests/xe_bo.c
index 22a2e8f8143a..265683e28963 100644
--- a/drivers/gpu/drm/xe/tests/xe_bo.c
+++ b/drivers/gpu/drm/xe/tests/xe_bo.c
@@ -593,6 +593,60 @@ static void xe_bo_evict_kunit(struct kunit *test)
 	evict_test_run_device(xe);
 }
 
+static void noncoh_clflush_test_run(struct xe_device *xe, u16 cpu_caching,
+				    struct kunit *test)
+{
+	struct drm_exec *exec = XE_VALIDATION_OPT_OUT;
+	bool expected = !IS_DGFX(xe) &&
+		cpu_caching == DRM_XE_GEM_CPU_CACHING_WB;
+	struct xe_ttm_tt *xe_tt;
+	struct xe_bo *bo;
+	int err;
+
+	bo = xe_bo_create_user(xe, NULL, SZ_64K, cpu_caching,
+			       XE_BO_FLAG_SYSTEM, exec);
+	if (IS_ERR(bo)) {
+		KUNIT_FAIL(test, "Failed to create bo: %pe\n", bo);
+		return;
+	}
+
+	xe_bo_lock(bo, false);
+	err = xe_bo_validate(bo, NULL, false, exec);
+	if (err) {
+		KUNIT_FAIL(test, "Failed to validate bo: %pe\n", ERR_PTR(err));
+		goto out_unlock;
+	}
+
+	xe_tt = container_of(bo->ttm.ttm, struct xe_ttm_tt, ttm);
+	KUNIT_EXPECT_EQ(test, xe_tt->needs_clflush, expected);
+
+	err = xe_bo_noncoh_get(bo, false);
+	if (err) {
+		KUNIT_FAIL(test, "Failed to get noncoh: %pe\n", ERR_PTR(err));
+		goto out_unlock;
+	}
+
+	KUNIT_EXPECT_FALSE(test, xe_tt->needs_clflush);
+	xe_bo_noncoh_put(bo);
+
+out_unlock:
+	xe_bo_unlock(bo);
+	xe_bo_put(bo);
+}
+
+/*
+ * Pages zeroed through cached CPU writes on populate must be flushed
+ * before the first non-coherent GPU user.
+ */
+static void xe_bo_noncoh_clflush_kunit(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+
+	guard(xe_pm_runtime)(xe);
+	noncoh_clflush_test_run(xe, DRM_XE_GEM_CPU_CACHING_WB, test);
+	noncoh_clflush_test_run(xe, DRM_XE_GEM_CPU_CACHING_WC, test);
+}
+
 struct xe_bo_link {
 	struct list_head link;
 	struct xe_bo *bo;
@@ -831,6 +885,7 @@ static void xe_bo_shrink_kunit(struct kunit *test)
 static struct kunit_case xe_bo_tests[] = {
 	KUNIT_CASE_PARAM(xe_ccs_migrate_kunit, xe_pci_live_device_gen_param),
 	KUNIT_CASE_PARAM(xe_bo_evict_kunit, xe_pci_live_device_gen_param),
+	KUNIT_CASE_PARAM(xe_bo_noncoh_clflush_kunit, xe_pci_live_device_gen_param),
 	{}
 };
 
diff --git a/drivers/gpu/drm/xe/tests/xe_dma_buf.c b/drivers/gpu/drm/xe/tests/xe_dma_buf.c
index 792376e965f1..0482324feb4a 100644
--- a/drivers/gpu/drm/xe/tests/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/tests/xe_dma_buf.c
@@ -30,6 +30,7 @@ static void check_residency(struct kunit *test, struct xe_bo *exported,
 			    struct drm_exec *exec)
 {
 	struct dma_buf_test_params *params = to_dma_buf_test_params(test->priv);
+	bool is_dgfx = IS_DGFX(xe_bo_device(imported));
 	struct dma_buf_attachment *attach;
 	u32 mem_type;
 	int ret;
@@ -57,6 +58,22 @@ static void check_residency(struct kunit *test, struct xe_bo *exported,
 	if (xe_bo_is_pinned(exported))
 		return;
 
+	/*
+	 * Hold a non-coherent user of the importer. Its first use and any
+	 * re-mapping of the dma-buf must flush CPU caches, except on DGFX.
+	 */
+	if (params->force_different_devices) {
+		KUNIT_EXPECT_TRUE(test, imported->needs_clflush);
+		ret = xe_bo_noncoh_get(imported, true);
+		if (ret) {
+			if (ret != -EINTR && ret != -ERESTARTSYS)
+				KUNIT_FAIL(test, "Noncoherent get failed with err=%d.\n",
+					   ret);
+			return;
+		}
+		KUNIT_EXPECT_EQ(test, imported->needs_clflush, is_dgfx);
+	}
+
 	/*
 	 * Evict exporter. Evicting the exported bo will
 	 * evict also the imported bo through the invalidate_mappings() functionality if
@@ -68,13 +85,13 @@ static void check_residency(struct kunit *test, struct xe_bo *exported,
 		if (ret != -EINTR && ret != -ERESTARTSYS)
 			KUNIT_FAIL(test, "Evicting exporter failed with err=%d.\n",
 				   ret);
-		return;
+		goto out_noncoh;
 	}
 
 	/* Verify that also importer has been evicted to SYSTEM */
 	if (exported != imported && !xe_bo_is_mem_type(imported, XE_PL_SYSTEM)) {
 		KUNIT_FAIL(test, "Importer wasn't properly evicted.\n");
-		return;
+		goto out_noncoh;
 	}
 
 	/* Re-validate the importer. This should move also exporter in. */
@@ -83,9 +100,13 @@ static void check_residency(struct kunit *test, struct xe_bo *exported,
 		if (ret != -EINTR && ret != -ERESTARTSYS)
 			KUNIT_FAIL(test, "Validating importer failed with err=%d.\n",
 				   ret);
-		return;
+		goto out_noncoh;
 	}
 
+	/* The re-mapping must have been flushed for the non-coherent user. */
+	if (params->force_different_devices)
+		KUNIT_EXPECT_EQ(test, imported->needs_clflush, is_dgfx);
+
 	KUNIT_EXPECT_TRUE(test, xe_bo_is_mem_type(exported, mem_type));
 
 	/* Check that we can pin without migrating. */
@@ -104,6 +125,10 @@ static void check_residency(struct kunit *test, struct xe_bo *exported,
 		KUNIT_EXPECT_TRUE(test, xe_bo_is_mem_type(imported, XE_PL_TT));
 	else
 		KUNIT_EXPECT_TRUE(test, exported == imported);
+
+out_noncoh:
+	if (params->force_different_devices)
+		xe_bo_noncoh_put(imported);
 }
 
 static void xe_test_dmabuf_import_same_driver(struct xe_device *xe)
diff --git a/drivers/gpu/drm/xe/tests/xe_migrate.c b/drivers/gpu/drm/xe/tests/xe_migrate.c
index 7feb704b0984..441dde66055a 100644
--- a/drivers/gpu/drm/xe/tests/xe_migrate.c
+++ b/drivers/gpu/drm/xe/tests/xe_migrate.c
@@ -8,6 +8,8 @@
 
 #include <linux/prandom.h>
 
+#include <drm/drm_cache.h>
+
 #include "tests/xe_kunit_helpers.h"
 #include "tests/xe_pci_test.h"
 
@@ -15,6 +17,7 @@
 #include "xe_pat.h"
 #include "xe_pci.h"
 #include "xe_pm.h"
+#include "xe_wa.h"
 
 static bool sanity_fence_failed(struct xe_device *xe, struct dma_fence *fence,
 				const char *str, struct kunit *test)
@@ -1135,10 +1138,435 @@ static void xe_migrate_access_memory_kunit(struct kunit *test)
 	access_memory_test_run_device(xe);
 }
 
+static bool clflush_fence_in_resv(struct dma_resv *resv, struct dma_fence *fence)
+{
+	struct dma_resv_iter cursor;
+	struct dma_fence *f;
+
+	dma_resv_for_each_fence(&cursor, resv, DMA_RESV_USAGE_KERNEL, f)
+		if (f == fence)
+			return true;
+
+	return false;
+}
+
+static void clflush_test_bo(struct kunit *test, struct xe_tile *tile,
+			    u32 flags, const char *str)
+{
+	/* Odd size to exercise multiple passes and a partial last pass. */
+	const u64 size = SZ_8M + SZ_4M + SZ_4K;
+	struct xe_device *xe = tile_to_xe(tile);
+	struct dma_fence *fence;
+	struct xe_bo *bo;
+	u64 ofs;
+
+	bo = xe_bo_create_pin_map_novm(xe, tile, size, ttm_bo_type_kernel,
+				       flags, false);
+	if (IS_ERR(bo)) {
+		KUNIT_FAIL(test, "%s: Failed to create bo: %pe\n", str, bo);
+		return;
+	}
+
+	for (ofs = 0; ofs < size; ofs += sizeof(u64))
+		xe_map_wr(xe, &bo->vmap, ofs, u64, ofs ^ 0xc0ffee00c0ffee00ull);
+
+	xe_bo_lock(bo, false);
+	fence = xe_migrate_clflush(tile->migrate, bo, bo->ttm.resource, false);
+	if (IS_ERR(fence)) {
+		KUNIT_FAIL(test, "%s: clflush failed: %pe\n", str, fence);
+		xe_bo_unlock(bo);
+		goto out;
+	}
+
+	KUNIT_EXPECT_TRUE_MSG(test, clflush_fence_in_resv(bo->ttm.base.resv, fence),
+			      "%s: fence not added as a kernel fence\n", str);
+	xe_bo_unlock(bo);
+
+	if (sanity_fence_failed(xe, fence, str, test)) {
+		dma_fence_put(fence);
+		goto out;
+	}
+	dma_fence_put(fence);
+
+	for (ofs = 0; ofs < size; ofs += sizeof(u64)) {
+		u64 expected = ofs ^ 0xc0ffee00c0ffee00ull;
+		u64 got = xe_map_rd(xe, &bo->vmap, ofs, u64);
+
+		if (got != expected) {
+			KUNIT_FAIL(test, "%s: mismatch at 0x%llx: expected 0x%llx got 0x%llx\n",
+				   str, ofs, expected, got);
+			break;
+		}
+	}
+
+out:
+	xe_bo_unpin_map_no_vm(bo);
+}
+
+static void clflush_test_expect_err(struct kunit *test, struct xe_tile *tile,
+				    u32 flags, int expected, const char *str)
+{
+	struct xe_device *xe = tile_to_xe(tile);
+	struct dma_fence *fence;
+	struct xe_bo *bo;
+
+	bo = xe_bo_create_pin_map_novm(xe, tile, SZ_64K, ttm_bo_type_kernel,
+				       flags, false);
+	if (IS_ERR(bo)) {
+		KUNIT_FAIL(test, "%s: Failed to create bo: %pe\n", str, bo);
+		return;
+	}
+
+	xe_bo_lock(bo, false);
+	fence = xe_migrate_clflush(tile->migrate, bo, bo->ttm.resource, false);
+	xe_bo_unlock(bo);
+
+	KUNIT_EXPECT_EQ_MSG(test, PTR_ERR_OR_ZERO(fence), expected,
+			    "%s: unexpected return\n", str);
+	if (!IS_ERR(fence)) {
+		dma_fence_wait(fence, false);
+		dma_fence_put(fence);
+	}
+
+	xe_bo_unpin_map_no_vm(bo);
+}
+
+static int clflush_test_run_device(struct xe_device *xe)
+{
+	struct kunit *test = kunit_get_current_test();
+	struct xe_tile *tile;
+	int id;
+
+	guard(xe_pm_runtime)(xe);
+	for_each_tile(tile, xe, id) {
+		if (IS_DGFX(xe) ||
+		    xe->pat.idx[XE_CACHE_NONE_COH_1WAY] == XE_PAT_INVALID_IDX) {
+			clflush_test_expect_err(test, tile, XE_BO_FLAG_SYSTEM,
+						-EOPNOTSUPP, "Unsupported platform");
+			continue;
+		}
+
+		kunit_info(test, "Testing clflush on tile %d\n", id);
+		clflush_test_bo(test, tile, XE_BO_FLAG_SYSTEM, "WB system bo");
+		clflush_test_bo(test, tile, XE_BO_FLAG_SYSTEM | XE_BO_FLAG_FORCE_WC,
+				"WC system bo");
+	}
+
+	return 0;
+}
+
+static void xe_migrate_clflush_kunit(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+
+	clflush_test_run_device(xe);
+}
+
+#define CLFLUSH_COH_SIZE	SZ_64K
+#define CLFLUSH_COH_TIME_MS	1000
+
+/*
+ * Copy @src to @dst, reading @src through @src_pat_index and writing @dst
+ * through @dst_pat_index. Single pass.
+ */
+static struct dma_fence *clflush_coh_gpu_read(struct xe_migrate *m,
+					      struct xe_bo *src,
+					      struct xe_bo *dst,
+					      u16 src_pat_index,
+					      u16 dst_pat_index)
+{
+	struct xe_gt *gt = m->tile->primary_gt;
+	struct xe_device *xe = gt_to_xe(gt);
+	u32 avail_pts = max_mem_transfer_per_pass(xe) / LEVEL0_PAGE_TABLE_ENCODE_SIZE;
+	bool usm = xe->info.has_usm;
+	u64 size = xe_bo_size(src);
+	struct xe_res_cursor src_it, dst_it;
+	u64 src_L0_ofs, dst_L0_ofs;
+	u32 src_L0_pt, dst_L0_pt;
+	u32 batch_size, update_idx;
+	struct xe_sched_job *job;
+	struct dma_fence *fence;
+	struct xe_bb *bb;
+	u64 copy_size = size;
+
+	xe_res_first_sg(xe_bo_sg(src), 0, size, &src_it);
+	xe_res_first_sg(xe_bo_sg(dst), 0, size, &dst_it);
+
+	batch_size = 1 +
+		pte_update_size(m, 0, src->ttm.resource, &src_it, &copy_size,
+				&src_L0_ofs, &src_L0_pt, 0, 0, avail_pts) +
+		pte_update_size(m, 0, dst->ttm.resource, &dst_it, &copy_size,
+				&dst_L0_ofs, &dst_L0_pt, emit_copy_cmd_len(xe),
+				avail_pts, avail_pts);
+	if (XE_WARN_ON(copy_size != size))
+		return ERR_PTR(-EINVAL);
+
+	bb = xe_bb_new(gt, batch_size, usm);
+	if (IS_ERR(bb))
+		return ERR_CAST(bb);
+
+	__emit_pte(m, bb, src_L0_pt, false, src_pat_index, &src_it, copy_size,
+		   src->ttm.resource);
+	__emit_pte(m, bb, dst_L0_pt, false, dst_pat_index, &dst_it, copy_size,
+		   dst->ttm.resource);
+
+	bb->cs[bb->len++] = MI_BATCH_BUFFER_END;
+	update_idx = bb->len;
+
+	emit_copy(gt, bb, src_L0_ofs, dst_L0_ofs, copy_size, XE_PAGE_SIZE);
+
+	job = xe_bb_create_migration_job(m->q, bb, xe_migrate_batch_base(m, usm),
+					 update_idx);
+	if (IS_ERR(job)) {
+		xe_bb_free(bb, NULL);
+		return ERR_CAST(job);
+	}
+
+	xe_sched_job_add_migrate_flush(job, MI_INVALIDATE_TLB);
+
+	mutex_lock(&m->job_mutex);
+	fence = xe_migrate_job_push(m, job);
+	xe_migrate_fence_set(m, fence);
+	mutex_unlock(&m->job_mutex);
+
+	xe_bb_free(bb, fence);
+
+	return fence;
+}
+
+static int clflush_coh_wait(struct kunit *test, struct dma_fence *fence,
+			    const char *str)
+{
+	long ret;
+
+	if (IS_ERR(fence)) {
+		KUNIT_FAIL(test, "%s failed: %pe\n", str, fence);
+		return PTR_ERR(fence);
+	}
+
+	ret = dma_fence_wait_timeout(fence, false, 5 * HZ);
+	dma_fence_put(fence);
+	if (ret <= 0) {
+		KUNIT_FAIL(test, "%s timed out\n", str);
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
+/*
+ * Leave a stale value in memory and a newer, dirty value in the CPU cache,
+ * optionally GPU clflush, and then read the BO on the GPU without snooping.
+ *
+ * Return: The number of qwords where the stale value was read, or a
+ * negative error code.
+ */
+static int clflush_coh_iter(struct kunit *test, struct xe_migrate *m,
+			    struct xe_bo *src, struct xe_bo *dst,
+			    u16 noncoh_pat, u16 dst_pat, u64 iter,
+			    bool gpu_clflush)
+{
+	u64 stale_val = iter << 1, new_val = (iter << 1) | 1;
+	u64 *src_map = src->vmap.vaddr;
+	u64 *dst_map = dst->vmap.vaddr;
+	struct dma_fence *fence;
+	int i, n = CLFLUSH_COH_SIZE / sizeof(u64);
+	int stale = 0, err;
+
+	for (i = 0; i < n; i++)
+		src_map[i] = stale_val;
+	drm_clflush_virt_range(src_map, CLFLUSH_COH_SIZE);
+
+	for (i = 0; i < n; i++)
+		WRITE_ONCE(src_map[i], new_val);
+
+	if (gpu_clflush) {
+		xe_bo_lock(src, false);
+		fence = xe_migrate_clflush(m, src, src->ttm.resource, false);
+		xe_bo_unlock(src);
+		err = clflush_coh_wait(test, fence, "GPU clflush");
+		if (err)
+			return err;
+	}
+
+	fence = clflush_coh_gpu_read(m, src, dst, noncoh_pat, dst_pat);
+	err = clflush_coh_wait(test, fence, "Non-coherent GPU read");
+	if (err)
+		return err;
+
+	for (i = 0; i < n; i++) {
+		u64 val = READ_ONCE(dst_map[i]);
+
+		if (val == stale_val) {
+			stale++;
+		} else if (val != new_val) {
+			KUNIT_FAIL(test, "Unexpected value 0x%llx at qword %d\n",
+				   val, i);
+			return -EINVAL;
+		}
+	}
+
+	return stale;
+}
+
+/*
+ * Pick the PAT used for the GPU write of the destination BO: 2-way
+ * coherent with non-transient L3 WB (not XD / XA) if the hardware provides
+ * it. Otherwise uncached 1-way coherent: still snooping, so the CPU never
+ * reads stale cache lines of the CPU-cached destination. Discrete devices
+ * are implicitly coherent and use plain uncached as the fallback.
+ */
+static u16 clflush_coh_dst_pat(struct xe_device *xe)
+{
+	u16 pat = xe_cache_pat_idx(xe, XE_CACHE_WB);
+	struct xe_gt *gt;
+	u8 id;
+
+	if (GRAPHICS_VER(xe) < 20 ||
+	    xe_pat_index_get_coh_mode(xe, pat) != XE_COH_2WAY ||
+	    xe_pat_index_get_l3_policy(xe, pat) != XE_L3_POLICY_WB)
+		goto out_uc;
+
+	/* These workarounds rewrite 2-way coherent PAT entries in hardware. */
+	for_each_gt(gt, xe, id)
+		if (XE_GT_WA(gt, 14026539277) || XE_GT_WA(gt, 14028564128))
+			goto out_uc;
+
+	return pat;
+
+out_uc:
+	return xe_cache_pat_idx(xe, IS_DGFX(xe) ? XE_CACHE_NONE :
+				XE_CACHE_NONE_COH_1WAY);
+}
+
+static void clflush_coh_test_tile(struct kunit *test, struct xe_tile *tile)
+{
+	struct xe_device *xe = tile_to_xe(tile);
+	struct xe_migrate *m = tile->migrate;
+	u16 noncoh_pat = xe_cache_pat_idx(xe, XE_CACHE_NONE);
+	u16 dst_pat = clflush_coh_dst_pat(xe);
+	struct xe_bo *src, *dst;
+	unsigned long iters = 0;
+	ktime_t end;
+	u64 iter = 1;
+	int ret;
+
+	if (xe_pat_index_get_coh_mode(xe, noncoh_pat) != XE_COH_NONE) {
+		kunit_mark_skipped(test, "No non-coherent PAT\n");
+		return;
+	}
+
+	src = xe_bo_create_pin_map_novm(xe, tile, CLFLUSH_COH_SIZE,
+					ttm_bo_type_kernel, XE_BO_FLAG_SYSTEM,
+					false);
+	if (IS_ERR(src)) {
+		KUNIT_FAIL(test, "Failed to create src bo: %pe\n", src);
+		return;
+	}
+
+	dst = xe_bo_create_pin_map_novm(xe, tile, CLFLUSH_COH_SIZE,
+					ttm_bo_type_kernel, XE_BO_FLAG_SYSTEM,
+					false);
+	if (IS_ERR(dst)) {
+		KUNIT_FAIL(test, "Failed to create dst bo: %pe\n", dst);
+		goto out_src;
+	}
+
+	if (src->ttm.ttm->caching != ttm_cached || src->vmap.is_iomem ||
+	    dst->vmap.is_iomem) {
+		kunit_mark_skipped(test, "Src bo is not CPU cached\n");
+		goto out_dst;
+	}
+
+	kunit_info(test, "Tile %u: src read PAT %u, dst write PAT %u\n",
+		   tile->id, noncoh_pat, dst_pat);
+
+	/*
+	 * Without GPU clflush. On integrated, a non-coherent read should miss
+	 * the CPU write. On discrete, system memory accesses are assumed to be
+	 * implicitly coherent regardless of PAT, so the write must always be
+	 * seen.
+	 */
+	end = ktime_add_ms(ktime_get(), CLFLUSH_COH_TIME_MS);
+	do {
+		ret = clflush_coh_iter(test, m, src, dst, noncoh_pat, dst_pat,
+				       iter++, false);
+		iters++;
+	} while (!ret && ktime_before(ktime_get(), end));
+
+	if (ret < 0)
+		goto out_dst;
+
+	if (IS_DGFX(xe)) {
+		if (ret)
+			KUNIT_FAIL(test, "Missed CPU write in %d qwords at iteration %lu\n",
+				   ret, iters);
+		else
+			kunit_info(test, "Tile %u: implicitly coherent in all %lu iterations\n",
+				   tile->id, iters);
+		/* No GPU clflush needed or supported on discrete. */
+		goto out_dst;
+	}
+
+	if (!ret) {
+		kunit_mark_skipped(test,
+				   "No missed CPU write in %lu iterations; can't verify GPU clflush\n",
+				   iters);
+		goto out_dst;
+	}
+	kunit_info(test, "Tile %u: missed CPU write in %d qwords after %lu iterations\n",
+		   tile->id, ret, iters);
+
+	/* With GPU clflush in-between, the CPU write must always be seen. */
+	iters = 0;
+	end = ktime_add_ms(ktime_get(), CLFLUSH_COH_TIME_MS);
+	do {
+		ret = clflush_coh_iter(test, m, src, dst, noncoh_pat, dst_pat,
+				       iter++, true);
+		iters++;
+	} while (!ret && ktime_before(ktime_get(), end));
+
+	if (ret > 0)
+		KUNIT_FAIL(test, "GPU clflush missed CPU write in %d qwords at iteration %lu\n",
+			   ret, iters);
+	else if (!ret)
+		kunit_info(test, "Tile %u: GPU clflush captured CPU write in all %lu iterations\n",
+			   tile->id, iters);
+
+out_dst:
+	xe_bo_unpin_map_no_vm(dst);
+out_src:
+	xe_bo_unpin_map_no_vm(src);
+}
+
+static void xe_migrate_clflush_coherency_kunit(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_tile *tile;
+	int id;
+
+	if (!IS_ENABLED(CONFIG_X86)) {
+		kunit_skip(test, "Needs CPU clflush\n");
+		return;
+	}
+
+	if (!IS_DGFX(xe) &&
+	    xe->pat.idx[XE_CACHE_NONE_COH_1WAY] == XE_PAT_INVALID_IDX) {
+		kunit_skip(test, "GPU clflush not supported\n");
+		return;
+	}
+
+	guard(xe_pm_runtime)(xe);
+	for_each_tile(tile, xe, id)
+		clflush_coh_test_tile(test, tile);
+}
+
 static struct kunit_case xe_migrate_tests[] = {
 	KUNIT_CASE_PARAM(xe_migrate_sanity_kunit, xe_pci_live_device_gen_param),
 	KUNIT_CASE_PARAM(xe_validate_ccs_kunit, xe_pci_live_device_gen_param),
 	KUNIT_CASE_PARAM(xe_migrate_access_memory_kunit, xe_pci_live_device_gen_param),
+	KUNIT_CASE_PARAM(xe_migrate_clflush_kunit, xe_pci_live_device_gen_param),
+	KUNIT_CASE_PARAM(xe_migrate_clflush_coherency_kunit, xe_pci_live_device_gen_param),
 	{}
 };
 
diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..59d8d5e4395e 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -9,6 +9,7 @@
 #include <linux/nodemask.h>
 #include <linux/nospec.h>
 
+#include <drm/drm_cache.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_dumb_buffers.h>
 #include <drm/drm_gem_ttm_helper.h>
@@ -396,6 +397,11 @@ struct xe_ttm_tt {
 	struct sg_table *sg;
 	/** @purgeable: Whether the content of the pages of @ttm is purgeable. */
 	bool purgeable;
+	/**
+	 * @needs_clflush: The pages were cleared through cached CPU writes
+	 * that are not yet flushed. Protected by the bo's reservation lock.
+	 */
+	bool needs_clflush;
 };
 
 static int xe_tt_map_sg(struct xe_device *xe, struct ttm_tt *tt)
@@ -679,6 +685,15 @@ static int xe_ttm_tt_populate(struct ttm_device *ttm_dev, struct ttm_tt *tt,
 	} else {
 		ttm_tt_clear_backed_up(tt);
 		err = ttm_pool_alloc(&ttm_dev->pool, tt, ctx);
+
+		/*
+		 * The pages were zeroed through cached CPU writes. Make
+		 * sure non-coherent GPU readers, like display, don't see
+		 * stale data from the previous page owner.
+		 */
+		if (!err && (tt->page_flags & TTM_TT_FLAG_ZERO_ALLOC) &&
+		    tt->caching == ttm_cached && !IS_DGFX(ttm_to_xe_device(ttm_dev)))
+			xe_tt->needs_clflush = true;
 	}
 	if (err)
 		return err;
@@ -855,9 +870,56 @@ static int xe_bo_trigger_rebind(struct xe_device *xe, struct xe_bo *bo,
  * backing store out. Should that assumption not hold, then we will be able
  * to unconditionally call unmap_attachment() when moving out to system.
  */
+/*
+ * Flush dirty CPU cache lines of the bo's pages in @res, if needed, before
+ * non-coherent GPU access. For imported dma-bufs, the GPU clflush fence is
+ * added to the bo's reservation object with DMA_RESV_USAGE_KERNEL. For
+ * native bos, only pages cleared by the CPU on populate are flushed, and
+ * that is done synchronously by the CPU.
+ */
+static int xe_bo_noncoh_flush(struct xe_bo *bo, struct ttm_resource *res,
+			      bool intr)
+{
+	struct xe_device *xe = xe_bo_device(bo);
+	struct dma_fence *fence;
+
+	if (IS_DGFX(xe))
+		return 0;
+
+	if (bo->ttm.type != ttm_bo_type_sg) {
+		struct xe_ttm_tt *xe_tt =
+			container_of(bo->ttm.ttm, struct xe_ttm_tt, ttm);
+
+		if (xe_tt->needs_clflush) {
+			drm_clflush_sg(xe_tt->sg);
+			xe_tt->needs_clflush = false;
+		}
+
+		return 0;
+	}
+
+	if (!bo->needs_clflush)
+		return 0;
+
+	fence = xe_migrate_clflush(xe_device_get_root_tile(xe)->migrate, bo,
+				   res, intr);
+	if (IS_ERR(fence)) {
+		if (PTR_ERR(fence) != -EOPNOTSUPP)
+			return PTR_ERR(fence);
+	} else {
+		dma_fence_put(fence);
+	}
+
+	bo->needs_clflush = false;
+
+	return 0;
+}
+
 static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
-			     struct ttm_resource *new_res)
+			     struct ttm_resource *new_res,
+			     struct ttm_operation_ctx *ctx)
 {
+	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct dma_buf_attachment *attach = ttm_bo->base.import_attach;
 	struct xe_ttm_tt *xe_tt = container_of(ttm_bo->ttm, struct xe_ttm_tt,
 					       ttm);
@@ -891,6 +953,19 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 	ttm_bo->sg = sg;
 	xe_tt->sg = sg;
 
+	/* New pages, possibly with dirty CPU cache lines. */
+	bo->needs_clflush = true;
+	if (bo->noncoh_count) {
+		int ret = xe_bo_noncoh_flush(bo, new_res, ctx->interruptible);
+
+		if (ret) {
+			dma_buf_unmap_sgt(attach, sg, DMA_BIDIRECTIONAL);
+			ttm_bo->sg = NULL;
+			xe_tt->sg = NULL;
+			return ret;
+		}
+	}
+
 out:
 	ttm_bo_move_null(ttm_bo, new_res);
 
@@ -1161,7 +1236,7 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
 		if (new_mem->mem_type == XE_PL_SYSTEM)
 			ret = xe_bo_move_notify(bo, ctx);
 		if (!ret)
-			ret = xe_bo_move_dmabuf(ttm_bo, new_mem);
+			ret = xe_bo_move_dmabuf(ttm_bo, new_mem, ctx);
 		return ret;
 	}
 
@@ -3571,6 +3646,64 @@ int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
 	return ret;
 }
 
+/**
+ * xe_bo_noncoh_get() - Account a non-coherent GPU user of a bo
+ * @bo: The bo.
+ * @intr: Whether to perform any waits interruptibly.
+ *
+ * The pages of an imported dma-buf may have dirty CPU cache lines, since
+ * we don't know how the exporter maps them. Non-coherent GPU readers, such
+ * as display scanout or GPU mappings with a non-coherent PAT, need those
+ * cache lines flushed. Account such a user. On the first user, flush the
+ * bo if it is in %XE_PL_TT and not already flushed. While there are
+ * users, the bo is also flushed whenever its dma-buf mapping changes,
+ * see xe_bo_move_dmabuf().
+ *
+ * For an imported dma-buf the flush is asynchronous. Its fence is added
+ * to @bo's reservation object with %DMA_RESV_USAGE_KERNEL. Devices that
+ * don't need or can't do the flush skip it.
+ *
+ * For a native bo, only pages zeroed through cached CPU writes on
+ * populate are flushed, synchronously by the CPU, so that non-coherent
+ * readers can't see stale data from a previous page owner. Any other CPU
+ * writes through cached mappings are the responsibility of the writer.
+ *
+ * The caller must hold @bo's reservation lock.
+ *
+ * Return: 0 on success, negative error code on failure, in which case
+ * the user is not accounted.
+ */
+int xe_bo_noncoh_get(struct xe_bo *bo, bool intr)
+{
+	int err;
+
+	xe_bo_assert_held(bo);
+
+	if (bo->noncoh_count++ || !xe_bo_is_mem_type(bo, XE_PL_TT))
+		return 0;
+
+	err = xe_bo_noncoh_flush(bo, bo->ttm.resource, intr);
+	if (err)
+		bo->noncoh_count--;
+
+	return err;
+}
+
+/**
+ * xe_bo_noncoh_put() - Release a non-coherent GPU user of a bo
+ * @bo: The bo.
+ *
+ * Release a user accounted with xe_bo_noncoh_get() or
+ * __xe_bo_noncoh_get(). The caller must hold @bo's reservation lock.
+ */
+void xe_bo_noncoh_put(struct xe_bo *bo)
+{
+	xe_bo_assert_held(bo);
+	xe_assert(xe_bo_device(bo), bo->noncoh_count);
+
+	bo->noncoh_count--;
+}
+
 bool xe_bo_is_xe_bo(struct ttm_buffer_object *bo)
 {
 	if (bo->destroy == &xe_ttm_bo_destroy)
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 6a1ae07d2904..bd147e27e669 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -233,6 +233,8 @@ void xe_bo_pin_account(struct xe_bo *bo);
 void xe_bo_unpin_account(struct xe_bo *bo);
 int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
 		   struct drm_exec *exec);
+int xe_bo_noncoh_get(struct xe_bo *bo, bool intr);
+void xe_bo_noncoh_put(struct xe_bo *bo);
 
 static inline bool xe_bo_is_pinned(struct xe_bo *bo)
 {
@@ -364,6 +366,21 @@ static inline void xe_bo_vma_count_dec_locked(struct xe_bo *bo)
 	bo->purgeable.vma_count--;
 }
 
+/**
+ * __xe_bo_noncoh_get() - Account a non-coherent GPU user without flushing
+ * @bo: The bo.
+ *
+ * Like xe_bo_noncoh_get(), but never flushes. Only for callers that know
+ * no flush is needed, because non-coherent access is rejected for bos
+ * that might need one. The caller must hold @bo's reservation lock.
+ */
+static inline void __xe_bo_noncoh_get(struct xe_bo *bo)
+{
+	xe_bo_assert_held(bo);
+
+	bo->noncoh_count++;
+}
+
 static inline void xe_bo_unpin_map_no_vm(struct xe_bo *bo)
 {
 	if (likely(bo)) {
diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_types.h
index beae25d3ad4b..52262bb2893b 100644
--- a/drivers/gpu/drm/xe/xe_bo_types.h
+++ b/drivers/gpu/drm/xe/xe_bo_types.h
@@ -110,6 +110,20 @@ struct xe_bo {
 	/** @ccs_cleared: true means that CCS region of BO is already cleared */
 	bool ccs_cleared;
 
+	/**
+	 * @needs_clflush: The pages of this imported dma-buf may have dirty
+	 * CPU cache lines that must be flushed before non-coherent GPU
+	 * access. Set whenever the dma-buf mapping changes. Protected by the
+	 * bo's dma-resv lock.
+	 */
+	bool needs_clflush;
+
+	/**
+	 * @noncoh_count: Number of non-coherent GPU users, see
+	 * xe_bo_noncoh_get(). Protected by the bo's dma-resv lock.
+	 */
+	unsigned int noncoh_count;
+
 	/** @bb_ccs: BB instructions of CCS read/write. Valid only for VF */
 	struct xe_mem_pool_node *bb_ccs[XE_SRIOV_VF_CCS_CTX_COUNT];
 
diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
index 45096d3db817..23a4e557c700 100644
--- a/drivers/gpu/drm/xe/xe_migrate.c
+++ b/drivers/gpu/drm/xe/xe_migrate.c
@@ -586,10 +586,15 @@ static void xe_migrate_prepare_vm(struct xe_tile *tile, struct xe_migrate *m,
 	m->large_page_copy_pdes = map_ofs + XE_PAGE_SIZE * level +
 		NUM_PT_SLOTS * 8;
 
-	/* Set up a 1GiB NULL mapping at 255GiB offset. */
+	/*
+	 * Set up a 1GiB NULL mapping at 255GiB offset. Use an uncached PAT so
+	 * that writes discarded by the NULL PTE never allocate cache lines.
+	 */
 	level = 2;
 	xe_map_wr(xe, &bo->vmap, map_ofs + XE_PAGE_SIZE * level + 255 * 8, u64,
-		  vm->pt_ops->pte_encode_addr(xe, 0, pat_index, level, IS_DGFX(xe), 0)
+		  vm->pt_ops->pte_encode_addr(xe, 0,
+					      xe_cache_pat_idx(xe, XE_CACHE_NONE),
+					      level, IS_DGFX(xe), 0)
 		  | XE_PTE_NULL);
 	m->cleared_mem_ofs = (255ULL << xe_pt_shift(level));
 
@@ -1066,26 +1071,18 @@ static u32 pte_update_size(struct xe_migrate *m,
 	return cmds;
 }
 
-static void emit_pte(struct xe_migrate *m,
-		     struct xe_bb *bb, u32 at_pt,
-		     bool is_vram, bool is_comp_pte,
-		     struct xe_res_cursor *cur,
-		     u32 size, struct ttm_resource *res)
+static void __emit_pte(struct xe_migrate *m,
+		       struct xe_bb *bb, u32 at_pt,
+		       bool is_vram, u16 pat_index,
+		       struct xe_res_cursor *cur,
+		       u32 size, struct ttm_resource *res)
 {
 	struct xe_device *xe = tile_to_xe(m->tile);
 	struct xe_vm *vm = m->q->vm;
-	struct xe_bo *bo = ttm_to_xe_bo(res->bo);
-	enum ttm_caching caching = ttm_cached;
-	u16 pat_index;
 	u32 ptes;
 	u64 ofs = (u64)at_pt * XE_PAGE_SIZE;
 	u64 cur_ofs;
 
-	if (!is_vram && bo->ttm.ttm)
-		caching = bo->ttm.ttm->caching;
-
-	pat_index = xe_migrate_pat_index(xe, caching, is_comp_pte);
-
 	ptes = DIV_ROUND_UP(size, XE_PAGE_SIZE);
 
 	while (ptes) {
@@ -1127,6 +1124,23 @@ static void emit_pte(struct xe_migrate *m,
 	}
 }
 
+static void emit_pte(struct xe_migrate *m,
+		     struct xe_bb *bb, u32 at_pt,
+		     bool is_vram, bool is_comp_pte,
+		     struct xe_res_cursor *cur,
+		     u32 size, struct ttm_resource *res)
+{
+	struct xe_bo *bo = ttm_to_xe_bo(res->bo);
+	enum ttm_caching caching = ttm_cached;
+
+	if (!is_vram && bo->ttm.ttm)
+		caching = bo->ttm.ttm->caching;
+
+	__emit_pte(m, bb, at_pt, is_vram,
+		   xe_migrate_pat_index(tile_to_xe(m->tile), caching, is_comp_pte),
+		   cur, size, res);
+}
+
 #define EMIT_COPY_CCS_DW 5
 static void emit_copy_ccs(struct xe_gt *gt, struct xe_bb *bb,
 			  u64 dst_ofs, bool dst_is_indirect,
@@ -2204,6 +2218,145 @@ struct dma_fence *xe_migrate_clear(struct xe_migrate *m,
 	return fence;
 }
 
+/**
+ * xe_migrate_clflush() - Flush CPU caches for a system memory resource.
+ * @m: The migration context.
+ * @bo: The buffer object @res is currently bound to.
+ * @res: The system memory (%XE_PL_TT) TTM resource to flush.
+ * @intr: Whether to perform any wait interruptibly.
+ *
+ * Use the copy engine to read the full contents of @res through an uncached,
+ * 1-way coherent PAT, which snoops and flushes any dirty CPU cache lines
+ * to memory. The data read is written to the migrate VM's 1GiB uncached NULL
+ * mapping, so all writes are discarded.
+ *
+ * The flush depends on the %DMA_RESV_USAGE_KERNEL fences of @bo's
+ * reservation object, and the resulting fence is added to it with
+ * %DMA_RESV_USAGE_KERNEL. The caller must hold @bo's reservation lock.
+ *
+ * This is only needed, and only supported, on integrated devices. On discrete
+ * devices system memory accesses are implicitly coherent with the CPU.
+ *
+ * Return: Pointer to a dma_fence representing the last flush batch, or
+ * an error pointer on failure. -EOPNOTSUPP is returned on discrete devices
+ * and if the device lacks an uncached 1-way coherent PAT. If there is a
+ * failure, any flush operation started by the function call has been synced.
+ */
+struct dma_fence *xe_migrate_clflush(struct xe_migrate *m,
+				     struct xe_bo *bo,
+				     struct ttm_resource *res,
+				     bool intr)
+{
+	struct xe_gt *gt = m->tile->primary_gt;
+	struct xe_device *xe = gt_to_xe(gt);
+	struct dma_resv *resv = bo->ttm.base.resv;
+	struct dma_fence *fence = NULL;
+	u64 size = xe_bo_size(bo);
+	struct xe_res_cursor src_it;
+	u16 pat_index;
+	int err;
+
+	dma_resv_assert_held(resv);
+
+	if (IS_DGFX(xe) || xe->pat.idx[XE_CACHE_NONE_COH_1WAY] == XE_PAT_INVALID_IDX)
+		return ERR_PTR(-EOPNOTSUPP);
+
+	if (res->mem_type != XE_PL_TT || !xe_bo_sg(bo))
+		return ERR_PTR(-EINVAL);
+
+	pat_index = xe_cache_pat_idx(xe, XE_CACHE_NONE_COH_1WAY);
+
+	/* Reserve up front so that adding the final fence can't fail. */
+	err = dma_resv_reserve_fences(resv, 1);
+	if (err)
+		return ERR_PTR(err);
+
+	xe_res_first_sg(xe_bo_sg(bo), 0, size, &src_it);
+
+	while (size) {
+		u64 src_L0_ofs;
+		u32 src_L0_pt;
+		u64 src_L0;
+		struct xe_sched_job *job;
+		struct xe_bb *bb;
+		u32 batch_size, update_idx;
+
+		bool usm = xe->info.has_usm;
+		u32 avail_pts = max_mem_transfer_per_pass(xe) / LEVEL0_PAGE_TABLE_ENCODE_SIZE;
+
+		src_L0 = xe_migrate_res_sizes(m, &src_it);
+		batch_size = 1 +
+			pte_update_size(m, 0, res, &src_it, &src_L0,
+					&src_L0_ofs, &src_L0_pt,
+					emit_copy_cmd_len(xe), 0, avail_pts);
+
+		/* The destination must stay within the 1GiB NULL mapping. */
+		xe_gt_assert(gt, src_L0 <= SZ_1G);
+
+		bb = __xe_bb_new(gt, batch_size, usm, !fence && intr);
+		if (IS_ERR(bb)) {
+			err = PTR_ERR(bb);
+			goto err_sync;
+		}
+
+		__emit_pte(m, bb, src_L0_pt, false, pat_index, &src_it, src_L0, res);
+
+		bb->cs[bb->len++] = MI_BATCH_BUFFER_END;
+		update_idx = bb->len;
+
+		/*
+		 * The MEM_COPY pitch can't be zero, so write linearly into
+		 * the NULL mapping instead. It covers any single pass.
+		 */
+		emit_copy(gt, bb, src_L0_ofs, m->cleared_mem_ofs, src_L0,
+			  XE_PAGE_SIZE);
+
+		job = xe_bb_create_migration_job(m->q, bb,
+						 xe_migrate_batch_base(m, usm),
+						 update_idx);
+		if (IS_ERR(job)) {
+			err = PTR_ERR(job);
+			goto err;
+		}
+
+		xe_sched_job_add_migrate_flush(job, MI_INVALIDATE_TLB);
+		if (!fence) {
+			err = xe_sched_job_add_deps(job, resv,
+						    DMA_RESV_USAGE_KERNEL);
+			if (err)
+				goto err_job;
+		}
+
+		mutex_lock(&m->job_mutex);
+		dma_fence_put(fence);
+		fence = xe_migrate_job_push(m, job);
+
+		xe_migrate_fence_set(m, fence);
+
+		mutex_unlock(&m->job_mutex);
+
+		xe_bb_free(bb, fence);
+		size -= src_L0;
+		continue;
+
+err_job:
+		xe_sched_job_put(job);
+err:
+		xe_bb_free(bb, NULL);
+err_sync:
+		if (fence) {
+			dma_fence_wait(fence, false);
+			dma_fence_put(fence);
+		}
+
+		return ERR_PTR(err);
+	}
+
+	dma_resv_add_fence(resv, fence, DMA_RESV_USAGE_KERNEL);
+
+	return fence;
+}
+
 struct xe_vm *xe_migrate_get_vm(struct xe_migrate *m)
 {
 	return xe_vm_get(m->q->vm);
diff --git a/drivers/gpu/drm/xe/xe_migrate.h b/drivers/gpu/drm/xe/xe_migrate.h
index 0bf94f5b388d..dabc187fcf52 100644
--- a/drivers/gpu/drm/xe/xe_migrate.h
+++ b/drivers/gpu/drm/xe/xe_migrate.h
@@ -91,6 +91,11 @@ struct dma_fence *xe_migrate_clear(struct xe_migrate *m,
 				   u32 clear_flags,
 				   bool intr);
 
+struct dma_fence *xe_migrate_clflush(struct xe_migrate *m,
+				     struct xe_bo *bo,
+				     struct ttm_resource *res,
+				     bool intr);
+
 struct xe_vm *xe_migrate_get_vm(struct xe_migrate *m);
 
 void xe_migrate_wait(struct xe_migrate *m);
diff --git a/drivers/gpu/drm/xe/xe_pat.c b/drivers/gpu/drm/xe/xe_pat.c
index 29062672bf2d..636209953579 100644
--- a/drivers/gpu/drm/xe/xe_pat.c
+++ b/drivers/gpu/drm/xe/xe_pat.c
@@ -678,6 +678,7 @@ int xe_pat_init_early(struct xe_device *xe)
 {
 	xe->pat.idx[XE_CACHE_WB_COMPRESSION] = XE_PAT_INVALID_IDX;
 	xe->pat.idx[XE_CACHE_NONE_COMPRESSION] = XE_PAT_INVALID_IDX;
+	xe->pat.idx[XE_CACHE_NONE_COH_1WAY] = XE_PAT_INVALID_IDX;
 	if (GRAPHICS_VERx100(xe) == 3511) {
 		xe->pat.ops = &xe3p_xpc_pat_ops;
 		xe->pat.table = xe3p_xpc_pat_table;
@@ -688,6 +689,7 @@ int xe_pat_init_early(struct xe_device *xe)
 		xe->pat.idx[XE_CACHE_NONE] = 3;
 		xe->pat.idx[XE_CACHE_WT] = 3;	/* N/A (no display); use UC */
 		xe->pat.idx[XE_CACHE_WB] = 2;
+		xe->pat.idx[XE_CACHE_NONE_COH_1WAY] = 4;
 	} else if (GRAPHICS_VER(xe) == 35) {
 		xe->pat.ops = &xe2_pat_ops;
 		xe->pat.table = xe3p_lpg_pat_table;
@@ -704,6 +706,7 @@ int xe_pat_init_early(struct xe_device *xe)
 		xe->pat.idx[XE_CACHE_WB] = 2;
 		xe->pat.idx[XE_CACHE_NONE_COMPRESSION] = 12;
 		xe->pat.idx[XE_CACHE_WB_COMPRESSION] = 16;
+		xe->pat.idx[XE_CACHE_NONE_COH_1WAY] = 5;
 	} else if (GRAPHICS_VER(xe) == 30 || GRAPHICS_VER(xe) == 20) {
 		xe->pat.ops = &xe2_pat_ops;
 		if (GRAPHICS_VER(xe) == 30) {
@@ -728,6 +731,7 @@ int xe_pat_init_early(struct xe_device *xe)
 		xe->pat.idx[XE_CACHE_WT] = 15;
 		xe->pat.idx[XE_CACHE_WB] = 2;
 		xe->pat.idx[XE_CACHE_NONE_COMPRESSION] = 12; /*Applicable on xe2 and beyond */
+		xe->pat.idx[XE_CACHE_NONE_COH_1WAY] = 5;
 	} else if (xe->info.platform == XE_METEORLAKE) {
 		xe->pat.ops = &xelpg_pat_ops;
 		xe->pat.table = xelpg_pat_table;
@@ -891,6 +895,8 @@ int xe_pat_dump_sw_config(struct xe_gt *gt, struct drm_printer *p)
 			   xe->pat.idx[XE_CACHE_NONE_COMPRESSION]);
 		drm_printf(p, "IDX[XE_CACHE_WB_COMPRESSION] = %d\n",
 			   xe->pat.idx[XE_CACHE_WB_COMPRESSION]);
+		drm_printf(p, "IDX[XE_CACHE_NONE_COH_1WAY] = %d\n",
+			   xe->pat.idx[XE_CACHE_NONE_COH_1WAY]);
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_pt_types.h b/drivers/gpu/drm/xe/xe_pt_types.h
index 0d4bac22ee6c..15ac12329e4b 100644
--- a/drivers/gpu/drm/xe/xe_pt_types.h
+++ b/drivers/gpu/drm/xe/xe_pt_types.h
@@ -21,6 +21,7 @@ enum xe_cache_level {
 	XE_CACHE_WB,
 	XE_CACHE_NONE_COMPRESSION, /*UC + COH_NONE + COMPRESSION */
 	XE_CACHE_WB_COMPRESSION,
+	XE_CACHE_NONE_COH_1WAY, /* UC + COH_1WAY */
 	__XE_CACHE_LEVEL_COUNT,
 };
 
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca556..084a8d6dd976 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -1177,6 +1177,18 @@ void xe_vma_mem_attr_copy(struct xe_vma_mem_attr *to, struct xe_vma_mem_attr *fr
 		drm_pagemap_get(to->preferred_loc.dpagemap);
 }
 
+/**
+ * xe_vma_is_noncoherent() - Whether a VMA maps with a non-coherent PAT
+ * @vma: The VMA.
+ *
+ * Return: true if @vma's PAT index has no CPU cache coherency.
+ */
+bool xe_vma_is_noncoherent(struct xe_vma *vma)
+{
+	return xe_pat_index_get_coh_mode(xe_vma_vm(vma)->xe,
+					 vma->attr.pat_index) == XE_COH_NONE;
+}
+
 static struct xe_vma *xe_vma_create(struct xe_vm *vm,
 				    struct xe_bo *bo,
 				    u64 bo_offset_or_userptr,
@@ -1252,8 +1264,19 @@ static struct xe_vma *xe_vma_create(struct xe_vm *vm,
 			}
 		}
 
+		if (xe_vma_is_noncoherent(vma)) {
+			int err = xe_bo_noncoh_get(bo, true);
+
+			if (err) {
+				xe_vma_free(vma);
+				return ERR_PTR(err);
+			}
+		}
+
 		vm_bo = drm_gpuvm_bo_obtain_locked(vma->gpuva.vm, &bo->ttm.base);
 		if (IS_ERR(vm_bo)) {
+			if (xe_vma_is_noncoherent(vma))
+				xe_bo_noncoh_put(bo);
 			xe_vma_free(vma);
 			return ERR_CAST(vm_bo);
 		}
@@ -1362,6 +1385,8 @@ static void xe_vma_destroy(struct xe_vma *vma, struct dma_fence *fence)
 
 		drm_gpuva_unlink(&vma->gpuva);
 
+		if (xe_vma_is_noncoherent(vma))
+			xe_bo_noncoh_put(bo);
 		xe_bo_vma_count_dec_locked(bo);
 		if (vma->attr.purgeable_state == XE_MADV_PURGEABLE_WILLNEED)
 			xe_bo_willneed_put_locked(bo);
diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
index ed590bad892c..116286c9fb88 100644
--- a/drivers/gpu/drm/xe/xe_vm.h
+++ b/drivers/gpu/drm/xe/xe_vm.h
@@ -173,6 +173,8 @@ static inline bool xe_vma_is_cpu_addr_mirror(struct xe_vma *vma)
 	return vma->gpuva.flags & XE_VMA_SYSTEM_ALLOCATOR;
 }
 
+bool xe_vma_is_noncoherent(struct xe_vma *vma);
+
 static inline bool xe_vma_has_no_bo(struct xe_vma *vma)
 {
 	return !xe_vma_bo(vma);
diff --git a/drivers/gpu/drm/xe/xe_vm_madvise.c b/drivers/gpu/drm/xe/xe_vm_madvise.c
index 4bb544ee168b..27ba03e45140 100644
--- a/drivers/gpu/drm/xe/xe_vm_madvise.c
+++ b/drivers/gpu/drm/xe/xe_vm_madvise.c
@@ -178,12 +178,32 @@ static void madvise_pat_index(struct xe_device *xe, struct xe_vm *vm,
 	xe_assert(vm->xe, op->type == DRM_XE_MEM_RANGE_ATTR_PAT);
 
 	for (i = 0; i < num_vmas; i++) {
-		if (vmas[i]->attr.pat_index == op->pat_index.val) {
-			vmas[i]->skip_invalidation = true;
-		} else {
-			vmas[i]->skip_invalidation = false;
-			vmas[i]->attr.pat_index = op->pat_index.val;
+		struct xe_vma *vma = vmas[i];
+		struct xe_bo *bo = xe_vma_bo(vma);
+		bool was_noncoh, is_noncoh;
+
+		if (vma->attr.pat_index == op->pat_index.val) {
+			vma->skip_invalidation = true;
+			continue;
 		}
+
+		vma->skip_invalidation = false;
+		was_noncoh = xe_vma_is_noncoherent(vma);
+		vma->attr.pat_index = op->pat_index.val;
+		is_noncoh = xe_vma_is_noncoherent(vma);
+
+		if (!bo || was_noncoh == is_noncoh)
+			continue;
+
+		/*
+		 * Non-coherent PATs are rejected for bos that may need a
+		 * CPU cache flush, see check_pat_args_are_sane(). Hence
+		 * only count.
+		 */
+		if (is_noncoh)
+			__xe_bo_noncoh_get(bo);
+		else
+			xe_bo_noncoh_put(bo);
 	}
 }
 
-- 
2.56.1

