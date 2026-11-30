Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAC2606A327
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M8aiFmBo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55FAA10E7D2;
	Mon, 30 Nov 2026 04:56:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC07E10E345;
 Mon, 30 Nov 2026 04:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014566; x=1827550566;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5mL3i6fROPpllP5GW5Qtbrbnqs60w7VxO2j/7wtx+AA=;
 b=M8aiFmBoKwp2RVy5RWXxariSnbfGbCae0++q4XQ9CM+XX87nKoh1PtT3
 K1zu6FuC64leFpM0QQSxVTFElNCs+gRvugBV54DLSEHfh5ulfgdi4uxG2
 YdoVwp880vM+XV8GkfTDyBgoeqL4JLj/hspEJmGk77mZ7pgyNohnZAQbL
 Z5LeFINCSxmwuQitKvLiBsktIFYN8FCk6mVnyIDlPkg6m1BALLmHOgJME
 aw81CQiD/WoRr/7Dl5ceg77juZPaG1kXr5g/fz9QuJr1stu1YqmCJMqhL
 Hn2h8SFi7WsPQOckssdLYqd4D4ckOJwnfh3y9b9xP5IhsJDk+dWa7riN5 w==;
X-CSE-ConnectionGUID: k0N2jWS6QqSagVltFGktSQ==
X-CSE-MsgGUID: dwgucaBgQZmUP6F6WMHv+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829605"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829605"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:05 -0800
X-CSE-ConnectionGUID: fyfwlHgyTjOSC7jqYkv8xg==
X-CSE-MsgGUID: UQahZgCLTZGjnCc/FDpIRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839533"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:05 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 05/14] drm/i915/audio: Rename enable_audio_dsc_wa()
Date: Mon, 30 Nov 2026 10:02:38 +0530
Message-ID: <20261130043253.2165877-6-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
References: <20261130043253.2165877-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

