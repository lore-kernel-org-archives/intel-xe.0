Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8B4606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 08:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T0BsgNpi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84B9510FDE6;
	Fri, 18 Dec 2026 08:06:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE5E410EC81;
 Fri, 18 Dec 2026 08:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797581191; x=1829117191;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QlFPCjdcby552qrIHglwCUdYloSHE1DJXLUB+fHG86M=;
 b=T0BsgNpiddRz5Xw/cEEhnY7EMCtV7XAywBjkd8NfnQ5zd8jyS5DrZoEv
 oGDCeQljGvjtV/2QDUcDZ8FGLK/Ms4js3ypLr33SGdZMLcItnTLdF1/hE
 EOrzLyZOmy3/Aw8oXTIsMJH71u6aj2P0IAUsbaPSVdYomeJkd7OpVoe4e
 nifYxFUZ7G0VMIfAcVvYnj1QyR3DAmAu4q5Jtftu4zhdUUMtQTSipvl6O
 OF/oxzGBBCENR/vStCw8olL2MDoixUF+MfUVkOCFbiJphdtI1JCrWkP3K
 IUa4Z5WRuWILvOuBVS0YnKAdDbxZUvbebE4M+WGtTzhLTRpOww7vv5Ccs w==;
X-CSE-ConnectionGUID: VQXBPasbSbOtKf5fptStHQ==
X-CSE-MsgGUID: YaKRf741TcWUNP1KLwiYmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6638007"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6638007"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:06:31 -0800
X-CSE-ConnectionGUID: siIcG7b+SfygW/iGaVIhDQ==
X-CSE-MsgGUID: X+dwLYimSr6AKEtX8BQwqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17838754"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa006.jf.intel.com with ESMTP; 18 Dec 2026 00:06:29 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 3/3] drm/i915/dp: Recompute after the handover kept the
 firmware eDP mode
Date: Fri, 18 Dec 2026 13:36:18 +0530
Message-Id: <20261218080618.3325585-4-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218080618.3325585-1-suraj.kandpal@intel.com>
References: <20261218080618.3325585-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the handover commit keeps the fixed mode the firmware is using
instead of the requested one, the hardware ends up running a different
mode than the requested mode recorded in the CRTC state. Whether a
commit counts as a mode change is decided against the requested mode,
so a later commit asking for that same mode again is not recomputed: it
passes even though the mode doesn't fit into the available pipes, the
panel silently stays at the firmware refresh rate, and a later forced
recompute (eg. on resume) fails.

Remember that the firmware fixed mode was used and force a full
recompute on the next commit touching the CRTC, so that whoever asks for
the requested mode gets a real answer. The flag is not carried over by a
full recompute, so it goes away as soon as one succeeds.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c       | 4 ++++
 drivers/gpu/drm/i915/display/intel_display_types.h | 1 +
 drivers/gpu/drm/i915/display/intel_dp.c            | 1 +
 3 files changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 91dd9d3c9f35..c4ed24030f3e 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -6632,6 +6632,10 @@ int intel_atomic_check(struct drm_device *dev,
 		if (new_crtc_state->inherited != old_crtc_state->inherited)
 			new_crtc_state->uapi.mode_changed = true;
 
+		/* hw isn't running the requested mode, recompute for real */
+		if (old_crtc_state->fw_fixed_mode)
+			new_crtc_state->uapi.mode_changed = true;
+
 		if (new_crtc_state->uapi.scaling_filter !=
 		    old_crtc_state->uapi.scaling_filter)
 			new_crtc_state->uapi.mode_changed = true;
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index de1fd7e142bd..144277b2f109 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -1078,6 +1078,7 @@ struct intel_crtc_state {
 	bool fifo_changed; /* FIFO split is changed */
 	bool preload_luts;
 	bool inherited; /* state inherited from BIOS? */
+	bool fw_fixed_mode; /* hw runs the firmware fixed mode, not the requested mode */
 
 	/* Ask the hardware to actually async flip? */
 	bool do_async_flip;
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 1fee6a1f760a..6ff4e69a677c 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -3821,6 +3821,7 @@ static void intel_edp_handover_fixed_mode(struct intel_atomic_state *state,
 		    drm_mode_vrefresh(fixed_mode), fw_pipes, DRM_MODE_ARG(fw_mode));
 
 	drm_mode_copy(adjusted_mode, fw_mode);
+	crtc_state->fw_fixed_mode = true;
 }
 
 int
-- 
2.34.1

