Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022BC606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7K5pKKt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFA1710E103;
	Wed, 23 Dec 2026 11:23:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1B5310F151
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024979; x=1829560979;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ulI+WpQJyTVU1xI3Wi7MUh0XC4339872NssVJjJXg24=;
 b=X7K5pKKt3ZHNIhJ9Bm+j+SLA+yFP1QwEiQgvG8Q+mCXmql5+Y7QtBMkB
 vRA6wInVcmtsi8F4UEroCCQzoXUNRtUi8/8qHjZ+5H0IqaOyz4nAf7LLR
 qCYVQUI7fjVvdAjjyArs0xHALUe5PZX7kXivbodKkyTwYP1mQc2+2VPpl
 RRxeDaIdsYgWEFO73D/hjpYIMvlC6CIfapy5BcydDTadjFKiabJSgYHkz
 oAO/LK2GamxnvDLMfwdkxXkgmu/XnK9Hu6MZ+Hp5/20BB3QxjmyQthzZV
 qe9d3uHym6p8VAKlVseLnd+tPRwzPdzOgJeLFUTpOTXQf6+WsotJybVWw w==;
X-CSE-ConnectionGUID: ndhAtVJKSUKe5e+gT4Bw0w==
X-CSE-MsgGUID: 6NtF/sKUTA2LUJWxGteluA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179151"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179151"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:29 -0800
X-CSE-ConnectionGUID: tKtxRvWZTJu6e/Oexu5CUw==
X-CSE-MsgGUID: o/2tg4YmSA6T51vClUcKQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215246"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:20:04 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 19/19] drm/xe/pf: Include VF-owned bad pages in the retired
 VRAM pages
Date: Wed, 23 Dec 2026 16:49:17 +0530
Message-ID: <20261223111900.1055181-40-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The drm-ras retired pages node and the vram_bad_pages debugfs file only
list the pages offlined or queued by the PF VRAM managers. Bad pages in
VF LMEM are tracked separately by the PF, which never reserves them while
the VF LMEM is provisioned, so they are missing.

Add xe_gt_sriov_pf_bad_pages_walk() to walk the bad pages tracked for
the VFs on a tile, with their device address and the last known
retirement status, and use it on the PF to append these pages to both,
in the same PAGE_SIZE units as the pages offlined by the PF. The records
are protected by the PF master mutex, so the walk is done after the VRAM
manager locks are dropped.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 46 ++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h | 14 +++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          | 54 ++++++++++++++++++-
 3 files changed, 112 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
index 0b734bc932ec..ba9c7f50c5e7 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
@@ -99,6 +99,18 @@ static int pf_lmem_offset(struct xe_bo *bo, u64 addr, u64 *offset)
 	return -ENXIO;
 }
 
+static enum drm_ras_retired_page_status pf_ras_status(u32 status)
+{
+	switch (status) {
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING:
+		return DRM_RAS_RETIRED_PAGE_STATUS_PENDING;
+	case GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED:
+		return DRM_RAS_RETIRED_PAGE_STATUS_FAILED;
+	default:
+		return DRM_RAS_RETIRED_PAGE_STATUS_RETIRED;
+	}
+}
+
 static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
 			   struct xe_gt_sriov_pf_bad_page *new)
 {
@@ -503,6 +515,40 @@ int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
 	return 0;
 }
 
+/**
+ * xe_gt_sriov_pf_bad_pages_walk() - Walk the bad pages tracked in VF LMEM.
+ * @gt: the primary &xe_gt of the tile
+ * @dpa_base: device physical address of the tile's VRAM region
+ * @fn: callback invoked for each page, with its last known retirement status
+ * @arg: argument passed to @fn
+ *
+ * The pages are reported in PAGE_SIZE units, like the pages offlined by the PF.
+ *
+ * This function can only be called on PF, without the VRAM manager lock held.
+ *
+ * Return: 0 on success or the first error returned by @fn.
+ */
+int xe_gt_sriov_pf_bad_pages_walk(struct xe_gt *gt, u64 dpa_base,
+				  xe_gt_sriov_pf_bad_page_fn fn, void *arg)
+{
+	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
+	struct xe_gt_sriov_pf_bad_page *page;
+	int err;
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	for (n = 1; n <= totalvfs; n++) {
+		list_for_each_entry(page, pf_bad_pages_list(gt, n), link) {
+			err = fn(arg, dpa_base + ALIGN_DOWN(page->addr, PAGE_SIZE), PAGE_SIZE,
+				 pf_ras_status(page->status));
+			if (err)
+				return err;
+		}
+	}
+
+	return 0;
+}
+
 static void pf_bad_pages_fini(struct drm_device *drm, void *arg)
 {
 	struct xe_gt *gt = arg;
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
index 26bc97fede8e..31694d6e7754 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
@@ -9,9 +9,15 @@
 #include <linux/errno.h>
 #include <linux/types.h>
 
+#include <uapi/drm/drm_ras.h>
+
 struct xe_bo;
 struct xe_gt;
 
+/* @dpa is the device physical address of the page */
+typedef int (*xe_gt_sriov_pf_bad_page_fn)(void *arg, u64 dpa, u64 size,
+					  enum drm_ras_retired_page_status status);
+
 #ifdef CONFIG_PCI_IOV
 int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
 void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt);
@@ -22,12 +28,20 @@ int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
 				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
 int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
 					  const u32 *msg, u32 msg_len);
+int xe_gt_sriov_pf_bad_pages_walk(struct xe_gt *gt, u64 dpa_base,
+				  xe_gt_sriov_pf_bad_page_fn fn, void *arg);
 #else
 static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
 					       bool permanent)
 {
 	return -ENODEV;
 }
+
+static inline int xe_gt_sriov_pf_bad_pages_walk(struct xe_gt *gt, u64 dpa_base,
+						xe_gt_sriov_pf_bad_page_fn fn, void *arg)
+{
+	return 0;
+}
 #endif
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 1e17cde7c55f..e5b0b7754b93 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -718,6 +718,42 @@ u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
 	return avail;
 }
 
+/* Bad pages in VF LMEM are tracked by the PF, but retired by the VFs. */
+static int xe_ttm_vram_walk_vf_bad_pages(struct xe_device *xe,
+					 xe_gt_sriov_pf_bad_page_fn fn, void *arg)
+{
+	struct xe_tile *tile;
+	u8 id;
+	int ret;
+
+	if (!IS_SRIOV_PF(xe) || !xe_device_has_vram_page_offline(xe))
+		return 0;
+
+	for_each_tile(tile, xe, id) {
+		if (!tile->mem.vram)
+			continue;
+
+		ret = xe_gt_sriov_pf_bad_pages_walk(tile->primary_gt,
+						    tile->mem.vram->dpa_base, fn, arg);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int retired_vf_page_add(void *arg, u64 dpa, u64 size,
+			       enum drm_ras_retired_page_status status)
+{
+	struct drm_ras_retired_page page = {
+		.address = dpa,
+		.size = size,
+		.status = status,
+	};
+
+	return drm_ras_retired_pages_add(arg, &page);
+}
+
 /**
  * xe_ttm_vram_get_retired_pages - Get a snapshot of the retired VRAM pages
  * @xe: xe device instance
@@ -772,7 +808,7 @@ int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_p
 		}
 	}
 
-	return 0;
+	return xe_ttm_vram_walk_vf_bad_pages(xe, retired_vf_page_add, list);
 }
 
 static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo)
@@ -1291,6 +1327,20 @@ int xe_ttm_vram_inject_fault(struct xe_device *xe)
 }
 EXPORT_SYMBOL(xe_ttm_vram_inject_fault);
 
+static int vram_bad_vf_page_show(void *arg, u64 dpa, u64 size,
+				 enum drm_ras_retired_page_status status)
+{
+	static const char status_char[] = {
+		[DRM_RAS_RETIRED_PAGE_STATUS_RETIRED] = 'R',
+		[DRM_RAS_RETIRED_PAGE_STATUS_PENDING] = 'P',
+		[DRM_RAS_RETIRED_PAGE_STATUS_FAILED] = 'F',
+	};
+
+	seq_printf(arg, "0x%016llx : 0x%016llx : %c\n", dpa >> PAGE_SHIFT, size,
+		   status_char[status]);
+	return 0;
+}
+
 static int vram_bad_pages_show(struct seq_file *m, void *unused)
 {
 	struct xe_device *xe = m->private;
@@ -1330,7 +1380,7 @@ static int vram_bad_pages_show(struct seq_file *m, void *unused)
 		mutex_unlock(&mgr->lock);
 	}
 
-	return 0;
+	return xe_ttm_vram_walk_vf_bad_pages(xe, vram_bad_vf_page_show, m);
 }
 DEFINE_SHOW_ATTRIBUTE(vram_bad_pages);
 
-- 
2.52.0

