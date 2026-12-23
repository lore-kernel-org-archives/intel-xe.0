Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704DC606A680
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 10:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AvvzfxDe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35AB710F171;
	Wed, 23 Dec 2026 10:49:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4312D10E271;
 Wed, 23 Dec 2026 10:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798022986; x=1829558986;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=fVfbuQApRAarMyHjIBbSvWT7BubTAn03TewGFJcMGMw=;
 b=AvvzfxDeHqDdSRJouTcQhQF8R+J3aowvk4OvtUjIRLGoeciRIVC3knNF
 qyq7rVB+d9MpJpC2buVrPVXmQ22mAfVN2BkRM66SReP1RfMdMQfoOVHhR
 rKokd76enp3C0aukpbzRkH2eQg2dlKStxuJ0zMUQk2fu4+r789FOf+JYV
 uLTinONroOobWghQH4MwuI75TDRegZd59tWsqRkUD/Al69FpC1lfxRh64
 7kXRpsc52kHgNyc6Ev5lmH+IXXP3uPtnrdCRcOBEuSbkN0GBih9VYjWdI
 vEPBeSKVOlmNrxiRBBD7L1CScqULy+cZ44YnHdXHOC5vZxHuP/0jtxh6X g==;
X-CSE-ConnectionGUID: +ul500GGQrGnpqj7Ukxu1A==
X-CSE-MsgGUID: ZCaP/Nw2Q06O3IONN7ztyw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7075040"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7075040"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 02:49:46 -0800
X-CSE-ConnectionGUID: 1xKO0AgSRQSkopkEyT14qg==
X-CSE-MsgGUID: JLujSwe/S7ycQVC+a3M1Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="19967792"
Received: from vsrini4-xps-8920.iind.intel.com ([10.223.167.75])
 by fmviesa010.fm.intel.com with ESMTP; 23 Dec 2026 02:49:42 -0800
From: Vidya Srinivas <vidya.srinivas@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, jani.nikula@intel.com,
 vinod.govindapillai@intel.com, gildekel@google.com, sammc@google.com,
 Vidya Srinivas <vidya.srinivas@intel.com>
Subject: [RFC PATCH v2 2/2] drm/i915/bw: Start with max QGV peak BW on MTL+
Date: Wed, 23 Dec 2026 16:08:21 +0530
Message-ID: <20261223103821.2225036-3-vidya.srinivas@intel.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261223103821.2225036-1-vidya.srinivas@intel.com>
References: <20261221163905.2214677-1-vidya.srinivas@intel.com>
 <20261223103821.2225036-1-vidya.srinivas@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hardware state readout forces SAGV off on all pipes but leaves
qgv_point_peakbw at 0. A PM Demand update that happens before the QGV
points get recomputed then requests 0 QCLK GV BW while pipes are still
active, e.g. when another firmware lit pipe is disabled at boot.

Start with U16_MAX instead, which is what mtl_find_qgv_points() uses
when SAGV can't be enabled.

Signed-off-by: Vidya Srinivas <vidya.srinivas@intel.com>
---
 drivers/gpu/drm/i915/display/intel_bw.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_bw.c b/drivers/gpu/drm/i915/display/intel_bw.c
index 44024154cb27..e04509eac378 100644
--- a/drivers/gpu/drm/i915/display/intel_bw.c
+++ b/drivers/gpu/drm/i915/display/intel_bw.c
@@ -1458,6 +1458,13 @@ void intel_bw_update_hw_state(struct intel_display *display)
 
 	bw_state->pipe_sagv_reject = 0;
 
+	/*
+	 * SAGV is initially forced off, match that in the PM Demand
+	 * request until the QGV points get computed.
+	 */
+	if (DISPLAY_VER(display) >= 14)
+		bw_state->qgv_point_peakbw = U16_MAX;
+
 	for_each_intel_crtc(display, crtc) {
 		const struct intel_crtc_state *crtc_state =
 			to_intel_crtc_state(crtc->base.state);
-- 
2.45.2

