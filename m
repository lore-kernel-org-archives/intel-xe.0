Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED14E606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 03:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nVITtTyR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B06C710E43F;
	Thu, 24 Dec 2026 03:32:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C897910E43F;
 Thu, 24 Dec 2026 03:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798083158; x=1829619158;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=PYkDaerGmXkJCulgg5cr3KpkRTwp3nqO77HvMmlnU7U=;
 b=nVITtTyRW9P8ZTUJQxeIL/qQt5LtclOturExStF3BVE+5Wll58qQw4CR
 V87GePVWtn+4vKeYnww+VC/L3MNz+IoIEFLqWKzb6str0MTJNyAxvDeuA
 VkIgKIujhMqJDYtRCRNVqYvov5PEsqrOMZWxbIUAxjtxqWSIOUH9aQPim
 HvE/IoPAuksK6fTW4AdgD1o8YYXhYD0/X1KchPHnIORwhKI1H3NtM9+jh
 ZS+xH/R+B+C7l1+x7eyJuNF5ATvHwRIkUNoLJP7/oVntMtAYAZYHymC7/
 Aib6ULoigPoXH/IDQ9HoweE0N/DXouQV1W32TW1Hn80UfR+xMnQYjTMHT g==;
X-CSE-ConnectionGUID: /EM0TthcSF2RsTqazaAsZg==
X-CSE-MsgGUID: l2JzY5A7TsO/uuM4V+xGMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7160315"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7160315"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:32:38 -0800
X-CSE-ConnectionGUID: MzEFHEfsR32zawxXLASL4Q==
X-CSE-MsgGUID: hdLLF2IhSKq4FD0Mw+eHNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="16077482"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa002.fm.intel.com with ESMTP; 23 Dec 2026 19:32:35 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com, Arun R Murthy <arun.r.murthy@intel.com>,
 Gustavo Sousa <gustavo.sousa@intel.com>
Subject: [PATCH] drm/i915/display: Don't report pipe A for disabled encoders
 in readout
Date: Thu, 24 Dec 2026 08:57:26 +0530
Message-Id: <20261224032726.143857-1-arun.r.murthy@intel.com>
X-Mailer: git-send-email 2.25.1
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The encoder hw state readout initialized pipe to 0, so for an encoder
whose get_hw_state() returns false the debug message would claim the
encoder is on pipe A. Drop the initializer and set pipe to INVALID_PIPE
in the disabled branch instead.

pipe_name() would turn INVALID_PIPE into '@', so print '*' for it, as
in skl_watermark.c

Suggested-by: Gustavo Sousa <gustavo.sousa@intel.com>
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_modeset_setup.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_modeset_setup.c b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
index c3c46cffd0a6..3ae996cffdd2 100644
--- a/drivers/gpu/drm/i915/display/intel_modeset_setup.c
+++ b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
@@ -743,7 +743,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 
 	for_each_intel_encoder(display->drm, encoder) {
 		struct intel_crtc_state *crtc_state = NULL;
-		enum pipe pipe = 0;
+		enum pipe pipe;
 
 		if (encoder->get_hw_state(encoder, &pipe)) {
 			crtc = intel_crtc_for_pipe(display, pipe);
@@ -777,6 +777,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 							false);
 
 			encoder->base.crtc = NULL;
+			pipe = INVALID_PIPE;
 		}
 
 		if (encoder->sync_state)
@@ -786,7 +787,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 			    "[ENCODER:%d:%s] hw state readout: %s, pipe %c\n",
 			    encoder->base.base.id, encoder->base.name,
 			    str_enabled_disabled(encoder->base.crtc),
-			    pipe_name(pipe));
+			    pipe != INVALID_PIPE ? pipe_name(pipe) : '*');
 	}
 
 	intel_dpll_readout_hw_state(display);
-- 
2.25.1

