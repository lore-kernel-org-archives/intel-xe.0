Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C62606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 07:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dJDdUAfb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E487A10E291;
	Sat, 19 Dec 2026 07:31:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8ECF10E291
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 07:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797665474; x=1829201474;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Ja9PwAlzVXTvE3Ja/0qyBF0lKMXnowJDsSv2C2/Jf3w=;
 b=dJDdUAfbOBHPF728eEqBVDz9CiqfJeyww3OshMi1GtAOSoyxTSfZM5DG
 4MXvxcaIaiLzy4w4vR2QqN/d4VDxJW64bXs47EUNEKc++VTNpvzq7IWa+
 /Zf/XwLd6kJdWp0EeY/EJzFpjDbq/NmBmZd/CvmlI8VBxcSa7/b/iqRym
 1PVkgd5i3qwDZG+VSnO18VCE4rZoeXNxzBj5c+Sr9ZxMh2AXPBb+Xsq/R
 rHxOkwt9x1h6tCKGgnpL5Cw2H+6JY+B9Se61NMfgXdTdeUXnbW6RCyRSp
 ih+C5CjH9cSVp68Bw5fSF/Jt3X2ZPUU5CExqN38NyrYxFseQVmmkChP3K A==;
X-CSE-ConnectionGUID: cF5jlgJbSN6lMSXLbl9U3w==
X-CSE-MsgGUID: RdnYBdWjRom4+8/CG+iK/A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6832380"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6832380"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 23:31:13 -0800
X-CSE-ConnectionGUID: xZoJEQ+qT3i3oJZmMduFMw==
X-CSE-MsgGUID: anfIKFJLQxW8xBNUjm9Wkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18348992"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 23:31:11 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, mallesh.koujalagi@intel.com,
 ravi.kishore.koppuravuri@intel.com,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [CI ONLY] [PATCH 1/2] drm/xe/ras: Record stolen reserved bad pages
 without triggering SBR
Date: Sat, 19 Dec 2026 13:00:53 +0530
Message-ID: <20261219073053.3005934-5-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261219073053.3005934-4-riana.tauro@intel.com>
References: <20261219073053.3005934-4-riana.tauro@intel.com>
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

From: Tejas Upadhyay <tejas.upadhyay@intel.com>

DO NOT REVIEW. CI ONLY for second patch.
Taken from
https://lore.kernel.org/intel-xe/20261210095135.313773-2-tejas.upadhyay@intel.com/

When handling VRAM physical address errors above usable_size, addresses
above the active stolen top (WOPCM base + WOPCM size from STOLEN_RESERVED)
fall into the legacy/reserved stolen region rather than active stolen
memory.

Derive stolen_top from STOLEN_RESERVED (WOPCM_BASE_MASK | WOPCM_SIZE_MASK)
and distinguish it from active stolen/infrastructure addresses:
- Addresses within [gsm_base, stolen_top) remain treated as active stolen
  memory and trigger SBR.
- Addresses >= stolen_top are recorded as reserved entries in
  vram_bad_pages and return -EEXIST so the RAS handler skips buddy
  offlining and SBR without taking a reset.

Expose xe_ttm_vram_stolen_reserved() so the RAS -EEXIST path can
identify stolen reserved pages and exit cleanly without queuing a page
removal action.

V2:
- Sashiko fixes

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_regs.h    |   1 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 122 +++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |   1 +
 3 files changed, 116 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_regs.h b/drivers/gpu/drm/xe/regs/xe_regs.h
index 437485b5a0af..45a15e882462 100644
--- a/drivers/gpu/drm/xe/regs/xe_regs.h
+++ b/drivers/gpu/drm/xe/regs/xe_regs.h
@@ -42,6 +42,7 @@
 #define GSMBASE					XE_REG(0x108100)
 
 #define STOLEN_RESERVED				XE_REG(0x1082c0)
+#define   WOPCM_BASE_MASK			REG_GENMASK64(63, 20)
 #define   WOPCM_SIZE_MASK			REG_GENMASK64(9, 7)
 
 #define SG_TILE_ADDR_RANGE(_idx)		XE_REG(0x1083a0 + (_idx) * 4)
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index fb552c60be9b..9ca86fd6d470 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -6,6 +6,7 @@
 
 #include <linux/cgroup_dmem.h>
 #include <linux/debugfs.h>
+#include <linux/overflow.h>
 
 #include <drm/drm_managed.h>
 #include <drm/drm_drv.h>
@@ -27,6 +28,7 @@
 #include "xe_printk.h"
 #include "xe_ras.h"
 #include "xe_res_cursor.h"
+#include "xe_tile.h"
 #include "xe_ttm_stolen_mgr.h"
 #include "xe_ttm_vram_mgr.h"
 #include "xe_vram_types.h"
@@ -1025,6 +1027,96 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 	return 0;
 }
 
+static u64 xe_tile_stolen_top(struct xe_tile *tile)
+{
+	u64 pavpc, wopcm_base, stolen_top;
+
+	pavpc = xe_mmio_read64_2x32(&tile->mmio, STOLEN_RESERVED);
+	/* All-ones means the read failed (e.g. unpowered tile); don't trust it */
+	if (pavpc == U64_MAX)
+		return 0;
+
+	wopcm_base = pavpc & WOPCM_BASE_MASK;
+
+	/* Size decode (incl. the non-contiguous 16M/32M encodings) lives in xe_tile_wopcm_size() */
+	if (check_add_overflow(wopcm_base, (u64)xe_tile_wopcm_size(tile), &stolen_top))
+		return 0;
+
+	return stolen_top;
+}
+
+static bool xe_tile_addr_is_stolen_reserved(struct xe_tile *tile, u64 addr)
+{
+	struct xe_vram_region *vr = tile->mem.vram;
+	u64 usable_end, phys_end, stolen_top;
+
+	if (!vr)
+		return false;
+
+	usable_end = vr->dpa_base + vr->usable_size;
+	phys_end = vr->dpa_base + vr->actual_physical_size;
+
+	if (addr < usable_end || addr >= phys_end)
+		return false;
+
+	/* STOLEN_RESERVED already encodes an absolute device physical address */
+	stolen_top = xe_tile_stolen_top(tile);
+	return stolen_top && addr >= stolen_top;
+}
+
+/**
+ * xe_ttm_vram_stolen_reserved - Check if address falls in stolen reserved zone
+ * @xe: pointer to parent device
+ * @addr: physical faulty address
+ *
+ * Check whether @addr lies above the active stolen memory top (WOPCM top)
+ * within any tile's physical VRAM region, where pages are tracked as
+ * reserved in vram_bad_pages without triggering buddy offlining or reset.
+ *
+ * Return: true if @addr is within the stolen reserved range on any tile,
+ * false otherwise.
+ */
+bool xe_ttm_vram_stolen_reserved(struct xe_device *xe, u64 addr)
+{
+	struct xe_tile *tile;
+	u8 id;
+
+	for_each_tile(tile, xe, id) {
+		if (xe_tile_addr_is_stolen_reserved(tile, addr))
+			return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL(xe_ttm_vram_stolen_reserved);
+
+static int xe_ttm_vram_record_stolen_reserved(struct xe_vram_region *vr, u64 addr)
+{
+	struct xe_ttm_vram_mgr *vram_mgr = &vr->ttm;
+	struct xe_ttm_vram_offline_resource *nentry;
+	/* Track relative to vr->dpa_base, matching xe_ttm_vram_reserve_page_at_addr() */
+	u64 page_addr = ALIGN_DOWN(addr - vr->dpa_base, PAGE_SIZE);
+
+	scoped_guard(mutex, &vram_mgr->lock) {
+		if (xe_ttm_vram_page_already_processed(vram_mgr, page_addr))
+			return -EEXIST;
+
+		nentry = kzalloc_obj(*nentry);
+		if (!nentry)
+			return -ENOMEM;
+
+		INIT_LIST_HEAD(&nentry->blocks);
+		nentry->addr = page_addr;
+		nentry->mode = XE_PAGE_OFFLINE_HARD;
+		nentry->last_seen = jiffies;
+
+		++vram_mgr->n_offlined_pages;
+		list_add_tail(&nentry->offlined_link, &vram_mgr->offlined_pages);
+	}
+
+	return 0;
+}
+
 static struct xe_vram_region *xe_ttm_vram_addr_to_region(struct xe_device *xe, u64 addr)
 {
 	struct xe_tile *tile;
@@ -1032,23 +1124,37 @@ static struct xe_vram_region *xe_ttm_vram_addr_to_region(struct xe_device *xe, u
 
 	for_each_tile(tile, xe, id) {
 		struct xe_vram_region *vr = tile->mem.vram;
+		u64 usable_end, phys_end;
 
 		if (!vr)
 			continue;
 
-		if (addr >= vr->dpa_base && addr < (vr->dpa_base + vr->usable_size))
+		usable_end = vr->dpa_base + vr->usable_size;
+		phys_end = vr->dpa_base + vr->actual_physical_size;
+
+		if (addr >= vr->dpa_base && addr < usable_end)
 			return vr;
 
-		/* CCS, GSM, or DSM — infrastructure zone, needs reset */
-		if (addr >= (vr->dpa_base + vr->usable_size) &&
-		    addr < (vr->dpa_base + vr->actual_physical_size))
+		if (addr >= usable_end && addr < phys_end) {
+			if (xe_tile_addr_is_stolen_reserved(tile, addr)) {
+				int ret;
+
+				/* Recording is itself a form of page-offline bookkeeping */
+				if (!xe_ras_get_enable_vram_page_offline(xe))
+					return ERR_PTR(-EOPNOTSUPP);
+
+				ret = xe_ttm_vram_record_stolen_reserved(vr, addr);
+				if (ret && ret != -EEXIST)
+					return ERR_PTR(ret);
+
+				return ERR_PTR(-EEXIST);
+			}
+
+			/* GSM / CCS / active stolen below WOPCM top -> trigger SBR */
 			return NULL;
+		}
 	}
 
-	/*
-	 * Return an explicit error pointer so the caller knows the addr
-	 * is invalid and should be ignored, NOT SBR.
-	 */
 	return ERR_PTR(-EOPNOTSUPP);
 }
 
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index 0e3081df0e7e..4bc0a25858d6 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -35,6 +35,7 @@ void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
 int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent);
 int xe_ttm_vram_inject_fault(struct xe_device *xe);
 int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
+bool xe_ttm_vram_stolen_reserved(struct xe_device *xe, u64 addr);
 
 static inline struct xe_ttm_vram_mgr_resource *
 to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
-- 
2.47.1

