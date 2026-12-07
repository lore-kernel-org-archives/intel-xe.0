Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A904606A69E
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JOQIn5Ez
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F89610EF44;
	Mon,  7 Dec 2026 14:56:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CC4410EF44;
 Mon,  7 Dec 2026 14:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796655381; x=1828191381;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=lVOJ6TGCTJbZhI+aopn/PH4Pec6wIEiQXrVLLFcDp8E=;
 b=JOQIn5EzE5mo3r2z0rsSnAHy1dvsPD2GfaZ6ML7ztR8fMOjCj+B48V4F
 2UMSMZWDJsQzjZTTNtFDbQgaz73KoZMaiDPuWkmW6GMxkZ7otnSf+cO8w
 IXSmWDN8LiIumOqTv0F67pQDBoB9zMdbQ6a7XPKtBCrdj6lo1RxWSs8YA
 ZTuFAhjIjicv90Z5bcdgp2azaPs5N5T9v6quACi6kiCGUJRirh4t2mNvK
 lCHHMR0+iSTImazmZX8WxgFiOoatbP//SHozpzi2jioKiLDKqpacirCqk
 9Y9ws95fCIkYIM6n3fOHh1RGFF/j9nC2byrOYrBUMBx8O8CV7VvPzGBAU A==;
X-CSE-ConnectionGUID: dwNpODSbR7KqraknqQxGBA==
X-CSE-MsgGUID: snaRiY2NQIS2CdkWtetDHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5612063"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5612063"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:56:21 -0800
X-CSE-ConnectionGUID: L2FLv5uhT42Zmaq4v6bbJQ==
X-CSE-MsgGUID: ABKduPxqQ8y1BMxF5B/xcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15189034"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa009.jf.intel.com with ESMTP; 07 Dec 2026 06:56:20 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v3 3/3] drm/i915/display: Wait for the ddb update after the
 joiner primary commits
Date: Mon,  7 Dec 2026 14:55:41 +0000
Message-ID: <20261207145541.1667401-4-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207145541.1667401-1-mika.kahola@intel.com>
References: <20261203084518.179927-1-mika.kahola@intel.com>
 <20261207145541.1667401-1-mika.kahola@intel.com>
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

The vblank wait for a joiner secondary's ddb change runs before the
primary is committed, so the joined pipes are committed a frame apart.

With the PSR trans push only the primary sends the frame change, so
wait after the primary instead. Wait as before if the primary is not
committed in the same pass or its new ddb overlaps a secondary's old
ddb.

On Lunar Lake, disabling a third pipe next to a joined PSR2 panel
takes 83-92 ms instead of 132-142 ms.

Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 54 +++++++++++++++++++-
 1 file changed, 52 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 5ca0929c63f1..cd7f5c9ee641 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -7249,6 +7249,44 @@ static void intel_commit_modeset_enables(struct intel_atomic_state *state)
 	}
 }
 
+/* Can the ddb wait of @crtc_state be left to its joiner primary's commit? */
+static bool skl_joiner_defer_ddb_wait(struct intel_atomic_state *state,
+				      const struct intel_crtc_state *crtc_state,
+				      const struct skl_ddb_entry *entries,
+				      u8 update_pipes)
+{
+	struct intel_crtc *primary_crtc = intel_primary_crtc(crtc_state);
+	u8 secondary_pipes = intel_crtc_joiner_secondary_pipes(crtc_state);
+	const struct intel_crtc_state *primary_crtc_state, *old_crtc_state;
+	struct skl_ddb_entry old_entries[I915_MAX_PIPES] = {};
+	const struct skl_ddb_entry *ddb;
+	struct intel_crtc *crtc;
+
+	if (!intel_crtc_is_joiner_secondary(crtc_state))
+		return false;
+
+	/* Without the trans push each pipe sends its own frame change */
+	if (!intel_psr_use_trans_push(crtc_state))
+		return false;
+
+	if ((update_pipes & BIT(primary_crtc->pipe)) == 0)
+		return false;
+
+	primary_crtc_state = intel_atomic_get_new_crtc_state(state, primary_crtc);
+	ddb = &primary_crtc_state->wm.skl.ddb;
+
+	/* A secondary may still use its old ddb when the primary's update latches */
+	for_each_old_intel_crtc_in_state(state, crtc, old_crtc_state) {
+		if (secondary_pipes & BIT(crtc->pipe))
+			old_entries[crtc->pipe] = old_crtc_state->wm.skl.ddb;
+	}
+
+	return !skl_ddb_allocation_overlaps(ddb, entries, I915_MAX_PIPES,
+					    primary_crtc->pipe) &&
+		!skl_ddb_allocation_overlaps(ddb, old_entries, I915_MAX_PIPES,
+					     primary_crtc->pipe);
+}
+
 static void skl_commit_modeset_enables(struct intel_atomic_state *state)
 {
 	struct intel_display *display = to_intel_display(state);
@@ -7256,6 +7294,7 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
 	struct intel_crtc_state *old_crtc_state, *new_crtc_state;
 	struct skl_ddb_entry entries[I915_MAX_PIPES] = {};
 	u8 update_pipes = 0, modeset_pipes = 0;
+	u8 wait_pipes = 0;
 
 	for_each_oldnew_intel_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state) {
 		enum pipe pipe = crtc->pipe;
@@ -7298,6 +7337,7 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
 		 * send the uapi events after secondaries are done.
 		 */
 		for_each_oldnew_intel_crtc_in_state_reverse(state, crtc, old_crtc_state, new_crtc_state) {
+			u8 joined_pipes = intel_crtc_joined_pipe_mask(new_crtc_state);
 			enum pipe pipe = crtc->pipe;
 
 			if ((update_pipes & BIT(pipe)) == 0)
@@ -7312,16 +7352,26 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
 
 			intel_update_crtc(state, crtc);
 
+			if (!skl_ddb_entry_equal(&new_crtc_state->wm.skl.ddb,
+						 &old_crtc_state->wm.skl.ddb))
+				wait_pipes |= BIT(pipe);
+
+			/* The joiner primary sends the PSR frame change for the secondaries too */
+			if (skl_joiner_defer_ddb_wait(state, new_crtc_state,
+						      entries, update_pipes))
+				continue;
+
 			/*
 			 * If this is an already active pipe, it's DDB changed,
 			 * and this isn't the last pipe that needs updating
 			 * then we need to wait for a vblank to pass for the
 			 * new ddb allocation to take effect.
 			 */
-			if (!skl_ddb_entry_equal(&new_crtc_state->wm.skl.ddb,
-						 &old_crtc_state->wm.skl.ddb) &&
+			if ((wait_pipes & joined_pipes) &&
 			    (update_pipes | modeset_pipes))
 				intel_crtc_wait_for_next_vblank(crtc);
+
+			wait_pipes &= ~joined_pipes;
 		}
 	}
 
-- 
2.43.0

