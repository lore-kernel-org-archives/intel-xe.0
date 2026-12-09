Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B27606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S4BM1yoC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B664A1124F7;
	Wed,  9 Dec 2026 17:19:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03DAB1124CB;
 Wed,  9 Dec 2026 17:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796836361; x=1828372361;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=rTnB637iQinrwIn4pB/e5E3rwGv08F+AtJ8qirzYNpQ=;
 b=S4BM1yoCBlk75nXlxvTduFs1dgV6FdsOH3akBOQg2nQXzX0WiDQUtAUn
 wzcSeH3XvXzcW52vvRb5koqzLbgfSoBDN/Bm67+UCa6H0NFQLk0TqHOPH
 3PjaWQ8NYOdkk2jeG3MU22EA76Vgg9DT4o0PCyUOUTgEWh89MF0kgHrnn
 IEJoTMO2RX1E/Jms0W102ngeutjtx4Vu4dbatFsw5LgXalgE0nCBD59Hz
 2bui/cq/tKBwiO8yjvTRZq+ARIWMjw17pBf/q8DHcKWQytJa+uhbBGMig
 r9YFu28Iz8SKtNHqzw5LGmvcMx+t96WUlrJAA1HWy3WAVA2SBpPXPk4DT Q==;
X-CSE-ConnectionGUID: AK0JCgZdQsa6aLmtwxukbg==
X-CSE-MsgGUID: 2V247MxqRx+mhEtda56JgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5802240"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5802240"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:40 -0800
X-CSE-ConnectionGUID: Fqbp/CrkTGOXez/MfUD94g==
X-CSE-MsgGUID: rAKy1oaGTcq8fyPfGuWsDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15336778"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:40 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 1/6] drm/i915/bw: stop including <drm/drm_atomic.h> from bw
 headers
Date: Wed,  9 Dec 2026 19:12:27 +0200
Message-ID: <d5292df0656ecc5da5133d4230092aed98b0bf47.1796836312.git.jani.nikula@intel.com>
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

Neither intel_bw.h nor intel_dbuf_bw.h need <drm/drm_atomic.h> for
anything. Replace with <linux/types.h>.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_bw.h      | 2 +-
 drivers/gpu/drm/i915/display/intel_dbuf_bw.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_bw.h b/drivers/gpu/drm/i915/display/intel_bw.h
index 99b447388245..661c8c44b4dd 100644
--- a/drivers/gpu/drm/i915/display/intel_bw.h
+++ b/drivers/gpu/drm/i915/display/intel_bw.h
@@ -6,7 +6,7 @@
 #ifndef __INTEL_BW_H__
 #define __INTEL_BW_H__
 
-#include <drm/drm_atomic.h>
+#include <linux/types.h>
 
 struct intel_atomic_state;
 struct intel_bw_state;
diff --git a/drivers/gpu/drm/i915/display/intel_dbuf_bw.h b/drivers/gpu/drm/i915/display/intel_dbuf_bw.h
index 61875b9d5969..330a4464dd9b 100644
--- a/drivers/gpu/drm/i915/display/intel_dbuf_bw.h
+++ b/drivers/gpu/drm/i915/display/intel_dbuf_bw.h
@@ -6,7 +6,7 @@
 #ifndef __INTEL_DBUF_BW_H__
 #define __INTEL_DBUF_BW_H__
 
-#include <drm/drm_atomic.h>
+#include <linux/types.h>
 
 struct intel_atomic_state;
 struct intel_dbuf_bw_state;
-- 
2.47.3

