Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298C1606A682
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 06:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G4AK/g++
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E24B510E0E4;
	Fri, 18 Dec 2026 06:58:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A882110E0E4
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 06:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797577099; x=1829113099;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=7rHgDDhbowLsVx6ACVGk88hII5hT1QCTNt8cy5S/1DU=;
 b=G4AK/g++BWvlXrE9/d4OdJfJjMbjHkuhM2mVgnNhWnKqA6x9jGxl5bMW
 GYl86RChzC8RBnFlk9GGMSCiK2mFspBLkDIrf0QPqS/vOXsqLOOHfg5p4
 ++zaVUXoJf68ERlGUPvKcrXziGyGKldbp03vrzsdTRURBHSNElnriElhq
 sNJT2MqDTFns/wNJEOJu5PXYQ1/L2IqtkOhZnUODmNUtGjcSiwuQ9hFeJ
 wBK98+yA+RZ6dpyG9R0zYg51uHjKJrSyv5pXglz5B+zzuXPq/O4/32pE0
 RRABTEY6hXN55BgWfjXjr0WeGzzSnqWLpbNo1UwZfPbaqxH9htBix80xo A==;
X-CSE-ConnectionGUID: bSA1pCnqRwWAyOOhnWLUpg==
X-CSE-MsgGUID: j/sl+A2DSqy18LsD4kfM3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6795338"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6795338"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 22:57:17 -0800
X-CSE-ConnectionGUID: FvcSc7DDTT6iggoNy89uCw==
X-CSE-MsgGUID: b7WjThZtSZaJSeFsl+XsqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19615458"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 22:57:15 -0800
From: Varun Gupta <varun.gupta@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH] drm/xe/svm: Skip teardown on xe_pagemap_create() failure
Date: Fri, 18 Dec 2026 12:27:03 +0530
Message-ID: <20261218065703.2032822-2-varun.gupta@intel.com>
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

When xe_pagemap_create() fails after drm_pagemap_init(), drm_pagemap_put()
invokes xe_pagemap_destroy_work() and attempts to unmap pages, release
the memory region, and release the owner even though they were already
cleaned up or never acquired, triggering devres warnings.

Return early after kfree(xpagemap) when xpagemap->hpa_base is unset.

Fixes: 8a52f4d9b1ef ("drm/xe: Use the drm_pagemap cache and shrinker")
Cc: <stable@vger.kernel.org>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
---
 drivers/gpu/drm/xe/xe_svm.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57..bd4a55f40780 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -1896,6 +1896,12 @@ static void xe_pagemap_destroy_work(struct work_struct *work)
 	struct drm_device *drm = xpagemap->dpagemap.drm;
 	int idx;
 
+	/* Skip teardown if xe_pagemap_create() failed before setting hpa_base */
+	if (!xpagemap->hpa_base) {
+		kfree(xpagemap);
+		return;
+	}
+
 	/*
 	 * Only unmap / release if devm_ release hasn't run yet.
 	 * Otherwise the devm_ callbacks have already released, or
-- 
2.43.0

