Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF2A606A334
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nqm/HNSK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B663E1128F6;
	Thu, 10 Dec 2026 11:45:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 128E31128F6
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 11:45:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796903141; x=1828439141;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:to:cc;
 bh=x72mfxavseuyCmM+0FfhMBurT+S4OXJO6srOU8+Sgow=;
 b=Nqm/HNSKAortMxhLmjkqtoXyg74kzmdnBetcuJx4IlvYjzmWH9omnZ/T
 HeNkz1fOIc8M75OHuD2OWyJEU98+ggRlCIGFgQPtBRigrx2TicdV89MSb
 ppuS2wrFoNqVc7gAV5jSyKXfqd37gqnjl3urJ7FdVnqDfgZmlVallb+qM
 rhcFEbK3kRfDXvKuH0YkjLbGXGGyFSeFmcLyPgJI1aX2rBOQJsMotYtJj
 s1ZhcUO4tpHnvaI7AAcn3Ys/Gt9oB6ruWO6r2ek/rkg/K4DsQXDQAnzJZ
 wfjaiTQu+8ZgSgAf9oI0tlPwTqKqI8oo/mI7M7Hrpet2GycjIeEdZftOY w==;
X-CSE-ConnectionGUID: WE5QVLy+TlaztQgqPXXCCw==
X-CSE-MsgGUID: pDf/AJ1oT26ui2SkWvnX4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="367682"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="367682"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:45:40 -0800
X-CSE-ConnectionGUID: EKkO37mCS8i1eE/6ysA2Wg==
X-CSE-MsgGUID: zg999a4qS9ywVvXQpvhtfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15679788"
Received: from abityuts-desk1.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.244.3])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:45:40 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Thu, 10 Dec 2026 11:45:00 +0000
Subject: [PATCH] drm/xe/vm: destroy BO VMAs synchronously on unbind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-xe-sync-bo-vma-destroy-v1-1-d87d6b4f8afd@intel.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQ5AMBBA4avIrE2iJfVzFbGoGsxCKx0RIu6us
 fwW7z0gFJkEuuyBSCcLB5+g8gzcav1CyFMy6EIbpYsGL0K5vcMx4LlZnEiOGG6s2oZaU9tSKQs
 p3iPNfP3jfnjfDzb3xepoAAAA
X-Change-ID: 20261208-xe-sync-bo-vma-destroy-498e967a311a
To: intel-xe@lists.freedesktop.org
Cc: Matthew Auld <matthew.auld@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Arvind Yadav <arvind.yadav@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In vm_bind_ioctl_ops_fini(), unbinding a BO VMA attaches two callbacks to
the unbind dma-fence that execute on separate workqueues: vma_destroy_cb()
queues xe_vma_destroy_late() onto xe_destroy_wq, while user_fence_cb()
queues user_fence_worker() onto xe->ordered_wq (and syncobj out-syncs
signal directly from the fence callback). When userspace unmaps a BO,
waits on the out-sync, closes the GEM handle, and queries VRAM usage, the
two paths race:

  CPU0 (user / ordered_wq)             CPU1 (xe_destroy_wq)
  ------------------------             --------------------
  /* unbind fence signals */
  user_fence_worker()
    /* signal */
  DRM_IOCTL_XE_WAIT_USER_FENCE returns
  DRM_IOCTL_GEM_CLOSE
    xe_bo_put(bo) /* kref 2 -> 1 */
  DRM_XE_DEVICE_QUERY_MEM_REGIONS
    /* BO still counted in used */
                                       vma_destroy_work_func()
                                         xe_vma_destroy_late()
                                           xe_bo_put(bo) /* kref 1 -> 0 */

As a result, DRM_XE_DEVICE_QUERY_MEM_REGIONS intermittently reports
freed BOs as still occupying VRAM after GEM_CLOSE has returned.

It doesn't look like we need the extra indirection and can destroy
BO VMAs synchronously, deferring only non-BO VMAs onto the unbind
fence. BO VMAs already have the fences attached to their dma_resv
by xe_pt_update_ops_run(), so TTM already keeps the backing store
alive until the GPU is done, while dropping the VMA's BO reference
upfront allows GEM_CLOSE to release the VRAM when the unbind fence has
signalled, giving more reliable VRAM usage reporting, especially for
single-process workloads.

Alternative idea is some kind of extra flush when querying
DRM_XE_DEVICE_QUERY_MEM_REGIONS.

Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Arvind Yadav <arvind.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c       | 9 ++++++++-
 drivers/gpu/drm/xe/xe_vm_types.h | 2 +-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca556..29b50eb30eb7 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -1368,7 +1368,14 @@ static void xe_vma_destroy(struct xe_vma *vma, struct dma_fence *fence)
 	}
 
 	xe_vm_assert_held(vm);
-	if (fence) {
+	/*
+	 * BO VMAs already have the unbind / TLB-invalidation fence(s) attached
+	 * to the BO's dma_resv, so TTM will keep the backing store alive until
+	 * the GPU is done. Destroy BO VMAs synchronously so the VMA's BO
+	 * reference does not race with userspace waiting on the unbind fence
+	 * and calling GEM_CLOSE.
+	 */
+	if (fence && !bo) {
 		int ret = dma_fence_add_callback(fence, &vma->destroy_cb,
 						 vma_destroy_cb);
 
diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
index 9e11c1142c3c..7fec2fe978e4 100644
--- a/drivers/gpu/drm/xe/xe_vm_types.h
+++ b/drivers/gpu/drm/xe/xe_vm_types.h
@@ -128,7 +128,7 @@ struct xe_vma {
 	union {
 		/** @destroy_cb: callback to destroy VMA when unbind job is done */
 		struct dma_fence_cb destroy_cb;
-		/** @destroy_work: worker to destroy this BO */
+		/** @destroy_work: worker to destroy non-BO VMA */
 		struct work_struct destroy_work;
 	};
 

---
base-commit: f055ffb5a80087df29113c38075a2dbfb29a8b34
change-id: 20261208-xe-sync-bo-vma-destroy-498e967a311a

