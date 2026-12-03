Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0400606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ESlZV20G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60B451128D9;
	Thu,  3 Dec 2026 13:31:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E9491128D4;
 Thu,  3 Dec 2026 13:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796304693; x=1827840693;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=irKJiunz9KIZaBtcVIglgyKc8icydGDz72S0MuyO6Kk=;
 b=ESlZV20GyM8KqdP0EGzTwd+iA9uylcFoCHN+WzzzqPj1J01CnfpGOd6+
 bkn0OFwcRf8GaGbUoBCWRNDV2dIW5BXEiq7GRKauNzd9+g+F4J0MeMhIx
 Xz+HtaYBc482lN9CycfmHBwowDQIBROotkcbrNBKO3pQ2uUSGiEMXMYYx
 9Bp8eeWiDw/uxjV94WJnPZ0ORNn8XAQh+fzOvtzcYjUQLbCybJdasjaM7
 o7TEJzruSSwlHv8WH6HCREknIAK9qKsG1kZBSUeC8P9p8+SQJYRXUm15V
 gZScrWS5u0asVoOzHBUl6wmBUickDoY8xd5MDsDVj9fLSuAyq1JbwiLOw A==;
X-CSE-ConnectionGUID: hYjRW7lORmekr1ooJpJM3Q==
X-CSE-MsgGUID: LDMLQskWRr+y/QSiVJawhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5183672"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5183672"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:32 -0800
X-CSE-ConnectionGUID: sRsuEHx+Tc6D3wI9wsqsFg==
X-CSE-MsgGUID: 3oJ9iVExRn2eQ4Gjmibyzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="15564855"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.132])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:31:31 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH 5/8] drm/intel-display: use intel_display for TRACE_SYSTEM
Date: Thu,  3 Dec 2026 15:30:57 +0200
Message-ID: <88badf6c8ea812cb146ad86dbc933a0b18cdf268.1796304421.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796304421.git.jani.nikula@intel.com>
References: <cover.1796304421.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display_trace.h | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_trace.h b/drivers/gpu/drm/i915/display/intel_display_trace.h
index 0cd1eed0bccf..8c9bbbd25ab3 100644
--- a/drivers/gpu/drm/i915/display/intel_display_trace.h
+++ b/drivers/gpu/drm/i915/display/intel_display_trace.h
@@ -4,11 +4,7 @@
  */
 
 #undef TRACE_SYSTEM
-#ifdef I915
-#define TRACE_SYSTEM i915
-#else
-#define TRACE_SYSTEM xe
-#endif
+#define TRACE_SYSTEM intel_display
 
 #if !defined(__INTEL_DISPLAY_TRACE_H__) || defined(TRACE_HEADER_MULTI_READ)
 #define __INTEL_DISPLAY_TRACE_H__
-- 
2.47.3

