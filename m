Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5507606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 06:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W1PV4ucQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE2FB10E166;
	Mon, 21 Dec 2026 06:21:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5418910E166
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 06:21:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797834076; x=1829370076;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=RCMTRI6y2PArtSJaQOfeEmFOBdcSAGMQ8dpxtlL3eMA=;
 b=W1PV4ucQJkIxIRjN8Yf0/tqjCnhvbCiGCUWWSxIcsQa9K1W62Czit0ng
 GuOxtG1RpWuqGC7aujkhhG1XXA89hW2ik72Ps+wTDb1jIAxsGBOVwkqm0
 mVb+w/3dNSaf3+WLPX1561aS2r1bHcdQNwbsiIkd/LFT8uK3IQrwK0GK8
 ZcVzyLSVpeKL4huHGKQLN5C1EucsauHpAWg232TdbXGt7Okgge2WuJtGX
 zwHVCmSinmZP0nkf3U3rcEq8QLXCBYcFDZVHyFk2UD5RPAdju7Cb94TUO
 Oczuv0N0TH/vj+BzRiEbMjzNoj6O7NxHiyMf4JcJ6wELlHNVAlAfeyDYv A==;
X-CSE-ConnectionGUID: KrDYLUi+RO+cRMCjpjf49Q==
X-CSE-MsgGUID: VAvavZASS16/nLnjwsns1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="210519"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="210519"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 22:21:16 -0800
X-CSE-ConnectionGUID: 4HcdFibUTremz9HvcgxiiQ==
X-CSE-MsgGUID: U2kXNrn/S9CwjGHJLcMp1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; d="scan'208";a="18769814"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa007.jf.intel.com with ESMTP; 20 Dec 2026 22:21:14 -0800
From: Raag Jadav <raag.jadav@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, mallesh.koujalagi@intel.com,
 Raag Jadav <raag.jadav@intel.com>
Subject: [PATCH v1] drm/xe/drm_client: Protect against wedged device
Date: Mon, 21 Dec 2026 11:50:31 +0530
Message-ID: <20261221062031.2624494-1-raag.jadav@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As per uapi documentation[1], the prerequisite for wedged device is to
reject new userspace access. Follow it.

[1] Documentation/gpu/drm-uapi.rst

Fixes: 7bc00751f877 ("drm/xe: Use device wedged event")
Signed-off-by: Raag Jadav <raag.jadav@intel.com>
---
 drivers/gpu/drm/xe/xe_drm_client.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_drm_client.c b/drivers/gpu/drm/xe/xe_drm_client.c
index 4c424d1c6721..8c54bcb04a90 100644
--- a/drivers/gpu/drm/xe/xe_drm_client.c
+++ b/drivers/gpu/drm/xe/xe_drm_client.c
@@ -10,6 +10,7 @@
 #include <linux/slab.h>
 #include <linux/types.h>
 
+#include "xe_any.h"
 #include "xe_assert.h"
 #include "xe_bo.h"
 #include "xe_bo_types.h"
@@ -20,6 +21,7 @@
 #include "xe_hw_engine.h"
 #include "xe_pm.h"
 #include "xe_trace.h"
+#include "xe_wedge.h"
 
 /**
  * DOC: DRM Client usage stats
@@ -404,6 +406,11 @@ static void show_run_ticks(struct drm_printer *p, struct drm_file *file)
  */
 void xe_drm_client_fdinfo(struct drm_printer *p, struct drm_file *file)
 {
+	struct drm_device *dev = file->minor->dev;
+
+	if (xe_wedged(xe_any_to_xe(dev)))
+		return;
+
 	show_meminfo(p, file);
 	show_run_ticks(p, file);
 }
-- 
2.43.0

