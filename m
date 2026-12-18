Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05208606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 10:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K/o67wQg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1DBB11354D;
	Fri, 18 Dec 2026 10:10:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E60011354D
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 10:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797588647; x=1829124647;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=2DAJFxD02jDH3H2qajj8Lqrcp20rSdzww0FQ/RUHGao=;
 b=K/o67wQgZyiBJwFbHLfWjMDn7F+byKoD9ZfA6RXavWj2UpwKE5d9ejlk
 tL29gSP0R2coClx/1bmYxN6wc8pf55oYEZ+I9YWsTZB66qvoHiZp7tQY/
 7ng1ZxZLGXkKrL33OrnpnUf6qHtEcJZiyDGj6tv6tB72+eNYXtxtp1O6N
 qeNgTSYTcPrciE1YqxNU2wJ71KSmMXsOtkp+3p9NnjG+o8dieQ465lCcd
 wJYz4nN9mSWbezlRCNhrRDpCxeFZ1t4CEuz7vaMhnpM9LW5mX2x03PdKs
 9AfDRX4aekT+TeJVq9ngC/yuGeR1+E9wVAZDQVkrW+HjDewxBwbyOY9VK A==;
X-CSE-ConnectionGUID: w+vidFQARw+wk4hja12UMQ==
X-CSE-MsgGUID: ESN1NmMCTLOj7dGDLtp3qQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6784575"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6784575"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:10:47 -0800
X-CSE-ConnectionGUID: JdtsWCahTF6AuM3JoGJ+Pg==
X-CSE-MsgGUID: C1OXA/r0SMGw7mLPj7pm+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18132049"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by orviesa001.jf.intel.com with ESMTP; 18 Dec 2026 02:10:44 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH 1/2] drm/xe/svm: Use drm_dbg for get_pages retry exhaustion
Date: Fri, 18 Dec 2026 15:45:52 +0530
Message-ID: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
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

With bounded get_pages retries, non-atomic and prefetch faults can now
reach the retry-exhaustion path. Logging there with xe_log_err() lets
user-triggerable permanent failures (e.g. truncated memfd) flood dmesg
and emit CPER records. Use drm_dbg() and leave severity policy to
xe_pagefault_queue_work().

Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_svm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index 0a2e2f847f16..e7ba7b4fc9bc 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -1394,9 +1394,9 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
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
-- 
2.43.0

