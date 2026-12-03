Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E90606A335
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 14:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a/kfGcvo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83678112943;
	Thu,  3 Dec 2026 14:28:34 +0000 (UTC)
X-Greylist: delayed 430 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 14:28:27 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AAD311292E;
 Thu,  3 Dec 2026 14:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796308108; x=1827844108;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=s67bfZ9pa3TmR/ACoUBZiBOFNzPA2OoqQIm8XYrL/a0=;
 b=a/kfGcvomV9kz6L8p1XxWdqaC88sSS7S+iCDB5g8CugfOVWkd+jUEVcW
 0YsXCopQstrg72vplZ8RPsB17qSN+AZ6VFMfJgp1D7Pe8ZkkzJ4X7xVJ7
 k6VVFb0mqXioz0DE0rOoR6SqPxountEtx3Hy09leEgqHCaKEdC1TJcm7X
 nS6TAXQ8yb97A0lawstkO60gOvIy18a4TVuc3/l59ul1dk+K14EenJRwz
 u6HGiNtDV/tETxq/T9dYKO5onVn+pJYO+QtHJsfWBiFX0J9MPe1+M3/7L
 NWUmzm9mKeWCTgGX5kR9430ZgyYo/EqM4CcNmN9IbNm+0GvdN6UkhNHsN Q==;
X-CSE-ConnectionGUID: 7IVmF7piSAKQ9KyoBP7KFQ==
X-CSE-MsgGUID: mwqMz6y3SGaGf0wZCNWSbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="3219"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="3219"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 06:21:15 -0800
X-CSE-ConnectionGUID: 0hiBCRhNQ62O+0Psx+H6KA==
X-CSE-MsgGUID: alR6WKJwTGOdgr2Jlj4Qfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="14062601"
Received: from szadworn-mobl.ger.corp.intel.com (HELO
 jhogande-mobl3.intel.com) ([10.245.246.212])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 06:21:14 -0800
From: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>
Subject: [PATCH] drm/i915/psr: Allow PSR1 with joiner on display ver 35+
Date: Thu,  3 Dec 2026 16:21:01 +0200
Message-ID: <20261203142101.2040686-1-jouni.hogander@intel.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7, 02160 Espoo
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

Allow PSR1 with joined pipes on display version 35+, including
fallback from selective update.

Bspec: 68934
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index d3c7d18feff46..6c68d63a2c550 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -1909,8 +1909,9 @@ void intel_psr_compute_config(struct intel_dp *intel_dp,
 
 	crtc_state->has_sel_update = intel_sel_update_config_valid(crtc_state, conn_state);
 
-	/* Plain PSR1 is not supported with joiner. */
-	if (crtc_state->joiner_pipes && !crtc_state->has_panel_replay &&
+	/* Plain PSR1 is not supported with joiner before display version 35. */
+	if (DISPLAY_VER(display) < 35 && crtc_state->joiner_pipes &&
+	    !crtc_state->has_panel_replay &&
 	    !crtc_state->has_sel_update) {
 		drm_dbg_kms(display->drm,
 			    "PSR disabled, PSR1 not supported with joiner\n");
@@ -4762,8 +4763,8 @@ void intel_psr_compute_config_late(struct intel_dp *intel_dp,
 		crtc_state->enable_psr2_su_region_et = false;
 		crtc_state->enable_psr2_sel_fetch = false;
 
-		/* Plain PSR1 is not supported with joiner. */
-		if (crtc_state->joiner_pipes)
+		/* Plain PSR1 is not supported with joiner before display version 35. */
+		if (DISPLAY_VER(display) < 35 && crtc_state->joiner_pipes)
 			crtc_state->has_psr = false;
 	}
 
-- 
2.53.0

