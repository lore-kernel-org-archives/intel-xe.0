Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784F6606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 08:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iyFutTjv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37E1210E55E;
	Wed,  9 Dec 2026 08:49:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 079A010E55E
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 08:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796806174; x=1828342174;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=dClrY9NVF8x7fADX/xYloyLTo89d/9e8kKZ+wBfL24o=;
 b=iyFutTjvBVmF5hvyCItAPvSUFw8NYSNjC5qZsZxee3P0TNif9398Z+m5
 B4Q9UJUhTvXyCdpnkKz7q5TZnJJFfhdYd7b+89vCkToNpW1JtjGCG7qe1
 Ot9Q/jbQcLBLiEd0kfNgUbetMIFw2nre377hMdzDZsqEqOdttqSOtZ9Xu
 0t1qcGFB6w6ZyWOmpN/jDi1+oq43tsRMMwBesWMYD6DbYkzSvUi024xJQ
 6VZ4BxDqVz3kSfcd0NohmdO+y+ht1/wMEMTYX0DgGpc3M7VNbW9LEPQbk
 PmxN3qYr34bPp/kbLfCrDHRMY7kKhwaetowlTV1FYMFPU3afAnI7tW101 w==;
X-CSE-ConnectionGUID: k1CMpY3wRRC72pFXixHL3w==
X-CSE-MsgGUID: uL1+FNSFTp6+nEEDQfVN4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="296560"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="296560"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:49:33 -0800
X-CSE-ConnectionGUID: ak+7eBFNSP+tvaByY4+U7Q==
X-CSE-MsgGUID: AaEtYnNyRP2qaXjeAXmuZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16847558"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:49:30 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 aravind.iddamsetty@intel.com, Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH] drm/xe/ras: Record stolen reserved bad pages without
 triggering SBR
Date: Wed,  9 Dec 2026 14:19:21 +0530
Message-ID: <20261209084922.293549-2-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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

Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_regs.h    |   1 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 108 +++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |   1 +
 3 files changed, 102 insertions(+), 8 deletions(-)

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
index c3d2bccaa695..f2158be3758f 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -967,6 +967,85 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
 	return 0;
 }
 
+static u64 xe_tile_stolen_top(struct xe_tile *tile)
+{
+	u64 pavpc = xe_mmio_read64_2x32(&tile->mmio, STOLEN_RESERVED);
+	u64 wopcm_base = pavpc & WOPCM_BASE_MASK;
+	u32 size_bits = REG_FIELD_GET(WOPCM_SIZE_MASK, pavpc);
+	u64 wopcm_size = (u64)SZ_1M << size_bits;
+
+	return wopcm_base + wopcm_size;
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
+	stolen_top = vr->dpa_base + xe_tile_stolen_top(tile);
+	return addr >= stolen_top;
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
+	u64 page_addr = ALIGN_DOWN(addr, PAGE_SIZE);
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
+		list_add_tail(&nentry->offlined_link, &vram_mgr->offlined_pages);
+	}
+
+	return 0;
+}
+
 static struct xe_vram_region *xe_ttm_vram_addr_to_region(struct xe_device *xe, u64 addr)
 {
 	struct xe_tile *tile;
@@ -974,23 +1053,36 @@ static struct xe_vram_region *xe_ttm_vram_addr_to_region(struct xe_device *xe, u
 
 	for_each_tile(tile, xe, id) {
 		struct xe_vram_region *vr = tile->mem.vram;
+		u64 usable_end, phys_end, gsm_base;
 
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
+				int ret = xe_ttm_vram_record_stolen_reserved(vr, addr);
+
+				if (ret && ret != -EEXIST)
+					return ERR_PTR(ret);
+
+				return ERR_PTR(-EEXIST);
+			}
+
+			gsm_base = vr->dpa_base + xe_mmio_read64_2x32(&tile->mmio, GSMBASE);
+			if (addr >= gsm_base)
+				return NULL; /* Within [gsm_base, stolen_top) -> trigger SBR */
+
+			/* CCS / lower infrastructure -> trigger SBR */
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
index 3c1f1f8b8061..2b3ea6af2433 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -33,6 +33,7 @@ void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
 			  u64 *used, u64 *used_visible);
 int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent);
 int xe_ttm_vram_inject_fault(struct xe_device *xe);
+bool xe_ttm_vram_stolen_reserved(struct xe_device *xe, u64 addr);
 
 static inline struct xe_ttm_vram_mgr_resource *
 to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
-- 
2.52.0

