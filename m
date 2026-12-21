Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC62606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F6JdFEZE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EF0710E8F1;
	Mon, 21 Dec 2026 15:51:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C1B310E999
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797868282; x=1829404282;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=JN5IwBGPEARhZVrN+3ZpWOb+uY+5GoAqYlJaLW13RxE=;
 b=F6JdFEZEWsDNSnFpXxLZLl7J6D0rgG2dKe5WfISKO7zhnCGbCaJgfmCS
 FAhrAQKhim3y2UXgFY39FYMYSd3lR4mRgUj3PbeSjkymBhGkCuvaaK841
 Yfj2mDF35naoFJjifrsdzj04Py3w4MNIDLNK1f5jLSRp9FVvB897R9lU7
 04GH9GX5gjcYhsIy8HoNQsjNJHrIhaxL4C3EeafXqALKzSnOAkaLuXU/I
 GP6OehUipdT3UmBbw3+gMsGEJOTEakrOx08TwIs/BsBMmc6prgaGRAr3m
 /aF6HxlCHHhFaDV+tev+plfyhBFFpyFzZvAJp3njRZ8A5wvQw3z2cmfRg A==;
X-CSE-ConnectionGUID: ALaUZ2uSRPm2AeiiOIaBBg==
X-CSE-MsgGUID: t7OJxW6+RUGnwK48v69Y6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6933865"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6933865"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:21 -0800
X-CSE-ConnectionGUID: dLJ0rDesQBunq2gxFjJjgg==
X-CSE-MsgGUID: v0D35R03QFiaKUP2ktd4BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18844854"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:20 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Mon, 21 Dec 2026 15:49:29 +0000
Subject: [PATCH 2/6] drm/xe: run pagefault and prefetch workers on device
 NUMA node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-numa-userptr-fault-mode-v1-2-643450ccc271@intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
In-Reply-To: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org, Matthew Auld <matthew.auld@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 2c0f72dd1483 ("drm/xe: run compute rebind worker on device NUMA
node") moved vm->preempt.rebind_work onto a WQ_UNBOUND workqueue queued
on the device's NUMA node so hmm_range_fault() does not run on a remote
socket and trigger AutoNUMA migrations away from the GPU.

In fault mode, xe->usm.pagefault_wq and xe->usm.prefetch_wq also call
into drm_gpusvm_get_pages() / hmm_range_fault() for userptr and SVM
ranges, yet remain queued with plain queue_work() across all NUMA nodes.

Queue work on xe->usm.pagefault_wq and xe->usm.prefetch_wq via
queue_work_node() using dev_to_node(), keeping workers on the device's
local NUMA node.

Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_pagefault.c | 9 ++++++---
 drivers/gpu/drm/xe/xe_vm.c        | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index 038d09557041..b63975e7d58b 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -4,6 +4,8 @@
  */
 
 #include <linux/circ_buf.h>
+#include <linux/device.h>
+#include <linux/workqueue.h>
 
 #include <drm/drm_exec.h>
 #include <drm/drm_managed.h>
@@ -772,7 +774,8 @@ static void xe_pagefault_queue_work(struct work_struct *w)
 		ops->ack_fault_end(private);
 
 		if (time_after(jiffies, threshold)) {
-			queue_work(xe->usm.pagefault_wq, w);
+			queue_work_node(dev_to_node(xe->drm.dev),
+					xe->usm.pagefault_wq, w);
 			break;
 		}
 	}
@@ -975,8 +978,8 @@ int xe_pagefault_handler(struct xe_device *xe, struct xe_pagefault *pf)
 	} else {
 		int work_index = xe_pagefault_work_index(xe);
 
-		queue_work(xe->usm.pagefault_wq,
-			   &xe->usm.pf_workers[work_index].work);
+		queue_work_node(dev_to_node(xe->drm.dev), xe->usm.pagefault_wq,
+				&xe->usm.pf_workers[work_index].work);
 	}
 
 	return 0;
diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
index 489fc951a81a..f50d35ef2e46 100644
--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -3385,7 +3385,8 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
 			if (thread->err)
 				return thread->err;
 		} else {
-			queue_work(vm->xe->usm.prefetch_wq, &thread->work);
+			queue_work_node(dev_to_node(vm->xe->drm.dev),
+					vm->xe->usm.prefetch_wq, &thread->work);
 		}
 	}
 

-- 
2.56.1

