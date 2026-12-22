Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14758606A337
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n3s6LUhp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D356F10FBC0;
	Tue, 22 Dec 2026 18:01:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 586DF10FBB1
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962466; x=1829498466;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=fAfiaMHlRrhiRebxCfEVstxP2wqBX4pDdOY4ycBk8mo=;
 b=n3s6LUhpiDfR7bQxkt9D04lln6MkMqfobKTEtxkY2uP9YQ4qAWtphuf1
 0oPZm+JiHSaNvinL64N7zUG6s5q3SksdO47w7trTM5vWO0X1qQP5gSvwN
 0O80LZo2CPnAR9JsJTatLMLoJtASL3BfFkQJIijOzSHg300KjAKRfshwx
 tCcl4vSVllR92WRk2cw1XQgc0ZnW96YLnRg2Ivf6DpQFqOGR+ohfdTf7O
 sOmuJu8QkNCHqoWEewt23hJD8OaDXQNJX5k8bvx83hlNoTwgQ9QHyJd8J
 2H3Lgf35BkOEX36fktRiaSlUxgRZamXtotm7XdJRPnSIGzUebJLUUwgMU A==;
X-CSE-ConnectionGUID: PsMxsJibTJ21eWf0fjAKgw==
X-CSE-MsgGUID: kX/jwpVXQk6sTG5mYutjAg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6965893"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6965893"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:01:06 -0800
X-CSE-ConnectionGUID: KsbLRPc9QquIGe05ZPSzBg==
X-CSE-MsgGUID: cKgSbbb6TWKj6E3nkpplOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="20763047"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:01:04 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 08/13] drm/xe: Add helper to restore an offlined VRAM page
Date: Tue, 22 Dec 2026 18:59:25 +0100
Message-ID: <20261222175933.888879-9-lukasz.laguna@intel.com>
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

An offlined VRAM page is released back to the allocator by the decay
worker, once its soft-offline interval expires.

On a VF, the decay of bad pages is driven by the PF, which tells the VF
when a page shall be restored. Add a helper that releases the offlined
page at a given address, or cancels its reservation if it's still
pending. The page is restored even if it was permanently offlined, as
the caller decides whether the page is eligible for restore.

While at it, extract the release of offlined and queued pages to
separate functions, so it can be reused by the decay worker, the
teardown and the new helper.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 96 +++++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  1 +
 2 files changed, 80 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 59f9d771e50c..6acd5c5cf13b 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -219,6 +219,29 @@ static void xe_ttm_vram_buddy_free(struct xe_ttm_vram_mgr *mgr,
 	mgr->visible_avail += used_visible;
 }
 
+static void xe_ttm_vram_release_offlined_page(struct xe_ttm_vram_mgr *mgr,
+					      struct xe_ttm_vram_offline_resource *pos)
+{
+	lockdep_assert_held(&mgr->lock);
+
+	list_del(&pos->offlined_link);
+	xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
+	--mgr->n_offlined_pages;
+	kfree(pos);
+}
+
+static void xe_ttm_vram_release_queued_page(struct xe_ttm_vram_mgr *mgr,
+					    struct xe_ttm_vram_offline_resource *pos)
+{
+	lockdep_assert_held(&mgr->lock);
+
+	list_del(&pos->queued_link);
+	/* queued entries have no buddy reservation yet */
+	xe_ttm_vram_buddy_free(mgr, &pos->blocks, 0);
+	--mgr->n_queued_pages;
+	kfree(pos);
+}
+
 /*
  * Retry pending page-offline reservations.
  *
@@ -399,13 +422,10 @@ static void xe_ttm_vram_decay_gc_worker(struct work_struct *work)
 			continue;
 		}
 
-		list_del(&pos->offlined_link);
-		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
-		--mgr->n_offlined_pages;
 		drm_info(&xe->drm,
 			 "decay: reinstated soft-offlined page 0x%llx\n",
 			 pos->addr);
-		kfree(pos);
+		xe_ttm_vram_release_offlined_page(mgr, pos);
 	}
 
 	/* Nothing left to track; re-armed on demand when a new SOFT entry appears */
@@ -455,19 +475,10 @@ static void xe_ttm_vram_free_bad_pages(struct xe_ttm_vram_mgr *mgr)
 {
 	struct xe_ttm_vram_offline_resource *pos, *n;
 
-	list_for_each_entry_safe(pos, n, &mgr->offlined_pages, offlined_link) {
-		list_del(&pos->offlined_link);
-		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
-		--mgr->n_offlined_pages;
-		kfree(pos);
-	}
-	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link) {
-		list_del(&pos->queued_link);
-		/* queued entries have no buddy reservation yet */
-		xe_ttm_vram_buddy_free(mgr, &pos->blocks, 0);
-		--mgr->n_queued_pages;
-		kfree(pos);
-	}
+	list_for_each_entry_safe(pos, n, &mgr->offlined_pages, offlined_link)
+		xe_ttm_vram_release_offlined_page(mgr, pos);
+	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link)
+		xe_ttm_vram_release_queued_page(mgr, pos);
 }
 
 static void xe_ttm_vram_mgr_fini(struct drm_device *dev, void *arg)
@@ -1121,6 +1132,57 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
 }
 EXPORT_SYMBOL(xe_ttm_vram_handle_addr_fault);
 
+/**
+ * xe_ttm_vram_restore_page - Return an offlined VRAM page to the allocator
+ * @xe: pointer to parent device
+ * @addr: physical address of the page
+ *
+ * Release the page at @addr, previously offlined with
+ * xe_ttm_vram_handle_addr_fault(), so it can be allocated again. If the
+ * page reservation is still pending, it is cancelled. The page is
+ * restored even if it was permanently offlined; the caller is responsible
+ * for deciding whether the page is eligible for restore.
+ *
+ * Return: 0 on success, also if the page was not offlined, negative error
+ * code otherwise.
+ */
+int xe_ttm_vram_restore_page(struct xe_device *xe, u64 addr)
+{
+	struct xe_ttm_vram_offline_resource *pos;
+	struct xe_ttm_vram_mgr *vram_mgr;
+	struct xe_vram_region *vr;
+
+	if (WARN_ON_ONCE(!IS_ALIGNED(addr, PAGE_SIZE)))
+		return -EINVAL;
+
+	vr = xe_ttm_vram_addr_to_region(xe, addr);
+	if (IS_ERR_OR_NULL(vr))
+		return -ENXIO;
+
+	vram_mgr = &vr->ttm;
+	addr -= vr->dpa_base;
+
+	guard(mutex)(&vram_mgr->lock);
+
+	list_for_each_entry(pos, &vram_mgr->offlined_pages, offlined_link) {
+		if (pos->addr == addr) {
+			xe_ttm_vram_release_offlined_page(vram_mgr, pos);
+			drm_dbg(&xe->drm, "Page at addr:0x%llx restored\n", addr);
+			return 0;
+		}
+	}
+
+	list_for_each_entry(pos, &vram_mgr->queued_pages, queued_link) {
+		if (pos->addr == addr) {
+			xe_ttm_vram_release_queued_page(vram_mgr, pos);
+			drm_dbg(&xe->drm, "Page at addr:0x%llx pending offline cancelled\n", addr);
+			return 0;
+		}
+	}
+
+	return 0;
+}
+
 /**
  * xe_ttm_vram_inject_fault - Inject a VRAM page fault for testing
  * @xe: xe device instance
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index 0e3081df0e7e..f78261c07d64 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -33,6 +33,7 @@ u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man);
 void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
 			  u64 *used, u64 *used_visible);
 int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent);
+int xe_ttm_vram_restore_page(struct xe_device *xe, u64 addr);
 int xe_ttm_vram_inject_fault(struct xe_device *xe);
 int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
 
-- 
2.43.0

