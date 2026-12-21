Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBE8606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBaf5xFm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96A1910E4A7;
	Mon, 21 Dec 2026 15:51:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7151310E9C0
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797868287; x=1829404287;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=FzXLj1qHrN2VcXlcwvMNJ9cwI6NZ59gWAgPBFYUw0Kg=;
 b=BBaf5xFmPbnP/+I1PBbsWkpTwMHEYLikCS37fwiRR7vrBYZScl4Rpi4h
 zZ32kVaqEGsdYIiriCpRaRMPU4GkEtD4Hw1NgXAjHQ+xIyt63ZF0dNaT3
 Ju48gjgeq1H8oMsmyDjwJaZQn2v3fgaT8kEm0sWTLQQmsECsmva4OV2l8
 wIllbMhmaGPuU9TIksbR8r01XwmstDEaNnchiPStfLe9IL0y8NESfwTOS
 XDVjY46ChWRlVDlAtF4KZFoAEBotGoOOUnVq644YmcNX4oBSPUXKne+qI
 ykcLjF2/l8KlkTWkES6OH7eQpL323cpRQwXvdy70reIYDkObpbnS4hAM0 Q==;
X-CSE-ConnectionGUID: AMvzDBY/TAaNWnVxeeE06Q==
X-CSE-MsgGUID: aOvnz2w2R12jS43i41L9aQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6933873"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6933873"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:25 -0800
X-CSE-ConnectionGUID: ZlQJn9YlR16ypalsYBcSBA==
X-CSE-MsgGUID: WF0wrhS/QduqCcyvOllsfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18844892"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:24 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Mon, 21 Dec 2026 15:49:32 +0000
Subject: [PATCH 5/6] drm/xe/pagefault: free unchained slot after requeuing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-numa-userptr-fault-mode-v1-5-643450ccc271@intel.com>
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

xe_pagefault_queue_unchain_requeue() marks pf->consumer.alloc_state as
XE_PAGEFAULT_ALLOC_STATE_FREE before calling xe_pagefault_queue_add().
Because pf resides inside pf_queue->data, pf_queue->head can land on pf's
own slot when scanning for a free entry, tripping xe_assert(xe, lpf != pf)
and invoking an overlapping memcpy(pf, pf, sizeof(*pf)).

Keep pf in XE_PAGEFAULT_ALLOC_STATE_CHAINED across
xe_pagefault_queue_add() so the scan skips its slot, and mark it
XE_PAGEFAULT_ALLOC_STATE_FREE afterwards.

Fixes: f2b4b3f81466 ("drm/xe: Chain page faults via queue-resident cache to avoid fault storms")
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_pagefault.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index 68caa6e8f66d..516370ad38c6 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -417,12 +417,12 @@ xe_pagefault_queue_unchain_requeue(struct xe_pagefault_queue *pf_queue,
 
 	xe_gt_stats_incr(gt, XE_GT_STATS_ID_CHAIN_MISMATCH_PAGEFAULT_COUNT, 1);
 
-	pf->consumer.alloc_state = XE_PAGEFAULT_ALLOC_STATE_FREE;
 	lpf = xe_pagefault_queue_add(pf_queue, pf);
 	if (lpf) {
 		lpf->consumer.next = NULL;
 		lpf->consumer.fault_type_level |= XE_PAGEFAULT_REQUEUE_MASK;
 	}
+	pf->consumer.alloc_state = XE_PAGEFAULT_ALLOC_STATE_FREE;
 
 	return next;
 }

-- 
2.56.1

