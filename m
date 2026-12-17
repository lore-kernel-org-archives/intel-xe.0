Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5D1606A333
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 15:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HDwXiX6t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3171A1131E1;
	Thu, 17 Dec 2026 15:50:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FDF61131F3
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 15:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797522638; x=1829058638;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=ozPSPrsCJe5aCT0s48VzH7zRiNfB3IQ5A0cPXgMwydk=;
 b=HDwXiX6tar4uSczQNb7UbD3ivZQvaozP3Ar/gKnULwPMnito0w9EUiXM
 lUDsVRLeVUx7OZc4xITid0VzSmEk6OSTFJBbQ6qQzZ04O+RiMolO3bR4P
 QQX9dwWsVh84WihF5ukHKOEdIZpol5DoymizLI83dZO0zsKCWw+pNv41W
 yRQMJGO57nSZoq2QweWA8j5ORQzdcS/GoytKIFbA5Ixezun2gmFX8MD6K
 CN5yDJLRGoUUZLYZMFZr38o+AOOH35TVoAeo1ksafX9QVWuWN3cUAking
 5pXL65cq8vBAIJT4Q1jppQPuObrWncl1aEgxLG5WR7i+fe8ii3M+dvHjv A==;
X-CSE-ConnectionGUID: znP+6M+BSMu38/uDOU/0dw==
X-CSE-MsgGUID: ysYV6JDvTbmePWMIUZkG+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6525840"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6525840"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:36 -0800
X-CSE-ConnectionGUID: MjU4QBSrQFGg7BU0c9R1zg==
X-CSE-MsgGUID: muce5gJWT9OxQk8q+G4gyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17591774"
Received: from zzombora-mobl1 (HELO [192.168.0.182]) ([10.245.244.46])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 07:50:36 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Thu, 17 Dec 2026 15:49:36 +0000
Subject: [PATCH v3 5/6] drm/xe/dma-buf: reject mapping VRAM-pinned BOs for
 non-p2p importers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drm-tip-v3-5-dba2e94b3d37@intel.com>
References: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
In-Reply-To: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Matthew Auld <matthew.auld@intel.com>
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a BO with VRAM and system placements is pinned in VRAM (for example
for scanout or by a P2P importer), a dynamic non-P2P importer passes
xe_dma_buf_attach() because xe_bo_can_migrate(bo, XE_PL_TT) is true. In
xe_dma_buf_map(), the !xe_bo_is_pinned(bo) guard skips migration and
falls through to xe_ttm_vram_mgr_alloc_sgt(), returning a PCIe P2P BAR
sg_table to an importer that does not support P2P DMA.

Drop the !xe_bo_is_pinned(bo) guard in xe_dma_buf_map():
xe_bo_migrate_tt_sticky() already returns 0 when the BO is pinned in
XE_PL_TT and -EBUSY when pinned in VRAM, while xe_bo_validate() already
returns 0 early for pinned BOs.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: stable@vger.kernel.org # v6.12+
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_dma_buf.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 16cc73572f75..883fb462b6b0 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -134,7 +134,7 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 	struct xe_bo *bo = gem_to_xe_bo(obj);
 	struct drm_exec *exec = XE_VALIDATION_UNSUPPORTED;
 	struct sg_table *sgt;
-	int r = 0;
+	int r;
 
 	if (xe_bo_is_purged(bo))
 		return ERR_PTR(-ENOENT);
@@ -142,15 +142,13 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 	if (!attach->peer2peer && !xe_bo_can_migrate(bo, XE_PL_TT))
 		return ERR_PTR(-EOPNOTSUPP);
 
-	if (!xe_bo_is_pinned(bo)) {
-		if (!attach->peer2peer)
-			r = xe_bo_migrate_tt_sticky(bo, XE_BO_STICKY_TT_DMABUF,
-						    NULL, exec);
-		else
-			r = xe_bo_validate(bo, NULL, false, exec);
-		if (r)
-			return ERR_PTR(r);
-	}
+	if (!attach->peer2peer)
+		r = xe_bo_migrate_tt_sticky(bo, XE_BO_STICKY_TT_DMABUF,
+					    NULL, exec);
+	else
+		r = xe_bo_validate(bo, NULL, false, exec);
+	if (r)
+		return ERR_PTR(r);
 
 	switch (bo->ttm.resource->mem_type) {
 	case XE_PL_TT:

-- 
2.56.1

