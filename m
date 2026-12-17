Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3507606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 12:05:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mukuxVw9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B94EB112FA4;
	Thu, 17 Dec 2026 12:05:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2510112F7B;
 Thu, 17 Dec 2026 12:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797509082; x=1829045082;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=kV2yQz7sXyk04akID8GilmTTyOhoAdaulL6OxkuCGtg=;
 b=mukuxVw9G0vSMuFrUudfRNxQAAWREQQy8KtRW6+gLtl1qzECW+WjDen2
 V/xggjuKasj3axGZ607tPaOkcMy6+KAgqWmLsqEPuqmY5Sy/NM59cOPAQ
 NpmayxZfugbVNaUaypvMewSqHn0ZYwlhzj1hAyySBauo/D8QznSmznRGr
 /B46x3GY0hgij4Fb11IBFJF/I/i0ZdgUeMeORANqjcBeP01MgHNMMo4OL
 SgAaQFYmafvGdvDcLNYJ5U+aNdYqkKXlqweiDBJK2jfb8A3qEmaqbBFDT
 FQ9YYNYVwBaPgKutJrbNuZxPy92NMp1quBeMxUrUCWSvJXweshGvTainO Q==;
X-CSE-ConnectionGUID: /fjkrgB/RpuiCsy07UORyA==
X-CSE-MsgGUID: JyER2xLGRWiWXoAq+dhlog==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6550466"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6550466"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:04:39 -0800
X-CSE-ConnectionGUID: VR2Qz9KwSFesdqLLCaYefA==
X-CSE-MsgGUID: 97vEjAgaStaxxVXvWPy4MQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17401732"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa004.jf.intel.com with ESMTP; 17 Dec 2026 04:04:37 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v5 5/5] drm/i915/psr: Disable PSR with joiner when the trans
 push is used
Date: Thu, 17 Dec 2026 12:04:25 +0000
Message-ID: <2577694bad3e69d992d8e09c690d5e87b97cf459.1797337994.git.mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797337994.git.mika.kahola@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <cover.1797337994.git.mika.kahola@intel.com>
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

On display version 20+ the PSR frame change is sent with the trans
push from the DSB of the pipe. Joined pipes share one transcoder but
each of them runs its own DSB, and nothing guarantees that the
secondaries have armed their updates before the primary pushes.

Keep PSR and Panel Replay disabled with joiner on these platforms until
the DSBs of the joined pipes are synchronised.

Report the reason in the PSR status in debugfs, so that tests can skip
instead of failing.

Fixes: 82a273802e29 ("drm/i915/psr: Allow Panel Replay and PSR2 with joiner")
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index ec02c8b81df5..babf94b6ea32 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -1897,6 +1897,14 @@ void intel_psr_compute_config(struct intel_dp *intel_dp,
 		return;
 	}
 
+	/* FIXME the DSBs of the joined pipes are not synchronized for the trans push */
+	if (HAS_PSR_TRANS_PUSH_FRAME_CHANGE(display) && crtc_state->joiner_pipes) {
+		crtc_state->no_psr_reason = "Trans push not supported with joiner";
+		drm_dbg_kms(display->drm,
+			    "PSR disabled, trans push not supported with joiner\n");
+		return;
+	}
+
 	/* Only used for state verification. */
 	crtc_state->panel_replay_dsc_support = connector->dp.panel_replay_caps.dsc_support;
 	crtc_state->has_panel_replay = _panel_replay_compute_config(crtc_state, conn_state);
-- 
2.43.0

