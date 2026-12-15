Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B291606A322
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 10:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c+EHgKJZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B4D310E275;
	Tue, 15 Dec 2026 10:42:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A94CF10E275
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 10:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797331328; x=1828867328;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=mg075xNYGeCihP7M9t97dbacpzntnlvJNWtvclFpZLo=;
 b=c+EHgKJZgCMA/xbemrfMqNiuR0BacA0UbqsLaweEA7Fsb7jId48mwo6C
 ZISt2xFbGpYX13qIuCTJ+DkNF+at301RWnAw69I56ubdZ8XaxnA4qbWRv
 ucqNcvs2s22/zRwavvTt+FznbJghlqIB7NOZPlaox3yMAHQRqOepmogoZ
 cbhNgJwouTcARSY7iZVknGV0Wsn9qUUqNROUs0bkM71smOd3xoaaIjabY
 2OCfOdjaCNDIhI4wzml0CtJoyQRIKngMizMiBMIOXjuDe50DvVHme3PtA
 BwrFohGqZ0P6gopnc5lnu0kVwc9hjwEg0D3VUWCO8NT68IX74nx5vHkvJ g==;
X-CSE-ConnectionGUID: 1wspdZOPT4mp1aDm7Crf/g==
X-CSE-MsgGUID: TcTnNoA4RSeZSiNA3bAYdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6271778"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6271778"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:42:08 -0800
X-CSE-ConnectionGUID: /Y6YeySFRMytRb/7jD+ssw==
X-CSE-MsgGUID: tyB17GuRS7ieuaUVdTugaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17216897"
Received: from gfx-coremm-kmd15.iind.intel.com ([10.223.55.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:42:07 -0800
From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: stable@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v5 1/2] drm/xe/vm: Do the final GPUVM put from the VM destroy
 worker
Date: Tue, 15 Dec 2026 16:07:47 +0530
Message-ID: <0ad2a56d4c04b50332b94334cae91b6275f66cda.1797222296.git.sanjay.kumar.yadav@intel.com>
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

Since drm_gpuvm holds a device reference, the last VM put can run
device teardown in a worker that teardown itself waits for, like the
async BO free worker:

  WARNING: possible recursive locking detected
  kworker/7:0/50249 is trying to acquire lock:
  ((work_completion)(&bo_dev->async_free)), at: __flush_work+0x25d/0x640
  but task is already holding lock:
  ((work_completion)(&bo_dev->async_free)), at: process_one_work+0x26d/0x890
  ...
  Workqueue: events xe_bo_dev_work_func [xe]
  Call Trace:
   flush_work+0x2d/0x40
   xe_bo_dev_fini+0xe/0x20 [xe]
   xe_device_destroy+0x19/0xa0 [xe]
   drm_managed_release+0x8b/0x170
   drm_dev_put+0x69/0x90
   drm_gpuvm_free+0xc2/0x2e0 [drm_gpuvm]
   drm_gpuvm_put+0x48/0x80 [drm_gpuvm]
   xe_ttm_bo_destroy+0xfa/0x320 [xe]
   ttm_bo_release+0x70/0x310 [ttm]
   ttm_bo_fini+0x3c/0x70 [ttm]
   xe_gem_object_free+0x1a/0x30 [xe]
   drm_gem_object_free+0x1d/0x40
   xe_bo_dev_work_func+0x3a/0x60 [xe]

The TTM delayed delete worker can hit the same via ttm_device_fini().

Add a VM reference count, so that the VM holds its initial GPUVM
reference until destroy_work drops it, and queue destroy_work from the
last VM put. The final GPUVM put, and with it vm_free() and the device
put, then runs in destroy_work on the module-lifetime xe_destroy_wq,
which device teardown doesn't wait for and xe_pci_remove() flushes.
xe->destroy_wq can't be used, as device teardown destroys it.

v5:
- Hold the GPUVM reference in an xe_vm reference count instead of
  deferring the free in drm_gpuvm (Danilo).

v4:
- Defer the final free in drm_gpuvm (Matt).
- Split out the xe_ttm_bo_destroy() put reordering.

v3:
- Defer the final VM put from BO destroy, also covering TTM delayed
  delete (Sashiko).
- Drop the inline free in xe_bo_dev_fini() (Sashiko).
- Add Fixes: c2d72717e0a9.

Fixes: c2d72717e0a9 ("drm/gpuvm: take refcount on DRM device")
Fixes: 0e33330f1238 ("drm/xe: Add struct xe_pt_job_ops")
Cc: stable@vger.kernel.org
Cc: Danilo Krummrich <dakr@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_vm.c       | 38 ++++++++++++++++++++++----------
 drivers/gpu/drm/xe/xe_vm.h       |  6 +++--
 drivers/gpu/drm/xe/xe_vm_types.h | 13 ++++++++---
 3 files changed, 40 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index c774804ca556..028c2997fdfc 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -1788,6 +1788,7 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
 
 	ttm_lru_bulk_move_init(&vm->lru_bulk_move);
 
+	kref_init(&vm->refcount);
 	INIT_WORK(&vm->destroy_work, vm_destroy_work_func);
 
 	INIT_LIST_HEAD(&vm->preempt.exec_queues);
@@ -2106,6 +2107,31 @@ static void vm_destroy_work_func(struct work_struct *w)
 {
 	struct xe_vm *vm =
 		container_of(w, struct xe_vm, destroy_work);
+
+	/* VMAs and vm_bos hold @gpuvm references too, all dropped on close */
+	xe_assert(vm->xe, kref_read(&vm->gpuvm.kref) == 1);
+
+	drm_gpuvm_put(&vm->gpuvm);
+}
+
+/**
+ * xe_vm_release() - Release function for the VM reference count
+ * @ref: The VM reference count.
+ *
+ * Queues the final @gpuvm put on xe_destroy_wq, which device teardown
+ * doesn't wait for. xe->destroy_wq can't be used, as device teardown
+ * destroys it.
+ */
+void xe_vm_release(struct kref *ref)
+{
+	struct xe_vm *vm = container_of(ref, struct xe_vm, refcount);
+
+	xe_destroy_wq_queue(&vm->destroy_work);
+}
+
+static void xe_vm_free(struct drm_gpuvm *gpuvm)
+{
+	struct xe_vm *vm = container_of(gpuvm, struct xe_vm, gpuvm);
 	struct xe_device *xe = vm->xe;
 	struct xe_tile *tile;
 	u8 id;
@@ -2134,18 +2160,6 @@ static void vm_destroy_work_func(struct work_struct *w)
 	kfree(vm);
 }
 
-static void xe_vm_free(struct drm_gpuvm *gpuvm)
-{
-	struct xe_vm *vm = container_of(gpuvm, struct xe_vm, gpuvm);
-
-	/*
-	 * To destroy the VM we need to be able to sleep.
-	 * drm_gpuvm keeps at least one device reference at this
-	 * point so xe->destroy_wq must still be alive.
-	 */
-	queue_work(vm->xe->destroy_wq, &vm->destroy_work);
-}
-
 struct xe_vm *xe_vm_lookup(struct xe_file *xef, u32 id)
 {
 	struct xe_vm *vm;
diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
index ed590bad892c..45b5eb2db2ba 100644
--- a/drivers/gpu/drm/xe/xe_vm.h
+++ b/drivers/gpu/drm/xe/xe_vm.h
@@ -41,15 +41,17 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
 struct xe_vm *xe_vm_lookup(struct xe_file *xef, u32 id);
 int xe_vma_cmp_vma_cb(const void *key, const struct rb_node *node);
 
+void xe_vm_release(struct kref *ref);
+
 static inline struct xe_vm *xe_vm_get(struct xe_vm *vm)
 {
-	drm_gpuvm_get(&vm->gpuvm);
+	kref_get(&vm->refcount);
 	return vm;
 }
 
 static inline void xe_vm_put(struct xe_vm *vm)
 {
-	drm_gpuvm_put(&vm->gpuvm);
+	kref_put(&vm->refcount, xe_vm_release);
 }
 
 int xe_vm_lock(struct xe_vm *vm, bool intr);
diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
index 9e11c1142c3c..b1865494c993 100644
--- a/drivers/gpu/drm/xe/xe_vm_types.h
+++ b/drivers/gpu/drm/xe/xe_vm_types.h
@@ -218,6 +218,12 @@ struct xe_vm {
 	/** @gpuvm: base GPUVM used to track VMAs */
 	struct drm_gpuvm gpuvm;
 
+	/**
+	 * @refcount: VM reference count. The VM holds its initial @gpuvm
+	 * reference until @destroy_work drops it.
+	 */
+	struct kref refcount;
+
 	/** @svm: Shared virtual memory state */
 	struct {
 		/** @svm.gpusvm: base GPUSVM used to track fault allocations */
@@ -315,9 +321,10 @@ struct xe_vm {
 	struct list_head rebind_list;
 
 	/**
-	 * @destroy_work: worker to destroy VM, needed as a dma_fence signaling
-	 * from an irq context can be last put and the destroy needs to be able
-	 * to sleep.
+	 * @destroy_work: worker for the final @gpuvm put, as the last VM put
+	 * may come from atomic context or from a worker that device teardown
+	 * waits for, and the final @gpuvm put may drop the last device
+	 * reference.
 	 */
 	struct work_struct destroy_work;
 
-- 
2.43.0

