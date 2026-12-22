Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F18606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 04:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IvotSd8u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23E2110E331;
	Tue, 22 Dec 2026 04:58:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F6D810E331
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 04:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797915477; x=1829451477;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hk2CodkWSQ2rDtr1wqmRfZk3F7WRJtRPl1SqKu3K/UU=;
 b=IvotSd8u/rN76seNWUXOPGeI937UZ/HWfgn4JKZV5i839j7SXv1bsxNj
 j/sZK4TjcACA09odKLHxPypnCKv6yMqxGbqKdjF8IXPrXjlYjStKuKel1
 wkdOMDaPpzwr5BwDie8WifJzas4DEFUvn2gH+DMeh4Q3aFE5lwuRiqgVa
 tCa01zdh5ku0s6RHJvJHBcqEz7Xlrl9VcX8Q6e9/4/+w6bUoB5uGtQEZw
 ZdoAgbL2VKuUVDO+R18Vy/wPuhzzWd8j6/9qgNHoJ0cZ6sn3HxxwVwFa+
 VWiOZpcYH18N4gMoCNpts5/khVrY5TsXtb2/sOuX7AOsTIyk08kNJvvLu A==;
X-CSE-ConnectionGUID: FfL/0X7LT120Y2C1bmcD+Q==
X-CSE-MsgGUID: 7Cf8miq9SWKB+7wWe7GUyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7022641"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7022641"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 20:57:56 -0800
X-CSE-ConnectionGUID: Vp6HzB7KQtarHcawP6hvWw==
X-CSE-MsgGUID: YfC5NGKYRYidT4MsxxwE0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19228534"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa009.fm.intel.com with ESMTP; 21 Dec 2026 20:57:55 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v2 2/2] drm/xe/svm: Record pagefault error on get_pages failure
Date: Tue, 22 Dec 2026 10:33:08 +0530
Message-ID: <20261222050306.1674758-4-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222050306.1674758-3-himal.prasad.ghimiray@intel.com>
References: <20261222050306.1674758-3-himal.prasad.ghimiray@intel.com>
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

get_pages failures in the SVM fault handler only report the generic
SVM_SERVICE_FAILED. Add XE_PAGEFAULT_ERROR_SVM_GET_PAGES for early,
non-retryable failures and XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED
for failures after exhausting retries, so the failure point is
identifiable in the fault print.

v2:
- Split into early error and retry exhaustion codes (Matt)

Suggested-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_pagefault.c       |  4 ++++
 drivers/gpu/drm/xe/xe_pagefault_types.h | 10 ++++++++++
 drivers/gpu/drm/xe/xe_svm.c             |  4 ++++
 3 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index fdc20ddfac27..162903db99cd 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -616,6 +616,10 @@ static const char *xe_pagefault_error_to_str(enum xe_pagefault_error error)
 		return "SVM_GARBAGE_COLLECTOR";
 	case XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND:
 		return "SVM_RANGE_NOT_FOUND";
+	case XE_PAGEFAULT_ERROR_SVM_GET_PAGES:
+		return "SVM_GET_PAGES";
+	case XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED:
+		return "SVM_GET_PAGES_RETRY_EXHAUSTED";
 	case XE_PAGEFAULT_ERROR_SVM_REBIND:
 		return "SVM_REBIND";
 	case XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK:
diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe/xe_pagefault_types.h
index 56defc05922e..cebc9d8f6c13 100644
--- a/drivers/gpu/drm/xe/xe_pagefault_types.h
+++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
@@ -94,6 +94,16 @@ enum xe_pagefault_error {
 	 * an SVM range covering the faulted address
 	 */
 	XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND,
+	/**
+	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES: Failed to collect pages for an
+	 * SVM range with a non-retryable error
+	 */
+	XE_PAGEFAULT_ERROR_SVM_GET_PAGES,
+	/**
+	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED: Failed to collect
+	 * pages for an SVM range after exhausting retries
+	 */
+	XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED,
 	/** @XE_PAGEFAULT_ERROR_SVM_REBIND: Failed to rebind an SVM range into page tables */
 	XE_PAGEFAULT_ERROR_SVM_REBIND,
 	/**
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index e7ba7b4fc9bc..2566a973610e 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -1397,7 +1397,11 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 			drm_dbg(&vm->xe->drm,
 				"Get pages failed, retry count exceeded, asid=%u, gpusvm=%p, errno=%pe\n",
 				vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
+			xe_pagefault_set_error(pf,
+					       XE_PAGEFAULT_ERROR_SVM_GET_PAGES_RETRY_EXHAUSTED);
 		}
+	} else if (err) {
+		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GET_PAGES);
 	}
 	if (err) {
 		range_debug(range, "PAGE FAULT - FAIL PAGE COLLECT");
-- 
2.43.0

