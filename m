Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62148606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 17:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bv5Jl24J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27D531124D3;
	Wed,  9 Dec 2026 17:12:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0A011124D3;
 Wed,  9 Dec 2026 17:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796836365; x=1828372365;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=GbL4IDeQaVeyhmHIxo8Qb9LFpqyHyMpHqjkvJk7Xzbc=;
 b=bv5Jl24JBZVUE5uP+xCKCaEOQyCdONoMVwO5j/kib/ZAuEosYh1n1R4J
 Qq+EbkSZ949EYvmlEI8xEbY5VmSc6NMJy/70mDzoFPrbaGNY7ziT4y/6I
 ZL/HXOcK/n1jgaJM31IFA6SRn8ps+bVd4Z/4Y5XAFI7tbP6iPcgbBUsVc
 5OFQO6boYY1b5mcGpboo9+cgAiLvj3vakEBDhttrnBfideahaMBlZSXbH
 i+torYcF0yVioyXsqV7rYECigFe4vyVDeVIdL5TTXW0T21P9Dz+aTJkcC
 8weipp6j3lCaHleB8kbdLDxb3D5UgTz6m7fdZPXx0yeFTX6rtLi+XyPbc g==;
X-CSE-ConnectionGUID: 6Dbk790FSfiFetw5V7NYqw==
X-CSE-MsgGUID: iU4CIvbFRNy1Ddck2dTLyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5802249"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5802249"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:44 -0800
X-CSE-ConnectionGUID: +kYeWzFNSj21QVHvzfKN7Q==
X-CSE-MsgGUID: QR2LZQ1HQF+fFj3AJF119Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15336805"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 09:12:44 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 2/6] drm/i915/display: stop including <drm/drm_util.h> from
 intel_display.h
Date: Wed,  9 Dec 2026 19:12:28 +0200
Message-ID: <09f4d2eec54f5de966ca42823e4c6200b5326a1d.1796836312.git.jani.nikula@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

intel_display.h doesn't need anything from <drm/drm_util.h>. Remove it.

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
index 8bb37dfe47fc..79c0621d6015 100644
--- a/drivers/gpu/drm/i915/display/intel_display.h
+++ b/drivers/gpu/drm/i915/display/intel_display.h
@@ -25,8 +25,6 @@
 #ifndef _INTEL_DISPLAY_H_
 #define _INTEL_DISPLAY_H_
 
-#include <drm/drm_util.h>
-
 #include "intel_display_reg_defs.h"
 #include "intel_display_limits.h"
 
-- 
2.47.3

