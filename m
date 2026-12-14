Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A46606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ce4Cuiiz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B3B510F46F;
	Mon, 14 Dec 2026 10:02:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2199410F44B;
 Mon, 14 Dec 2026 10:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797242507; x=1828778507;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=vjZtRrTLIpk4irWa3CJX3HjrAb3MhLUkRpk8Tu1zw7A=;
 b=Ce4Cuiiza+kfVt3kcxvoxwlquAePinGfs/dK2eme609jpMYPd28ymITA
 5RWFGqPDBqy7xRBHcRUvq+/6WmXrvwYHcrWZ3KXnS5MnN2HkHHQSc3Vjf
 UVPZGvqBvUK1LLX0U22NgEYCCk3IQJaeu+AHGpovIKcgt9L35HnCXWLjV
 fkfnJ+yrj4oCUFr3WLEvygq3rI9u0yWdH36nyoDv9x/jxER7pIS+UWE1M
 bCgG/UQtjvcAKOCKp2K2nYOgZe2NkEngz97VggWwPAWrXUvAioptuO6e+
 AxOB3x+1/1plu8d+IPADggeQJw/QvzU8V658mv+BRW8akdXwOkBkcx9wB A==;
X-CSE-ConnectionGUID: o6lVjaCATpS+B9ZyAQSSmw==
X-CSE-MsgGUID: /GZJq+o9QLeQQ7n1vmgquA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275719"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275719"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:01:45 -0800
X-CSE-ConnectionGUID: pQNIY8rcQQqJkopEmf9j8A==
X-CSE-MsgGUID: 6nKi0OXqQDGW76D++0W15w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17193741"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa010.fm.intel.com with ESMTP; 14 Dec 2026 02:01:42 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 15/16] drm/i915/display: Enable Wa_14027342164 on Xe3p
Date: Mon, 14 Dec 2026 15:08:26 +0530
Message-ID: <20261214093829.2227331-16-chaitanya.kumar.borah@intel.com>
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
index 639420569927..1a9a4dec0e95 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1866,8 +1866,23 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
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

