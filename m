Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD475606A336
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XRQ2CCNQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 735FA10ED68;
	Mon, 21 Dec 2026 15:51:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2112C10ED68
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797868290; x=1829404290;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=hEk9f8oz/vvZ2h2c6KYQUwWGSc5yHxp2dJjGR5Kq+HQ=;
 b=XRQ2CCNQP8cUF9OBvdjaCh49pDMxbDhO2Ue4hwgvp2bXtYAZ3ibxL7of
 PAQMGujeidOgaaj/Cx7k5MOZjVbc+su/HwRvTZSkH3cUYuAGWp4oPXkOa
 Sn4JS/9Ri47EsAKcuEkusCoShkDWpDWSIIY3a+RNEW775na2mbImqMEHL
 rRAqolk+3Y2V6osc9+keQo1DGxliiwDvbgwG6xDOEAmLb7Q5goaEP+BFi
 f+LTXPz5cPxJYyplKDbiDRGOgeqRmrrB35qS6CP/erH5u+3PtKJiqtbAO
 uFB+GmFxoMOwGqOABLQeDRGLpJ+zAbeXGkIQAvqq7pkL7mGeoIhWZNqjO g==;
X-CSE-ConnectionGUID: Yusn1EV4Rz21o9Q36OvMbg==
X-CSE-MsgGUID: XcWccL66QeGLZx4tx6VpTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6933874"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6933874"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:26 -0800
X-CSE-ConnectionGUID: pJzzA9HaTJerfgNff6YCXA==
X-CSE-MsgGUID: MA03hAp+RlKhf+0mzBxFOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18844899"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:25 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Mon, 21 Dec 2026 15:49:33 +0000
Subject: [PATCH 6/6] drm/xe/pagefault: track tile in local pagefault cache
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-numa-userptr-fault-mode-v1-6-643450ccc271@intel.com>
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

xe_pagefault_queue_work() caches only (cache_start, cache_end, cache_asid)
across faults popped from the device-wide pagefault queue. On multi-tile
devices with per-tile page tables (has_pt_mirror), xe_vma_rebind() and
xe_vm_range_rebind() bind only the faulting tile, and SVM atomic/preferred
placement is also tile-dependent. A subsequent fault for the same ASID and
range on another tile can hit the local cache and be acknowledged with
err = 0 without binding that tile's page tables.

Record cache_tile = gt_to_tile(gt) alongside the cached range and require
gt_to_tile(gt) == cache_tile for a local cache hit.

Fixes: f2b4b3f81466 ("drm/xe: Chain page faults via queue-resident cache to avoid fault storms")
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_pagefault.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index 516370ad38c6..2c572885c922 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -687,6 +687,7 @@ static void xe_pagefault_queue_work(struct work_struct *w)
 	unsigned long threshold;
 	u64 cache_start = XE_PAGEFAULT_CACHE_START_INVALID, cache_end = 0;
 	u32 cache_asid = 0;
+	struct xe_tile *cache_tile = NULL;
 
 	/*
 	 * A live VM holds a PM reference, but a torn-down VM does not.
@@ -707,7 +708,8 @@ static void xe_pagefault_queue_work(struct work_struct *w)
 		bool invalidated = false;
 
 		/* Last fault same address, ack immediately */
-		if (xe_pagefault_match(pf, cache_start, cache_end, cache_asid)) {
+		if (gt_to_tile(gt) == cache_tile &&
+		    xe_pagefault_match(pf, cache_start, cache_end, cache_asid)) {
 			xe_gt_stats_incr(gt, XE_GT_STATS_ID_LAST_PAGEFAULT_COUNT, 1);
 			goto ack_fault;
 		}
@@ -731,6 +733,7 @@ static void xe_pagefault_queue_work(struct work_struct *w)
 			cache_start = xe_pagefault_start_addr(pf);
 			cache_end = xe_pagefault_end_addr(pf);
 			cache_asid = asid;
+			cache_tile = gt_to_tile(gt);
 		}
 
 ack_fault:

-- 
2.56.1

