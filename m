Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116F8606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 03:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ssz2a0NI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDD1410E03F;
	Wed, 23 Dec 2026 03:07:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31B9610E03F;
 Wed, 23 Dec 2026 03:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797995216; x=1829531216;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=2Kzo8nakHaICYi0ne6Jf8Aj7iVid1N2btJ2SUrjdtWs=;
 b=Ssz2a0NIg5kRx3Eq0DHk/QzkNpcShK7Y2Ik+hUJmiLTVH0EaJBceXAnK
 LNdkMqtHbV2yQ2/MPsVsLkAroE8AHV8H6qULppjwCQ0LvaikxJHPHxUZO
 HskXR1mwWf7llqzGjjLZsg03cxtJtSUHFMu9YrIZQalLxUCSbKBZsPBxV
 M2YcPhKMLMWzgYRrIubI7TvF6Y+mpf7wf0ntMTDSbXj8GBihJhsiPxtm/
 ybwLK9lG+53/Zo+872K4iu9lW04E9wbU7kesDfKO9AKrzJmbXGGSN3e2T
 Uro42EsN59yJZ8JYs+OSNhHz/DaJCAGewtztSVr9LiDR4MPHemQ8e28cI w==;
X-CSE-ConnectionGUID: rK0j/Jw1S2qTjIk7X2UivQ==
X-CSE-MsgGUID: ioRg8Hg7Sxar5enXApFrEg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7112054"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7112054"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 19:06:55 -0800
X-CSE-ConnectionGUID: IXGJko4dSzOhSvvJtYtXXQ==
X-CSE-MsgGUID: 2VBiL1hHSwSN+4dxzp7Eag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19494026"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa009.fm.intel.com with ESMTP; 22 Dec 2026 19:06:53 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: gustavo.sousa@intel.com, jani.nikula@intel.com,
 Arun R Murthy <arun.r.murthy@intel.com>, stable@vger.kernel.org
Subject: [PATCH] drm/i915/display: Use crtc->pipe for pmdemand port clock
 readout
Date: Wed, 23 Dec 2026 08:31:24 +0530
Message-Id: <20261223030124.3789228-1-arun.r.murthy@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In intel_modeset_readout_hw_state(), 'pipe' is only assigned inside the
encoder loop, but it is also used after the loop, when the per-CRTC port
clock is stored via intel_pmdemand_update_port_clock().

If no encoders are registered, 'pipe' is never initialized and is used as
an index into pmdemand_state->ddi_clocks[], giving an out-of-bounds
write. Otherwise it holds whatever the last encoder reported, so every
CRTC stores its port clock in the same, wrong, slot.

Use crtc->pipe instead, and make 'pipe' local to the encoder loop so it
can't be misused outside it again.

Fixes: 4c4cc7ac207f ("drm/i915/mtl: Add support for PM DEMAND")
Cc: <stable@vger.kernel.org>
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_modeset_setup.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_modeset_setup.c b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
index 6ef68ac39a89..c3c46cffd0a6 100644
--- a/drivers/gpu/drm/i915/display/intel_modeset_setup.c
+++ b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
@@ -713,7 +713,6 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 {
 	struct intel_pmdemand_state *pmdemand_state =
 		to_intel_pmdemand_state(display->pmdemand.obj.state);
-	enum pipe pipe;
 	struct intel_crtc *crtc;
 	struct intel_encoder *encoder;
 	struct intel_connector *connector;
@@ -744,8 +743,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 
 	for_each_intel_encoder(display->drm, encoder) {
 		struct intel_crtc_state *crtc_state = NULL;
-
-		pipe = 0;
+		enum pipe pipe = 0;
 
 		if (encoder->get_hw_state(encoder, &pipe)) {
 			crtc = intel_crtc_for_pipe(display, pipe);
@@ -887,7 +885,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 		drm_dbg_kms(display->drm, "[CRTC:%d:%s] min_cdclk %d kHz\n",
 			    crtc->base.base.id, crtc->base.name, crtc_state->min_cdclk);
 
-		intel_pmdemand_update_port_clock(display, pmdemand_state, pipe,
+		intel_pmdemand_update_port_clock(display, pmdemand_state, crtc->pipe,
 						 crtc_state->port_clock);
 	}
 
-- 
2.25.1

