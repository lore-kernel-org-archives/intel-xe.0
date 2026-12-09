Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CEF606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QSL5GkTD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E549D1124F2;
	Wed,  9 Dec 2026 17:19:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36CF01124E6;
 Wed,  9 Dec 2026 17:12:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796836375; x=1828372375;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=zbJBTrZ67Ma9GsU4cnvunkHjeMgX0krn/soHlPbc6Wc=;
 b=QSL5GkTDJrKT6m82Bq/4ZoN+tIb06RPhAhrx0LHspIr+atC/73ZaZoge
 3LDKGzKKLjyYvkzfzKdF/tiNIs4doIcvZ9oI6KXUkxx9XrMkEffX04+Nv
 /XNFoPf7EF+InCaSMV7dP/RB9nrVpaFClRsWakS2p6YwGQPLYTEMd7g6T
 mqEFHRZTHDGRoMLavs/gjcGWquqybbXWpuh7MpLF1CFuSkFRb+2nr/Q9N
 oKlJm5BLue3MHA+wQAN146PyqX4UfpSIfwOc7Wu7tFPf+mAuuMJcCRtWY
 UVL+UNutqtyWpcm9sjjZmvz7nl7nSfcDlzK0WOQtnxjrEEAD5M4TCCpIO Q==;
X-CSE-ConnectionGUID: h5UqyE9NQYGfjktDjyr/NQ==
X-CSE-MsgGUID: +h0idiWHSoCWOhsns2ee/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5756187"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5756187"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:55 -0800
X-CSE-ConnectionGUID: HPEI5kjvSde4vwvB1M9eCg==
X-CSE-MsgGUID: oRJvlQ40RL2meKd1fZUSog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15128211"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:52 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 4/6] drm/i915/dp: reduce includes in intel_dp_link_training.h
Date: Wed,  9 Dec 2026 19:12:30 +0200
Message-ID: <8984f3326156fa194134bfdf312996e191c84b2a.1796836312.git.jani.nikula@intel.com>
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

The file only really needs <drm/display/drm_dp.h>, only include it.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_dp_link_training.h | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.h b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
index 581f2361fdfd..2930239f38c0 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.h
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
@@ -6,9 +6,7 @@
 #ifndef __INTEL_DP_LINK_TRAINING_H__
 #define __INTEL_DP_LINK_TRAINING_H__
 
-#include <drm/display/drm_dp_helper.h>
-
-#include "intel_dp_link_caps.h"
+#include <drm/display/drm_dp.h>
 
 struct intel_atomic_state;
 struct intel_connector;
-- 
2.47.3

