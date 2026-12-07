Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F054606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 07:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bpm/Dykd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A69C10F000;
	Mon,  7 Dec 2026 07:31:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AADE710E36C;
 Mon,  7 Dec 2026 07:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796628712; x=1828164712;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=n4LqGHf2x7UTy48je71cmuNhK9NnGXHdIMYzCteYHYY=;
 b=bpm/DykdD81Ke25ZCECu/+8rrirdTNIW6UWVj4JWildVhUPfyyTuCiAk
 mOwTd7ODsuz5mwLYfInCrBEacDChBXb6Q0V5AwXCJkO+2XnojwOJNWOze
 +KU5komRIItKBap+/nX+ZghA5x50cgtYcbZlBIn+wMBOC1uopnUvpD7PB
 hOu9BXO9ksdWZZ0uu3LCuCAlWpoOjku9RXIihPbp5ZH+m5sJ/RdpWC33X
 x9tYvslLzUG6mej713IXzhQRqAea6VuCxg9vr+eEK2hyhDWXVdzKYAbKA
 3fxpLeYSRuDPQzEsebOTcl95g6nzTA9Gw+Pox43aD7RnxNbNizn3M7Ul3 w==;
X-CSE-ConnectionGUID: 841lz/29RgmRQAfvSYLDww==
X-CSE-MsgGUID: RrgLZfqPSIaXWMDlnAZmvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5541629"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5541629"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 23:31:52 -0800
X-CSE-ConnectionGUID: SWYaXzMISmO91OPRQfZfPA==
X-CSE-MsgGUID: /tpJqgzKRtGpbDzzFIW8Lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14670910"
Received: from srr4-3-linux-101-amanna.iind.intel.com ([10.190.238.88])
 by fmviesa005.fm.intel.com with ESMTP; 06 Dec 2026 23:31:50 -0800
From: Animesh Manna <animesh.manna@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com, uma.shankar@intel.com,
 dibin.moolakadan.subrahmanian@intel.com,
 Animesh Manna <animesh.manna@intel.com>
Subject: [PATCH 2/2] drm/i915/cmtg: Increase CMTG disable timeout to 100ms
Date: Mon,  7 Dec 2026 13:00:36 +0530
Message-ID: <20261207073135.2336240-2-animesh.manna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207073135.2336240-1-animesh.manna@intel.com>
References: <20261207073135.2336240-1-animesh.manna@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CI intermittently reports "CMTG: <transcoder> disable timeout" warnings
from intel_cmtg_disable(), where CMTG_STATE in TRANS_CMTG_CTL does not
clear within 50ms after CMTG_ENABLE is cleared. The issue is not
reproducible locally. This is an initial test patch for CI validation only.

Signed-off-by: Animesh Manna <animesh.manna@intel.com>
---
 drivers/gpu/drm/i915/display/intel_cmtg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_cmtg.c b/drivers/gpu/drm/i915/display/intel_cmtg.c
index b7f4c4755bf0..4b4ed4b48435 100644
--- a/drivers/gpu/drm/i915/display/intel_cmtg.c
+++ b/drivers/gpu/drm/i915/display/intel_cmtg.c
@@ -206,7 +206,7 @@ void intel_cmtg_disable(const struct intel_crtc_state *crtc_state)
 
 	intel_de_rmw(display, TRANS_CMTG_CTL(cpu_transcoder), CMTG_ENABLE, 0);
 
-	if (intel_de_wait_for_clear_ms(display, TRANS_CMTG_CTL(cpu_transcoder), CMTG_STATE, 50)) {
+	if (intel_de_wait_for_clear_ms(display, TRANS_CMTG_CTL(cpu_transcoder), CMTG_STATE, 100)) {
 		drm_WARN(display->drm, 1, "CMTG: %s disable timeout\n",
 			 transcoder_name(cpu_transcoder));
 		return;
-- 
2.43.0

