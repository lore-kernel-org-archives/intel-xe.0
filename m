Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AE7606A330
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jrn338Ht
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF1DC10F458;
	Mon, 14 Dec 2026 10:01:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92F1410F447;
 Mon, 14 Dec 2026 10:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242491; x=1828778491;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=NjHKvJ1LJ4Ynj+AjZYDoamd4uG9CnvVcE7PmiJ55Omg=;
 b=Jrn338Htoi9hyiMDuX4PCjUHncrb76qIMv9S1mTy+M+mxu02NnaoQYlA
 Its3BqcRIqwnZf6PR6qK71+BLDf3KCrxO23K7mRPfS6n4vzs92hfSCFWK
 lwkt25CczC4hT8Yzedafh/iAFyPxa3drIlEajCzBl+i3jZj31Q0S+LkGx
 k6HaI1oaYi5FxqiQdsAToHFymQD8wbLKPpOmyQG1RmSsT7aez5m56BC7w
 LtpR8TXWZ8hI9KLatbmBGvaPoydwcDlwzYgdnjV5gHuaXogaiR/Ke6WeC
 oe3pxBG3BtPGiVrfzoUrlL7gW/clSmN8e4F3FJ0ZFDOt8ac9xiZSBlIoe Q==;
X-CSE-ConnectionGUID: wpsO0axfS62oZ+UOfSVLOg==
X-CSE-MsgGUID: zcHFI7b8RBmXcaGou5P75Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275698"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275698"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:29 -0800
X-CSE-ConnectionGUID: 6n8w23c0QKuiBcIXP8dTHw==
X-CSE-MsgGUID: nyis7PdlSlOWA0uo+uVNRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193657"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:29 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 06/16] drm/i915/audio: Reset the Hblank Early fields on
 each enable
Date: Mon, 14 Dec 2026 15:08:17 +0530
Message-ID: <20261214093829.2227331-7-chaitanya.kumar.borah@intel.com>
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

AUD_CONFIG_BE is read-modify-written, and the Hblank Early start
count and the samples per line fields are cleared only in the 4k DSC
branch. A modeset on the same transcoder that doesn't take that branch
keeps the values programmed by an earlier one, for example the 128
tcclk start count of a 4k DSC mode.

Clear the two fields on every enable, so that a modeset which doesn't
program them doesn't inherit the values of an earlier one. A cleared
start count is 8 tcclks and a cleared samples per line is all the
samples in the buffer.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_audio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
index e656f7cfd49e..152198977463 100644
--- a/drivers/gpu/drm/i915/display/intel_audio.c
+++ b/drivers/gpu/drm/i915/display/intel_audio.c
@@ -519,6 +519,10 @@ static void enable_audio_hblank_early(struct intel_encoder *encoder,
 
 	val = intel_de_read(display, AUD_CONFIG_BE);
 
+	/* Don't inherit the Hblank Early values of a previous modeset */
+	val &= ~(HBLANK_START_COUNT_MASK(cpu_transcoder) |
+		 NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder));
+
 	if (DISPLAY_VER(display) == 11)
 		val |= HBLANK_EARLY_ENABLE_ICL(cpu_transcoder);
 	else if (DISPLAY_VER(display) >= 12)
@@ -528,7 +532,6 @@ static void enable_audio_hblank_early(struct intel_encoder *encoder,
 	    crtc_state->hw.adjusted_mode.hdisplay >= 3840 &&
 	    crtc_state->hw.adjusted_mode.vdisplay >= 2160) {
 		/* Get hblank early enable value required */
-		val &= ~HBLANK_START_COUNT_MASK(cpu_transcoder);
 		hblank_early_prog = calc_hblank_early_prog(encoder, crtc_state);
 		if (hblank_early_prog < 32)
 			val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_32);
@@ -540,7 +543,6 @@ static void enable_audio_hblank_early(struct intel_encoder *encoder,
 			val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_128);
 
 		/* Get samples room value required */
-		val &= ~NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder);
 		samples_room = calc_samples_room(crtc_state);
 		if (samples_room < 3)
 			val |= NUMBER_SAMPLES_PER_LINE(cpu_transcoder, samples_room);
-- 
2.50.1

