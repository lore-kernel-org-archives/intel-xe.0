Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C6E0606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g9e820HN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A3F210F44F;
	Mon, 14 Dec 2026 10:01:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E71110F44D;
 Mon, 14 Dec 2026 10:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242493; x=1828778493;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=JWdobH+ls4UdyMsRozxw6bczaq5iiDD9aiBrGfRX7iE=;
 b=g9e820HNh3gXhSfSbKB2mQ0Ocgcg7enmSyFqEzN8RLBYetDolfEyth67
 NEaUCYU6kPRfpBnHvfpwTFwYMpjSkb3bU9DB03ORNfRtb760Ej1h7ztIz
 /LV0C0aJZBYc9DZ6qpfemgIebvIkRqgmXVzCWD/zGkKrvlKxtF/EbKodU
 nll0ZK/rltQHArx+7KWWL3TrKx3wfYU5QtClSSCtJXpjX3OT8ve47OM3K
 MQMXjUk7K+Gq08ffdj9R4ttmmiex7iCmbPs7JeXbCdiwrpLLxbnujOs+E
 cnXPmPYCeI9JRQ5xthmIYjw7zQbux/jPry91wHCuhQH4SVkcaj3TGs2EB w==;
X-CSE-ConnectionGUID: y28KOrN/ROS4IzL2kG3UDg==
X-CSE-MsgGUID: Ovdni4OYTimJ6eQ+LViS2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275700"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275700"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:31 -0800
X-CSE-ConnectionGUID: DSLtnpkiT32L2ZiwhEyNag==
X-CSE-MsgGUID: dk/SVOiZQyywOIFTIHTQ9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193661"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:30 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 07/16] drm/i915/audio: Program Hblank Early for the MSA WA
 shift left
Date: Mon, 14 Dec 2026 15:08:18 +0530
Message-ID: <20261214093829.2227331-8-chaitanya.kumar.borah@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the MSA placement WA shifts the data end of line left, the Bspec
requires the Audio Hblank Early to be adjusted for a total of 512
pixels.

Add a helper to determine the need for the TRANS_CONF scaling, used
both by the enable and disable sequence, covering also the existing
Wa_1409098942 DSC case.

No functional change, since the MSA placement WA isn't enabled yet.

Bspec: 68922, 68943
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_audio.c   | 11 +++++++++++
 drivers/gpu/drm/i915/display/intel_display.c | 20 ++++++++++++++------
 2 files changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
index 152198977463..ad672c1b6b83 100644
--- a/drivers/gpu/drm/i915/display/intel_audio.c
+++ b/drivers/gpu/drm/i915/display/intel_audio.c
@@ -550,6 +550,17 @@ static void enable_audio_hblank_early(struct intel_encoder *encoder,
 			val |= NUMBER_SAMPLES_PER_LINE(cpu_transcoder, 0x0);
 	}
 
+	/*
+	 * Wa_14027342164: With the MSA placement WA shifting the data end of
+	 * line left, the Hblank Early must be 128 pixels, scaled by 4 via
+	 * TRANS_CONF for a total of 512 pixels. With DSC this overrides only
+	 * the Hblank Early start count computed above.
+	 */
+	if (crtc_state->dp_m_n.msa_wa_shift_left) {
+		val &= ~HBLANK_START_COUNT_MASK(cpu_transcoder);
+		val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_128);
+	}
+
 	intel_de_write(display, AUD_CONFIG_BE, val);
 }
 
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29..9889fc869543 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -465,6 +465,18 @@ static void assert_planes_disabled(struct intel_crtc *crtc)
 		assert_plane_disabled(plane);
 }
 
+static bool needs_audio_hblank_early_scaling(const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+
+	/* Wa_1409098942:adlp+ */
+	if (DISPLAY_VER(display) >= 13 && crtc_state->dsc.compression_enable)
+		return true;
+
+	/* Wa_14027342164: x4 scaled Audio Hblank Early for the MSA WA shift left */
+	return crtc_state->dp_m_n.msa_wa_shift_left;
+}
+
 void intel_enable_transcoder(const struct intel_crtc_state *new_crtc_state)
 {
 	struct intel_display *display = to_intel_display(new_crtc_state);
@@ -521,9 +533,7 @@ void intel_enable_transcoder(const struct intel_crtc_state *new_crtc_state)
 		return;
 	}
 
-	/* Wa_1409098942:adlp+ */
-	if (DISPLAY_VER(display) >= 13 &&
-	    new_crtc_state->dsc.compression_enable) {
+	if (needs_audio_hblank_early_scaling(new_crtc_state)) {
 		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
 		val |= REG_FIELD_PREP(TRANSCONF_PIXEL_COUNT_SCALING_MASK,
 				      TRANSCONF_PIXEL_COUNT_SCALING_X4);
@@ -575,9 +585,7 @@ void intel_disable_transcoder(const struct intel_crtc_state *old_crtc_state)
 	if (!display->platform.i830)
 		val &= ~TRANSCONF_ENABLE;
 
-	/* Wa_1409098942:adlp+ */
-	if (DISPLAY_VER(display) >= 13 &&
-	    old_crtc_state->dsc.compression_enable)
+	if (needs_audio_hblank_early_scaling(old_crtc_state))
 		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
 
 	intel_de_write(display, TRANSCONF(display, cpu_transcoder), val);
-- 
2.50.1

