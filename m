Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8064606A684
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TK2VJgRW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A173A11354F;
	Fri, 18 Dec 2026 10:10:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C3EA11354F
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 10:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797588652; x=1829124652;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=wGbJf7FJVGK4gt58LKY66SgqjlapYL8JxiT5GAZot2k=;
 b=TK2VJgRW3fJuP/oQfwkxl7zAb3GLiacEd9S0SsPvGa4HL/6evMQj7XZz
 UDaBMbkanOu9DiezRpzOtgDR3IcVMQeZP04q4o30/DMcpv2VZgAb8f5Pe
 TXQ5C7aeowxVJmpNjcUQCe0cbCuZ+pgk+unT4NgkVozigh/racGXPN6Ht
 NLuovFeH1IApJa6UF0X/0JvYYAx0ZIi4T6aqenYwUHw4a0zqVNziIbKJ9
 U1JMuE9187WYjATHjeosO8X5u3cUSr8bJBwpGE9PVNF+j8beQlTaRYZUf
 FmCyMUibP4X9VXYkvAvckB2mFAyMWd1qX7MfpcCVz1XGX99BgCsXTgD8B A==;
X-CSE-ConnectionGUID: 4exV3gqaTMWo/8I1wg1sOw==
X-CSE-MsgGUID: qEGTnYFRSTGjyPEdi0Vguw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6784576"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6784576"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:10:47 -0800
X-CSE-ConnectionGUID: RWJT8yp9RLO4t8c7kYQuTw==
X-CSE-MsgGUID: HKndyhDhSzahiiMBaqhnmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18132055"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by orviesa001.jf.intel.com with ESMTP; 18 Dec 2026 02:10:46 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH 2/2] drm/xe/svm: Record pagefault error on get_pages failure
Date: Fri, 18 Dec 2026 15:45:53 +0530
Message-ID: <20261218101551.1564094-4-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
References: <20261218101551.1564094-3-himal.prasad.ghimiray@intel.com>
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

get_pages failures in the SVM fault handler only report the generic
SVM_SERVICE_FAILED. Add XE_PAGEFAULT_ERROR_SVM_GET_PAGES so the failure
point is identifiable in the fault print.

Suggested-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_pagefault.c       | 2 ++
 drivers/gpu/drm/xe/xe_pagefault_types.h | 5 +++++
 drivers/gpu/drm/xe/xe_svm.c             | 1 +
 3 files changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index fdc20ddfac27..4e93a49a3621 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -616,6 +616,8 @@ static const char *xe_pagefault_error_to_str(enum xe_pagefault_error error)
 		return "SVM_GARBAGE_COLLECTOR";
 	case XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND:
 		return "SVM_RANGE_NOT_FOUND";
+	case XE_PAGEFAULT_ERROR_SVM_GET_PAGES:
+		return "SVM_GET_PAGES";
 	case XE_PAGEFAULT_ERROR_SVM_REBIND:
 		return "SVM_REBIND";
 	case XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK:
diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe/xe_pagefault_types.h
index 56defc05922e..dae85afa0a05 100644
--- a/drivers/gpu/drm/xe/xe_pagefault_types.h
+++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
@@ -94,6 +94,11 @@ enum xe_pagefault_error {
 	 * an SVM range covering the faulted address
 	 */
 	XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND,
+	/**
+	 * @XE_PAGEFAULT_ERROR_SVM_GET_PAGES: Failed to collect pages for an
+	 * SVM range
+	 */
+	XE_PAGEFAULT_ERROR_SVM_GET_PAGES,
 	/** @XE_PAGEFAULT_ERROR_SVM_REBIND: Failed to rebind an SVM range into page tables */
 	XE_PAGEFAULT_ERROR_SVM_REBIND,
 	/**
diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index e7ba7b4fc9bc..403e6b539e7b 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -1401,6 +1401,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
 	}
 	if (err) {
 		range_debug(range, "PAGE FAULT - FAIL PAGE COLLECT");
+		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GET_PAGES);
 		goto err_out;
 	} else if (IS_ENABLED(CONFIG_DRM_XE_DEBUG_VM)) {
 		drm_dbg(&vm->xe->drm, "After page collect data location is %sin \"%s\".\n",
-- 
2.43.0

