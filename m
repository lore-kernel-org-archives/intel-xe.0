Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F425606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 05:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SgfSVhE+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DA80890BE;
	Tue, 22 Dec 2026 05:03:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32EBC890BE
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 05:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797915793; x=1829451793;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=09KnRpp4WUV/c/g3CV0agI/TD00rhjSjs2LXyoG2t7c=;
 b=SgfSVhE+v3qis2SeTM1iTuDMz2j5hQoo8ZdHQTKIsuFkXNn2CwlWMwst
 N2IfmdJrbn7ttc2GF+kcs2+Ds+FKj82IMhrYAz+vzw88+7+VJRU1+g3fH
 jxTKMiqkUum1mfMMeVWaoTLA64ZTPX4zrRLpmG45GNENXaMyiDgbWoD2Y
 ECHprsUN0gvLRkhFzTFarlJnTYp9jee8CfjO9S/5WargYe0170mdP4Qno
 zjrq7BCv1okjtBw4c+Lnkw6FoK1tUL3j75OEsvuduqNalmBheRpz8Xy/6
 gC8u1ER+9PRxUVZSTu3XOgJoD09/JSrrpQb7YJot0d5fbNzN7WusgjDLo A==;
X-CSE-ConnectionGUID: fFXoNOWmRxWTrBkYmhO5dw==
X-CSE-MsgGUID: 9i9sSs/wQYGOHnTCXWqlRg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7030012"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7030012"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:03:12 -0800
X-CSE-ConnectionGUID: zcfL1N6eSeWhlMIZuw9Icw==
X-CSE-MsgGUID: sFzULnZiQkyCD93jCjiHBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10518941"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa010.jf.intel.com with ESMTP; 21 Dec 2026 21:03:10 -0800
From: Raag Jadav <raag.jadav@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, mallesh.koujalagi@intel.com,
 Raag Jadav <raag.jadav@intel.com>
Subject: [PATCH v2] drm/xe/drm_client: Protect against wedged device
Date: Tue, 22 Dec 2026 10:32:03 +0530
Message-ID: <20261222050203.2640017-1-raag.jadav@intel.com>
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

As per uapi documentation[1], the prerequisite for wedged device is to
reject new userspace access. Follow it.

[1] Documentation/gpu/drm-uapi.rst

Fixes: 7bc00751f877 ("drm/xe: Use device wedged event")
Signed-off-by: Raag Jadav <raag.jadav@intel.com>
---
v2: Access xe_device through file->driver_priv (Sashiko)
---
 drivers/gpu/drm/xe/xe_drm_client.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_drm_client.c b/drivers/gpu/drm/xe/xe_drm_client.c
index 4c424d1c6721..67d20b6d3eec 100644
--- a/drivers/gpu/drm/xe/xe_drm_client.c
+++ b/drivers/gpu/drm/xe/xe_drm_client.c
@@ -20,6 +20,7 @@
 #include "xe_hw_engine.h"
 #include "xe_pm.h"
 #include "xe_trace.h"
+#include "xe_wedge.h"
 
 /**
  * DOC: DRM Client usage stats
@@ -404,6 +405,11 @@ static void show_run_ticks(struct drm_printer *p, struct drm_file *file)
  */
 void xe_drm_client_fdinfo(struct drm_printer *p, struct drm_file *file)
 {
+	struct xe_file *xef = file->driver_priv;
+
+	if (xe_wedged(xef->xe))
+		return;
+
 	show_meminfo(p, file);
 	show_run_ticks(p, file);
 }
-- 
2.43.0

