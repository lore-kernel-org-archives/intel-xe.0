Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23016606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IM8XQ3+v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D02B910E36F;
	Wed, 23 Dec 2026 09:40:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40D8A10E330;
 Wed, 23 Dec 2026 09:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798018796; x=1829554796;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PDLMxz3B0M/gECWHqAZCMCGwLzkWntJ3LiPbE6UZohU=;
 b=IM8XQ3+vNfgpTIlUyRl7iyKFMwIMNrJcEeBNAzlyGzQgzFk//QGCxHAH
 MxvkiLiGXdbuKrXYyteAr2AsfkmH+bjN5/SR+pRkkh7Ox2krqEXoixVjX
 N6lzKloRm5QMGTg785d2qD+c3J6aotMgvV7Lis3Dr0kW0CSorzW6kNmyq
 CmW0Ae6hkp52nMC8PEfuo3TUDrgbNrULci4V9pALlVeTQ/hwjRXT54cN7
 f+FKTXYb72OuVrid6oAdBXXhiATSVaSCZDgs2AxEcku5Vvyap/Fl6BKOz
 2uUheVTGlfKLf4xqGK9nvUu0MB8XC3VEB7ruKyevn2YCdnoo1o34OYHyB Q==;
X-CSE-ConnectionGUID: PNZymXNBQaCV6zuzoqoYrA==
X-CSE-MsgGUID: 0IDxUJ6cRAGvbcIAK7N0Zg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="240275"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="240275"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:39:56 -0800
X-CSE-ConnectionGUID: j2iklP0aTvqXunwbs8cvVQ==
X-CSE-MsgGUID: yXtMlzIPTXGrTW08jcb6og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16101049"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 01:39:54 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: imre.deak@intel.com, ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 1/4] drm/xe: Derive the initial FB stolen offset from its GGTT
 PTE
Date: Wed, 23 Dec 2026 15:09:44 +0530
Message-Id: <20261223093947.2381297-2-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223093947.2381297-1-suraj.kandpal@intel.com>
References: <20261223093947.2381297-1-suraj.kandpal@intel.com>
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

On integrated platforms the BIOS FB takeover assumes the GOP mapped
the framebuffer 1:1, i.e. that its GGTT address is also its offset in
stolen memory, and hands the GGTT address straight to the fixed stolen
placement. Nothing guarantees that. On NVL the GOP maps a 3840x2160 FB
at GGTT 0xfdc00000 while stolen is only 112 MiB, so the placement can
never be satisfied:

  Failed to create bo phys_base=0x00000000fdc00000 size 33177600 with flags 430: -12

Both primary planes then get disabled instead of inheriting the BIOS
FB, and nothing in stolen is reserved for the pages that are still
being scanned out.

i915 already handles this in initial_plane_phys() by reading the PTE
and subtracting the start of the memory region. Do the same here: mask
the address out of the PTE (dropping the PAT bits), subtract
xe_ttm_stolen_gpu_offset() (GSMBASE relative with LMEMBAR, the physical
DSM base before that) and check that the FB lies within stolen. If the
GOP did map the FB 1:1 the result is unchanged.

As on dgfx, the BO gets a new GGTT binding and
skl_fixup_initial_plane_config() points PLANE_SURF at it right away.

Fixes: 44e694958b95 ("drm/xe/display: Implement display support")
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/xe/display/xe_initial_plane.c | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/display/xe_initial_plane.c b/drivers/gpu/drm/xe/display/xe_initial_plane.c
index d44272502dee..64993c7c0248 100644
--- a/drivers/gpu/drm/xe/display/xe_initial_plane.c
+++ b/drivers/gpu/drm/xe/display/xe_initial_plane.c
@@ -85,7 +85,7 @@ initial_plane_bo(struct xe_device *xe,
 			    &phys_base);
 	} else {
 		struct ttm_resource_manager *stolen;
-		u64 pte;
+		u64 pte, dma_addr, stolen_base, stolen_size;
 
 		stolen = ttm_manager_type(&xe->ttm, XE_PL_STOLEN);
 		if (!stolen) {
@@ -100,8 +100,25 @@ initial_plane_bo(struct xe_device *xe,
 			return NULL;
 		}
 
-		phys_base = base;
+		dma_addr = pte & XE_PAGE_ADDR_MASK(XE_PTE_SHIFT);
+		stolen_base = xe_ttm_stolen_gpu_offset(xe);
+		stolen_size = stolen->size << PAGE_SHIFT;
+
+		if (dma_addr < stolen_base ||
+		    dma_addr - stolen_base + size > stolen_size) {
+			drm_err(&xe->drm,
+				"Initial plane programming using invalid range, dma_addr=0x%llx size=0x%x (stolen 0x%llx-0x%llx)\n",
+				dma_addr, size, stolen_base,
+				stolen_base + stolen_size - 1);
+			return NULL;
+		}
+
+		phys_base = dma_addr - stolen_base;
 		flags |= XE_BO_FLAG_STOLEN;
+
+		drm_dbg_kms(&xe->drm,
+			    "Initial plane dma_addr=0x%llx phys_base=%pa (stolen)\n",
+			    dma_addr, &phys_base);
 	}
 
 	bo = xe_bo_create_pin_map_at_novm(xe, tile0, size, phys_base,
-- 
2.34.1

