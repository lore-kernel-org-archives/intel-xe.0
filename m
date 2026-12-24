Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516D6606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 03:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RJGxZ7GG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 095C310E6E2;
	Thu, 24 Dec 2026 03:54:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C44A410E426;
 Thu, 24 Dec 2026 03:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798084466; x=1829620466;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=mtYHLjHD5ldp7fbeGB7Z5I1q67wg9qiSVg9CWWHx9Kw=;
 b=RJGxZ7GGnkamceL4Y+ALxzD1joUDz2eL7WZKDsmKS2+xTeY5J7YLadeh
 5BfJhAouBbmYdgTTkGKJXJ9dzan/env7EcJ5Pgd5gxMs4xbKjVVSNfpIw
 sONbjxzVS8Jw8IVULiwiJr0YugWqAcETS836Kyk+1Lrx5HlBZykRLKjtK
 mGE6LRKKsfrMIExXF+MCShKM6wT2f364SBB0Vvn8pWme17yMwX2tDMt6s
 uyCdUOwb9W5UEw8PnCCBJ0CnSsdJbLKBDu+pwVzuyEXxjRa6BiazXH9nA
 m15YfBZYYAfrMV3Wcpo7fCSdRpmj2mEBk9KGZeYdb92Az1dkshF0CHjgR g==;
X-CSE-ConnectionGUID: F/psCT3mRaq/bDstvx6Tfg==
X-CSE-MsgGUID: AXm5WuHqRfKhyc+kB8kj2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7109126"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7109126"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:54:26 -0800
X-CSE-ConnectionGUID: HwThUBzATqSjuMZAC5dAxg==
X-CSE-MsgGUID: w1BMCYjRRUizuvJPmpy/tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="16080638"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa002.fm.intel.com with ESMTP; 23 Dec 2026 19:54:25 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH v2 1/4] drm/xe: Derive the initial FB stolen offset from its
 GGTT PTE
Date: Thu, 24 Dec 2026 09:24:09 +0530
Message-Id: <20261224035412.3035032-2-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224035412.3035032-1-suraj.kandpal@intel.com>
References: <20261224035412.3035032-1-suraj.kandpal@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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

