Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3574C606A320
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VG4zEQtH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E08E010ED58;
	Wed, 16 Dec 2026 13:34:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C3C61128C7
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428077; x=1828964077;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=erGBoU2/d+BoT57FOhmqDg8Yu/K04X9LMWvwGKkbqxg=;
 b=VG4zEQtH+YhnnRzrghDBofYQ9WAi7FLyQTQYlIvSvXU3cr4U3KlXZhNp
 DvtPlzQpxq0oc2Qf7acM6TwfO3mjlxcoirIkl6EIhI47HYOV4c/2cfj47
 cvxOoyUfBUC6PXy5b3Xjf69z6oza4AMs+s/l6yTEWBx36orOBXXjjYUy8
 Alex8Km5wUxjMcyZDn008I2nkvc0yM7uCxLNfQGT0mg7IByvGgwJvuE40
 91FgySeYocEZUW99Txh5OIQrzJ1+IwdL+x9RryiV+4CyHEDRTe2d6IMyu
 Xg8yUa1pKn6yjBptJPoNS8F0X5EsTEyO0bTfdROUTDLMLyhnqB1RbK8jC w==;
X-CSE-ConnectionGUID: Max0ZNUxTvCG5gsN0DHPhQ==
X-CSE-MsgGUID: xJkeK7/OTgyyHUpgyen8uQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418726"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418726"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:37 -0800
X-CSE-ConnectionGUID: pEKPYo38Rwa3He0kLa0JLA==
X-CSE-MsgGUID: d6HosQb3R1uwZWgAfuWE7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069245"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:35 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 01/15] drm/xe/pf: Allow VF access to GuC timestamp registers
Date: Wed, 16 Dec 2026 19:04:28 +0530
Message-ID: <20261216133426.526063-18-satyanarayana.k.v.p@intel.com>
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

GuC log snapshot reads registers to record the GuC timestamp for the
captured log. Add both registers to the PF runtime register allowlist
so VFs can read the timestamp.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
index fba2d5e1e94c..29249e6f7d41 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
@@ -115,6 +115,8 @@ static const struct xe_reg ver_35_runtime_regs[] = {
 	XE3P_XPC_GT_COMPUTE_DSS_3,	/* _MMIO(0x9160) */
 	SERVICE_COPY_ENABLE,		/* _MMIO(0x9170) */
 	RESOURCE_COPY_ENABLE,		/* _MMIO(0x9174) */
+	GUC_PMTIMESTAMP_LO,             /* _MMIO(0xc3e8) */
+	GUC_PMTIMESTAMP_HI,             /* _MMIO(0xc3ec) */
 };
 
 static const struct xe_reg *pick_runtime_regs(struct xe_device *xe, unsigned int *count)
-- 
2.53.0

