Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58000606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EtB3Y601
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20B0D10E77E;
	Mon, 21 Dec 2026 10:00:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24C4910F4C5
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797847236; x=1829383236;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3vYJVgWc1utmdFjX0jE5vII+J2hit9iX6MG5MqNB1iY=;
 b=EtB3Y601p2JngqE79wUIn42e0RlcmVoSUoL1N4kYJJ01XYQRfhiWm4IT
 xcruzegy/eSADLumYOdySMnmfJ+SM94CLBZij03j29v9UnMvUyNv34hOo
 fkbcE0d1c88sNIyQUwa58q0XUhhHuDrxqEDdrTP2U8qBTUpJmKi7rfZXh
 3bBPBce8/FLBLlX3m7OtRGLGA6MeOqrIqwEZzsGEwT1t8ksa9c4sXgqPB
 QnEZYwtEbynvA9zms2ToMEWHftIxGfCNlPegSRPe9pgIMiG6kEApmohi1
 BILqLhYeAm5CvQDl0pfW9z+fhWOn/E5Z0E8yTIFZZcOWB8fc8g/QcLLPW w==;
X-CSE-ConnectionGUID: fHK7lUh8S9WuQTD8k9Wc8w==
X-CSE-MsgGUID: 6mctfOF/ShWdRpNgq3M+5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6932311"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6932311"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:35 -0800
X-CSE-ConnectionGUID: mh1tAFFYTaGv9zo6nc8eiQ==
X-CSE-MsgGUID: Ce3DdTW0S0S5FRiKdTb37g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18595098"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:34 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH 6/6] drm/xe/pf: Include VF-owned bad pages in the retired VRAM
 pages
Date: Mon, 21 Dec 2026 15:30:11 +0530
Message-ID: <20261221100005.980988-14-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261221100005.980988-8-tejas.upadhyay@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The drm-ras retired pages node and the vram_bad_pages debugfs file only
list the pages offlined or queued by the PF VRAM managers. Bad pages in
VF LMEM are tracked separately by the PF, which never reserves them, so
they are missing.

Add xe_gt_sriov_pf_bad_pages_walk() to walk the bad pages tracked for
the VFs on a tile, with their device address and the status last
reported by the owning VF, and use it on the PF to append these pages to
both. The device address is computed from the VF PFN through the VF
LMEM object, which is only valid under the PF master mutex, so the walk
is done after the VRAM manager locks are dropped.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 66 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h | 14 ++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 18 +++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  1 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          | 54 ++++++++++++++-
 5 files changed, 151 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
index e5f4341f365b..91437908b811 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
@@ -97,6 +97,32 @@ static int pf_lmem_offset(struct xe_bo *bo, u64 addr, u64 *offset)
 	return -ENXIO;
 }
 
+/* Inverse of pf_lmem_offset(). */
+static int pf_lmem_addr(struct xe_bo *bo, u64 offset, u64 *addr)
+{
+	struct xe_res_cursor cur;
+
+	if (offset >= xe_bo_size(bo))
+		return -ENXIO;
+
+	xe_res_first(bo->ttm.resource, offset, XE_PAGE_SIZE, &cur);
+	*addr = xe_res_dma(&cur);
+
+	return 0;
+}
+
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
@@ -490,6 +516,46 @@ int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
 	return 0;
 }
 
+/**
+ * xe_gt_sriov_pf_bad_pages_walk() - Walk the bad pages tracked in VF LMEM.
+ * @gt: the primary &xe_gt of the tile
+ * @dpa_base: device physical address of the tile's VRAM region
+ * @fn: callback invoked for each page, with the status last reported by the VF
+ * @arg: argument passed to @fn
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
+	struct xe_bo *bo;
+	u64 addr;
+	int err;
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	for (n = 1; n <= totalvfs; n++) {
+		bo = xe_gt_sriov_pf_config_get_lmem_obj_locked(gt, n);
+		if (!bo)
+			continue;
+
+		list_for_each_entry(page, pf_bad_pages_list(gt, n), link) {
+			if (pf_lmem_addr(bo, (u64)page->vf_pfn << XE_PTE_SHIFT, &addr))
+				continue;
+
+			err = fn(arg, dpa_base + addr, XE_PAGE_SIZE, pf_ras_status(page->status));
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
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 0b3c536a7375..2a6b7829bf96 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -1956,6 +1956,24 @@ struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int
 	return xe_bo_get(pf_get_vf_config_lmem_obj(gt, vfid));
 }
 
+/**
+ * xe_gt_sriov_pf_config_get_lmem_obj_locked() - Get the struct &xe_bo backing VF LMEM.
+ * @gt: the &xe_gt
+ * @vfid: the VF identifier (can't be 0)
+ *
+ * This function can only be called on PF with the master mutex held. The
+ * returned object stays valid only while the mutex is held.
+ *
+ * Return: pointer to struct &xe_bo backing VF LMEM (if any).
+ */
+struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj_locked(struct xe_gt *gt, unsigned int vfid)
+{
+	xe_gt_assert(gt, vfid);
+	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
+
+	return pf_get_vf_config_lmem_obj(gt, vfid);
+}
+
 /**
  * xe_gt_sriov_pf_config_find_lmem_owner() - Find the VF whose LMEM is backed by a BO.
  * @gt: the primary &xe_gt of the tile
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
index 4f090ac11afc..8833311b3021 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
@@ -50,6 +50,7 @@ int xe_gt_sriov_pf_config_set_lmem_locked(struct xe_gt *gt, unsigned int vfid, u
 int xe_gt_sriov_pf_config_bulk_set_lmem_locked(struct xe_gt *gt, unsigned int vfid,
 					       unsigned int num_vfs, u64 size);
 struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int vfid);
+struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj_locked(struct xe_gt *gt, unsigned int vfid);
 unsigned int xe_gt_sriov_pf_config_find_lmem_owner(struct xe_gt *gt, struct xe_bo *bo);
 int xe_gt_sriov_pf_config_query_lmem_bad_pages(struct xe_gt *gt, unsigned int vfid,
 					       u32 start, u32 limit, u32 *pfns, u32 *remaining);
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 3a485de8f60d..6d1379adaf88 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -712,6 +712,42 @@ u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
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
+	if (!IS_SRIOV_PF(xe))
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
@@ -766,7 +802,7 @@ int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_p
 		}
 	}
 
-	return 0;
+	return xe_ttm_vram_walk_vf_bad_pages(xe, retired_vf_page_add, list);
 }
 
 static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo)
@@ -1257,6 +1293,20 @@ int xe_ttm_vram_inject_fault(struct xe_device *xe)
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
@@ -1296,7 +1346,7 @@ static int vram_bad_pages_show(struct seq_file *m, void *unused)
 		mutex_unlock(&mgr->lock);
 	}
 
-	return 0;
+	return xe_ttm_vram_walk_vf_bad_pages(xe, vram_bad_vf_page_show, m);
 }
 DEFINE_SHOW_ATTRIBUTE(vram_bad_pages);
 
-- 
2.52.0

