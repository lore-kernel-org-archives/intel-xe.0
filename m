Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6E3606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 10:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gigxE1md
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15FC810F0DB;
	Wed, 23 Dec 2026 10:49:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD57D10E401;
 Wed, 23 Dec 2026 10:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798022983; x=1829558983;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=F2BbANjSi8N+1FUVH6CizkLjBsriDhXeaFNEn4HxoUU=;
 b=gigxE1md31rsbQdhX+f3fmA70TQrVQ0X0fwyRdj6FV0b3jCz+ETzr3hJ
 tJtK6fU20p6sTPtP1+pDr3hRbvIcMp6uSTlim0KYJC76mwixwvErIbfI2
 2RJSW+ymAntav3N30Q7bu2Ec6Pp/Ucm9DhmiDyjLGIXS/DhVZILAFIOH5
 5Z2nLtJJr7yvIXKyVz6Mv7o1xDqCg2D7yaLvtO5PddTxC+yMOT78fzMDZ
 Wm1IgDw876FSdH3P9WMxQ3L0racEi7OQyGG6bbKR4TWgA2kG3bsNRfYlZ
 AU+//SevnyhbjodwSAuwL+GCDgsjSlFTmhFPp36jvEU6kIhggyKWUqQrH g==;
X-CSE-ConnectionGUID: rss1rKAcQCmIwqihiorLrA==
X-CSE-MsgGUID: M6Tfrs13SiuiWd07qNY7+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7075037"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7075037"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:49:43 -0800
X-CSE-ConnectionGUID: VfLe/SxDSD+XCjer7U4/4Q==
X-CSE-MsgGUID: bz01pPhTRm2xNKKnomV7UQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19967787"
Received: from vsrini4-xps-8920.iind.intel.com ([10.223.167.75])
 by fmviesa010.fm.intel.com with ESMTP; 23 Dec 2026 02:49:39 -0800
From: Vidya Srinivas <vidya.srinivas@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, jani.nikula@intel.com,
 vinod.govindapillai@intel.com, gildekel@google.com, sammc@google.com,
 Vidya Srinivas <vidya.srinivas@intel.com>
Subject: [RFC PATCH v2 1/2] drm/i915/pmdemand: Use the pmdemand state's own
 serialization
Date: Wed, 23 Dec 2026 16:08:20 +0530
Message-ID: <20261223103821.2225036-2-vidya.srinivas@intel.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261223103821.2225036-1-vidya.srinivas@intel.com>
References: <20261221163905.2214677-1-vidya.srinivas@intel.com>
 <20261223103821.2225036-1-vidya.srinivas@intel.com>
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

Since commit e0aee99015a7 ("drm/i915: Rework global state serializaiton")
serializing a global state no longer pulls all CRTCs into the commit,
the global state commit tracking takes care of the ordering instead.
But intel_atomic_global_state_is_serialized() still checks for all
CRTCs, so pmdemand treats almost every commit as unserialized and uses
the current register value as a floor. A modeset that doesn't touch
all pipes can then never lower the PM Demand parameters.

This shows up when the firmware lit eDP is taken over without a full
modeset of all CRTCs (e.g. to keep the boot logo): PM Demand keeps the
firmware's QCLK GV BW of 0xffff, which keeps SAGV disabled and memory
at its max frequency (~800 mW extra at idle) until suspend/resume.
DPMS off/on or unplugging a display doesn't lower it either.

Use the serialized flag of the pmdemand global state instead, and let
a serialized commit reprogram the registers even if the software state
didn't change, as the hardware may still hold higher values. Drop the
now unused intel_atomic_global_state_is_serialized().

Fixes: e0aee99015a7 ("drm/i915: Rework global state serializaiton")
Signed-off-by: Vidya Srinivas <vidya.srinivas@intel.com>
---
 drivers/gpu/drm/i915/display/intel_global_state.c | 12 ------------
 drivers/gpu/drm/i915/display/intel_global_state.h |  1 -
 drivers/gpu/drm/i915/display/intel_pmdemand.c     | 15 +++++++++++----
 3 files changed, 11 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_global_state.c b/drivers/gpu/drm/i915/display/intel_global_state.c
index c4aea021fb82..d05526cc7802 100644
--- a/drivers/gpu/drm/i915/display/intel_global_state.c
+++ b/drivers/gpu/drm/i915/display/intel_global_state.c
@@ -326,18 +326,6 @@ int intel_atomic_serialize_global_state(struct intel_atomic_state *state,
 	return 0;
 }
 
-bool
-intel_atomic_global_state_is_serialized(struct intel_atomic_state *state)
-{
-	struct intel_display *display = to_intel_display(state);
-	struct intel_crtc *crtc;
-
-	for_each_intel_crtc(display, crtc)
-		if (!intel_atomic_get_new_crtc_state(state, crtc))
-			return false;
-	return true;
-}
-
 int
 intel_atomic_global_state_setup_commit(struct intel_atomic_state *state)
 {
diff --git a/drivers/gpu/drm/i915/display/intel_global_state.h b/drivers/gpu/drm/i915/display/intel_global_state.h
index 8aef5c2ee4f2..a161b7a4fa91 100644
--- a/drivers/gpu/drm/i915/display/intel_global_state.h
+++ b/drivers/gpu/drm/i915/display/intel_global_state.h
@@ -62,6 +62,5 @@ int intel_atomic_global_state_setup_commit(struct intel_atomic_state *state);
 void intel_atomic_global_state_commit_done(struct intel_atomic_state *state);
 int intel_atomic_global_state_wait_for_dependencies(struct intel_atomic_state *state);
 
-bool intel_atomic_global_state_is_serialized(struct intel_atomic_state *state);
 
 #endif
diff --git a/drivers/gpu/drm/i915/display/intel_pmdemand.c b/drivers/gpu/drm/i915/display/intel_pmdemand.c
index 4916f145f970..a469f9691ac3 100644
--- a/drivers/gpu/drm/i915/display/intel_pmdemand.c
+++ b/drivers/gpu/drm/i915/display/intel_pmdemand.c
@@ -640,7 +640,11 @@ void intel_pmdemand_pre_plane_update(struct intel_atomic_state *state)
 	if (!HAS_PMDEMAND(display))
 		return;
 
-	if (!new_pmdemand_state ||
+	if (!new_pmdemand_state)
+		return;
+
+	/* The hardware may still hold higher values, e.g. from firmware */
+	if (!new_pmdemand_state->base.serialized &&
 	    !intel_pmdemand_state_changed(new_pmdemand_state,
 					  old_pmdemand_state))
 		return;
@@ -649,7 +653,7 @@ void intel_pmdemand_pre_plane_update(struct intel_atomic_state *state)
 
 	intel_pmdemand_program_params(display, new_pmdemand_state,
 				      old_pmdemand_state,
-				      intel_atomic_global_state_is_serialized(state));
+				      new_pmdemand_state->base.serialized);
 }
 
 void intel_pmdemand_post_plane_update(struct intel_atomic_state *state)
@@ -663,7 +667,10 @@ void intel_pmdemand_post_plane_update(struct intel_atomic_state *state)
 	if (!HAS_PMDEMAND(display))
 		return;
 
-	if (!new_pmdemand_state ||
+	if (!new_pmdemand_state)
+		return;
+
+	if (!new_pmdemand_state->base.serialized &&
 	    !intel_pmdemand_state_changed(new_pmdemand_state,
 					  old_pmdemand_state))
 		return;
@@ -671,5 +678,5 @@ void intel_pmdemand_post_plane_update(struct intel_atomic_state *state)
 	WARN_ON(!new_pmdemand_state->base.changed);
 
 	intel_pmdemand_program_params(display, new_pmdemand_state, NULL,
-				      intel_atomic_global_state_is_serialized(state));
+				      new_pmdemand_state->base.serialized);
 }
-- 
2.45.2

