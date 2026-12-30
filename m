Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C890606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 12:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZGSSoFVv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF40C10E2CC;
	Wed, 30 Dec 2026 12:09:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3B4B10E2CC
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 12:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798632540; x=1830168540;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=nnvEcFiHzMqULVgmBxUwugZRb5dfvb7LU1u5koGqCys=;
 b=ZGSSoFVv51QbxL394yag15JvhD51A7ZURB0+yN4zg2pzZgB+33w6p7lJ
 jMmt0CXHMsNzxDPq4DUJ3b2q7ch+8veLMRAZ4cQO29wrvHb6jJGaw1tbA
 GSR9f4aSBJnrsY161nc+wu5P4wQaLkD9YtKXB8zRzFj+wdV9p7OA9rgHe
 yxxhD0Ml4XzKP8zZFCDfxXEuXWCp9icQ29cKrblvXw5ejSVUv9T2wAj4v
 GHwhcSIVpJIZmMaqd32oeiR7GExeewUStVE8OyZFM8WKbuDOFiy4qlZps
 kmNKpT8jjEIlyHo9/uo4tzioVPH3CkOGEcDlTZ9y/uOMhGmH3od50FzC7 w==;
X-CSE-ConnectionGUID: 2O82AtyDTGSKkskMfM2IQQ==
X-CSE-MsgGUID: iFjQ3v1DQOKuvne562UjlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7447119"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7447119"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 04:08:58 -0800
X-CSE-ConnectionGUID: EYsneNUsTkaggr1HIYKwVA==
X-CSE-MsgGUID: P6owBodHSkeQet9ZDOvbHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20341450"
Received: from unknown (HELO gfx-coremm-kmd15.iind.intel.com) ([10.223.55.8])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 04:08:56 -0800
From: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH] drm/xe: Log CPU faults on BOs outside CPU-visible VRAM
Date: Wed, 30 Dec 2026 17:46:45 +0530
Message-ID: <20261230121649.1432060-2-sanjay.kumar.yadav@intel.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On small-BAR systems only part of VRAM is reachable by the CPU. A BO
created without DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM can be placed
outside that part. mmap() of such a BO still succeeds, but the first
CPU access fails: xe_ttm_io_mem_reserve() returns -EINVAL and
ttm_bo_vm_fault_reserved() turns that into VM_FAULT_SIGBUS. Nothing is
logged on this path, so user space only sees "Bus error" and dmesg
gives no hint about the cause.

Print a rate-limited notice with the process, BO size and flags, and a
hint to use the flag. Add drm_notice_ratelimited() for this, so the
message shows up in dmesg by default without being a warning.

Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 9 +++++++++
 include/drm/drm_print.h    | 3 +++
 2 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 6bcae7a3f400..a7d3d66a7bc1 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2227,6 +2227,15 @@ static vm_fault_t __xe_bo_cpu_fault(struct vm_fault *vmf, struct xe_device *xe,
 
 	ret = ttm_bo_vm_fault_reserved(vmf, vmf->vma->vm_page_prot,
 				       TTM_BO_VM_NUM_PREFAULT);
+
+	if (ret == VM_FAULT_SIGBUS &&
+	    mem_type_is_vram(bo->ttm.resource->mem_type) &&
+	    !xe_ttm_resource_visible(xe, bo->ttm.resource))
+		drm_notice_ratelimited(&xe->drm,
+				       "%s[%d]: CPU access to BO (size=%zu, flags=0x%x) not fully in CPU-visible VRAM, create it with DRM_XE_GEM_CREATE_FLAG_NEEDS_VISIBLE_VRAM\n",
+				       current->comm, task_pid_nr(current),
+				       xe_bo_size(bo), bo->flags);
+
 	/*
 	 * When TTM is actually called to insert PTEs, ensure no blocking conditions
 	 * remain, in which case TTM may drop locks and return VM_FAULT_RETRY.
diff --git a/include/drm/drm_print.h b/include/drm/drm_print.h
index 0805903c093b..970c59a4534e 100644
--- a/include/drm/drm_print.h
+++ b/include/drm/drm_print.h
@@ -647,6 +647,9 @@ static inline struct device *__drm_to_dev(const struct drm_device *drm)
 #define drm_warn_ratelimited(drm, fmt, ...)				\
 	__drm_printk((drm), warn, _ratelimited, fmt, ##__VA_ARGS__)
 
+#define drm_notice_ratelimited(drm, fmt, ...)				\
+	__drm_printk((drm), notice, _ratelimited, fmt, ##__VA_ARGS__)
+
 
 #define drm_dbg_core(drm, fmt, ...)					\
 	drm_dev_dbg(__drm_to_dev(drm), DRM_UT_CORE, fmt, ##__VA_ARGS__)
-- 
2.56.1

