Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EC4606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XrrWrG7S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23BFE10FB81;
	Tue, 22 Dec 2026 17:01:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D73D10FB81;
 Tue, 22 Dec 2026 17:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797958898; x=1829494898;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=FewFtWCckklJAhbeLVEF2laexX2NlwHqJYilG571ulc=;
 b=XrrWrG7SKS67ZnD02Xc8dcHD09/0/Sl8b646cwxE+eglAg9rSA8sXHwO
 UYLpiDo5FfEm6Hl5kbm3uMRwvUHIMXTks0Ozf3aCa2PlkSCdah9Wx5DnO
 jz9YMC5thF5yj26galjJViVJIzz5tYkhU+P2K6KCCIzHteFCFFg5WiZg/
 nBvjmSJkeGLJBT9Xk6kNqrdjTGXpWGojdwBGnglst2R2yOyeG5TNAEt3P
 KJV2CbOqGOxIxijQGvNQZLcPPR5PW4dei3qfSXvI95OsGTgZVrf22zxtt
 VBU0SEnOK/FHPnSTD+eisD2VkNGTEXc4ZHAkH06otilhUJaY5k+qQbv90 Q==;
X-CSE-ConnectionGUID: P3qg4A6nQwqnyD9o1DHx6g==
X-CSE-MsgGUID: L2KXHvTwTxKr31RS19AM3w==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6960082"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6960082"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 08:58:43 -0800
X-CSE-ConnectionGUID: BviPIfbmSUCf2Hi+/oUVpg==
X-CSE-MsgGUID: cwvdWO5fSkSy0jcdFcF6eA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19801855"
Received: from xiaolu.sh.intel.com ([10.239.146.103])
 by fmviesa010.fm.intel.com with ESMTP; 22 Dec 2026 08:58:40 -0800
From: Eriksen Xie <xiaolu.xie@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Imre Deak <imre.deak@intel.com>,
 Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>,
 Eriksen Xie <xiaolu.xie@intel.com>
Subject: [PATCH] drm/i915/pps: Don't use a tiny BIOS power up delay before the
 panel type is known
Date: Wed, 23 Dec 2026 00:56:46 +0800
Message-ID: <20261222165646.1990539-1-xiaolu.xie@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the panel type can't be determined from the VBT alone, the panel
specific VBT PPS delays are not available during the first
pps_init_delays() call, as the panel type fallback needs the EDID or
the PNPID, which in turn needs the panel to be powered up. In that case
the delays are the max() of the values read out from the PPS registers
and zero, and intel_pps_init_late() recalculates them once the panel
type is known.

The registers are only meaningful if the firmware has actually
programmed them for this panel. On a Panther Lake laptop that boots
with the lid closed, the firmware leaves the panel off and the PPS
registers with a power up delay of 0.1 ms (and the same for the
backlight delays). The driver then turns VDD on and waits only 1 ms
(msecs rounded up) for the panel to power up before the first DPCD
read. The read fails, intel_edp_init_dpcd() gives up and eDP gets
disabled for the rest of the session:

 Selected panel type (fallback): -1
 [ENCODER:515:DDI A/PHY A] no initial power sequencer, assuming PPS 0
 bios power_up 1 backlight_on 1 backlight_off 1 power_down 500 power_cycle 5000
 panel power up delay 1, power down delay 50, power cycle delay 500
 PPS 0 panel power wasn't enabled
 AUX A/DDI A/PHY A: Too many retries, giving up. First error: -5
 failed to retrieve link info, disabling eDP

With the lid open the panel is powered by the firmware, the DPCD read
works, the panel type is resolved via the PNPID, and the VBT power up
delay of 200 ms is used afterwards.

While the VBT delays are unavailable and the PPS is being initialized,
don't use a power up delay shorter than the spec limit. This only
affects the first VDD on during PPS initialization, and only when the
panel power is not already enabled (intel_pps_vdd_on_unlocked() skips
the wait in that case). The delays are recalculated by
intel_pps_init_late() as before, so the steady state delays are
unchanged. When the VBT delays are available, or the panel is
initialized from the VBT alone, nothing changes.

This has not been tested on hardware. It is based on the debug logs
attached to the report.

Signed-off-by: Eriksen Xie <xiaolu.xie@intel.com>
---
 drivers/gpu/drm/i915/display/intel_pps.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_pps.c b/drivers/gpu/drm/i915/display/intel_pps.c
index 442b00491a8..3f124530899 100644
--- a/drivers/gpu/drm/i915/display/intel_pps.c
+++ b/drivers/gpu/drm/i915/display/intel_pps.c
@@ -1553,6 +1553,19 @@ static void pps_init_delays(struct intel_dp *intel_dp)
 	assign_final(power_cycle);
 #undef assign_final
 
+	/*
+	 * The panel specific VBT delays are not available until the panel
+	 * type is known, which can require reading the EDID, i.e. powering
+	 * up the panel. The delays read out from the PPS registers are only
+	 * good for a panel the firmware has powered up itself, some firmware
+	 * programs a tiny power up delay. If the panel is off and we have to
+	 * power it up for the first AUX access, don't wait less than the spec
+	 * limit. intel_pps_init_late() recalculates the delays once the panel
+	 * type is known.
+	 */
+	if (intel_dp->pps.initializing && !pps_delays_valid(&vbt))
+		final->power_up = max(final->power_up, spec.power_up);
+
 	intel_dp->pps.panel_power_up_delay = pps_units_to_msecs(final->power_up);
 	intel_dp->pps.backlight_on_delay = pps_units_to_msecs(final->backlight_on);
 	intel_dp->pps.backlight_off_delay = pps_units_to_msecs(final->backlight_off);
-- 
2.43.0

