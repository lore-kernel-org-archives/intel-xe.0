Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C37606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 07:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VIbNr0Dh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB8AF10E47A;
	Mon,  7 Dec 2026 07:31:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52A5510F000;
 Mon,  7 Dec 2026 07:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796628709; x=1828164709;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=2J2TkCP5kz5cKq8hGJAHKqdvrysGsG8XR5jC3eSzBeo=;
 b=VIbNr0Dh9+R+YDCDywRkD7XLk3im4LarHoCDh5ySsbKXt8lYFfBqEgdf
 zw/nvs9QwTy/k7Avhl6BcAhPJweC468fAA/CM1ffFfHdfzW+7aA1JkU8j
 X12hAFzrbbB69q2jY4vB/m0d/0kpxQVqLJ/4/YVdvoO/2S5Ks5Io5EkhE
 +wD5kx6Xe3/nOrb/1G81sa+ymUFSmjOYWHsY0oeKyLWf30dX18mYe6M4V
 AYoITTaiFLKs7S3bbzoO2V0bbZTuaYotUuLwdKOfgGGJVKkwrkuNr0tiO
 aCfJhIsaPnMuFK09p1hwaps0AUCZjKjBg2uoEIRmWP3YVZ8IEDO5Ulkbs g==;
X-CSE-ConnectionGUID: lo5IO/Z+QzGrxTzpKCeA/w==
X-CSE-MsgGUID: GEmYfw89QHWXy4yrll5Frg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5541619"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5541619"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 23:31:48 -0800
X-CSE-ConnectionGUID: fie/BAQLRGaFdtWci+ZpRQ==
X-CSE-MsgGUID: EWWcQr5FSh6ImMVHhGxVPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14670907"
Received: from srr4-3-linux-101-amanna.iind.intel.com ([10.190.238.88])
 by fmviesa005.fm.intel.com with ESMTP; 06 Dec 2026 23:31:46 -0800
From: Animesh Manna <animesh.manna@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com, uma.shankar@intel.com,
 dibin.moolakadan.subrahmanian@intel.com,
 Animesh Manna <animesh.manna@intel.com>
Subject: [PATCH 1/2] drm/i915/cmtg: Move CMTG disable conditions into
 intel_cmtg_disable()
Date: Mon,  7 Dec 2026 13:00:35 +0530
Message-ID: <20261207073135.2336240-1-animesh.manna@intel.com>
X-Mailer: git-send-email 2.43.0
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The callers of intel_cmtg_disable() open code the checks for whether
CMTG is enabled and allowed on the CRTC, and also select the CMTG clock
before disabling it. These are CMTG internals and are better handled
in intel_cmtg.c, similar to how intel_dpll_disable() hides its own
conditions from hsw_crtc_disable().

Move the cmtg.enabled and intel_cmtg_is_allowed() checks along with the
clock selection into intel_cmtg_disable(), and simplify the callers in
hsw_crtc_disable() and intel_update_crtc() accordingly. The
intel_crtc_vrr_enabling() check stays with the caller as it decides
when CMTG should be disabled during a commit.

No functional change intended.

Suggested-by: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Animesh Manna <animesh.manna@intel.com>
---
 drivers/gpu/drm/i915/display/intel_cmtg.c    |  4 +++-
 drivers/gpu/drm/i915/display/intel_display.c | 10 ++--------
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_cmtg.c b/drivers/gpu/drm/i915/display/intel_cmtg.c
index 3c0f5b2fb2e7..b7f4c4755bf0 100644
--- a/drivers/gpu/drm/i915/display/intel_cmtg.c
+++ b/drivers/gpu/drm/i915/display/intel_cmtg.c
@@ -180,9 +180,11 @@ void intel_cmtg_disable(const struct intel_crtc_state *crtc_state)
 	enum transcoder cmtg_transcoder = to_cmtg_transcoder(crtc_state->cpu_transcoder);
 	u32 clk_sel_clr = 0, interrupt_mask = 0;
 
-	if (!crtc->cmtg.enabled)
+	if (!crtc->cmtg.enabled || !intel_cmtg_is_allowed(crtc_state))
 		return;
 
+	intel_cmtg_set_clk_select(crtc_state);
+
 	if (drm_WARN_ON(display->drm, cmtg_transcoder == INVALID_TRANSCODER))
 		return;
 
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29..6e0330130b7a 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -1830,10 +1830,7 @@ static void hsw_crtc_disable(struct intel_atomic_state *state,
 	 * transcoder and port PLL are torn down in
 	 * intel_encoders_post_disable()/intel_dpll_disable().
 	 */
-	if (crtc->cmtg.enabled && intel_cmtg_is_allowed(old_crtc_state)) {
-		intel_cmtg_set_clk_select(old_crtc_state);
-		intel_cmtg_disable(old_crtc_state);
-	}
+	intel_cmtg_disable(old_crtc_state);
 
 	intel_encoders_post_disable(state, crtc);
 
@@ -7106,11 +7103,8 @@ static void intel_update_crtc(struct intel_atomic_state *state,
 	    old_crtc_state->inherited)
 		intel_crtc_arm_fifo_underrun(crtc, new_crtc_state);
 
-	if (crtc->cmtg.enabled && intel_crtc_vrr_enabling(state, crtc) &&
-	    intel_cmtg_is_allowed(new_crtc_state)) {
-		intel_cmtg_set_clk_select(new_crtc_state);
+	if (intel_crtc_vrr_enabling(state, crtc))
 		intel_cmtg_disable(new_crtc_state);
-	}
 }
 
 static void intel_old_crtc_state_disables(struct intel_atomic_state *state,
-- 
2.43.0

