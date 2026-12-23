Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4967606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 08:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LSF8+SUg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72A4C10E973;
	Wed, 23 Dec 2026 08:06:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C22B10E3D7;
 Wed, 23 Dec 2026 08:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798013200; x=1829549200;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=x3K6rIjkP9iZ9FRi+ApBdzNmExWWW53OUnrL7ujWtkA=;
 b=LSF8+SUgPyCPwuMQC0jD/fR9EHHYXDh2DEI1cggeibDSxdcc6znwyjFw
 rWqPdE9Jd8xo9jYLQHTOLNxaF6m9DUf3h/KVXv//xgoZOkqeXESTIWQoK
 bjCoyQgxli0Gi3g1/yNRHzpqvXngmBXV7e+nmAzwNJbRS2i6P+hAiR5J5
 7fIcLvh0DqfLFTrrk0duXyp3E2QUN9hDiwsHHXlMfvVZYt9VHit8sQ9IT
 5SdCdl5q5r0PTjjfJTDW4yyYbAeT4bPBEj7S4GBzZpaMJioqxUrkvtdpk
 WK+rl+2kLnLEMQ8xpU8KRLYLvKlcyQUjjrKq3ycLSrjThxa8Zbnc9l+I3 g==;
X-CSE-ConnectionGUID: PKJUYAffS+K3uTpOKankUA==
X-CSE-MsgGUID: IwdPd7ahSTez9YUQijdk2g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7263837"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7263837"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:06:40 -0800
X-CSE-ConnectionGUID: tJ8tM8J5QzWx7Ju+/W/o2A==
X-CSE-MsgGUID: GWTCAf55TqKFdS10AgzNCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="20953540"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 00:06:39 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v7 1/5] drm/i915/wm: Recompute the final watermarks for pipes
 added by the ddb code
Date: Wed, 23 Dec 2026 08:06:31 +0000
Message-ID: <20261223080635.932158-2-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223080635.932158-1-mika.kahola@intel.com>
References: <20261223080635.932158-1-mika.kahola@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

The final watermarks are reloaded from the raw ones only for the pipes
already in the atomic state. A pipe added by the ddb allocation keeps
its old final watermarks, where the levels that did not fit are zeroed.
The plane ddb allocation then starts from a zeroed level and skips the
pruning of the levels below it.

On Lunar Lake, enabling a third pipe for the second time next to a pipe
with three planes left two of the planes with 11 blocks of ddb each,
while their enabled level 0 watermark needs 16.

Reload the final watermarks after the ddb allocation has added its
pipes.

Signed-off-by: Mika Kahola <mika.kahola@intel.com>
Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/skl_watermark.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/drm/i915/display/skl_watermark.c
index b8ed1101261c..4351f460cc83 100644
--- a/drivers/gpu/drm/i915/display/skl_watermark.c
+++ b/drivers/gpu/drm/i915/display/skl_watermark.c
@@ -2372,9 +2372,7 @@ static int skl_build_pipe_wm(struct intel_atomic_state *state,
 			return ret;
 	}
 
-	crtc_state->wm.skl.optimal = crtc_state->wm.skl.raw;
-
-	return skl_wm_check_vblank(crtc_state);
+	return 0;
 }
 
 static bool skl_wm_level_equals(const struct skl_wm_level *l1,
@@ -2587,6 +2585,13 @@ skl_compute_ddb(struct intel_atomic_state *state)
 	}
 
 	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state) {
+		/* The crtcs added above still have the old final watermarks */
+		new_crtc_state->wm.skl.optimal = new_crtc_state->wm.skl.raw;
+
+		ret = skl_wm_check_vblank(new_crtc_state);
+		if (ret)
+			return ret;
+
 		ret = skl_crtc_allocate_plane_ddb(state, crtc);
 		if (ret)
 			return ret;
-- 
2.43.0

