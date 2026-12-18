Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494FA606A683
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 16:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EiOHB5XS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F89D11387A;
	Fri, 18 Dec 2026 16:27:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A91A611387A
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 16:27:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797611221; x=1829147221;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=dpeyrMDve+wJKGpi7TbV1x2a1bUhl/Q1lDCJiChWAcc=;
 b=EiOHB5XSVGXhrf0LrlF4uTorZCOrIu8IA1wobo2YBPHkoejcnc9z+YYw
 MHqhYiS23s1BrdmUuhp9nVXvDLxWu40CvtYUx1zNoZ2wbIgJ/sU9ohuIB
 A4kQ/L+TkIzxFZU2K50CW6ketxNe+H1qSD+JsF638BY5gYx62jPiSQ6jl
 wpG+BjICvjGu9c7IuOfA9HcaOipjjbB1u4Epz9Y31GfCydUcPNvmnSk4R
 53KyiBQbHIufH7ODarUa/wvOXFuL4WvjIL9/rT/1S4p+/v+QymBwewlES
 muCzOylIBpfz3xrAhENsz8QJnuAjM95YUUQjBvvAeZv57tPxCVuJQ6L5C Q==;
X-CSE-ConnectionGUID: Expy8kKjTQKOUdSe7slC9g==
X-CSE-MsgGUID: QnHrkFHlSVev+IsM2wK6QQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6713305"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6713305"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 08:27:00 -0800
X-CSE-ConnectionGUID: GOwz/lT4RaS4YgParj4bEg==
X-CSE-MsgGUID: 1mxo+LfySceeTOFnTkce4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18090785"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa005.fm.intel.com with ESMTP; 18 Dec 2026 08:26:59 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH] [DO NOT REVIEW] [CI ONLY]: drm/xe/svm: Bound -EBUSY retries
 from get_pages like userptr
Date: Fri, 18 Dec 2026 22:02:08 +0530
Message-ID: <20261218163207.1587631-2-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_device_sysfs.c    |  2 ++
 drivers/gpu/drm/xe/xe_pagefault.c       | 25 +++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_pagefault_types.h |  5 +++++
 drivers/gpu/drm/xe/xe_svm.c             | 14 ++++++++++----
 drivers/gpu/drm/xe/xe_vm.c              |  3 ++-
 5 files changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c b/drivers/gpu/drm/xe/xe_device_sysfs.c
index 62ecd4009a20..57fe1925900b 100644
--- a/drivers/gpu/drm/xe/xe_device_sysfs.c
+++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
@@ -49,6 +49,8 @@
  * userptr_repin_timeout_ms - Report/change the overall time, in
  * milliseconds, a userptr repin is retried, with all locks dropped between
  * the attempts, when the CPU mappings keep changing during the repin. The
+ * same budget bounds -EBUSY retries of SVM (CPU address mirror) page fault
+ * page collection, measured from the first -EBUSY of that fault. The
  * time is measured from the first repin attempt after an invalidation. When
  * it expires the repin fails with -EBUSY. Zero means retry indefinitely.
  * Valid values are 0 to INT_MAX (capped by MAX_JIFFY_OFFSET). The value is
diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index fdc20ddfac27..61673219f8bd 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -281,6 +281,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 	struct xe_device *xe = gt_to_xe(gt);
 	struct xe_vm *vm;
 	struct xe_vma *vma = NULL;
+	unsigned long busy_start = 0;
 	int err;
 	bool atomic;
 	u32 asid = FIELD_GET(XE_PAGEFAULT_ASID_MASK, pf->consumer.id);
@@ -300,6 +301,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 
 	xe_migrate_ulls_enter(gt_to_tile(gt)->migrate);
 
+retry:
 	down_read(&vm->lock);
 
 	if (xe_vm_is_closed(vm)) {
@@ -324,11 +326,28 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 
 	atomic = xe_pagefault_access_is_atomic(pf->consumer.access_type);
 
-	if (xe_vma_is_cpu_addr_mirror(vma))
+	if (xe_vma_is_cpu_addr_mirror(vma)) {
 		err = xe_svm_handle_pagefault(vm, vma, pf, gt,
 					      xe_pagefault_addr(pf), atomic);
-	else
+		if (err == -EAGAIN) {
+			/* Shares the userptr repin budget */
+			u32 timeout_ms = READ_ONCE(xe->userptr_repin_timeout_ms);
+
+			if (!busy_start)
+				busy_start = jiffies;
+			if (!timeout_ms ||
+			    time_before(jiffies, busy_start +
+					msecs_to_jiffies(timeout_ms))) {
+				up_read(&vm->lock);
+				cond_resched();
+				xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
+				goto retry;
+			}
+			err = -EBUSY;
+		}
+	} else {
 		err = xe_pagefault_handle_vma(gt, vma, pf, atomic);
+	}
 
 unlock_vm:
 	if (err)
@@ -616,6 +635,8 @@ static const char *xe_pagefault_error_to_str(enum xe_pagefault_error error)
 		return "SVM_GARBAGE_COLLECTOR";
 	case XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND:
 		return "SVM_RANGE_NOT_FOUND";
+	case XE_PAGEFAULT_ERROR_SVM_GET_PAGES:
+		return "SVM_GET_PAGES";
 	case XE_PAGEFAULT_ERROR_SVM_REBIND:
 		return "SVM_REBIND";
 	case XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK:
diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe/xe_pagefault_types.h
index 56defc05922e..dae85afa0a05 100644
--- a/drivers/gpu/drm/xe/xe_pagefault_types.h
+++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
@@ -94,6 +94,11 @@ enum xe_pagefault_error {
 	 * an SVM range covering the faulted address
 	 */
 	XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND,
+	/**
+	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES: Failed to collect pages for an
+	 * SVM range
+	 */
+	XE_PAGEFAULT_ERROR_SVM_GET_PAGES,
 	/** @XE_PAGEFAULT_ERROR_SVM_REBIND: Failed to rebind an SVM range into page tables */
 	XE_PAGEFAULT_ERROR_SVM_REBIND,
 	/**
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index 0a2e2f847f16..735c3acb601e 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -1394,13 +1394,14 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 			range_debug(range, "PAGE FAULT - RETRY PAGES");
 			goto retry;
 		} else {
-			xe_log_err(gt, PAGEFAULT, err,
-				   "Get pages failed, retry count exceeded, ASID=%u, GPUVM=%s\n",
-				   vm->usm.asid, vm->svm.gpusvm.name);
+			drm_dbg(&vm->xe->drm,
+				"Get pages failed, retry count exceeded, asid=%u, gpusvm=%p, errno=%pe\n",
+				vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
 		}
 	}
 	if (err) {
 		range_debug(range, "PAGE FAULT - FAIL PAGE COLLECT");
+		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GET_PAGES);
 		goto err_out;
 	} else if (IS_ENABLED(CONFIG_DRM_XE_DEBUG_VM)) {
 		drm_dbg(&vm->xe->drm, "After page collect data location is %sin \"%s\".\n",
@@ -1471,7 +1472,8 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
  * Create GPU bindings for a SVM page fault. Optionally migrate to device
  * memory.
  *
- * Return: 0 on success, negative error code on error.
+ * Return: 0 on success, -EAGAIN if the caller should retry with vm->lock
+ * dropped, negative error code on error.
  */
 int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 			    struct xe_pagefault *pf, struct xe_gt *gt,
@@ -1501,6 +1503,10 @@ int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
 		goto retry;
 	}
+	/* CPU mappings kept changing; the caller retries with vm->lock dropped */
+	if (ret == -EBUSY &&
+	    xe_pagefault_get_error(pf) == XE_PAGEFAULT_ERROR_SVM_GET_PAGES)
+		return -EAGAIN;
 	if (ret && xe_pagefault_get_error(pf) == XE_PAGEFAULT_ERROR_NONE)
 		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_SERVICE_FAILED);
 	return ret;
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca556..d536f730f306 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -3316,7 +3316,8 @@ static void prefetch_thread_func(struct prefetch_thread *thread)
 	if (err) {
 		drm_dbg(&vm->xe->drm, "Get pages failed, asid=%u, gpusvm=%p, errno=%pe\n",
 			vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
-		if (err == -EOPNOTSUPP || err == -EFAULT || err == -EPERM)
+		if (err == -EOPNOTSUPP || err == -EFAULT || err == -EPERM ||
+		    err == -EBUSY)
 			err = -ENODATA;
 		thread->err = err;
 		return;
-- 
2.43.0

