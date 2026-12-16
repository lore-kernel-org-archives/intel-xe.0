Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4E4606A32E
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 07:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d5s7urGz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B9CD1124BE;
	Wed, 16 Dec 2026 07:54:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A45B1124A5;
 Wed, 16 Dec 2026 07:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797407675; x=1828943675;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=OkNSNWKTG76u6tqPrPp1A7e+3ZAz1OnUdW0y+syUSQw=;
 b=d5s7urGzKZylDyekSI76gUbPOV8sx+Lum4+/GyHxuucIPXUZkDGZ0era
 7cKnr17bC8LrPkla+45wZtEOSg2j/BVKm4Ubj211pRnWQw/4siCG2ZPVD
 9PfUSmvVLXKS+gEIi55FpBHF8i2nqeu/V10H10lqQvDXKFF9g8mRkn5Qq
 pIs33GD33pbiWFOzJtt6lwAKxrDNQkw0l2QBWXkc02WS5P+NUdO3feeHG
 Lz5bt6edqDOhEC7a+2pdZOsrf770EnObfciqNVuSVluYIeZu+Asqe/ath
 c66wX1EE2Yi8yCceRT14KEsTxPq6lavSuqnbceQPoI3AJObv2CxL8THWs g==;
X-CSE-ConnectionGUID: wbArCrE/SemqOTGml2YO+Q==
X-CSE-MsgGUID: Ximpy6CgQyeYVrvwuCMCTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6505867"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6505867"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 23:54:34 -0800
X-CSE-ConnectionGUID: 9YU4ipF2QUmDlXJRia//iA==
X-CSE-MsgGUID: HpAwev7gT86EygwJGDWRxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17477588"
Received: from mgolanimitul-x299-ud4-pro.iind.intel.com ([10.190.239.114])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 23:54:33 -0800
From: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	intel-xe@lists.freedesktop.org
Subject: [RFC v1 4/6] drm/i915/vrr: Send VRR push only from the joiner primary
Date: Wed, 16 Dec 2026 13:15:41 +0530
Message-ID: <20261216074543.2320876-5-mitulkumar.ajitkumar.golani@intel.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261216074543.2320876-1-mitulkumar.ajitkumar.golani@intel.com>
References: <20261216074543.2320876-1-mitulkumar.ajitkumar.golani@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With VRR the TRANS_PUSH on the shared transcoder ends the vblank and
latches the armed registers of all the joined pipes. Currently every
joined pipe sends its own push, and a second push within the same frame
may terminate the next frame's vblank early.

Send the VRR push, and check that it has been sent, only from the joiner
primary. The joiner primary is updated last, after all the secondaries
have written their armed registers.

The push used as the PSR "frame change" event without VRR is left as is,
PSR with the joiner is not affected by this change.

No functional change yet as VRR is not enabled with the joiner.

Signed-off-by: Mitul Golani <mitulkumar.ajitkumar.golani@intel.com>
---
 drivers/gpu/drm/i915/display/intel_vrr.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index d7267d7b722f8..b828d99697c0a 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -776,6 +776,10 @@ void intel_vrr_send_push(struct intel_dsb *dsb,
 	if (!crtc_state->vrr.enable && !intel_psr_use_trans_push(crtc_state))
 		return;
 
+	/* A second push would terminate the next frame's vblank early */
+	if (crtc_state->vrr.enable && intel_crtc_is_joiner_secondary(crtc_state))
+		return;
+
 	if (dsb)
 		intel_dsb_nonpost_start(dsb);
 
@@ -796,6 +800,9 @@ void intel_vrr_check_push_sent(struct intel_dsb *dsb,
 	if (!crtc_state->vrr.enable)
 		return;
 
+	if (intel_crtc_is_joiner_secondary(crtc_state))
+		return;
+
 	/*
 	 * Make sure the push send bit has cleared. This should
 	 * already be the case as long as the caller makes sure
-- 
2.48.1

