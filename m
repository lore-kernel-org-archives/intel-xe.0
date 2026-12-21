Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEBD606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OXrqPJAo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04E1510F551;
	Mon, 21 Dec 2026 10:49:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85D8810F548;
 Mon, 21 Dec 2026 10:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797850169; x=1829386169;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=fxnzL4TgAY3zafwo4vMwPPfALZavtuMfIlvl76oNF0k=;
 b=OXrqPJAo8X/1YWmO1n8MLtgOB1jVwEuYPWFZgcP7iajqrABNIRa+fPiI
 qNxQI+TgaXu43ZKThpHUo1wDwsTwvAh+AX5P+qIYFVXJIXvEz1OLo3X3k
 r27rCnfLA9wCewfXxTpkiE+IXOJ0SBq0vnD7wU2erokpU4M6kqwTHvBzw
 pURzLNKKdvW849U8fgtJx2sOOxoY6p/8Z6G2hvHf72upSv/E5Xia2LDQr
 /nUF6kVPVPYeNT5HL2K5oeT0WRE1ZWiUEcw5rUryimRS/zY+cZsyB+WUq
 Aw0O6PXk9qZ/w7a1h+q26xWJkFjQilDevuFCO162hZKo3uPKWJtWR88C1 g==;
X-CSE-ConnectionGUID: Pldh4sKASN+oUobcgm8BrA==
X-CSE-MsgGUID: 4g2Bxe0zSi6axTLSow3x+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6848376"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6848376"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:49:28 -0800
X-CSE-ConnectionGUID: LtLb7GtbS9KcNFGhF91CuQ==
X-CSE-MsgGUID: CPq4+1whS3iDAJcOsmrQIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18851729"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa007.jf.intel.com with ESMTP; 21 Dec 2026 02:49:27 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jouni.hogander@intel.com, ville.syrjala@linux.intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v6 5/5] drm/i915/psr: Don't use the trans push with joiner
Date: Mon, 21 Dec 2026 10:49:15 +0000
Message-ID: <20261221104915.289330-6-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221104915.289330-1-mika.kahola@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Don't use the trans push on joined pipes until their DSBs are
synchronised. They use the frame change handling of the older
platforms instead.

v2: Keep PSR enabled and disable only the trans push (Jouni)

Fixes: 82a273802e29 ("drm/i915/psr: Allow Panel Replay and PSR2 with joiner")
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 4 ++++
 drivers/gpu/drm/i915/display/intel_vrr.c | 3 ++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 37ca8dae1b2b..d69c91183628 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -4813,6 +4813,10 @@ bool intel_psr_use_trans_push(const struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
 
+	/* FIXME the DSBs of the joined pipes are not synchronized for the trans push */
+	if (crtc_state->joiner_pipes)
+		return false;
+
 	return HAS_PSR_TRANS_PUSH_FRAME_CHANGE(display) && crtc_state->has_psr;
 }
 
diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index 349bd3220186..28129e2aabc6 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -759,7 +759,8 @@ static u32 trans_vrr_push(const struct intel_crtc_state *crtc_state,
 	if (send_push)
 		trans_vrr_push |= TRANS_PUSH_SEND;
 
-	if (HAS_PSR_TRANS_PUSH_FRAME_CHANGE(display))
+	/* Joined pipes don't use the trans push, see intel_psr_use_trans_push() */
+	if (HAS_PSR_TRANS_PUSH_FRAME_CHANGE(display) && !crtc_state->joiner_pipes)
 		trans_vrr_push |= LNL_TRANS_PUSH_PSR_PR_EN;
 
 	return trans_vrr_push;
-- 
2.43.0

