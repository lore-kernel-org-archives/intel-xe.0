Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B9F606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WWNcgBrd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C79E610E352;
	Mon, 21 Dec 2026 10:00:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD54210E77E
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797847226; x=1829383226;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=g8H+MuT7d9MmuTULRekyDLCi7oeAUmmWnmEja0ryUyo=;
 b=WWNcgBrds/VlFlbtvNIn4q3m7LU2PiDEwTLVT+7f0vioEgi/3D/4mwp7
 ZMV+5+XMB2z/Klfvuvwz79MyfNz/xvU022DhVFhVq+g2drrT/6ZPO/l9x
 Xa/ZG/ib7U22R6ulVbdfNMb/ptabOMLmTAXEHg+H3Zeadf8IBlqkhr4ni
 WFaECuEoPsv93AfcAXkRJ2oAAnEMUatUAsb472wtukd+W6K3nFF92RMMV
 yMrN11EdpAMVidHlyjoBhUDd4BdxWuTae5Gn3PJp2R3H9BnoOb0jOvOsd
 k6MqPlGJWfP2dkv2EV7eVLXccrBWZzuyTz+wTKCMFyyizRLem2jCQqjk5 A==;
X-CSE-ConnectionGUID: +oT/r4PdS42RQr7qF/2Rqg==
X-CSE-MsgGUID: 3U+jcf3jTA+btvXOHDTItg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6932292"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6932292"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:26 -0800
X-CSE-ConnectionGUID: X/C7wI3IQKaJJJEMEwr1Nw==
X-CSE-MsgGUID: mnjBjz3vQx2HlgOtuCpCTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18595060"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:24 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH 1/6] drm/xe/pf: Track bad pages in VF LMEM
Date: Mon, 21 Dec 2026 15:30:06 +0530
Message-ID: <20261221100005.980988-9-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261221100005.980988-8-tejas.upadhyay@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
a per-VF record of the VF PFN. The VF PFN is the 0-based offset, in 4K
units, within the VF's LMEM on that tile, which is what the VF needs to
compute its own address of the page, regardless of its PAGE_SIZE.

The records are protected by the PF master mutex, which also serializes
them with the LMEM (re)provisioning. Since VF PFNs are only meaningful
for the LMEM object they were computed for, drop them when that object
is released.

A repeated report of an already recorded page is reported back as
-EEXIST, so the existing RAS flow promotes it to a permanent offline in
firmware, like for PF-owned pages.

Expose the recorded pages through
xe_gt_sriov_pf_config_query_lmem_bad_pages() so they can be returned to
the VF on VF2PF_QUERY_BAD_PAGES.

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/Makefile                   |   1 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   5 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 211 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |  28 +++
 .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |  33 +++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |  49 ++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |   3 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   4 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |  17 ++
 9 files changed, 351 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h

diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index a0533d1c4583..6194f45e707a 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -186,6 +186,7 @@ xe-y += \
 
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
index 000000000000..1fc0212ab803
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
@@ -0,0 +1,211 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <linux/slab.h>
+
+#include <drm/drm_managed.h>
+
+#include "xe_bo.h"
+#include "xe_device.h"
+#include "xe_gt.h"
+#include "xe_gt_sriov_pf_bad_pages.h"
+#include "xe_gt_sriov_pf_config.h"
+#include "xe_gt_sriov_pf_helpers.h"
+#include "xe_gt_sriov_printk.h"
+#include "xe_res_cursor.h"
+
+static struct list_head *pf_bad_pages_list(struct xe_gt *gt, unsigned int vfid)
+{
+	return &gt->sriov.pf.vfs[vfid].bad_pages.list;
+}
+
+static struct xe_gt_sriov_pf_bad_page *pf_find_bad_page(struct xe_gt *gt, unsigned int vfid,
+							u32 vf_pfn)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+
+	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
+
+	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link)
+		if (page->vf_pfn == vf_pfn)
+			return page;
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
+static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
+			   struct xe_gt_sriov_pf_bad_page *new)
+{
+	unsigned int vfid;
+	u64 offset;
+	int err;
+
+	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
+
+	vfid = xe_gt_sriov_pf_config_find_lmem_owner(gt, bo);
+	if (!vfid)
+		return -ENOENT;
+
+	err = pf_lmem_offset(bo, addr, &offset);
+	if (err)
+		return err;
+
+	new->vf_pfn = offset >> XE_PTE_SHIFT;
+
+	if (pf_find_bad_page(gt, vfid, new->vf_pfn)) {
+		xe_gt_sriov_notice(gt, "VF%u bad page %#x reported again\n", vfid, new->vf_pfn);
+		return -EEXIST;
+	}
+
+	list_add_tail(&new->link, pf_bad_pages_list(gt, vfid));
+	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);
+
+	return 0;
+}
+
+/**
+ * xe_gt_sriov_pf_bad_pages_add() - Track a bad page in the VF's LMEM.
+ * @gt: the primary &xe_gt of the tile
+ * @bo: the referenced VF LMEM &xe_bo containing the bad page
+ * @addr: bad page address, relative to the tile's VRAM region
+ *
+ * The PF never purges or reserves VF LMEM, it only records the page and
+ * reports it to the owning VF, which retires the page on its own.
+ *
+ * This function can only be called on PF.
+ *
+ * Return: 0 if the page was recorded for the first time, -EEXIST if the page
+ * was already recorded, -ENOENT if @bo no longer backs any VF LMEM, or a
+ * negative error code on failure.
+ */
+int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
+{
+	struct xe_gt_sriov_pf_bad_page *new;
+	int err;
+
+	xe_gt_assert(gt, IS_SRIOV_PF(gt_to_xe(gt)));
+	xe_gt_assert(gt, xe_gt_is_main_type(gt));
+
+	new = kzalloc_obj(*new);
+	if (!new)
+		return -ENOMEM;
+
+	scoped_guard(mutex, xe_gt_sriov_pf_master_mutex(gt))
+		err = pf_add_bad_page(gt, bo, addr, new);
+
+	if (err)
+		kfree(new);
+
+	return err;
+}
+
+/**
+ * xe_gt_sriov_pf_bad_pages_release() - Forget bad pages of the released VF LMEM.
+ * @gt: the primary &xe_gt of the tile
+ * @vfid: the VF identifier
+ *
+ * The VF PFNs are only valid for the LMEM object they were computed for.
+ *
+ * This function can only be called on PF with the master mutex held.
+ */
+void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid)
+{
+	struct xe_gt_sriov_pf_bad_page *page, *next;
+
+	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
+
+	list_for_each_entry_safe(page, next, pf_bad_pages_list(gt, vfid), link) {
+		list_del(&page->link);
+		kfree(page);
+	}
+}
+
+/**
+ * xe_gt_sriov_pf_bad_pages_query() - Get bad pages in the VF's LMEM.
+ * @gt: the primary &xe_gt of the tile
+ * @vfid: the VF identifier
+ * @start: index of the first requested entry
+ * @limit: maximum number of entries to copy
+ * @pfns: placeholder for VF-relative PFNs (in 4K units)
+ * @remaining: placeholder for the number of entries left after this batch
+ *
+ * This function can only be called on PF.
+ *
+ * Return: number of copied entries or a negative error code on failure.
+ */
+int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
+				   u32 start, u32 limit, u32 *pfns, u32 *remaining)
+{
+	struct xe_gt_sriov_pf_bad_page *page;
+	u32 count = 0, index = 0, left = 0;
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
+		if (index++ < start)
+			continue;
+		if (count < limit)
+			pfns[count++] = page->vf_pfn;
+		else
+			left++;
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
+	struct xe_gt *gt = arg;
+	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
+
+	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
+
+	for (n = 1; n <= totalvfs; n++)
+		xe_gt_sriov_pf_bad_pages_release(gt, n);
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
+	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
+
+	for (n = 1; n <= totalvfs; n++)
+		INIT_LIST_HEAD(pf_bad_pages_list(gt, n));
+
+	return drmm_add_action_or_reset(&gt_to_xe(gt)->drm, pf_bad_pages_fini, gt);
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
new file mode 100644
index 000000000000..56cfe6c8194a
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
@@ -0,0 +1,28 @@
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
+struct xe_gt;
+
+#ifdef CONFIG_PCI_IOV
+int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
+int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr);
+void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid);
+int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
+				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
+#else
+static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
+{
+	return -ENODEV;
+}
+#endif
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
new file mode 100644
index 000000000000..e799e0e99ef3
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
@@ -0,0 +1,33 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef _XE_GT_SRIOV_PF_BAD_PAGES_TYPES_H_
+#define _XE_GT_SRIOV_PF_BAD_PAGES_TYPES_H_
+
+#include <linux/list.h>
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
+	/** @vf_pfn: 4K page number within the VF's LMEM on this tile */
+	u32 vf_pfn;
+};
+
+/**
+ * struct xe_gt_sriov_pf_bad_pages - Per-VF bad pages in the VF's LMEM.
+ */
+struct xe_gt_sriov_pf_bad_pages {
+	/** @list: list of &xe_gt_sriov_pf_bad_page, protected by the PF master mutex */
+	struct list_head list;
+};
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 2841fb96ecfb..0b3c536a7375 100644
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
@@ -1737,6 +1738,7 @@ static int pf_provision_vf_lmem(struct xe_gt *gt, unsigned int vfid, u64 size)
 		if (xe_device_has_lmtt(xe))
 			pf_reset_vf_lmtt(xe, vfid);
 		pf_release_vf_config_lmem(gt, config);
+		xe_gt_sriov_pf_bad_pages_release(gt, vfid);
 	}
 	xe_gt_assert(gt, !config->lmem_obj);
 
@@ -1954,6 +1956,51 @@ struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int
 	return xe_bo_get(pf_get_vf_config_lmem_obj(gt, vfid));
 }
 
+/**
+ * xe_gt_sriov_pf_config_find_lmem_owner() - Find the VF whose LMEM is backed by a BO.
+ * @gt: the primary &xe_gt of the tile
+ * @bo: the &xe_bo to look for
+ *
+ * This function can only be called on PF.
+ * Without the master mutex held the result is only a hint.
+ *
+ * Return: VF identifier, or 0 if @bo doesn't back the LMEM of any VF.
+ */
+unsigned int xe_gt_sriov_pf_config_find_lmem_owner(struct xe_gt *gt, struct xe_bo *bo)
+{
+	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
+
+	xe_gt_assert(gt, xe_gt_is_main_type(gt));
+
+	for (n = 1; n <= totalvfs; n++)
+		if (READ_ONCE(pf_pick_vf_config(gt, n)->lmem_obj) == bo)
+			return n;
+
+	return 0;
+}
+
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
@@ -2987,6 +3034,8 @@ static void pf_release_vf_config(struct xe_gt *gt, unsigned int vfid)
 			released = pf_release_vf_config_lmem(gt, config);
 			if (released && xe_device_has_lmtt(xe))
 				pf_update_vf_lmtt(xe, vfid);
+			if (released)
+				xe_gt_sriov_pf_bad_pages_release(gt, vfid);
 		}
 	}
 	pf_release_config_ctxs(gt, config);
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
index 1e9d8c65531b..4f090ac11afc 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
@@ -50,6 +50,9 @@ int xe_gt_sriov_pf_config_set_lmem_locked(struct xe_gt *gt, unsigned int vfid, u
 int xe_gt_sriov_pf_config_bulk_set_lmem_locked(struct xe_gt *gt, unsigned int vfid,
 					       unsigned int num_vfs, u64 size);
 struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int vfid);
+unsigned int xe_gt_sriov_pf_config_find_lmem_owner(struct xe_gt *gt, struct xe_bo *bo);
+int xe_gt_sriov_pf_config_query_lmem_bad_pages(struct xe_gt *gt, unsigned int vfid,
+					       u32 start, u32 limit, u32 *pfns, u32 *remaining);
 
 u32 xe_gt_sriov_pf_config_get_exec_quantum(struct xe_gt *gt, unsigned int vfid);
 int xe_gt_sriov_pf_config_set_exec_quantum(struct xe_gt *gt, unsigned int vfid, u32 exec_quantum);
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
index 6296483c44ec..a0b0e7f9a6ef 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
@@ -8,6 +8,7 @@
 
 #include <linux/types.h>
 
+#include "xe_gt_sriov_pf_bad_pages_types.h"
 #include "xe_gt_sriov_pf_config_types.h"
 #include "xe_gt_sriov_pf_control_types.h"
 #include "xe_gt_sriov_pf_migration_types.h"
@@ -33,6 +34,9 @@ struct xe_gt_sriov_metadata {
 
 	/** @migration: per-VF migration data. */
 	struct xe_gt_sriov_migration_data migration;
+
+	/** @bad_pages: per-VF bad pages in the VF's LMEM. */
+	struct xe_gt_sriov_pf_bad_pages bad_pages;
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 0a4e151054eb..ea596d5ecabf 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -21,6 +21,8 @@
 #include "xe_configfs.h"
 #include "xe_device.h"
 #include "xe_exec_queue.h"
+#include "xe_gt_sriov_pf_bad_pages.h"
+#include "xe_gt_sriov_pf_config.h"
 #include "xe_lrc.h"
 #include "xe_mmio.h"
 #include "xe_pm.h"
@@ -932,6 +934,7 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 {
 	struct xe_ttm_vram_offline_resource *nentry;
 	struct xe_bo *pbo_to_put = NULL;
+	struct xe_bo *vf_pbo = NULL;
 	struct xe_bo *pbo = NULL;
 	struct gpu_buddy_block *block;
 	u64 size = PAGE_SIZE;
@@ -960,6 +963,14 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 		if (block) {
 			pbo = xe_ttm_vram_block_owner_get(xe, block);
 
+			/* VF LMEM is retired by the VF, PF never purges or reserves it */
+			if (pbo && IS_SRIOV_PF(xe) && pbo->tile &&
+			    xe_gt_sriov_pf_config_find_lmem_owner(pbo->tile->primary_gt, pbo)) {
+				kfree(nentry);
+				vf_pbo = pbo;
+				break;
+			}
+
 			/*
 			 * Critical kernel BO? Best-effort check without resv lock;
 			 * worst case a concurrent pin causes reset path unnecessarily.
@@ -1005,6 +1016,12 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 	}
 
 	/* Deferred put outside lock to avoid recursive deadlock */
+	if (vf_pbo) {
+		ret = xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo, addr);
+		xe_bo_put(vf_pbo);
+		return ret;
+	}
+
 	if (pbo_to_put) {
 		xe_bo_put(pbo_to_put);
 		/* -EIO tells the caller that the device needs a reset */
-- 
2.52.0

