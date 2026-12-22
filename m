Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A8D0606A336
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 18:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C8b8yH/A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C804410F009;
	Tue, 22 Dec 2026 18:01:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23BEF10EFE8
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 18:00:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962457; x=1829498457;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=E0taPR9vUoRIaqHaQlNH+nWkRUE8Tdy1ob2w6FtaJz0=;
 b=C8b8yH/AE3uh+Uta3ygH/X5dRqRRFXCY6qTF7yKAGDzlfxbb7MXTd7nh
 7ZcLtKUec7wEiS0A8iNsP3PXMECvv0cHG7A57to8f7mArIVJkIrV7SofX
 zz1BhRuDUkIKBPM9Vfk1eev4DMd+/zTmOJHieNJ9CDn41xN2sD3bXWDxg
 9LPHGIY7z3dkNnZku+U5GEmky2ZCoUiIjYJa/vWcBNpZXX4dmuzVuBpIx
 9h73dOn9wEGhiMNI/N/NA4x8iDVFeMMr7g2EQ0rpIR0TWq8yyENxMqLs9
 8kAbS/GKAZfMdvX8MUKyzr/SlvxsBuvJ3be5jf/QEoc6TNosr32yiJUcH Q==;
X-CSE-ConnectionGUID: OGt2zEZ9TYSe3kgpEjl3FA==
X-CSE-MsgGUID: Ye50dpVoQmO4FXl3VKJS1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6965882"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6965882"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:00:56 -0800
X-CSE-ConnectionGUID: 6uNybofsQWitPYoKuIzcRA==
X-CSE-MsgGUID: wgmB0wCCTrivke9G/9nY/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="20763019"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 10:00:54 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 05/13] drm/xe/vf: Query and reserve bad LMEM pages at init
Date: Tue, 22 Dec 2026 18:59:22 +0100
Message-ID: <20261222175933.888879-6-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175933.888879-1-lukasz.laguna@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=yes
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

Use the VF2PF_QUERY_BAD_PAGES relay action to fetch the bad LMEM pages
from the PF and reserve them in the VRAM manager, so they are excluded
from further allocations.

Retiring the bad pages is best effort. The query is only possible once
the VF/PF relay is available, so a bad page may already be used by a
pinned kernel BO and can't be reserved. A failure to query or reserve
them does not prevent the VF from initializing.

Re-querying the bad pages after a GT reset, VF FLR or VF migration will
be added in a follow-up series.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
v2: Make vf_reserve_bad_page() take xe_tile instead of xe_gt (Piotr)
    Protect against buggy PF (Piotr, Sashiko)
v3: Treat wrong PFN as a malformed reply
    Mention re-querying after migration as follow-up in commit message (Piotr)
v5: Follow the new START semantics and reject non-ascending PFNs
    Use xe_device_has_vram_page_offline() instead of IS_DGFX() (Piotr)
---
 drivers/gpu/drm/xe/Makefile                   |   1 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 151 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  13 ++
 drivers/gpu/drm/xe/xe_guc.c                   |   3 +
 4 files changed, 168 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h

diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
index 13bb3610cffa..01dcdb087609 100644
--- a/drivers/gpu/drm/xe/Makefile
+++ b/drivers/gpu/drm/xe/Makefile
@@ -175,6 +175,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
 # graphics virtualization (SR-IOV) support
 xe-y += \
 	xe_gt_sriov_vf.o \
+	xe_gt_sriov_vf_bad_pages.o \
 	xe_guc_relay.o \
 	xe_memirq.o \
 	xe_sriov.o \
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
new file mode 100644
index 000000000000..048ad71ed010
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
@@ -0,0 +1,151 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <linux/bitfield.h>
+
+#include "abi/guc_relay_actions_abi.h"
+
+#include "xe_assert.h"
+#include "xe_bo.h"
+#include "xe_device.h"
+#include "xe_gt.h"
+#include "xe_gt_sriov_printk.h"
+#include "xe_gt_sriov_vf.h"
+#include "xe_gt_sriov_vf_bad_pages.h"
+#include "xe_guc_relay.h"
+#include "xe_sriov.h"
+#include "xe_sriov_vf.h"
+#include "xe_tile_sriov_printk.h"
+#include "xe_ttm_vram_mgr.h"
+#include "xe_vram_types.h"
+
+static bool vf_is_valid_pfn(struct xe_tile *tile, u32 pfn)
+{
+	return ((u64)pfn << XE_PTE_SHIFT) < tile->mem.vram->usable_size;
+}
+
+/* Return: 0 on success, also if the page was already reserved, or a negative error code. */
+static int vf_reserve_bad_page(struct xe_tile *tile, u32 pfn)
+{
+	struct xe_vram_region *vram = tile->mem.vram;
+	u64 offset = (u64)pfn << XE_PTE_SHIFT;
+	int err;
+
+	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
+	xe_tile_sriov_dbg_verbose(tile, "Reserving bad page %#x\n", pfn);
+
+	err = xe_ttm_vram_handle_addr_fault(tile_to_xe(tile),
+					    vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE), true);
+	if (!err || err == -EEXIST)
+		return 0;
+
+	/*
+	 * TODO: on -EIO or -ENOMEM trigger VF reset and reserve the known
+	 * bad pages on reinit, before any allocation
+	 */
+	xe_tile_sriov_notice(tile, "Failed to reserve bad page %#x (%pe)\n",
+			     pfn, ERR_PTR(err));
+	return err;
+}
+
+/* Return: 0 on success or a negative error code on failure. */
+static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
+{
+	struct xe_tile *tile = gt_to_tile(gt);
+	u64 max_pages = tile->mem.vram->usable_size >> XE_PTE_SHIFT;
+	u64 next;
+	u32 request[VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN];
+	u32 response[VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + 32];
+	u32 limit = ARRAY_SIZE(response) - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
+	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
+	u32 count, remaining, num, i;
+	u32 start = 0;
+	int ret;
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+	xe_gt_assert(gt, limit);
+
+	/* this is part of the 1.1 PF/VF ABI */
+	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 1))
+		return -ENOPKG;
+
+	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
+		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
+		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
+				GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES) |
+		     FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, limit);
+
+repeat:
+	request[1] = FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start);
+	ret = xe_guc_relay_send_to_pf(&gt->uc.guc.relay,
+				      request, ARRAY_SIZE(request),
+				      response, ARRAY_SIZE(response));
+	if (unlikely(ret < 0))
+		return ret;
+
+	if (unlikely(ret < VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN))
+		return -EPROTO;
+
+	num = ret - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
+	count = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT, response[0]);
+	remaining = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING, response[1]);
+
+	xe_gt_sriov_dbg_verbose(gt, "bad pages count=%u start=%u remaining=%u\n",
+				count, start, remaining);
+
+	if (unlikely(count != num))
+		return -EPROTO;
+
+	for (i = 0, next = start; i < num; i++) {
+		if (unlikely(!vf_is_valid_pfn(tile, pfns[i])))
+			return -ERANGE;
+		/* PFNs must be ascending and not lower than START */
+		if (unlikely(pfns[i] < next))
+			return -EPROTO;
+		next = (u64)pfns[i] + 1;
+	}
+
+	if (unlikely(next + remaining > max_pages))
+		return -EPROTO;
+
+	for (i = 0; i < num; i++)
+		vf_reserve_bad_page(tile, pfns[i]);
+
+	if (remaining) {
+		/* PF must make progress, otherwise we would loop forever */
+		if (unlikely(!num))
+			return -EPROTO;
+		start = next;
+		goto repeat;
+	}
+
+	return 0;
+}
+
+/**
+ * xe_gt_sriov_vf_bad_pages_query_and_reserve() - Query and reserve bad LMEM pages.
+ * @gt: the &xe_gt
+ *
+ * Query the PF for the bad pages of the VF's LMEM on the tile associated with
+ * the @gt and reserve them in the VRAM manager to prevent the VF from
+ * allocating them. This is best effort, any failure is only logged.
+ *
+ * This function is for VF use only.
+ */
+void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
+{
+	struct xe_device *xe = gt_to_xe(gt);
+	int err;
+
+	if (!xe_device_has_vram_page_offline(xe) || !xe_gt_is_main_type(gt))
+		return;
+
+	err = vf_query_and_reserve_bad_pages(gt);
+	if (err == -ENOPKG)
+		xe_gt_sriov_dbg(gt, "Bad pages query not supported by negotiated VF/PF ABI\n");
+	else if (unlikely(err))
+		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
+				ERR_PTR(err));
+}
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
new file mode 100644
index 000000000000..c62ab3e880ad
--- /dev/null
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
+#define _XE_GT_SRIOV_VF_BAD_PAGES_H_
+
+struct xe_gt;
+
+void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
+
+#endif
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 0e7c78092339..f61b78802d28 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -25,6 +25,7 @@
 #include "xe_gt.h"
 #include "xe_gt_printk.h"
 #include "xe_gt_sriov_vf.h"
+#include "xe_gt_sriov_vf_bad_pages.h"
 #include "xe_gt_throttle.h"
 #include "xe_gt_sriov_pf_migration.h"
 #include "xe_guc_ads.h"
@@ -1356,6 +1357,8 @@ static int vf_guc_min_load_for_hwconfig(struct xe_guc *guc)
 	if (ret)
 		goto err_out;
 
+	xe_gt_sriov_vf_bad_pages_query_and_reserve(gt);
+
 	return 0;
 
 err_out:
-- 
2.43.0

