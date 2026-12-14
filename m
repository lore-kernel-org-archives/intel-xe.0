Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845E0606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nkJePWnf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F77E10F447;
	Mon, 14 Dec 2026 10:01:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7984610F441;
 Mon, 14 Dec 2026 10:01:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242490; x=1828778490;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=okGRmjlh+3kR79TEj32NTacX6FH0YRscWE0MZtCgcWQ=;
 b=nkJePWnfgdyxIGtrhViYg/D0NJ63WxQRrnhPw3mfkFlo4AXzzX16qx51
 U94Ax9Si2TV7FbXdBEMp3hXjsxDQvmMK7RJTEmu7i58GAimtLA3xvH0vA
 EW9e0wjR5AzbokCzm+dc8jSEioeWKtZt4+daoIc6kEd+TmRUwsX8Wgtt1
 neB9P3w50Q6SKVOzT2uRV+1ZVkB7rP4ZjNEmDMOjew0g6+OzNJOeHYSIf
 WNx4jHvvynU7oRl/KYi+klx5r6Yuonx6jg5Edjp0ZzmXn/RHAAO+6pwSz
 4Y6hSjjZVNOucbmX9/zK+akJTRdcReazl7c/wVp1PMx9P1FluSrz+1hnn Q==;
X-CSE-ConnectionGUID: WPFy4Pk5RkWl7YaKy7eQOQ==
X-CSE-MsgGUID: lSn5yWQtSDCYm0Pj5GcZXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275697"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275697"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:28 -0800
X-CSE-ConnectionGUID: QOhmQxNWTIarPfeeixaI7g==
X-CSE-MsgGUID: RAzVOkn8ReWIUG9QnqDqwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193650"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:28 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 05/16] drm/i915/audio: Rename enable_audio_dsc_wa()
Date: Mon, 14 Dec 2026 15:08:16 +0530
Message-ID: <20261214093829.2227331-6-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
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

Besides applying the Audio WA for 4k DSC usecases, the function always
enables the Hblank Early indication for DP on display version 11 and
later, and it will also program the Hblank Early for the MSA placement
WA. Rename it to enable_audio_hblank_early() to reflect this.

No functional changes.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_audio.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
index 32f8c5e55319..e656f7cfd49e 100644
--- a/drivers/gpu/drm/i915/display/intel_audio.c
+++ b/drivers/gpu/drm/i915/display/intel_audio.c
@@ -506,8 +506,8 @@ static unsigned int calc_samples_room(const struct intel_crtc_state *crtc_state)
 		(pixel_clk * (48 / lanes + 2));
 }
 
-static void enable_audio_dsc_wa(struct intel_encoder *encoder,
-				const struct intel_crtc_state *crtc_state)
+static void enable_audio_hblank_early(struct intel_encoder *encoder,
+				      const struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(encoder);
 	enum transcoder cpu_transcoder = crtc_state->cpu_transcoder;
@@ -561,9 +561,9 @@ static void hsw_audio_codec_enable(struct intel_encoder *encoder,
 
 	mutex_lock(&display->audio.mutex);
 
-	/* Enable Audio WA for 4k DSC usecases */
+	/* Hblank Early programming, including the Audio WA for 4k DSC */
 	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP))
-		enable_audio_dsc_wa(encoder, crtc_state);
+		enable_audio_hblank_early(encoder, crtc_state);
 
 	intel_audio_sdp_split_update(crtc_state, true);
 
-- 
2.50.1

