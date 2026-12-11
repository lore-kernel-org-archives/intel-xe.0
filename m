Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411ED606A325
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 00:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jguQurNS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C80110E25B;
	Fri, 11 Dec 2026 00:11:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4408210E4EB
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 00:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796947859; x=1828483859;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RYnzW+VWMFUCUobKCr3k4V/41ntgTok78NAbC07Ajrw=;
 b=jguQurNSM52O+Xib8wwu8oA2453vk8XZy8LJwm+rXVjtUw5lFUNIkFv1
 k+HDS7PKl6PiAlEh0tAOfPXkM9PlIU8v+63h1Hf3TynZ0WMtCV/lPc93i
 9hec6dBgVYgQ2oJzVskrJ2tCK92x8Eu+KMNbdimk4ps7F8iBY6ruWckSF
 AXlke68Lfs6tFpYOLJWejtKN1QXk8uxu945v3cGJnn+3AWBlUU+esFCtZ
 s5KZ4MElGhy4JDL9cDWZfq33xXOtVHVvtQW+73RLyBYwxtbuDfxKUo6kO
 thQS2Q3wJk6cZ2UNea7L3/PX37rvEEK3rydefaIILzdnNq1dToF5bv7Hs w==;
X-CSE-ConnectionGUID: weRKmFsvQUOuixBkc7KFng==
X-CSE-MsgGUID: YHcFi2EESRmBGida0lNAZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5867146"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5867146"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 16:10:43 -0800
X-CSE-ConnectionGUID: 0KWyPd4YRuaDt7P7Qcx+0g==
X-CSE-MsgGUID: RHa2OpgvT8OP9oxNFOGDgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15829076"
Received: from dut6290acmr.fm.intel.com ([10.36.24.111])
 by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 16:10:42 -0800
From: Brian Nguyen <brian3.nguyen@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com,
	Brian Nguyen <brian3.nguyen@intel.com>
Subject: [PATCH v2 6/6] drm/xe: Allow VMs to be created with their own TLB
 invalidations
Date: Thu, 10 Dec 2026 16:10:48 -0800
Message-ID: <20261211001041.2772922-14-brian3.nguyen@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211001041.2772922-8-brian3.nguyen@intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add xe_vm_create_tlb_inval() to create a kernel VM with a given mask of
TLB invalidations, rather than the mask of all the GTs' TLB
invalidations used by xe_vm_create(). The TLB invalidations in the mask
must already be registered with xe_tlb_inval_init_common().

This is in preparation for a future use case; there is no in-tree user
yet.

Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c | 29 +++++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_vm.h |  2 ++
 2 files changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index 471c49f6f793..3939de7f67d7 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -1733,7 +1733,8 @@ static void xe_vm_init_prove_locking(struct xe_device *xe, struct xe_vm *vm)
 	up_read(&vm->exec_queues.lock);
 }
 
-struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
+static struct xe_vm *__xe_vm_create(struct xe_device *xe, u32 flags,
+				    u32 tlb_inval_mask, struct xe_file *xef)
 {
 	struct drm_gem_object *vm_resv_obj;
 	struct xe_validation_ctx ctx;
@@ -1757,7 +1758,7 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
 
 	vm->size = 1ull << xe->info.va_bits;
 	vm->flags = flags;
-	vm->tlb_inval_mask = xe_tlb_inval_gt_mask(xe);
+	vm->tlb_inval_mask = tlb_inval_mask;
 
 	if (xef)
 		vm->xef = xe_file_get(xef);
@@ -1954,6 +1955,30 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
 	return ERR_PTR(err);
 }
 
+struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
+{
+	return __xe_vm_create(xe, flags, xe_tlb_inval_gt_mask(xe), xef);
+}
+
+/**
+ * xe_vm_create_tlb_inval() - Create a VM with its own TLB invalidations
+ * @xe: The xe device
+ * @flags: VM creation flags
+ * @tlb_inval_mask: Mask of the TLB invalidations caching the page tables
+ *
+ * Same as xe_vm_create() for a kernel VM, but with its own TLB invalidations.
+ *
+ * Return: The VM on success, ERR_PTR on failure.
+ */
+struct xe_vm *xe_vm_create_tlb_inval(struct xe_device *xe, u32 flags,
+				     u32 tlb_inval_mask)
+{
+	xe_assert(xe, tlb_inval_mask);
+	xe_assert(xe, !(tlb_inval_mask & ~xe_tlb_inval_all_mask(xe)));
+
+	return __xe_vm_create(xe, flags, tlb_inval_mask, NULL);
+}
+
 static void xe_vm_close(struct xe_vm *vm)
 {
 	struct xe_device *xe = vm->xe;
diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
index 06552efafba1..7baf7385b5b8 100644
--- a/drivers/gpu/drm/xe/xe_vm.h
+++ b/drivers/gpu/drm/xe/xe_vm.h
@@ -42,6 +42,8 @@ struct xe_svm_range;
 struct drm_exec;
 
 struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef);
+struct xe_vm *xe_vm_create_tlb_inval(struct xe_device *xe, u32 flags,
+				     u32 tlb_inval_mask);
 
 struct xe_vm *xe_vm_lookup(struct xe_file *xef, u32 id);
 int xe_vma_cmp_vma_cb(const void *key, const struct rb_node *node);
-- 
2.43.0

