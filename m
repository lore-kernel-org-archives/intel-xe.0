Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F643606A324
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 12:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DnD281/3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C50DD10FE85;
	Tue, 15 Dec 2026 12:44:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE9E410FE7C;
 Tue, 15 Dec 2026 12:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797338685; x=1828874685;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=x3K6rIjkP9iZ9FRi+ApBdzNmExWWW53OUnrL7ujWtkA=;
 b=DnD281/3QZqFDgBeSUe8Joo7dV1lB7ywMsJp8ec0aDcbj5t99gELX/Mk
 tjoAvqmPwP6gyY22xvtR2TZn/0cj/oHSB/5/vLwQkUyYOfxpnjY8+ntA1
 wUuD16QZIuBJyXZSzGTMG2Sabcf74JiUYJlsVbEQeuWmbwN2pOJgNzSGD
 ykOJuTHYI7T/T2Lfxjjqltdn9vxACJfjg4w1JBg/qgZhRLSM6AOy0rMnU
 OORSv+riYp4TJDApeRdHNn4bQv1+nYaQupFSwrj3cVJu5/lxxyeqFRs55
 0Jp4xfQZbx559yE/EtSMZ5yubdkkc5Sdqhssz/0yM6RTe64NT8QPdKH5g w==;
X-CSE-ConnectionGUID: bcx5j/ITSZWsBP+/5JMUdw==
X-CSE-MsgGUID: 7Ks8RztZTDeLsQatwniwAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6377871"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6377871"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:44:45 -0800
X-CSE-ConnectionGUID: qzzD/cbwR1mZ9cJGR73GpQ==
X-CSE-MsgGUID: Boh37TpXRCOV3F2IwbKgCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17240852"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 04:44:43 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v5 1/5] drm/i915/wm: Recompute the final watermarks for pipes
 added by the ddb code
Date: Tue, 15 Dec 2026 12:44:25 +0000
Message-ID: <20261215124429.2987831-2-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215124429.2987831-1-mika.kahola@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <20261215124429.2987831-1-mika.kahola@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The final watermarks are reloaded from the raw ones only for the pipes
already in the atomic state. A pipe added by the ddb allocation keeps
its old final watermarks, where the levels that did not fit are zeroed.
The plane ddb allocation then starts from a zeroed level and skips the
pruning of the levels below it.

On Lunar Lake, enabling a third pipe for the second time next to a pipe
with three planes left two of the planes with 11 blocks of ddb each,
while their enabled level 0 watermark needs 16.

Reload the final watermarks after the ddb allocation has added its
pipes.

Signed-off-by: Mika Kahola <mika.kahola@intel.com>
Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/skl_watermark.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/drm/i915/display/skl_watermark.c
index b8ed1101261c..4351f460cc83 100644
--- a/drivers/gpu/drm/i915/display/skl_watermark.c
+++ b/drivers/gpu/drm/i915/display/skl_watermark.c
@@ -2372,9 +2372,7 @@ static int skl_build_pipe_wm(struct intel_atomic_state *state,
 			return ret;
 	}
 
-	crtc_state->wm.skl.optimal = crtc_state->wm.skl.raw;
-
-	return skl_wm_check_vblank(crtc_state);
+	return 0;
 }
 
 static bool skl_wm_level_equals(const struct skl_wm_level *l1,
@@ -2587,6 +2585,13 @@ skl_compute_ddb(struct intel_atomic_state *state)
 	}
 
 	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state) {
+		/* The crtcs added above still have the old final watermarks */
+		new_crtc_state->wm.skl.optimal = new_crtc_state->wm.skl.raw;
+
+		ret = skl_wm_check_vblank(new_crtc_state);
+		if (ret)
+			return ret;
+
 		ret = skl_crtc_allocate_plane_ddb(state, crtc);
 		if (ret)
 			return ret;
-- 
2.43.0

