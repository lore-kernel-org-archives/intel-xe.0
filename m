Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9555E606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 13:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n4kxp35T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A5BE10E50C;
	Thu, 17 Dec 2026 13:07:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACA6010E50C
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 13:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797512823; x=1829048823;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=7RDfuVM+BAyYjh9RcJcZD6jaazDkbDeKDnoPPyp5W3w=;
 b=n4kxp35T3j60WJdyzOa/iOR8PTiPUlSy3wbjDolcRZSn1pUFRyJ4n8yB
 9q0om3tyo3SkzhGqEi+yjgeuYzgm8J/t4r/qgLOvdXMm4SDt8k4nGb2KW
 6Jk6HMbrRMFr/L82jx3qMSPFvdMNsueTQ5U00nGuT8mIF/GXEs0dunFL6
 bEZpgzNaoYrrdR+86kR/ySQ9Q01XK/7paIZ6yBFRv+AIUW38CdYQXpIyw
 LFAY4Sws8HXiVH3aOFY7Y+bvUsqOF2Og0oilipKgATOxbTflEatWkW93m
 xKdA/xZJ+tCZaigvGSwUJeYJ5KSN78/DBKt0pBM4k/ftsF+kg2cRiwT9y A==;
X-CSE-ConnectionGUID: JFXwq/hUS+KAiaXgd3mHHw==
X-CSE-MsgGUID: kZpbiiRrSbSqBN+iCT1UdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="787369"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="787369"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:07:02 -0800
X-CSE-ConnectionGUID: S+vnxTJqQcGmniahxQukoA==
X-CSE-MsgGUID: u/wCltc3RFu2gfqdzDBWJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17783778"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by orviesa007.jf.intel.com with ESMTP; 17 Dec 2026 05:07:01 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH] drm/xe/svm: Limit get_pages retries in the SVM page fault
 handler
Date: Thu, 17 Dec 2026 18:42:09 +0530
Message-ID: <20261217131208.1397925-2-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For non-atomic faults, __xe_svm_handle_pagefault() retries get_pages
errors (-EOPNOTSUPP, -EFAULT, -EPERM) with no limit, because
!ctx.devmem_only is always true. Some of these errors never go away.
For example, a writable MAP_SHARED memfd that is truncated to 0 bytes
returns -EFAULT on every attempt. The page fault worker then spins
while holding vm->lock until the process is killed.

Allow at most 3 get_pages attempts. Atomic faults behave as before,
because migrate_try_count already limits them to 3 attempts.

Fixes: ab498828fad7 ("drm/xe: Add SVM range invalidation and page fault")
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_svm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57..0a2e2f847f16 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -1289,6 +1289,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 	struct drm_pagemap *dpagemap;
 	struct xe_tile *tile = gt_to_tile(gt);
 	int migrate_try_count = ctx.devmem_only ? 3 : 1;
+	int get_pages_try_count = 3;
 	ktime_t start = xe_gt_stats_ktime_get(), bind_start, get_pages_start;
 	int err = 0;
 
@@ -1384,7 +1385,9 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 	/* Corner where CPU mappings have changed */
 	if (err == -EOPNOTSUPP || err == -EFAULT || err == -EPERM) {
 		ctx.timeslice_ms <<= 1;	/* Double timeslice if we have to retry */
-		if (migrate_try_count > 0 || !ctx.devmem_only) {
+		/* Bound retries: some failures, e.g. SIGBUS on a truncated file, are permanent */
+		if (--get_pages_try_count > 0 &&
+		    (migrate_try_count > 0 || !ctx.devmem_only)) {
 			drm_dbg(&vm->xe->drm,
 				"Get pages failed, falling back to retrying, asid=%u, gpusvm=%p, errno=%pe\n",
 				vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
-- 
2.43.0

