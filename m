Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCAF606A322
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 12:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cd3Tx4Y5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00D5A10FE88;
	Tue, 15 Dec 2026 12:45:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE8A210FE82;
 Tue, 15 Dec 2026 12:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797338690; x=1828874690;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=1juhgRIgPGaVvCoTkv3ay3eBWnaBTTp9PHT1hJ4ibUc=;
 b=Cd3Tx4Y5jzFG5lTXjAE9+CgV2Q1SHds0ywS9ZitjO6U+anVEMWjr4WnI
 Cla8MD2hqvRyEBDFWq8IZyklSnEcuqgstsmNviWlKTDvQ8ZOFxw8I/epm
 JUXhnB1j78d9YKAjCk5ejAuUYA25oPRY6v13/Df8Lg5V9KTOBXLSrJGvA
 j1pebmra0AATs3AWh5gwYL8/9A/H9EPFwUdhhreD3gpee9lc79ZgMHPRM
 AEzljRYQddSXGfek1BFPZrAhdUJSo25w+tj97XqXIOZbrgvDUJ58DBSRu
 ceddN/9SxRvzG3jZrABDlovuUvc4tdWxe3j5n5oSOn66R4rjQzUt+zh2Z w==;
X-CSE-ConnectionGUID: hlYr5sE2QX63uCVbCbPvvw==
X-CSE-MsgGUID: wuAwWr6jQkWzJQJXlD1Y5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6377881"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6377881"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:44:49 -0800
X-CSE-ConnectionGUID: rlrCdscjRFu+E7qWj4MJXg==
X-CSE-MsgGUID: Xt4HPVWUSfWnQ8O4Xxjwmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17240872"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 04:44:48 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v5 4/5] drm/i915/psr: Report the no PSR reason when the pipe
 is enabled
Date: Tue, 15 Dec 2026 12:44:28 +0000
Message-ID: <20261215124429.2987831-5-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215124429.2987831-1-mika.kahola@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <20261215124429.2987831-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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

