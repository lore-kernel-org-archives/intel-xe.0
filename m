Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED61C606A327
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 04:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B8ourega
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CBA710E7AC;
	Mon, 30 Nov 2026 04:56:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BF1110E818;
 Mon, 30 Nov 2026 04:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014580; x=1827550580;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=96GXgjyiuR92gfADNDAY0N9d95agulqlC+HkdG/f7V4=;
 b=B8ouregaWSjycO93v4MX76ujCh2kAH5HD+FS9lWEBb0Q6A3g9WXewlYl
 +KLmfDN42/S5oe2CgQP6vtQCVBL/8HBhsVw4UTLVYsC6dfc/ew4yJyxFk
 u5N1hnmWJwiLLgBbbPCmXCGJ4rSIQDDlXs0ptjYnZTuWk08RJCS1P50y7
 Wfd2Z+cvLtkrc5JxXu/yNFwvKPCpPhqvZuIhAOq3aW+3R1ULfNOk41s01
 znG2UgfhFEIichb+cZxOhXLRIFNQPRYA8b/hf9BzFYcmLdCHpIQV2gqZ+
 XyjRsx7qAI+4+EHmNgToHoiWY94uhCsubkigkgM5gTmpT7Sbwx9OWQKtn g==;
X-CSE-ConnectionGUID: OUjzJ2dBTfiVr73ZvftilQ==
X-CSE-MsgGUID: oQZc/iPSSn6bNJXR5t8gaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4829625"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4829625"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:56:17 -0800
X-CSE-ConnectionGUID: o+uKIKDTQc2b4/ANs25r0g==
X-CSE-MsgGUID: eNdREKMPQueIXzJFHujZpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12839567"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 29 Nov 2026 20:56:17 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH 13/14] drm/i915/display: Enable Wa_14027342164 on Xe3p
Date: Mon, 30 Nov 2026 10:02:46 +0530
Message-ID: <20261130043253.2165877-14-chaitanya.kumar.borah@intel.com>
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

Enable the MSA placement Data M/N workaround on Xe3p for 8b/10b SST
streams with audio.

Exclude eDP from the WA. The WA doesn't account for eDP specifics today:
the link configuration may be fixed, with DSC the compressed bpp isn't
lowered and with MSO the link is split into segments. eDP panels
generally don't support audio, so excluding eDP shouldn't leave any
affected configurations unhandled. Bspec doesn't exclude eDP, so this is
a deliberate deviation.

While at it, group the cases of the WAs applying to the same display
version 35 condition under a single return statement.

Bspec: 68922
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 .../gpu/drm/i915/display/intel_display_wa.c   |  2 +-
 .../gpu/drm/i915/display/intel_display_wa.h   |  1 +
 drivers/gpu/drm/i915/display/intel_dp.c       | 19 +++++++++++++++++--
 3 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_wa.c b/drivers/gpu/drm/i915/display/intel_display_wa.c
index cc0b28d524f6..6bffb55ec682 100644
--- a/drivers/gpu/drm/i915/display/intel_display_wa.c
+++ b/drivers/gpu/drm/i915/display/intel_display_wa.c
@@ -114,8 +114,8 @@ bool __intel_display_wa(struct intel_display *display, enum intel_display_wa wa,
 	case INTEL_DISPLAY_WA_14022081154:
 		return DISPLAY_VER(display) == 30;
 	case INTEL_DISPLAY_WA_14025769978:
-		return DISPLAY_VER(display) == 35;
 	case INTEL_DISPLAY_WA_14026643300:
+	case INTEL_DISPLAY_WA_14027342164:
 		return DISPLAY_VER(display) == 35;
 	case INTEL_DISPLAY_WA_15013987218:
 		return DISPLAY_VER(display) == 20;
diff --git a/drivers/gpu/drm/i915/display/intel_display_wa.h b/drivers/gpu/drm/i915/display/intel_display_wa.h
index 2086c7da710d..378468517a38 100644
--- a/drivers/gpu/drm/i915/display/intel_display_wa.h
+++ b/drivers/gpu/drm/i915/display/intel_display_wa.h
@@ -38,6 +38,7 @@ enum intel_display_wa {
 	INTEL_DISPLAY_WA_14022081154,
 	INTEL_DISPLAY_WA_14025769978,
 	INTEL_DISPLAY_WA_14026643300,
+	INTEL_DISPLAY_WA_14027342164,
 	INTEL_DISPLAY_WA_15013987218,
 	INTEL_DISPLAY_WA_15018326506,
 	INTEL_DISPLAY_WA_16011181250,
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 0f7be0608644..0bd08087a9c4 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1835,8 +1835,23 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
 static bool intel_dp_msa_wa_needed(struct intel_dp *intel_dp, bool is_mst,
 				   int link_rate)
 {
-	/* Wa_14027342164: Enabled by a follow-up change. */
-	return false;
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	if (!intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
+		return false;
+
+	/*
+	 * The WA doesn't account for eDP specifics today: the link
+	 * configuration may be fixed, with DSC the compressed bpp isn't
+	 * lowered and with MSO the link is split into segments. eDP panels
+	 * generally don't support audio, so excluding eDP shouldn't leave any
+	 * affected configurations unhandled.
+	 */
+	if (intel_dp_is_edp(intel_dp))
+		return false;
+
+	/* The WA applies only to 8b/10b SST */
+	return !is_mst && !drm_dp_is_uhbr_rate(link_rate);
 }
 
 static bool intel_dp_msa_wa_link_config_valid(struct intel_dp *intel_dp,
-- 
2.50.1

