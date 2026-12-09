Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40268606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZSJHm6SE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09BF610EB7A;
	Wed,  9 Dec 2026 17:19:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFBA71124E6;
 Wed,  9 Dec 2026 17:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796836382; x=1828372382;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=GwRJTRZoSlgWVvv1SEPSojxVDD8+iSOEzUt5YJkgt3s=;
 b=ZSJHm6SEHx6cKfLa2eeDm1GoAOIJIZpUJ5WtClJJyJfRj2kX5CvfJq7r
 4ARmo8F5Q4cfhj9WyY+WE5tXqkLfguCDv+QWaWIi5uAt/0YgotshveJbS
 Of4Oj8br97GKtT+q9t5edga4p66O/38IVbkSg4GUKLBxOSjAcqxjx2thE
 SjrvdiVq81AdoQ1dCmz+bmO4WatS4oRWe44miFrXfqMrlTmkqg/CT058+
 X2+5AS6AwaFimI6oVNWB7kzTIyXiUHLlCbxivjlJ5B4VdhS59fVt7eJ4T
 BunNBPMF4k2A6Q4Tde8npnqgFTEnNutaSWUzgvgmP91gICOv5Uq4IA19D A==;
X-CSE-ConnectionGUID: b/DtOgFdRl+snDhulY6fwg==
X-CSE-MsgGUID: /09SO7ZXQEqf59tl2YeLyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5732668"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5732668"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:13:01 -0800
X-CSE-ConnectionGUID: Xh/l6suMSJmp2ngd/1wM9w==
X-CSE-MsgGUID: dNCeNGhuQY+2SWElTI5xbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15348705"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:13:00 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 6/6] drm/xe/display: reduce intel_display_core.h include to
 intel_display_power.h
Date: Wed,  9 Dec 2026 19:12:32 +0200
Message-ID: <b68a45dbfbe197b603775239061a63465eea7412.1796836312.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796836312.git.jani.nikula@intel.com>
References: <cover.1796836312.git.jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The intel_display_core.h has a significantly bigger footprint than
intel_display_power.h. Only include the latter as it's enough.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/xe/display/xe_display.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
index 6a179d0683e5..9f452a1317f8 100644
--- a/drivers/gpu/drm/xe/display/xe_display.c
+++ b/drivers/gpu/drm/xe/display/xe_display.c
@@ -14,7 +14,7 @@
 #include <drm/intel/display_parent_interface.h>
 
 #include "intel_display.h"
-#include "intel_display_core.h"
+#include "intel_display_power.h"
 #include "intel_display_device.h"
 #include "intel_display_driver.h"
 #include "intel_display_irq.h"
-- 
2.47.3

