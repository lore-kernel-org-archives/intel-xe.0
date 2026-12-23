Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD03606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SRF5YNYr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6F5610F047;
	Wed, 23 Dec 2026 09:40:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E57FA10E330;
 Wed, 23 Dec 2026 09:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798018803; x=1829554803;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=7VVqaT+alfRrvCCuBbCDwpFPIUvLe3Vsm7DF0Kjs3YI=;
 b=SRF5YNYrQaHSWSmqc5cOpzwg9oGvdcW9wVf90H6KigqUgEfAUaXL+c+V
 n1ABkdrJ+0HbfOl8FxZUXT3h9ntFRd/7mvManfKLlEzxLVf3heVnUSOGH
 VaB7jxweCm5Q967UQ60VOAaky6klvxXheCsTkQXeUkEgEdXQZUE2gAx+a
 JlSRpCJp4aUIyWbRVNSiEEO8oPwwMbHdB7kQ2C4U993WWnEqED0kvgZrZ
 yweQt1q85x5HZXROzI2OosDNsqRsAY/H0YwNMG6172PKo3yZSgWHrUu+z
 V8WSlxFHWve6vFkGdSCen2nMHTHxCaCD861YZyIBzHyoc98ClnZxvD7ES Q==;
X-CSE-ConnectionGUID: BdUdiwJkR/KN2XDJRP27dQ==
X-CSE-MsgGUID: Nc1xKUU8RoqLcUgsZ0uj3g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="240277"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="240277"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:40:03 -0800
X-CSE-ConnectionGUID: ahjUEFy8SvOIK1IRfGv7PQ==
X-CSE-MsgGUID: d0LkMCOYQzSjPGnnB7oolw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16101118"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 01:39:59 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: imre.deak@intel.com, ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>,
 Maarten Lankhorst <dev@lankhorst.se>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH 3/4] drm/xe: Let callers pick the GGTT address of a fixed BO
Date: Wed, 23 Dec 2026 15:09:46 +0530
Message-Id: <20261223093947.2381297-4-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223093947.2381297-1-suraj.kandpal@intel.com>
References: <20261223093947.2381297-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A BO created at a fixed VRAM or stolen offset always gets bound in the
GGTT somewhere above offset + size. The initial FB relies on that to
stay clear of the GGTT range the firmware scans out from, which only
works when the firmware mapped the FB 1:1.

Add xe_bo_create_pin_map_at_ggtt_novm(), which also takes the GGTT
address. The BO is bound there if that range is free, and otherwise
below or above it, but never overlapping it.

Cc: Maarten Lankhorst <dev@lankhorst.se>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 71 ++++++++++++++++++++++++++++++++------
 drivers/gpu/drm/xe/xe_bo.h |  5 +++
 2 files changed, 66 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 6bcae7a3f400..2146ade68587 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2777,10 +2777,25 @@ static int __xe_bo_fixed_placement(struct xe_device *xe,
 	return 0;
 }
 
+static int xe_bo_ggtt_insert_at(struct xe_ggtt *ggtt, struct xe_bo *bo,
+				u64 ggtt_offset, struct drm_exec *exec)
+{
+	u64 ggtt_end = ggtt_offset + xe_bo_size(bo);
+	int err;
+
+	err = xe_ggtt_insert_bo_at(ggtt, bo, ggtt_offset, ggtt_end, exec);
+	if (err == -ENOSPC)
+		err = xe_ggtt_insert_bo_at(ggtt, bo, 0, ggtt_offset, exec);
+	if (err == -ENOSPC)
+		err = xe_ggtt_insert_bo_at(ggtt, bo, ggtt_end, U64_MAX, exec);
+
+	return err;
+}
+
 static struct xe_bo *
 __xe_bo_create_locked(struct xe_device *xe,
 		      struct xe_tile *tile, struct xe_vm *vm,
-		      size_t size, u64 start, u64 end,
+		      size_t size, u64 start, u64 end, u64 ggtt_offset,
 		      u16 cpu_caching, enum ttm_bo_type type, u32 flags,
 		      u64 alignment, struct drm_exec *exec)
 {
@@ -2839,7 +2854,10 @@ __xe_bo_create_locked(struct xe_device *xe,
 			if (t != tile && !(bo->flags & XE_BO_FLAG_GGTTx(t)))
 				continue;
 
-			if (flags & XE_BO_FLAG_FIXED_PLACEMENT) {
+			if (ggtt_offset != ~0ull) {
+				err = xe_bo_ggtt_insert_at(t->mem.ggtt, bo,
+							   ggtt_offset, exec);
+			} else if (flags & XE_BO_FLAG_FIXED_PLACEMENT) {
 				err = xe_ggtt_insert_bo_at(t->mem.ggtt, bo,
 							   start + xe_bo_size(bo), U64_MAX,
 							   exec);
@@ -2881,7 +2899,7 @@ struct xe_bo *xe_bo_create_locked(struct xe_device *xe, struct xe_tile *tile,
 				  enum ttm_bo_type type, u32 flags,
 				  struct drm_exec *exec)
 {
-	return __xe_bo_create_locked(xe, tile, vm, size, 0, ~0ULL, 0, type,
+	return __xe_bo_create_locked(xe, tile, vm, size, 0, ~0ULL, ~0ULL, 0, type,
 				     flags, 0, exec);
 }
 
@@ -2897,7 +2915,7 @@ static struct xe_bo *xe_bo_create_novm(struct xe_device *xe, struct xe_tile *til
 
 	xe_validation_guard(&ctx, &xe->val, &exec, (struct xe_val_flags) {.interruptible = intr},
 			    ret) {
-		bo = __xe_bo_create_locked(xe, tile, NULL, size, 0, ~0ULL,
+		bo = __xe_bo_create_locked(xe, tile, NULL, size, 0, ~0ULL, ~0ULL,
 					   cpu_caching, type, flags, alignment, &exec);
 		drm_exec_retry_on_contention(&exec);
 		if (IS_ERR(bo)) {
@@ -3082,7 +3100,7 @@ struct xe_bo *xe_bo_create_user(struct xe_device *xe,
 
 	if (vm || exec) {
 		xe_assert(xe, exec);
-		bo = __xe_bo_create_locked(xe, NULL, vm, size, 0, ~0ULL,
+		bo = __xe_bo_create_locked(xe, NULL, vm, size, 0, ~0ULL, ~0ULL,
 					   cpu_caching, ttm_bo_type_device,
 					   flags, 0, exec);
 		if (!IS_ERR(bo))
@@ -3122,7 +3140,7 @@ struct xe_bo *xe_bo_create_pin_range_novm(struct xe_device *xe, struct xe_tile *
 	int err = 0;
 
 	xe_validation_guard(&ctx, &xe->val, &exec, (struct xe_val_flags) {}, err) {
-		bo = __xe_bo_create_locked(xe, tile, NULL, size, start, end,
+		bo = __xe_bo_create_locked(xe, tile, NULL, size, start, end, ~0ULL,
 					   0, type, flags, 0, &exec);
 		if (IS_ERR(bo)) {
 			drm_exec_retry_on_contention(&exec);
@@ -3148,6 +3166,7 @@ static struct xe_bo *xe_bo_create_pin_map_at_aligned(struct xe_device *xe,
 						     struct xe_tile *tile,
 						     struct xe_vm *vm,
 						     size_t size, u64 offset,
+						     u64 ggtt_offset,
 						     enum ttm_bo_type type, u32 flags,
 						     u64 alignment, struct drm_exec *exec)
 {
@@ -3160,7 +3179,7 @@ static struct xe_bo *xe_bo_create_pin_map_at_aligned(struct xe_device *xe,
 	    xe_ttm_stolen_cpu_access_needs_ggtt(xe))
 		flags |= XE_BO_FLAG_GGTT;
 
-	bo = __xe_bo_create_locked(xe, tile, vm, size, start, end, 0, type,
+	bo = __xe_bo_create_locked(xe, tile, vm, size, start, end, ggtt_offset, 0, type,
 				   flags | XE_BO_FLAG_NEEDS_CPU_ACCESS | XE_BO_FLAG_PINNED,
 				   alignment, exec);
 	if (IS_ERR(bo))
@@ -3209,6 +3228,37 @@ struct xe_bo *
 xe_bo_create_pin_map_at_novm(struct xe_device *xe, struct xe_tile *tile,
 			     size_t size, u64 offset, enum ttm_bo_type type, u32 flags,
 			     u64 alignment, bool intr)
+{
+	return xe_bo_create_pin_map_at_ggtt_novm(xe, tile, size, offset, ~0ull,
+						 type, flags, alignment, intr);
+}
+
+/**
+ * xe_bo_create_pin_map_at_ggtt_novm() - Create pinned and mapped bo at optional
+ * VRAM offset and GGTT address
+ * @xe: The xe device.
+ * @tile: The tile to select for migration of this bo, and the tile used for
+ * GGTT binding if any. Only to be non-NULL for ttm_bo_type_kernel bos.
+ * @size: The storage size to use for the bo.
+ * @offset: Optional VRAM offset or %~0ull for don't care.
+ * @ggtt_offset: Optional GGTT address or %~0ull for don't care.
+ * @type: The TTM buffer object type.
+ * @flags: XE_BO_FLAG_ flags.
+ * @alignment: GGTT alignment.
+ * @intr: Whether to execute any waits for backing store interruptible.
+ *
+ * Like xe_bo_create_pin_map_at_novm(), but if @flags includes
+ * %XE_BO_FLAG_GGTT and @ggtt_offset is given, bind the bo at @ggtt_offset in
+ * the GGTT if that range is free, and elsewhere without overlapping that range
+ * otherwise.
+ *
+ * Return: The buffer object on success. Negative error pointer on failure.
+ */
+struct xe_bo *
+xe_bo_create_pin_map_at_ggtt_novm(struct xe_device *xe, struct xe_tile *tile,
+				  size_t size, u64 offset, u64 ggtt_offset,
+				  enum ttm_bo_type type, u32 flags,
+				  u64 alignment, bool intr)
 {
 	struct xe_validation_ctx ctx;
 	struct drm_exec exec;
@@ -3218,7 +3268,8 @@ xe_bo_create_pin_map_at_novm(struct xe_device *xe, struct xe_tile *tile,
 	xe_validation_guard(&ctx, &xe->val, &exec, (struct xe_val_flags) {.interruptible = intr},
 			    ret) {
 		bo = xe_bo_create_pin_map_at_aligned(xe, tile, NULL, size, offset,
-						     type, flags, alignment, &exec);
+						     ggtt_offset, type, flags,
+						     alignment, &exec);
 		if (IS_ERR(bo)) {
 			drm_exec_retry_on_contention(&exec);
 			ret = PTR_ERR(bo);
@@ -3254,8 +3305,8 @@ struct xe_bo *xe_bo_create_pin_map(struct xe_device *xe, struct xe_tile *tile,
 				   enum ttm_bo_type type, u32 flags,
 				   struct drm_exec *exec)
 {
-	return xe_bo_create_pin_map_at_aligned(xe, tile, vm, size, ~0ull, type, flags,
-					       0, exec);
+	return xe_bo_create_pin_map_at_aligned(xe, tile, vm, size, ~0ull, ~0ull, type,
+					       flags, 0, exec);
 }
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
index 05144fa9d8b3..c53e4923b07f 100644
--- a/drivers/gpu/drm/xe/xe_bo.h
+++ b/drivers/gpu/drm/xe/xe_bo.h
@@ -144,6 +144,11 @@ struct xe_bo *
 xe_bo_create_pin_map_at_novm(struct xe_device *xe, struct xe_tile *tile,
 			     size_t size, u64 offset, enum ttm_bo_type type,
 			     u32 flags, u64 alignment, bool intr);
+struct xe_bo *
+xe_bo_create_pin_map_at_ggtt_novm(struct xe_device *xe, struct xe_tile *tile,
+				  size_t size, u64 offset, u64 ggtt_offset,
+				  enum ttm_bo_type type, u32 flags,
+				  u64 alignment, bool intr);
 struct xe_bo *xe_managed_bo_create_pin_map(struct xe_device *xe, struct xe_tile *tile,
 					   size_t size, u32 flags);
 void xe_managed_bo_unpin_map_no_vm(struct xe_bo *bo);
-- 
2.34.1

