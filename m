Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80850606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OvCKzHWR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41F2610E9C0;
	Mon, 21 Dec 2026 15:51:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A19910E991
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797868286; x=1829404286;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=eaKYZNdJgSjI2RzZzFoZtVImIyoqQkNDamqUJuq+wFM=;
 b=OvCKzHWR/GQwxM7mzp5O7wol3oYK7aUMdbXScFUX3h3j1hYqOASZbY99
 chzv3SVBC2Yt+VkwECMCTLjAHpG1nnPcj8BF7UXro+5hg/1eRKOhWJjdD
 NsN2NgbHrDCyUQH4XJexQ4VZpmwTok4zdtydtO26C2YpiStsVbeBVzvCG
 wNiW4QWXflkwzOEmSboGZNfw5mmV+zaO6I13yqOFd/ubAZw5HE6HcYujO
 1y0oDm2PBya5l0094GFwvrzeYHwXaSuFv48qq+Vy3dhYNwvjFhPT2sMQp
 JaFiyqI00WrcIrmUFJZ+KOObxPbIXdmMRvioJ9M4hQJ3yNgeZPONETuxE g==;
X-CSE-ConnectionGUID: dhgR9wZLRaKo1TyJnn2yvQ==
X-CSE-MsgGUID: MRWz4CyESTSu3MuQVG+jIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6933870"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6933870"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:24 -0800
X-CSE-ConnectionGUID: dcix1AoFRUCsKxskq9qOIA==
X-CSE-MsgGUID: fmY6l59HTNm9tH3f39N8vA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18844882"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:23 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Mon, 21 Dec 2026 15:49:31 +0000
Subject: [PATCH 4/6] drm/xe/pagefault: invalidate local cache on failed
 prefetch faults
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-numa-userptr-fault-mode-v1-4-643450ccc271@intel.com>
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

xe_pagefault_queue_work() only calls xe_pagefault_cache_start_invalidate()
when a failed fault does not have XE_PAGEFAULT_ACCESS_PREFETCH set, leaving
the previous successful fault's local cache live after a prefetch failure.

If a valid mapping (for example [0x10000000, 0x10010000)) shares a 2 MiB
window with an unmapped address (0x10010000) on the same ASID, a
non-prefetch fault chained onto the failed prefetch fault inherits its
error status in the ack loop:

  CPU0 (pagefault worker)             CPU1 (IRQ handler)
  -----------------------             ------------------
  service fault A @ 0x10000000 -> 0
  cache = [0x10000000, 0x10010000)
  pop prefetch fault B @ 0x10010000
    pf_work->cache = [0x10000000, 0x10200000)
  err = xe_pagefault_service(B)
                                      fault C @ 0x10002000 arrives
                                      xe_pagefault_try_chain(C)
                                        /* hits pf_work->cache */
                                        B->consumer.next = C
    /* returns err = -EINVAL */
  /* prefetch: cache not invalidated */
  ack_fault(B, err) /* prefetch */
  xe_pagefault_match(C, cache)
    /* hits stale cache from A */
  ack_fault(C, err) /* CAT error */

Because C matches the stale local cache from A, the while (pf) ack loop
skips unchaining and requeueing it and acknowledges C with B's local err
(-EINVAL, without PFR_PREFETCH), causing a spurious CAT error.

Invalidate cache_start unconditionally whenever xe_pagefault_service()
returns an error so all chained faults fail xe_pagefault_match() and are
requeued.

Fixes: f2b4b3f81466 ("drm/xe: Chain page faults via queue-resident cache to avoid fault storms")
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_pagefault.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index a2d951dc2bdf..68caa6e8f66d 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -715,9 +715,10 @@ static void xe_pagefault_queue_work(struct work_struct *w)
 		err = xe_pagefault_service(pf);
 
 		if (err) {
+			xe_pagefault_cache_start_invalidate(cache_start);
+
 			if (!(pf->consumer.access_type & XE_PAGEFAULT_ACCESS_PREFETCH)) {
 				xe_pagefault_save_to_vm(gt_to_xe(gt), pf);
-				xe_pagefault_cache_start_invalidate(cache_start);
 				xe_pagefault_print(pf);
 				xe_log_err_info(pf->gt, PAGEFAULT, err, "Unsuccessful response\n");
 			} else {

-- 
2.56.1

