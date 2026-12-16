Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319E6606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oHRs4dq6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED3F91128CF;
	Wed, 16 Dec 2026 13:34:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C1181128CF
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428083; x=1828964083;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RIwSYdzR8qxejsp2gwmQKvoTqFnfiek7xDb5MtSxCNo=;
 b=oHRs4dq6hmiT/F2IMVlQQkmLSuh1x32LUNMs/7MDF614wS+oB+hXB4al
 j/54KWCKV3iHomGPeog3ViQHfPAF7bFrOyvbPcWlw+3+vdZ6bTQRKgD24
 3DhfXE8XaFCgQxVnGG8hwHw7+PY+GbY9KA5TEyhtAgHyS5nLFlb0CfjYc
 GtFWwdsg0fkZw9u4LKEQPZwmf53fgQG4t5OtIsb5v7pxooZ97ZjCNEGPn
 dirouxLarWKr4TvB51UoFcEMF+SJeM/HiO7DnCjwEQRAcyrkk236PJOp7
 aGFNVuZMMuAHIN0p64JbacYFvsXOxbFtgjeHIzD+OY66mq9LLx7H8M3a1 Q==;
X-CSE-ConnectionGUID: djKp6FsgSDedPb+MWWKSpw==
X-CSE-MsgGUID: hxIP2ezHQxy69uT0H8uctg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418735"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418735"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:43 -0800
X-CSE-ConnectionGUID: CSYayktEQL6CT9vZWYm18A==
X-CSE-MsgGUID: dFtohyk8T8W5dRZHanSdzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069323"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:41 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 04/15] drm/xe/pf: Helper to get the VF debug log support
Date: Wed, 16 Dec 2026 19:04:31 +0530
Message-ID: <20261216133426.526063-21-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VF debug logging is supported starting with GuC 70.85.0. Gate the
feature on the GuC firmware version and keep it disabled on older
or unsupported versions.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

---
V1 -> V2:
- Simplied helper function.
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
index 6af219d93c3b..5e181c8475ee 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
@@ -7,6 +7,7 @@
 #define _XE_GT_SRIOV_PF_HELPERS_H_
 
 #include "xe_gt_types.h"
+#include "xe_guc.h"
 #include "xe_sriov_pf_helpers.h"
 
 /**
@@ -32,4 +33,9 @@ static inline struct mutex *xe_gt_sriov_pf_master_mutex(struct xe_gt *gt)
 	return xe_sriov_pf_master_mutex(gt_to_xe(gt));
 }
 
+static inline bool xe_gt_sriov_pf_debug_log_supported(struct xe_gt *gt)
+{
+	return GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 85, 0);
+}
+
 #endif
-- 
2.53.0

