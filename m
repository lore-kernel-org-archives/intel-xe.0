Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B246A606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 06:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q6P4bBhY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79E7E10E400;
	Wed, 23 Dec 2026 06:52:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D494A10E033
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 06:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798008768; x=1829544768;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=zAl0Yg6goh2ZNXVVtOp/UOJMIPOS89he4bnuitaX42c=;
 b=Q6P4bBhYO3raCK5NMfj0y2PlAqhobF7TIuqy7ptdaAeOO4UKavt+s7fX
 ItXI8jwj0GfNd2UOkt3kU8ZxPVJktEjL/8xwGuKnr7JVRlzZWzLU5xyQ0
 pmmqVCP03PcIfD77MYmW7Ui8JIrnQ27MsjDZeEYShwar7b81tD2ZOrlLD
 FtEkTG0m1j3clM1S87WdG8wclwcB1hHynlORoBOP/EVxjALiZE3iAL/Tj
 rtFap5GY736k0fnHnNu9ndRHMT+g68okt0xfaOdw9q9KRwylLIIX6BuKs
 cndsYbmlaHZBftU/VkJJ3c8bk9LKBavHzK5gl79+coKk5+4L4DGyK/PRy Q==;
X-CSE-ConnectionGUID: 5YwKGlfOSs6KuV9qbKd/yw==
X-CSE-MsgGUID: gnywWaRBS9WJtFC+206gNA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7094282"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7094282"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:52:48 -0800
X-CSE-ConnectionGUID: PM0uIQ4oRtO1GEIFqvGVhg==
X-CSE-MsgGUID: E9N7u6GuSuanJtbmVLjWKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16066713"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:52:46 -0800
From: Varun Gupta <varun.gupta@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 himal.prasad.ghimiray@intel.com, arvind.yadav@intel.com
Subject: [PATCH v3] drm/xe/svm: Avoid drm_pagemap_put() on xe_pagemap_create()
 failure
Date: Wed, 23 Dec 2026 12:22:30 +0530
Message-ID: <20261223065230.579895-2-varun.gupta@intel.com>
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
is not yet set during drm_pagemap_acquire_owner(), store the xe device
in struct xe_pagemap and use it in xe_peer_to_dev() instead.

v2: Move drm_pagemap_init() after devm_memremap_pages() instead of
    special-casing xe_pagemap_destroy_work() (Himal).
v3: Use xpagemap->xe in xe_peer_to_dev(); vr may be freed before
    destroy_wq is drained. (Sashiko)

Suggested-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Fixes: 8a52f4d9b1ef ("drm/xe: Use the drm_pagemap cache and shrinker")
Cc: <stable@vger.kernel.org>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
---
 drivers/gpu/drm/xe/xe_svm.c | 22 +++++++++++-----------
 drivers/gpu/drm/xe/xe_svm.h |  2 ++
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57..bdd5cfb38e83 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -881,7 +881,7 @@ static void xe_svm_put_pagemaps(struct xe_vm *vm)
 static struct device *xe_peer_to_dev(struct drm_pagemap_peer *peer)
 {
 	if (peer->private == XE_PEER_PAGEMAP)
-		return container_of(peer, struct xe_pagemap, peer)->dpagemap.drm->dev;
+		return container_of(peer, struct xe_pagemap, peer)->xe->drm.dev;
 
 	return container_of(peer, struct xe_vm, svm.peer)->xe->drm.dev;
 }
@@ -1960,17 +1960,14 @@ static struct xe_pagemap *xe_pagemap_create(struct xe_device *xe, struct xe_vram
 	dpagemap = &xpagemap->dpagemap;
 	INIT_WORK(&xpagemap->destroy_work, xe_pagemap_destroy_work);
 	xpagemap->vr = vr;
+	xpagemap->xe = xe;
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
@@ -1989,18 +1986,21 @@ static struct xe_pagemap *xe_pagemap_create(struct xe_device *xe, struct xe_vram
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
diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
index ffc1cc808102..9c013dcf10a7 100644
--- a/drivers/gpu/drm/xe/xe_svm.h
+++ b/drivers/gpu/drm/xe/xe_svm.h
@@ -80,6 +80,7 @@ static inline void xe_svm_range_put(struct xe_svm_range *range)
  * @peer: Used for pagemap owner computation.
  * @hpa_base: The host physical address base for the managemd memory.
  * @vr: Backpointer to the xe_vram region.
+ * @xe: Backpointer to the xe device.
  */
 struct xe_pagemap {
 	struct dev_pagemap pagemap;
@@ -88,6 +89,7 @@ struct xe_pagemap {
 	struct drm_pagemap_peer peer;
 	resource_size_t hpa_base;
 	struct xe_vram_region *vr;
+	struct xe_device *xe;
 };
 
 /**
-- 
2.43.0

