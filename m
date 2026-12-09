Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FF1606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AebuQ7jm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06FA8112765;
	Wed,  9 Dec 2026 23:50:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8E8B112766
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796860244; x=1828396244;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xHiILfb5Y6FtivadTknBygumMB4+MMuKqvWZlHzJhT4=;
 b=AebuQ7jm0/vZ5JcowPZQCmuynUKkNitNo55wBRw7FKySTQerL0IQGVyH
 VXmPCFrHPqG66Ccjj+gQC+sJ4V2ogHVZDxEzdVCyatFXue6xN/t3zsGcV
 AXFUtPqKESH1b9Tu33CWqKL4sZYb50ZxJS3LsUBzHFML08x+/L/YyW5K8
 cfCT5yM7YMHdRxk7tEO3e2RQbf7VsYB4PjQM+EMLlqlcAC8xjeGdbx3X2
 iqPdhAh5x3spk4HKyL9C/V8ssDXn3MVt5MXCnA/F6Tuy40lbVxGg0zrSv
 XvzjJeXsK3u5MS/lx9Yvaxuhl9ODtSSq8iHf4BjAlsZ6wsGbWY33OtOLD w==;
X-CSE-ConnectionGUID: nE7V8kZ5SyiGMHC014n6sQ==
X-CSE-MsgGUID: hmYDMVyTQrqmPrFQRh1Mhw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5834073"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5834073"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:50:44 -0800
X-CSE-ConnectionGUID: 3UDvvjPvRr6tu5OlaF7rsA==
X-CSE-MsgGUID: 05l6QVCjQVmjYj1P60JLkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15604719"
Received: from dmeriin-vm-u24.iil.labsad.intel.com ([10.111.56.86])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:50:41 -0800
From: David Meriin <david.meriin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Robert Zmuda Trzebiatowski <robert.zmuda.trzebiatowski@intel.com>
Subject: [PATCH 2/2] drm/xe/vram: Check the last page of each usable VRAM
 region
Date: Thu, 10 Dec 2026 01:50:15 +0200
Message-ID: <20261209235015.638254-3-david.meriin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209235015.638254-1-david.meriin@intel.com>
References: <20261209235015.638254-1-david.meriin@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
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

Run the VRAM memtest on the last page of each usable VRAM region,
including a separate kernel VRAM region, and keep the memtest BO in the
region instead of the tile.

The memtest reserves a kernel BO at the end of the main VRAM region of
each tile. When the tile has a separate kernel VRAM region, kernel BOs
are placed there, the reservation at that offset fails and the memtest
does not run.

Reserve the BO in the main region with XE_BO_FLAG_FORCE_USER_VRAM and
keep the CCS overlap check on the main VRAM of tile 0. Also skip regions
smaller than the 64K BO, and check the last byte of the BO after the GPU
clear.

Cc: Matthew Auld <matthew.auld@intel.com>
Signed-off-by: David Meriin <david.meriin@intel.com>
---
 drivers/gpu/drm/xe/xe_tile_types.h |  4 --
 drivers/gpu/drm/xe/xe_vram.c       | 97 ++++++++++++++++++------------
 drivers/gpu/drm/xe/xe_vram_types.h |  5 ++
 3 files changed, 62 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_tile_types.h b/drivers/gpu/drm/xe/xe_tile_types.h
index dea17282501c..8a077f259be3 100644
--- a/drivers/gpu/drm/xe/xe_tile_types.h
+++ b/drivers/gpu/drm/xe/xe_tile_types.h
@@ -100,10 +100,6 @@ struct xe_tile {
 		 * Only main GT has page reclaim list allocations.
 		 */
 		struct xe_sa_manager *reclaim_pool;
-#if IS_ENABLED(CONFIG_DRM_XE_DEBUG_MEM)
-		/** @mem.memtest_bo: VRAM overlap check BO */
-		struct xe_bo *memtest_bo;
-#endif
 	} mem;
 
 	/** @sriov: tile level virtualization data */
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index 66b02a73b885..e26a7c592ef9 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -471,40 +471,47 @@ static void memtest_bo_cleanup(void *arg)
 
 int xe_vram_reserve_memtest_bo(struct xe_device *xe)
 {
-	struct xe_tile *tile;
-	u8 id;
+	struct xe_vram_region *vram;
+	unsigned int index;
 
 	if (IS_SRIOV_VF(xe))
 		return 0;
 
-	for_each_tile(tile, xe, id) {
-		u64 vram_size;
+	for_each_vram_region(vram, xe, index) {
+		struct xe_tile *tile = &xe->tiles[vram->id];
+		const char *region = vram == tile->mem.vram ? "" : " kernel VRAM";
+		u32 flags = XE_BO_FLAG_VRAM_IF_DGFX(tile);
+		struct xe_bo *bo;
 
-		if (!tile->mem.vram)
+		if (vram->usable_size < SZ_64K) {
+			drm_info(&xe->drm, "Tile %d%s: Too small, skipping VRAM memtest\n",
+				 tile->id, region);
 			continue;
+		}
 
-		if (tile->mem.vram->io_size < tile->mem.vram->usable_size) {
+		if (vram->io_size < vram->usable_size) {
 			drm_info(&xe->drm,
-				 "Tile %d: Small-BAR system detected, skipping VRAM memtest\n",
-				 id);
+				 "Tile %d%s: Small-BAR system detected, skipping VRAM memtest\n",
+				 tile->id, region);
 			continue;
 		}
 
-		vram_size = tile->mem.vram->usable_size;
+		/* Place this kernel BO in mem.vram, not in kernel_vram */
+		if (vram == tile->mem.vram)
+			flags |= XE_BO_FLAG_FORCE_USER_VRAM;
 
-		tile->mem.memtest_bo = xe_bo_create_pin_map_at_novm(xe, tile, SZ_64K,
-								    vram_size - SZ_64K,
-								    ttm_bo_type_kernel,
-								    XE_BO_FLAG_VRAM_IF_DGFX(tile),
-								    0, false);
-		if (IS_ERR(tile->mem.memtest_bo)) {
-			drm_warn(&xe->drm, "Tile %d: Failed to reserve memtest BO\n", id);
-			tile->mem.memtest_bo = NULL;
+		bo = xe_bo_create_pin_map_at_novm(xe, tile, SZ_64K,
+						  vram->usable_size - SZ_64K,
+						  ttm_bo_type_kernel, flags, 0, false);
+		if (IS_ERR(bo)) {
+			drm_warn(&xe->drm, "Tile %d%s: Failed to reserve memtest BO\n",
+				 tile->id, region);
 			continue;
 		}
 
-		drm_info(&xe->drm, "Tile %d: Reserved memtest BO at offset 0x%llx\n",
-			 id, vram_size - SZ_64K);
+		vram->memtest_bo = bo;
+		drm_info(&xe->drm, "Tile %d%s: Reserved memtest BO at offset 0x%llx\n",
+			 tile->id, region, (u64)vram->usable_size - SZ_64K);
 	}
 
 	return devm_add_action_or_reset(xe->drm.dev, memtest_bo_cleanup, xe);
@@ -512,28 +519,30 @@ int xe_vram_reserve_memtest_bo(struct xe_device *xe)
 
 void xe_vram_free_memtest_bos(struct xe_device *xe)
 {
-	struct xe_tile *tile;
-	u8 id;
+	struct xe_vram_region *vram;
+	unsigned int index;
 
-	for_each_tile(tile, xe, id) {
-		if (tile->mem.memtest_bo) {
-			xe_bo_unpin_map_no_vm(tile->mem.memtest_bo);
-			tile->mem.memtest_bo = NULL;
+	for_each_vram_region(vram, xe, index) {
+		if (vram->memtest_bo) {
+			xe_bo_unpin_map_no_vm(vram->memtest_bo);
+			vram->memtest_bo = NULL;
 		}
 	}
 }
 
 int xe_vram_memtest(struct xe_device *xe)
 {
-	struct xe_tile *tile;
-	u8 id;
+	struct xe_vram_region *vram;
+	unsigned int index;
 	int err = 0;
 
 	if (IS_SRIOV_VF(xe))
 		return 0;
 
-	for_each_tile(tile, xe, id) {
-		struct xe_bo *last_page_bo = tile->mem.memtest_bo;
+	for_each_vram_region(vram, xe, index) {
+		struct xe_tile *tile = &xe->tiles[vram->id];
+		struct xe_bo *last_page_bo = vram->memtest_bo;
+		const char *region = vram == tile->mem.vram ? "" : " kernel VRAM";
 		struct dma_fence *fence;
 		bool overlap = false;
 		int i;
@@ -542,7 +551,7 @@ int xe_vram_memtest(struct xe_device *xe)
 		if (!last_page_bo || !tile->migrate)
 			continue;
 
-		drm_info(&xe->drm, "Tile %d: Running VRAM memtest...\n", id);
+		drm_info(&xe->drm, "Tile %d%s: Running VRAM memtest...\n", tile->id, region);
 
 		/* CPU write and readback first and last byte of the last page */
 		xe_map_wr(xe, &last_page_bo->vmap, 0, u8, 0xA5);
@@ -550,16 +559,16 @@ int xe_vram_memtest(struct xe_device *xe)
 
 		val = xe_map_rd(xe, &last_page_bo->vmap, 0, u8);
 		if (drm_WARN(&xe->drm, val != 0xA5,
-			     "Tile %d: CPU memtest failed at offset 0 (expected 0xA5, got 0x%02x)\n",
-			     id, val)) {
+			     "Tile %d%s: CPU memtest failed at offset 0 (expected 0xA5, got 0x%02x)\n",
+			     tile->id, region, val)) {
 			err = -EIO;
 			goto unpin;
 		}
 
 		val = xe_map_rd(xe, &last_page_bo->vmap, SZ_64K - 1, u8);
 		if (drm_WARN(&xe->drm, val != 0x5A,
-			     "Tile %d: CPU memtest failed at offset 65535 (expected 0x5A, got 0x%02x)\n",
-			     id, val)) {
+			     "Tile %d%s: CPU memtest failed at offset 65535 (expected 0x5A, got 0x%02x)\n",
+			     tile->id, region, val)) {
 			err = -EIO;
 			goto unpin;
 		}
@@ -581,8 +590,16 @@ int xe_vram_memtest(struct xe_device *xe)
 
 		val = xe_map_rd(xe, &last_page_bo->vmap, 0, u8);
 		if (drm_WARN(&xe->drm, val != 0x00,
-			     "Tile %d: GPU memtest clear failed at offset 0 (expected 0x00, got 0x%02x)\n",
-			     id, val)) {
+			     "Tile %d%s: GPU memtest clear failed at offset 0 (expected 0x00, got 0x%02x)\n",
+			     tile->id, region, val)) {
+			err = -EIO;
+			goto unpin;
+		}
+
+		val = xe_map_rd(xe, &last_page_bo->vmap, SZ_64K - 1, u8);
+		if (drm_WARN(&xe->drm, val != 0x00,
+			     "Tile %d%s: GPU memtest clear failed at offset 65535 (expected 0x00, got 0x%02x)\n",
+			     tile->id, region, val)) {
 			err = -EIO;
 			goto unpin;
 		}
@@ -594,7 +611,7 @@ int xe_vram_memtest(struct xe_device *xe)
 		 * special attention to the l2 flush below. Currently that is
 		 * hard coded to the root tile.
 		 */
-		if (!id && xe_device_has_flat_ccs(xe) &&
+		if (vram == xe->tiles[0].mem.vram && xe_device_has_flat_ccs(xe) &&
 		    GRAPHICS_VERx100(xe) >= 2000) {
 			struct xe_bo *scratch_bo_before;
 			struct xe_bo *scratch_bo_after;
@@ -680,13 +697,13 @@ int xe_vram_memtest(struct xe_device *xe)
 		}
 
 		if (drm_WARN(&xe->drm, overlap,
-			     "Tile %d: VRAM bounds overlap CCS region! VRAM sizing is incorrect.\n",
-			     id)) {
+			     "Tile %d%s: VRAM bounds overlap CCS region! VRAM sizing is incorrect.\n",
+			     tile->id, region)) {
 			err = -EINVAL;
 			goto unpin;
 		}
 
-		drm_info(&xe->drm, "Tile %d: VRAM memtest completed.\n", id);
+		drm_info(&xe->drm, "Tile %d%s: VRAM memtest completed.\n", tile->id, region);
 
 unpin:
 		if (err)
diff --git a/drivers/gpu/drm/xe/xe_vram_types.h b/drivers/gpu/drm/xe/xe_vram_types.h
index 646e3c12ae9f..3a54d6a47e35 100644
--- a/drivers/gpu/drm/xe/xe_vram_types.h
+++ b/drivers/gpu/drm/xe/xe_vram_types.h
@@ -12,6 +12,7 @@
 
 #include "xe_ttm_vram_mgr_types.h"
 
+struct xe_bo;
 struct xe_device;
 struct xe_migrate;
 
@@ -63,6 +64,10 @@ struct xe_vram_region {
 	struct xe_ttm_vram_mgr ttm;
 	/** @placement: TTM placement dedicated for this region */
 	u32 placement;
+#if IS_ENABLED(CONFIG_DRM_XE_DEBUG_MEM)
+	/** @memtest_bo: Temporary BO at the end of the usable region */
+	struct xe_bo *memtest_bo;
+#endif
 #if IS_ENABLED(CONFIG_DRM_XE_PAGEMAP)
 	/** @migrate: Back pointer to migrate */
 	struct xe_migrate *migrate;
-- 
2.43.0

Intel Semiconductor AG
Registered No. 020.30.913.786-7
Registered Office: Kanzleistrasse 18 , 8004 Zurich, Switzerland

