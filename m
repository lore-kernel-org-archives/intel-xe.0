Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C94606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 03:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NHPkysNt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A0F210E28E;
	Wed, 23 Dec 2026 03:24:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFF8010E28E
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 03:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797996291; x=1829532291;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=PtgGgmPC3aOfm0ryn0UpvVxBgxRyO1ajBPLV1lUUIok=;
 b=NHPkysNtFICofDNqH9RHgfqj6lMDWz/PlVitChCUKALktaYF1W9AfqcA
 HrdKvQ+bv0ukHyyFn3+M58RBdCtWo+/I6x/d/dENWo1Xe4L7lhR2fs8mB
 dNwVDLQie8ri1ENf1wCWLogOeWaf3faAS/vj1qz6oWOYIqOhmogQen/Pj
 14j11A5JmNxychCNK9VyiVOI2N23LB4SaxnDqy8kcOglReuScZKjVF8fD
 K0ghT49fN9FiNAVU/80KKH/TdEEZXJiiLtd7qdgWESmWCUVtGsjM+QNiC
 hLk99jDzOftnUi+WW5YQiMehPmjsUFx6kVSHPjz7DPXTOwBZByV51sTyT w==;
X-CSE-ConnectionGUID: K4y5bvI4RUmSMKUXHzF7vg==
X-CSE-MsgGUID: mNJkp/VMS3meAbKjddQ+VA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6969730"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6969730"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 19:24:51 -0800
X-CSE-ConnectionGUID: mBu2csgkQ1KUOQDtY6cZDA==
X-CSE-MsgGUID: DFy6AEvlQWaH824X8b4Njg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19744699"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 19:24:49 -0800
From: Varun Gupta <varun.gupta@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 himal.prasad.ghimiray@intel.com, arvind.yadav@intel.com
Subject: [PATCH v2] drm/xe/svm: Avoid drm_pagemap_put() on xe_pagemap_create()
 failure
Date: Wed, 23 Dec 2026 08:54:38 +0530
Message-ID: <20261223032437.2992500-2-varun.gupta@intel.com>
X-Mailer: git-send-email 2.43.0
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

When xe_pagemap_create() fails after drm_pagemap_init(), the error path
releases any acquired resources and then calls drm_pagemap_put(), which
invokes xe_pagemap_destroy_work() and attempts to unmap pages, release
the memory region, and release the owner again, triggering devres
warnings and a duplicate owner release.

Move drm_pagemap_init() after devm_memremap_pages() so failure paths
unwind directly without calling drm_pagemap_put(). Since dpagemap.drm
is not yet set during drm_pagemap_acquire_owner(), update
xe_peer_to_dev() to use xpagemap->vr->xe->drm.dev instead.

v2: Move drm_pagemap_init() after devm_memremap_pages() instead of
    special-casing xe_pagemap_destroy_work() (Himal).

Suggested-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Fixes: 8a52f4d9b1ef ("drm/xe: Use the drm_pagemap cache and shrinker")
Cc: <stable@vger.kernel.org>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
---
 drivers/gpu/drm/xe/xe_svm.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57..45f88430376f 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -881,7 +881,7 @@ static void xe_svm_put_pagemaps(struct xe_vm *vm)
 static struct device *xe_peer_to_dev(struct drm_pagemap_peer *peer)
 {
 	if (peer->private == XE_PEER_PAGEMAP)
-		return container_of(peer, struct xe_pagemap, peer)->dpagemap.drm->dev;
+		return container_of(peer, struct xe_pagemap, peer)->vr->xe->drm.dev;
 
 	return container_of(peer, struct xe_vm, svm.peer)->xe->drm.dev;
 }
@@ -1962,15 +1962,11 @@ static struct xe_pagemap *xe_pagemap_create(struct xe_device *xe, struct xe_vram
 	xpagemap->vr = vr;
 	xpagemap->peer.private = XE_PEER_PAGEMAP;
 
-	err = drm_pagemap_init(dpagemap, pagemap, &xe->drm, &xe_drm_pagemap_ops);
-	if (err)
-		goto out_no_dpagemap;
-
 	res = devm_request_free_mem_region(dev, &iomem_resource,
 					   vr->usable_size);
 	if (IS_ERR(res)) {
 		err = PTR_ERR(res);
-		goto out_err;
+		goto out_free;
 	}
 
 	err = drm_pagemap_acquire_owner(&xpagemap->peer, &xe_owner_list,
@@ -1989,18 +1985,21 @@ static struct xe_pagemap *xe_pagemap_create(struct xe_device *xe, struct xe_vram
 		err = PTR_ERR(addr);
 		goto out_no_pages;
 	}
+
+	err = drm_pagemap_init(dpagemap, pagemap, &xe->drm, &xe_drm_pagemap_ops);
+	if (err)
+		goto out_no_dpagemap;
+
 	xpagemap->hpa_base = res->start;
 	return xpagemap;
 
+out_no_dpagemap:
+	devm_memunmap_pages(dev, pagemap);
 out_no_pages:
 	drm_pagemap_release_owner(&xpagemap->peer);
 out_no_owner:
 	devm_release_mem_region(dev, res->start, res->end - res->start + 1);
-out_err:
-	drm_pagemap_put(dpagemap);
-	return ERR_PTR(err);
-
-out_no_dpagemap:
+out_free:
 	kfree(xpagemap);
 	return ERR_PTR(err);
 }
-- 
2.43.0

