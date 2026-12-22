Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EA0606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HrrCLOJm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01E9F10F009;
	Tue, 22 Dec 2026 17:59:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 313CE10F009
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962383; x=1829498383;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/xVgIL4YrvSGH0XyZk6af826W4c14Vx1jqacSKzn+kU=;
 b=HrrCLOJmJpAp16NyzypRscBWZDX09tRHrZsjwOdQjkmwHl2KG9aLzzJ8
 bhtQhKjLOOc89nvMuyDvCLjh1HfecwgiB3xnOq3YuzRN1qXY1GEq/SezF
 hoW7XLn6bF+fu7Zmx2pGtD+95qCMY1ofGb+FE1x3NbLgXggd+DGragv9B
 VH08npy7hca71B7W76BryPsHVn0mMnuJ8ZRkEM6/YcRGOY3/O0A+r+uwO
 PQEMVOD60CArjRkzJ/fmxi6r1Igbc+UYSNl0FzGuT5RrHKJgM859/9EBa
 8buJ/Hulz8iNDXD2ezLb4nYK77Gt17pRiFc+WFFyVZbUPWX0ilVbfZ49Z w==;
X-CSE-ConnectionGUID: AFjyVxYxR8Og20YfXrdwDA==
X-CSE-MsgGUID: 7eH6qogrTC2DKX9hQtClSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6965760"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6965760"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:42 -0800
X-CSE-ConnectionGUID: PAsAoZh3T8+noxhAbSlGvQ==
X-CSE-MsgGUID: 8csc/7eISHOjCV1JaODoig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19267172"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:41 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 01/13] drm/xe: Update reset logs in VRAM page offlining
Date: Tue, 22 Dec 2026 18:59:18 +0100
Message-ID: <20261222175933.888879-2-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175933.888879-1-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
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

The VRAM page offlining helpers return -EIO when a page can't be
offlined without a reset and log that SBR is requested. In preparation
for VF support, where these helpers will also be used and the required
reset is an FLR, leave the choice of reset to the caller: remove
"requesting SBR" from these logs and demote them to debug, as callers
already log -EIO. Keep only the reason, so it is still possible to tell
which case was hit.

While at it, use the 0x prefix consistently for the addresses in
xe_ttm_vram_handle_addr_fault().

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
v3: Use 0x prefix consistently for addresses (Piotr)
    Reword the GSM log to "CCS/GSM/DSM region" (Piotr)
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 29 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index fb552c60be9b..0b442aaa6d04 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -818,8 +818,8 @@ static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo)
 	 * The caller's user+pinned check was lockless (mgr->lock only), so an
 	 * external pin can race in before we get here. Re-validate now that
 	 * we hold the reservation lock and reject the purge instead of
-	 * unpinning a BO userspace still expects to be resident. Request SBR
-	 * the same way the caller's own critical-BO check does.
+	 * unpinning a BO userspace still expects to be resident. Fail with
+	 * -EIO the same way the caller's own critical-BO check does.
 	 */
 	if (xe_bo_is_user(bo) && xe_bo_is_pinned(bo)) {
 		xe_bo_unlock(bo);
@@ -958,9 +958,9 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 				    (xe_bo_is_user(pbo) && xe_bo_is_pinned(pbo)))) {
 				kfree(nentry);
 				pbo_to_put = pbo;
-				drm_err(&xe->drm,
-					"%s: addr: 0x%llx is critical kernel bo, requesting SBR\n",
-					__func__, addr);
+				drm_dbg(&xe->drm,
+					"Page at addr:0x%llx belongs to a critical BO\n",
+					addr);
 				break;
 			}
 			/* Queue free(to-be-purged) pages */
@@ -996,7 +996,7 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 	/* Deferred put outside lock to avoid recursive deadlock */
 	if (pbo_to_put) {
 		xe_bo_put(pbo_to_put);
-		/* Hint System controller driver for reset with -EIO  */
+		/* -EIO tells the caller that the device needs a reset */
 		return -EIO;
 	}
 
@@ -1013,9 +1013,9 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 		xe_bo_put(pbo);
 		if (ret == -EIO) {
 			/* Raced into an external pin after the lockless check above */
-			drm_err(&xe->drm,
-				"%s: addr: 0x%llx became externally pinned, requesting SBR\n",
-				__func__, addr);
+			drm_dbg(&xe->drm,
+				"Page at addr:0x%llx became externally pinned\n",
+				addr);
 			return ret;
 		}
 		if (ret)
@@ -1047,7 +1047,7 @@ static struct xe_vram_region *xe_ttm_vram_addr_to_region(struct xe_device *xe, u
 
 	/*
 	 * Return an explicit error pointer so the caller knows the addr
-	 * is invalid and should be ignored, NOT SBR.
+	 * is invalid and should be ignored, NOT reset.
 	 */
 	return ERR_PTR(-EOPNOTSUPP);
 }
@@ -1081,7 +1081,7 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
 
 	/* Assert that the address is PAGE_SIZE aligned */
 	if (WARN_ON_ONCE(!IS_ALIGNED(addr, PAGE_SIZE))) {
-		drm_err(&xe->drm, "Address %llx is not %lu aligned!\n", addr, PAGE_SIZE);
+		drm_err(&xe->drm, "Address 0x%llx is not %lu aligned!\n", addr, PAGE_SIZE);
 		return -EINVAL;
 	}
 
@@ -1091,13 +1091,12 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
 		 * The addr is outside VRAM and GSM.
 		 * Log a debug message if needed, and safely exit/ignore.
 		 */
-		drm_dbg(&xe->drm, "Address %llx is out of bounds, ignoring fault.\n", addr);
+		drm_dbg(&xe->drm, "Address 0x%llx is out of bounds, ignoring fault\n", addr);
 		return PTR_ERR(vr);
 	}
 	if (!vr) {
-		drm_err(&xe->drm, "%s:%d GSM addr:%llx error requesting SBR\n",
-			__func__, __LINE__, addr);
-		/* Hint System controller driver for reset with -EIO  */
+		drm_dbg(&xe->drm, "Address 0x%llx is in CCS/GSM/DSM region\n", addr);
+		/* -EIO tells the caller that the device needs a reset */
 		return -EIO;
 	}
 	vram_mgr = &vr->ttm;
-- 
2.43.0

