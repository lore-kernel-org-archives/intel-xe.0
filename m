Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C029606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DtvnDekB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E890410E00F;
	Thu, 10 Dec 2026 10:05:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93A9810E00F
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796897140; x=1828433140;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+uRxqKWH+oVC/ZA+e+toV+0MRE9xdG1Op/d2905PdzM=;
 b=DtvnDekBOR6tlHIkvurfjXthuXfJQJniCAV65m0GfqUwdwkw/hXmUlHD
 mMokFj6wVoUv/oOO3Rmpu/Vz42GzTOFwO+IL6SxZGYZWiLPn4bEtGI+G1
 CVsFhqlvzDk4no9eyV0A/DllUeuVNd3mfwXXZ7sUcxne6TjD+wFN9sn2h
 ZP/tg8jyYhKnMXEa+AGY4l7IqheywM9ihnuPbXLaTIqW2Gp0EcD6nKPHO
 wY2P5Irlrcy1Eym6d13GV/cr2u7307L5LgotKDAiXOsbVmPJ4bNfDe/RS
 9M2Z3jmJlnCgPOGeR1WCoZbBAiUsdxv/V2gwtjfLZ3UXVcgc8ZhVum2Xp g==;
X-CSE-ConnectionGUID: t/CCaY8XRaezCbfxVZDJCw==
X-CSE-MsgGUID: qansQ+3rTt67luFQoWROFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5903197"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5903197"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:05:40 -0800
X-CSE-ConnectionGUID: fNahc3bgRSW6PzSM0wYMmw==
X-CSE-MsgGUID: Tu2IlfxYRPeAoQy5MQLuxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15353225"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 02:05:38 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, aravind.iddamsetty@linux.intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2 4/5] drm/xe/pagefault: Use xe_log_err_atomic() for queue
 full errors
Date: Thu, 10 Dec 2026 15:35:25 +0530
Message-ID: <20261210100520.2552419-11-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
References: <20261210100520.2552419-7-mallesh.koujalagi@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_pagefault_queue_add() runs in atomic context with
pf_queue->lock held under spin_lock_irq(). Then
use xe_log_err_atomic() instead of xe_log_err().

Fixes: 08efc2ef4cb5 ("drm/xe/gt: Report 'Queue full' pagefault error using SIGID")
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Badal Nilawar <badal.nilawar@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
v2:
- Add fixes tag. (Daniele)
---
 drivers/gpu/drm/xe/xe_pagefault.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index fdc20ddfac27..ecb6bb0a1212 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -376,7 +376,7 @@ xe_pagefault_queue_add(struct xe_pagefault_queue *pf_queue,
 	do {
 		/* Not possible, warn on and drop page fault */
 		if (WARN_ON_ONCE(xe_pagefault_queue_full(pf_queue))) {
-			xe_log_err(xe, PAGEFAULT, -ENOSPC, "Queue full!\n");
+			xe_log_err_atomic(xe, PAGEFAULT, -ENOSPC, "Queue full!\n");
 			return NULL;
 		}
 
-- 
2.48.1

