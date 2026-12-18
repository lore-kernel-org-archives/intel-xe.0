Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63487606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 21:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OeH3EeZb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B4BC10E176;
	Fri, 18 Dec 2026 21:47:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6F5C10EB38
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 21:47:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797630430; x=1829166430;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/erlNZ5XRb9/xiLEsGOFyCopORfSTQI7I16p/CDkB6Y=;
 b=OeH3EeZb4Xpt1TFKllmK6Fkk/STYpr7xwlBf4ZzC66MSh4TU7kTUnSdo
 XgLf1c/KtaPnhybm3/PLHNyAeG32VWXNy/6rPulGoPMRQzl5gxA7a98aO
 LncuVCLgjSXdZuGG1DRJb2VvwZMLxlkuviKgknHkZA0GfFmTDZ8Tb7AVA
 Ozzd8Sj0PK7BwGBnF3spv/hvaOX2G6VM6QCKGYn9aAKUbZO5+ddXOGOvK
 DyZPXp3VEhXWwrNqaAyNuJuMVG4eQghRaC1e6VDw363KlQqkjRMxXFlN2
 hfB3yZhiwhFfgUPICcvbvWkfUMgbriKyQzp8a4xMlBG9otMsV2R4Sr094 A==;
X-CSE-ConnectionGUID: 1fYOxIk2SVOKXP8DOrb55w==
X-CSE-MsgGUID: b7+Cx5llRn+x10Zc61Gmqg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670377"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670377"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 13:47:04 -0800
X-CSE-ConnectionGUID: Yvv7tohTQjm1aWoKgCzKEg==
X-CSE-MsgGUID: 5AVTe/qOT9SD9gKX/jYa8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18029606"
Received: from unknown (HELO DUT4463ARLHx.fm.intel.com) ([10.105.10.112])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 13:47:04 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, leonro@nvidia.com, logang@deltatee.com,
 jgg@ziepe.ca, lukas@wunner.de, m.szyprowski@samsung.com,
 robin.murphy@arm.com, Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 2/4] drm/xe: Clear xe_tt->sg when unmapping a dma-buf in
 xe_bo_move_dmabuf()
Date: Fri, 18 Dec 2026 21:47:03 +0000
Message-ID: <20261218214701.316110-8-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218214701.316110-6-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_bo_move_dmabuf() unmaps the old attachment and clears ttm_bo->sg but
leaves xe_tt->sg pointing at the freed table. If the following map fails,
xe_bo_sg() returns the stale pointer and xe_bo_dma_unmap_pinned(), seeing
ttm_bo->sg NULL, unmaps and frees it again.

Clear both together, as the other dma-buf unmap paths already do.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..6ce04e409298 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -874,6 +874,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 				      false, MAX_SCHEDULE_TIMEOUT);
 		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
 		ttm_bo->sg = NULL;
+		xe_tt->sg = NULL;
 	}
 
 	if (new_res->mem_type == XE_PL_SYSTEM)
@@ -882,6 +883,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 	if (ttm_bo->sg) {
 		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
 		ttm_bo->sg = NULL;
+		xe_tt->sg = NULL;
 	}
 
 	sg = dma_buf_map_sgt(attach, DMA_BIDIRECTIONAL);
-- 
2.43.0

