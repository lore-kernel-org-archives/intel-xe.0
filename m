Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C14A606A31F
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fqj8PPdI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6323E10E242;
	Sun,  6 Dec 2026 10:27:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2883510E242
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796552826; x=1828088826;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Aj9sO97VZTjsiEKpxSU5tBf9E1XuD4Pxxdky4Mw9ODE=;
 b=Fqj8PPdInm8esPy6kK3VMQnMU4Bk7qCBDEeTK0vyqGr1b8wzspEyCgiL
 y9mkNMvuc0hkETGdn8+9TcZuNdYr5SpVIprWE14I4iW9RZm/7Mr/7L4HU
 3Un/20sua6V62kNm0fkBVMPHeu2ZsfgCBEgPSY3Xw4m9+Q8F/oTzF82sx
 kkurrSvkkYcjDeycDztlh4VPsA902VwgmbqhhLk41ajyPFrhBUPgF99FZ
 7TOaSdB/ObKeND5VwSn290EKdla5DCjeOwYoc7Tkfn+n9FaMQ34F27cHc
 vHvjz68NXopzZ3A4u4NaEgkIflZs4qO6Z+dq4DAeODYFu1OLU3quIloXf A==;
X-CSE-ConnectionGUID: ZUUw6tbjTMCcg/Suzxxwrw==
X-CSE-MsgGUID: Cy17mumwQvKVztqiezpIWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5483117"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5483117"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:05 -0800
X-CSE-ConnectionGUID: K/GuGQdOTC6MAnrYteflSA==
X-CSE-MsgGUID: fXXi4px8TFOw0hv/j0rjUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14665635"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:04 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 lukasz.laguna@intel.com, Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [RFC 4/6] drm/xe/pf: Track bad pages in VF LMEM
Date: Sun,  6 Dec 2026 15:56:50 +0530
Message-ID: <20261206102648.274371-12-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261206102648.274371-8-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a bad VRAM page belongs to the LMEM object provisioned to a VF, the
PF must not purge that object nor reserve the page in its own VRAM
manager: the range is no longer PF-managed memory and the VF is the one
that has to retire the page in its own VRAM manager.

Detect such pages in the reservation path and, instead of purging, keep
a per-tile record of {VF, VF-relative PFN} for them. The VF PFN is the
0-based page offset within the VF's LMEM on that tile, which is what the
VF needs to compute its own address of the page.

A repeated report of an already recorded page is reported back as
-EEXIST, so the existing RAS flow promotes it to a permanent offline in
firmware, like for PF-owned pages.

Expose the recorded pages through xe_gt_sriov_pf_config_query_lmem_bad_pages()
so they can be returned to the VF on VF2PF_QUERY_BAD_PAGES.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/Makefile                   |   1 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   5 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 215 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |  36 +++
 .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |  44 ++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |  23 ++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |   2 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   3 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |  15 ++
 9 files changed, 344 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h

diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index acd32476356c..acd90d5d4016 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -184,6 +184,7 @@ xe-y += \
 
 xe-$(CONFIG_PCI_IOV) += \
 	xe_gt_sriov_pf.o \
+	xe_gt_sriov_pf_bad_pages.o \
 	xe_gt_sriov_pf_config.o \
 	xe_gt_sriov_pf_control.o \
 	xe_gt_sriov_pf_migration.o \
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
index 7868056841b3..4652cb51d8df 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
@@ -10,6 +10,7 @@
 
 #include "xe_gt.h"
 #include "xe_gt_sriov_pf.h"
+#include "xe_gt_sriov_pf_bad_pages.h"
 #include "xe_gt_sriov_pf_config.h"
 #include "xe_gt_sriov_pf_control.h"
 #include "xe_gt_sriov_pf_helpers.h"
@@ -88,6 +89,10 @@ int xe_gt_sriov_pf_init_early(struct xe_gt *gt)
 	if (err)
 		return err;
 
+	err = xe_gt_sriov_pf_bad_pages_init(gt);
+	if (err)
+		return err;
+
 	pf_init_workers(gt);
 
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
new file mode 100644
index 000000000000..df915fbb6d83
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
@@ -0,0 +1,215 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <linux/bitfield.h>
+#include <linux/slab.h>
+
+#include <drm/drm_managed.h>
+
+#include "abi/guc_relay_actions_abi.h"
+
+#include "xe_bo.h"
+#include "xe_device.h"
+#include "xe_gt_sriov_pf_bad_pages.h"
+#include "xe_gt_sriov_printk.h"
+#include "xe_res_cursor.h"
+#include "xe_sriov_pf_helpers.h"
+
+/* Lockless: @bo is a referenced BO, only its identity is compared. */
+static struct xe_gt *pf_lmem_owner(struct xe_device *xe, struct xe_bo *bo,
+				   unsigned int *vfid)
+{
+	unsigned int totalvfs = xe_sriov_pf_get_totalvfs(xe);
+	struct xe_tile *tile;
+	unsigned int n;
+	u8 id;
+
+	for_each_tile(tile, xe, id) {
+		struct xe_gt *gt = tile->primary_gt;
+
+		if (!gt || !gt->sriov.pf.vfs)
+			continue;
+
+		for (n = 1; n <= totalvfs; n++) {
+			if (READ_ONCE(gt->sriov.pf.vfs[n].config.lmem_obj) == bo) {
+				*vfid = n;
+				return gt;
+			}
+		}
+	}
+
+	return NULL;
+}
+
+/* @addr is relative to the tile's VRAM region, like the BO's buddy blocks. */
+static int pf_lmem_offset(struct xe_bo *bo, u64 addr, u64 *offset)
+{
+	struct xe_res_cursor cur;
+	u64 base = 0;
+
+	xe_res_first(bo->ttm.resource, 0, xe_bo_size(bo), &cur);
+	while (cur.remaining) {
+		u64 start = xe_res_dma(&cur);
+
+		if (addr >= start && addr < start + cur.size) {
+			*offset = base + addr - start;
+			return 0;
+		}
+
+		base += cur.size;
+		xe_res_next(&cur, cur.size);
+	}
+
+	return -ENXIO;
+}
+
+/**
+ * xe_sriov_pf_bo_is_vf_lmem() - Check if BO is a VF LMEM object.
+ * @xe: the PF &xe_device
+ * @bo: the referenced &xe_bo to check
+ *
+ * Return: true if @bo backs the LMEM of any VF.
+ */
+bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo)
+{
+	unsigned int vfid;
+
+	if (!IS_SRIOV_PF(xe))
+		return false;
+
+	return !!pf_lmem_owner(xe, bo, &vfid);
+}
+
+/**
+ * xe_sriov_pf_handle_vf_bad_page() - Track a bad page owned by a VF.
+ * @xe: the PF &xe_device
+ * @bo: the referenced VF LMEM &xe_bo containing the bad page
+ * @addr: bad page address, relative to the tile's VRAM region
+ *
+ * The PF never purges or reserves VF LMEM, it only records the page and
+ * reports it to the owning VF, which retires the page on its own.
+ *
+ * Return: 0 if the page was recorded for the first time, -EEXIST if the page
+ * was already recorded (it's now permanently bad), or a negative error code.
+ */
+int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo, u64 addr)
+{
+	struct xe_gt_sriov_pf_bad_page *page, *new;
+	struct xe_gt_sriov_pf_bad_pages *bp;
+	unsigned int vfid;
+	struct xe_gt *gt;
+	u64 offset;
+	int err;
+
+	gt = pf_lmem_owner(xe, bo, &vfid);
+	if (!gt)
+		return -ENOENT;
+
+	err = pf_lmem_offset(bo, addr, &offset);
+	if (err)
+		return err;
+
+	new = kzalloc_obj(*new);
+	if (!new)
+		return -ENOMEM;
+
+	new->addr = addr;
+	new->vfid = vfid;
+	new->vf_pfn = offset >> PAGE_SHIFT;
+	new->status = VFPF_PAGE_STATUS_PENDING;
+
+	bp = &gt->sriov.pf.bad_pages;
+	scoped_guard(mutex, &bp->lock) {
+		list_for_each_entry(page, &bp->list, link) {
+			if (page->addr != addr)
+				continue;
+
+			page->permanent = true;
+			kfree(new);
+			xe_gt_sriov_notice(gt, "VF%u bad page %#x reported again\n",
+					   page->vfid, page->vf_pfn);
+			return -EEXIST;
+		}
+		list_add_tail(&new->link, &bp->list);
+	}
+
+	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);
+
+	return 0;
+}
+
+/**
+ * xe_gt_sriov_pf_bad_pages_query() - Get bad pages in the VF's LMEM.
+ * @gt: the primary &xe_gt of the tile
+ * @vfid: the VF identifier
+ * @start: index of the first requested entry
+ * @limit: maximum number of entries to copy
+ * @pfns: placeholder for VF-relative PFNs
+ * @remaining: placeholder for the number of entries left after this batch
+ *
+ * This function can only be called on PF.
+ *
+ * Return: number of copied entries or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
+				   u32 start, u32 limit, u32 *pfns, u32 *remaining)
+{
+	struct xe_gt_sriov_pf_bad_pages *bp = &gt->sriov.pf.bad_pages;
+	struct xe_gt_sriov_pf_bad_page *page;
+	u32 count = 0, index = 0, left = 0;
+
+	scoped_guard(mutex, &bp->lock) {
+		list_for_each_entry(page, &bp->list, link) {
+			if (page->vfid != vfid)
+				continue;
+			if (index++ < start)
+				continue;
+			if (count < limit)
+				pfns[count++] = page->vf_pfn;
+			else
+				left++;
+		}
+	}
+
+	if (start > index)
+		return -ERANGE;
+
+	*remaining = left;
+	return count;
+}
+
+static void pf_bad_pages_fini(struct drm_device *drm, void *arg)
+{
+	struct xe_gt_sriov_pf_bad_pages *bp = arg;
+	struct xe_gt_sriov_pf_bad_page *page, *next;
+
+	list_for_each_entry_safe(page, next, &bp->list, link) {
+		list_del(&page->link);
+		kfree(page);
+	}
+}
+
+/**
+ * xe_gt_sriov_pf_bad_pages_init() - Initialize PF data for VF-owned bad pages.
+ * @gt: the &xe_gt
+ *
+ * This function can only be called on PF.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
+{
+	struct xe_gt_sriov_pf_bad_pages *bp = &gt->sriov.pf.bad_pages;
+	struct xe_device *xe = gt_to_xe(gt);
+	int err;
+
+	err = drmm_mutex_init(&xe->drm, &bp->lock);
+	if (err)
+		return err;
+
+	INIT_LIST_HEAD(&bp->list);
+
+	return drmm_add_action_or_reset(&xe->drm, pf_bad_pages_fini, bp);
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
new file mode 100644
index 000000000000..28166553e981
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef _XE_GT_SRIOV_PF_BAD_PAGES_H_
+#define _XE_GT_SRIOV_PF_BAD_PAGES_H_
+
+#include <linux/errno.h>
+#include <linux/types.h>
+
+struct xe_bo;
+struct xe_device;
+struct xe_gt;
+
+#ifdef CONFIG_PCI_IOV
+int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
+int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
+				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
+
+bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo);
+int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo, u64 addr);
+#else
+static inline bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo)
+{
+	return false;
+}
+
+static inline int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo,
+						 u64 addr)
+{
+	return -ENODEV;
+}
+#endif
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
new file mode 100644
index 000000000000..466c46205ee9
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
@@ -0,0 +1,44 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef _XE_GT_SRIOV_PF_BAD_PAGES_TYPES_H_
+#define _XE_GT_SRIOV_PF_BAD_PAGES_TYPES_H_
+
+#include <linux/list.h>
+#include <linux/mutex.h>
+#include <linux/types.h>
+
+/**
+ * struct xe_gt_sriov_pf_bad_page - VF-owned bad page tracked by the PF.
+ *
+ * The PF only does accounting for these pages, it never reserves them in
+ * its own VRAM manager. Retirement is done by the VF owning the page.
+ */
+struct xe_gt_sriov_pf_bad_page {
+	/** @link: link into &xe_gt_sriov_pf_bad_pages.list */
+	struct list_head link;
+	/** @addr: host VRAM offset of the page, relative to the tile's region */
+	u64 addr;
+	/** @vfid: VF that owns the page */
+	u32 vfid;
+	/** @vf_pfn: VF-relative page frame number within the VF's tile LMEM */
+	u32 vf_pfn;
+	/** @status: last status reported by the VF (VFPF_PAGE_STATUS_*) */
+	u32 status;
+	/** @permanent: page was reported again and is permanently offlined */
+	bool permanent;
+};
+
+/**
+ * struct xe_gt_sriov_pf_bad_pages - PF data for VF-owned bad pages.
+ */
+struct xe_gt_sriov_pf_bad_pages {
+	/** @lock: protects @list and the entries */
+	struct mutex lock;
+	/** @list: list of &xe_gt_sriov_pf_bad_page */
+	struct list_head list;
+};
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 926f1e83bd79..22c9be084057 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -16,6 +16,7 @@
 #include "xe_device.h"
 #include "xe_ggtt.h"
 #include "xe_gt.h"
+#include "xe_gt_sriov_pf_bad_pages.h"
 #include "xe_gt_sriov_pf_config.h"
 #include "xe_gt_sriov_pf_helpers.h"
 #include "xe_gt_sriov_pf_policy.h"
@@ -1931,6 +1932,28 @@ struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int
 	return xe_bo_get(pf_get_vf_config_lmem_obj(gt, vfid));
 }
 
+/**
+ * xe_gt_sriov_pf_config_query_lmem_bad_pages() - Get bad pages in VF's LMEM.
+ * @gt: the primary &xe_gt of the tile
+ * @vfid: the VF identifier (can't be PF)
+ * @start: index of the first requested entry
+ * @limit: maximum number of entries to copy
+ * @pfns: placeholder for VF-relative PFNs (0-based within the VF's LMEM)
+ * @remaining: placeholder for the number of entries left after this batch
+ *
+ * This function can only be called on PF.
+ *
+ * Return: number of copied entries or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_config_query_lmem_bad_pages(struct xe_gt *gt, unsigned int vfid,
+					       u32 start, u32 limit, u32 *pfns, u32 *remaining)
+{
+	xe_gt_assert(gt, vfid);
+	xe_gt_assert(gt, xe_gt_is_main_type(gt));
+
+	return xe_gt_sriov_pf_bad_pages_query(gt, vfid, start, limit, pfns, remaining);
+}
+
 static u64 pf_query_free_lmem(struct xe_gt *gt)
 {
 	struct xe_tile *tile = gt->tile;
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
index 0d45dc9672e7..3d455d6230aa 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
@@ -50,6 +50,8 @@ int xe_gt_sriov_pf_config_set_lmem_locked(struct xe_gt *gt, unsigned int vfid, u
 int xe_gt_sriov_pf_config_bulk_set_lmem_locked(struct xe_gt *gt, unsigned int vfid,
 					       unsigned int num_vfs, u64 size);
 struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int vfid);
+int xe_gt_sriov_pf_config_query_lmem_bad_pages(struct xe_gt *gt, unsigned int vfid,
+					       u32 start, u32 limit, u32 *pfns, u32 *remaining);
 
 u32 xe_gt_sriov_pf_config_get_exec_quantum(struct xe_gt *gt, unsigned int vfid);
 int xe_gt_sriov_pf_config_set_exec_quantum(struct xe_gt *gt, unsigned int vfid, u32 exec_quantum);
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
index 6296483c44ec..23586a5938ef 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
@@ -8,6 +8,7 @@
 
 #include <linux/types.h>
 
+#include "xe_gt_sriov_pf_bad_pages_types.h"
 #include "xe_gt_sriov_pf_config_types.h"
 #include "xe_gt_sriov_pf_control_types.h"
 #include "xe_gt_sriov_pf_migration_types.h"
@@ -50,6 +51,7 @@ struct xe_gt_sriov_pf_workers {
  * @control: control data.
  * @policy: policy data.
  * @spare: PF-only provisioning configuration.
+ * @bad_pages: bad pages in VF LMEM tracked by the PF.
  * @vfs: metadata for all VFs.
  */
 struct xe_gt_sriov_pf {
@@ -58,6 +60,7 @@ struct xe_gt_sriov_pf {
 	struct xe_gt_sriov_pf_control control;
 	struct xe_gt_sriov_pf_policy policy;
 	struct xe_gt_sriov_spare_config spare;
+	struct xe_gt_sriov_pf_bad_pages bad_pages;
 	struct xe_gt_sriov_metadata *vfs;
 };
 
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index c3d2bccaa695..c186a4438783 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -20,6 +20,7 @@
 #include "xe_configfs.h"
 #include "xe_device.h"
 #include "xe_exec_queue.h"
+#include "xe_gt_sriov_pf_bad_pages.h"
 #include "xe_lrc.h"
 #include "xe_mmio.h"
 #include "xe_pm.h"
@@ -863,6 +864,7 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 {
 	struct xe_ttm_vram_offline_resource *nentry;
 	struct xe_bo *pbo_to_put = NULL;
+	struct xe_bo *vf_pbo = NULL;
 	struct xe_bo *pbo = NULL;
 	struct gpu_buddy_block *block;
 	u64 size = PAGE_SIZE;
@@ -891,6 +893,13 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 		if (block) {
 			pbo = xe_ttm_vram_block_owner_get(xe, block);
 
+			/* VF LMEM is retired by the VF, PF never purges or reserves it */
+			if (pbo && xe_sriov_pf_bo_is_vf_lmem(xe, pbo)) {
+				kfree(nentry);
+				vf_pbo = pbo;
+				break;
+			}
+
 			/*
 			 * Critical kernel BO? Best-effort check without resv lock;
 			 * worst case a concurrent pin causes reset path unnecessarily.
@@ -936,6 +945,12 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 	}
 
 	/* Deferred put outside lock to avoid recursive deadlock */
+	if (vf_pbo) {
+		ret = xe_sriov_pf_handle_vf_bad_page(xe, vf_pbo, addr);
+		xe_bo_put(vf_pbo);
+		return ret;
+	}
+
 	if (pbo_to_put) {
 		xe_bo_put(pbo_to_put);
 		/* Hint System controller driver for reset with -EIO  */
-- 
2.52.0

