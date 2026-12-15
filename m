Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2995606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 10:42:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FGHL6ioo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79B4010E2DA;
	Tue, 15 Dec 2026 10:42:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A87D10E2DA
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 10:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797331336; x=1828867336;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hQT+ifvFHsTOZX+EInvVSwSmKYycTCa4I0WUJfwfNyI=;
 b=FGHL6iooxG7zSTeJzITzTQU44H5PuKIheriDTUdX3bCPn06/3llkKHA6
 VP6EaGwrN607wBPHu7qAuNVwiNMSDRqLZ5ev6xLBxoKAdYCcTghgmCEUz
 jvdQRivXevjQsuC7zmKpe9GKFlB44+QZtNuJPCZNm4r2uyZT4eOBPCSh+
 yq6mq7y9QHPuBYWc0F0j7R/kYW19LB4VjxcePxs/loAr7GGek6FlEjJrD
 ts7H9E4xfGrTz4eeK5kOovAB6e2eLOaA4D+aOyHLT3e5n5uV8SmjZN2FM
 3loLRdnD0pjFvguf9I9yddpsf6Zwbe1lAFIQPIEOQp/7/tzSYAxD/0Lvn A==;
X-CSE-ConnectionGUID: GENcrcGmSwua/Wct4LoHnw==
X-CSE-MsgGUID: G/eKdND9Rras+Y/LKRjvVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6258939"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6258939"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:42:16 -0800
X-CSE-ConnectionGUID: AjYYpb2qT+CBzABnX3BhNA==
X-CSE-MsgGUID: Y2JDNAdfS+mnKXuwJwuzgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17216994"
Received: from gfx-coremm-kmd15.iind.intel.com ([10.223.55.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:42:14 -0800
From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: stable@vger.kernel.org, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v5 2/2] drm/xe/bo: Put the parent BO and VM last in
 xe_ttm_bo_destroy()
Date: Tue, 15 Dec 2026 16:07:48 +0530
Message-ID: <b0ec7aa457cb09c3c20fc63696582172033f7f6d.1797222296.git.sanjay.kumar.yadav@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797222296.git.sanjay.kumar.yadav@intel.com>
References: <cover.1797222296.git.sanjay.kumar.yadav@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_ttm_bo_destroy() puts the VM and the parent BO before it is done with
the device. Since drm_gpuvm holds a device reference, either put can
lead to the last device put, possibly from another context such as the
VM destroy worker, while xe_ttm_bo_destroy() still uses the device for
the vram_userfault lock.

Do both puts last.

v5:
- Add Cc: stable (Matt).

v4:
- Split out from the VM put fix.

Fixes: c2d72717e0a9 ("drm/gpuvm: take refcount on DRM device")
Cc: stable@vger.kernel.org
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..c098407286b9 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2097,6 +2097,8 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
 {
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct xe_device *xe = ttm_to_xe_device(ttm_bo->bdev);
+	struct xe_bo *parent = bo->parent_obj;
+	struct xe_vm *vm = NULL;
 	struct xe_tile *tile;
 	u8 id;
 
@@ -2118,10 +2120,7 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
 #endif
 
 	if (bo->vm && (xe_bo_is_user(bo) || bo->flags & XE_BO_FLAG_PAGETABLE))
-		xe_vm_put(bo->vm);
-
-	if (bo->parent_obj)
-		xe_bo_put(bo->parent_obj);
+		vm = bo->vm;
 
 	mutex_lock(&xe->mem_access.vram_userfault.lock);
 	if (!list_empty(&bo->vram_userfault_link))
@@ -2129,6 +2128,12 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
 	mutex_unlock(&xe->mem_access.vram_userfault.lock);
 
 	kfree(bo);
+
+	/* Either put may lead to the last device put, so don't use @xe after */
+	if (parent)
+		xe_bo_put(parent);
+	if (vm)
+		xe_vm_put(vm);
 }
 
 static void xe_gem_object_free(struct drm_gem_object *obj)
-- 
2.43.0

