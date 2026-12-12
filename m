Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA5E606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:12:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kjTWVi/2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4524310E438;
	Sat, 12 Dec 2026 00:12:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9FB610E9E6
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797034359; x=1828570359;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xANaxQdeedun2ZxuQvMG4snSoUr/F8Cc7StL+sD1Lw0=;
 b=kjTWVi/2ifkglZmgJ38H9AYUZQX9nQgpSyL45t/qfy4E4ZSS1MWyOpBg
 qklhXt3iH4B971m4C/eQrvWc1vCabiDeHsiTLzG48MliKS3bfuCYc71aZ
 ReRcxW3VyytwtOlC0PjvSOmZmJA67ouCf5wslJkIF9LiL/WPFD5BGiSoi
 hcsAOnUjQ0R1PP2l8VQlNqbU1J9mXapca+6MhWsFrU1TVtS7jiEZ49q5q
 081ZG36SItol+YF59mKA1gIKqrLMrcxHzB8rblRVZpayA9K5cu2ycBFm+
 GF0GN3eP0EXqthU5OChygnVaKOAR8oFPHKztAiTTLpHwA3VUsg75a+/hy Q==;
X-CSE-ConnectionGUID: fYryDTb6SUOBX2SzYg6evQ==
X-CSE-MsgGUID: ppewaZ6YQt2Kn+OKiabN5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6012575"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6012575"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:33 -0800
X-CSE-ConnectionGUID: Q04tgHp9R1CbjBRFTQT8WQ==
X-CSE-MsgGUID: Y+TBfcQpSGudT94zlVS1oQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16199473"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:33 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v4 7/7] drm/xe/gsc: define GSC for WCL
Date: Sat, 12 Dec 2026 00:12:24 +0000
Message-ID: <20261212001216.1421928-16-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
References: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The WCL GSC has the same compatibility version as the PTL one. The PTL
GSC works on WCL, but not the other way around, so the new define is
restricted to the WCL subplatform while the old one is left working on
all PTL and derivatives.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
---
 drivers/gpu/drm/xe/xe_uc_fw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
index d5282e8db2d8..1212fb9befde 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw.c
+++ b/drivers/gpu/drm/xe/xe_uc_fw.c
@@ -151,6 +151,7 @@ struct fw_blobs_by_type {
 #define XE_GSC_FIRMWARE_DEFS(fw_def, major_ver)		\
 	fw_def(NOVALAKE_P,	ANY,			major_ver(xe,	nvl,	108, 1, 0))	\
 	fw_def(NOVALAKE_S,	ANY,			major_ver(xe,	nvl,	108, 1, 0))	\
+	fw_def(PANTHERLAKE,	PANTHERLAKE_WCL,	major_ver(xe,	wcl,	105, 1, 0))	\
 	fw_def(PANTHERLAKE,	ANY,			major_ver(xe,	ptl,	105, 1, 0))	\
 	fw_def(LUNARLAKE,	ANY,			major_ver(xe,	lnl,	104, 1, 0))	\
 	fw_def(METEORLAKE,	ANY,			major_ver(i915,	mtl,	102, 1, 0))
-- 
2.53.0

