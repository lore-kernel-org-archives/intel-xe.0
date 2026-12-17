Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A29606A33A
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 12:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=equ2HHOX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62FBD112F97;
	Thu, 17 Dec 2026 12:04:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CC29112FA4;
 Thu, 17 Dec 2026 12:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797509078; x=1829045078;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=1juhgRIgPGaVvCoTkv3ay3eBWnaBTTp9PHT1hJ4ibUc=;
 b=equ2HHOX0pysfOijPQ1cspbfyDcasgOvp8jF/7qImVHPCvnOQ/JvhDhM
 ujhLJABIflIXcu7irPijW8ITV52GpVGbUATmVWn9lYvQABzuY6DkDGvAu
 ws41WMLaZn6vcvMaZuw/wvKRfwab+p8lNfZfUNMxyp/JnbjGBvw/SmyCU
 cE8vlEI6og086eTo2xegKrZjxrnGy1dj3NDF/qXHM9dQKffnWctWQUoZg
 Ha3Oi47KPlDdvM4RxW68/ndcBTFq2R4UEqdA0Z6vlyjKy0flzBkfSpLRO
 nRNUEm0wVJkbtGH7rCW7pme6Oh2H/97AfWjkSfA6h5hlGlELF693qQIVs Q==;
X-CSE-ConnectionGUID: a8fsslZQSOWyCLnVOQ9ijw==
X-CSE-MsgGUID: LORbsoeiQ96hrmQoy77lOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6550463"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6550463"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:04:37 -0800
X-CSE-ConnectionGUID: DCbKD55KS2+O9jSuXAmMow==
X-CSE-MsgGUID: qlAmSTbITo2/3t0X7vRQPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17401728"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 04:04:36 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v5 4/5] drm/i915/psr: Report the no PSR reason when the pipe
 is enabled
Date: Thu, 17 Dec 2026 12:04:24 +0000
Message-ID: <3cb1c258c7534014e1701ad8e49350cd9c43c98f.1797337994.git.mika.kahola@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reason for not enabling PSR is copied to the PSR status in
intel_psr_pre_plane_update(), which walks the encoders of the old crtc
state. A pipe that is being enabled has no encoders in the old state,
so the reason is not reported until the next update of the pipe.

IGT enables the pipe and then waits for the PSR entry, so it doesn't
see the reason and fails instead of skipping the test.

Copy the reason also after the update for the encoders of the new crtc
state.

Fixes: 9a28e4465145 ("drm/i915/display: Add no_psr_reason to PSR debugfs")
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 37ca8dae1b2b..ec02c8b81df5 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -3359,8 +3359,19 @@ void intel_psr_post_plane_update(struct intel_atomic_state *state,
 	struct intel_encoder *encoder;
 	bool dc3co_allowed;
 
-	if (!crtc_state->has_psr)
+	if (!crtc_state->has_psr) {
+		/* A pipe being enabled has no encoders in the old state */
+		for_each_intel_encoder_mask_with_psr(state->base.dev, encoder,
+						     crtc_state->uapi.encoder_mask) {
+			struct intel_psr *psr = &enc_to_intel_dp(encoder)->psr;
+
+			mutex_lock(&psr->lock);
+			psr->no_psr_reason = crtc_state->no_psr_reason;
+			mutex_unlock(&psr->lock);
+		}
+
 		return;
+	}
 
 	dc3co_allowed = intel_display_power_dc3co_allowed(display);
 
-- 
2.43.0

