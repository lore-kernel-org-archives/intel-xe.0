Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BF6606A683
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ns4z82V9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DD5110F147;
	Wed, 23 Dec 2026 11:22:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 768AA10F151
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024958; x=1829560958;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=vs7n0Fb2YoldsrbcBPIY7SZPqrOCEM13A7ALXNfl84s=;
 b=Ns4z82V90tBWIV/tZQ40qri3rB28m2ZLQm4eI/Vl8yRmsqCOEKOlvXBf
 ub8hkOvKzLlXArIKlPMgJ4fu2f9H8RdiqPTrMnM+Fb5CEirjaqUlOn4PB
 zUskUe4+DLVirVm1Y3Gqqidlhz236lxAHb7wg+CFvfh6r0WubHl/4fC/I
 OVOy0NNKszWAt/g36AkHB1W4M/9N5cTbL23Pec2whcj8o4BuFIbWAr8SC
 WDs2ar1nYLKDeK+/BPqzU+fCBkjd9ouWtcuLjWIgubKCVjmDAQ8Az5dto
 HDSPX3aNho5OXm+tH8mcH1SqGVLBIXzNc8obRXDdPQw1B3pQ1aRzN+o8/ A==;
X-CSE-ConnectionGUID: KDjNxR94QKitcYlBhPBMFg==
X-CSE-MsgGUID: zAG3FN3VRsmQdnR5GJ917A==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179129"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179129"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:27 -0800
X-CSE-ConnectionGUID: q5ObGR0MSQa+ZSj27zGUag==
X-CSE-MsgGUID: H4q2bJ6rROWLffatXjYF+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215194"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:27 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 01/19] [DO_NOT_MERGE] drm/xe: Update reset logs in VRAM
 page offlining
Date: Wed, 23 Dec 2026 16:48:59 +0530
Message-ID: <20261223111900.1055181-22-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Laguna <lukasz.laguna@intel.com>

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
2.52.0

