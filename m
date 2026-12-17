Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE67606A682
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PDM1j+MV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27E73112F7B;
	Thu, 17 Dec 2026 12:04:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E877F112F82;
 Thu, 17 Dec 2026 12:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797509075; x=1829045075;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=c/X2mZv1V3QA/nDRqJQmtdbUCC9zN8yEcd/UOLU/LIg=;
 b=PDM1j+MVzWEMPWmiY3Stf6ja85BLki8bIE/ZPgktqC8ZdT7z694zeoZP
 OIu20VSjEXZm5hTvTcskXOQMqeztZbKdJwgb2xsybiut6fEqA4OoOWbas
 k1R+Pq1t0m3WV27I3CPPDqF1iyVVm6OslB+yHEl5StP7Tf6uFum96H1M1
 2eZElNqSao1WuWW4jhGxONvDdVWNoJtjI9UCcdTV8VqEfK+L6dUpIZbnZ
 B/uZHrHOtfRRonjEClRr+ZyqHOaRnAKHxuKk3m3mmxSzZXtp/TaMp5QNb
 cfbXemZcW67EDWYyLEnHm5nppa2wzMjWwI4hxGdJ6zq8kNreeFSekeiU9 w==;
X-CSE-ConnectionGUID: 3ri3JTDHSz6iLjr3o14NHg==
X-CSE-MsgGUID: jBfXFTQjQQucCaGerF4TPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6550460"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6550460"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:04:34 -0800
X-CSE-ConnectionGUID: CXsoJlc9S6Sb2VkIjK7hhw==
X-CSE-MsgGUID: x7kyXtNaRoSnIp3+YAcn2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17401720"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 04:04:33 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v5 2/5] drm/i915/wm: Keep joined pipes together when the ddb
 changes
Date: Thu, 17 Dec 2026 12:04:22 +0000
Message-ID: <2613ea58f2ed18db7a4aae3ce44878857c8c4467.1797337994.git.mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797337994.git.mika.kahola@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <cover.1797337994.git.mika.kahola@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A ddb reallocation adds only the pipes whose allocation changes to the
atomic state. That can add a joiner secondary without its primary. Only
the primary has a uapi event, so the commit does not wait for the
secondary's DSB to finish:

 [CRTC:690:pipe D] DSB 0 timed out waiting for idle

Add all the joined pipes when the ddb code adds one of them.

Fixes: 45c548642b56 ("drm/i915/dsb: Use DSB for plane/color management updates")
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 28 ++++++++++++++------
 drivers/gpu/drm/i915/display/intel_display.h |  1 +
 drivers/gpu/drm/i915/display/skl_watermark.c |  5 ++++
 3 files changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29..5ca0929c63f1 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -6437,6 +6437,22 @@ static int intel_async_flip_check_hw(struct intel_atomic_state *state, struct in
 	return 0;
 }
 
+int intel_joiner_add_crtcs(struct intel_atomic_state *state, u8 joiner_pipes)
+{
+	struct intel_display *display = to_intel_display(state);
+	struct intel_crtc *crtc;
+
+	for_each_intel_crtc_in_pipe_mask(display, crtc, joiner_pipes) {
+		struct intel_crtc_state *crtc_state =
+			intel_atomic_get_crtc_state(&state->base, crtc);
+
+		if (IS_ERR(crtc_state))
+			return PTR_ERR(crtc_state);
+	}
+
+	return 0;
+}
+
 static int intel_joiner_add_affected_crtcs(struct intel_atomic_state *state)
 {
 	struct intel_display *display = to_intel_display(state);
@@ -6446,7 +6462,7 @@ static int intel_joiner_add_affected_crtcs(struct intel_atomic_state *state)
 	struct intel_crtc *crtc;
 	u8 affected_pipes = 0;
 	u8 modeset_pipes = 0;
-	int i;
+	int i, ret;
 
 	/*
 	 * Any plane which is in use by the joiner needs its crtc.
@@ -6470,15 +6486,11 @@ static int intel_joiner_add_affected_crtcs(struct intel_atomic_state *state)
 			modeset_pipes |= crtc_state->joiner_pipes;
 	}
 
-	for_each_intel_crtc_in_pipe_mask(display, crtc, affected_pipes) {
-		crtc_state = intel_atomic_get_crtc_state(&state->base, crtc);
-		if (IS_ERR(crtc_state))
-			return PTR_ERR(crtc_state);
-	}
+	ret = intel_joiner_add_crtcs(state, affected_pipes);
+	if (ret)
+		return ret;
 
 	for_each_intel_crtc_in_pipe_mask(display, crtc, modeset_pipes) {
-		int ret;
-
 		crtc_state = intel_atomic_get_new_crtc_state(state, crtc);
 
 		crtc_state->uapi.mode_changed = true;
diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
index 8bb37dfe47fc..cf78ebed2e4d 100644
--- a/drivers/gpu/drm/i915/display/intel_display.h
+++ b/drivers/gpu/drm/i915/display/intel_display.h
@@ -379,6 +379,7 @@ u8 intel_crtc_joiner_secondary_pipes(const struct intel_crtc_state *crtc_state);
 u8 _intel_modeset_primary_pipes(const struct intel_crtc_state *crtc_state);
 u8 _intel_modeset_secondary_pipes(const struct intel_crtc_state *crtc_state);
 struct intel_crtc *intel_primary_crtc(const struct intel_crtc_state *crtc_state);
+int intel_joiner_add_crtcs(struct intel_atomic_state *state, u8 joiner_pipes);
 bool intel_crtc_get_pipe_config(struct intel_crtc_state *crtc_state);
 bool intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 			       const struct intel_crtc_state *pipe_config,
diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/drm/i915/display/skl_watermark.c
index 4351f460cc83..3163d565eb9a 100644
--- a/drivers/gpu/drm/i915/display/skl_watermark.c
+++ b/drivers/gpu/drm/i915/display/skl_watermark.c
@@ -577,6 +577,11 @@ skl_crtc_allocate_ddb(struct intel_atomic_state *state, struct intel_crtc *crtc)
 	if (IS_ERR(crtc_state))
 		return PTR_ERR(crtc_state);
 
+	/* Joined pipes are committed as one unit */
+	ret = intel_joiner_add_crtcs(state, crtc_state->joiner_pipes);
+	if (ret)
+		return ret;
+
 	/*
 	 * Used for checking overlaps, so we need absolute
 	 * offsets instead of MBUS relative offsets.
-- 
2.43.0

