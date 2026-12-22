Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34286606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 04:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JwsEsO/X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF15610E2D0;
	Tue, 22 Dec 2026 04:58:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1690610E2D0
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 04:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797915476; x=1829451476;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=bxr5ALzLGi1lTsk+ctpaGznEQdSUleFYWjF77zesCS4=;
 b=JwsEsO/Xww41ilJr5nl9wpEvZP/zXtCblTjrHLzUvnFw8hvIoDtHydn0
 LEddDP7ERTo7zz1+n3Ip/qFM+Tvmgh3zCd9cEt2KMwsbjV377N8QHFR78
 JR8P+hIwHz5jvdDRg4WinlfaotsGhwn8rgvOKJdG8+oBbpFbGk4rAPt9O
 63mR261QvAjalghZN1XcflstiMpKpaPEX0mlAQHHn+qfCCAkh1mnnVb8Z
 YcQSS650DYclbtCisSOumDMI0QWzQI3bMeNuKVWGZcIMdxN0jovEHSwvz
 pISRQCv2dVbgf0+nCuwn7sqK5qZ0BriH7qSftB0eWgiDPRBCgLYM7lI+T Q==;
X-CSE-ConnectionGUID: QoVeHVoMQqubL4hfJx+27A==
X-CSE-MsgGUID: vDcvffaqTJanblAJrxm7aw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7022639"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7022639"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 20:57:55 -0800
X-CSE-ConnectionGUID: EeekKLckRE2gBKckaoM4RQ==
X-CSE-MsgGUID: +A1B/PeGSQa3M+TUBXYbqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19228531"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa009.fm.intel.com with ESMTP; 21 Dec 2026 20:57:54 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v2 1/2] drm/xe/svm: Use drm_dbg for get_pages retry exhaustion
Date: Tue, 22 Dec 2026 10:33:07 +0530
Message-ID: <20261222050306.1674758-3-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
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

