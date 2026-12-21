Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55048606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:51:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eO4VnR5n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A26610F735;
	Mon, 21 Dec 2026 15:51:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06D5F10E8F1
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797868284; x=1829404284;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=GX12UaRz8OVlVNk8/Wbz9T3PO/onZ/E0g5VJ7JbLWsc=;
 b=eO4VnR5n4YE1/IAUP5Dz2dKKhkQ682afeGYZzMt509+15rG0Tsps4MLo
 Fdm1c8kmA1z89o/WAkvqI9tQnDePxBAgS5q62W6Qb15oQ2TCZHOD1SpEJ
 5XZPOAejgqt7aehs5o5IlViMkXLkwIks1uc4y6P3/abLcA+yItyLxDCfH
 ISCno7BgR5JU0S/VyZwPq4stRxhUGcp2SgfQpzsQp8lMHGw4/ya8kBGC1
 GbaQCqAfZWsMEP/NpAejUWf88oaM0bpaXfbguoV/uB/PTSN1lqU9PEm/7
 ZcllBqtXxm6ORpYXGinJSA4XwKbslV8zplqJtGDLVElOEY55V60CShLZf Q==;
X-CSE-ConnectionGUID: +anySJY3T8eFp8U1SqNo2A==
X-CSE-MsgGUID: ZdxPEKJKShiZ3VazJe4AyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6933867"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6933867"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:23 -0800
X-CSE-ConnectionGUID: EJdVP4wNSbCn7qj8XqULlw==
X-CSE-MsgGUID: 7XOGH97UQqekDcjBQuM0qA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18844865"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.152])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:51:22 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Mon, 21 Dec 2026 15:49:30 +0000
Subject: [PATCH 3/6] drm/xe/pagefault: mask access_type for read-only VMA check
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-numa-userptr-fault-mode-v1-3-643450ccc271@intel.com>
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

xe_guc_pagefault_handler() packs XE_PAGEFAULT_ACCESS_PREFETCH
into pf->consumer.access_type alongside the 2-bit access type.
xe_pagefault_service() compares the unmasked field against
XE_PAGEFAULT_ACCESS_TYPE_READ (0). With this it looks like read prefetch
faults on read-only VMAs are rejected with -EPERM.

Extract the access type with FIELD_GET(XE_PAGEFAULT_ACCESS_TYPE_MASK, ...)
before checking against XE_PAGEFAULT_ACCESS_TYPE_READ.

Fixes: 714ee6754ac5 ("drm/xe/xe_pagefault: Disallow writes to read-only VMAs")
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_pagefault.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index b63975e7d58b..a2d951dc2bdf 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -319,7 +319,8 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
 	}
 
 	if (xe_vma_read_only(vma) &&
-	    pf->consumer.access_type != XE_PAGEFAULT_ACCESS_TYPE_READ) {
+	    FIELD_GET(XE_PAGEFAULT_ACCESS_TYPE_MASK,
+		      pf->consumer.access_type) != XE_PAGEFAULT_ACCESS_TYPE_READ) {
 		err = -EPERM;
 		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_READ_ONLY_VIOLATION);
 		goto unlock_vm;

-- 
2.56.1

