Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C651606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 08:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jf1nKNEG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B91EA10EE17;
	Wed, 23 Dec 2026 08:06:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 901DF10E890;
 Wed, 23 Dec 2026 08:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798013206; x=1829549206;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=JKae+Rho85+UfW7cMJPe7D1jSG4JiUHgtLfONTRT5z0=;
 b=Jf1nKNEGVqFjyhHkdXMayDMJ3X1r+SNLhvwuboDX3VqIXHNVgRZ/ZLi2
 /Mf0yoQpr3n/z+x8JOuV6rw0huwvZp+R2p7pijJqEutMV2oo5QxCt7hNi
 PFoqP1/L47OZYbivpnSglz6rfLmJd7guBBkG5BskhFO/0BqqWoeyh509/
 rBu/6a9Zb0PftsEDxKEBccJpWoZnjYlhSzWcA0/697th5xNqgNwyuFmtS
 BMN8hVgIiVJ/JxOfVY6QwdYUU4Cs4PBqabbJAknkHSqYznfTbAW4x3dEd
 4rBcCkNQTpXUgOgFAbyOpha9HXEEvIJVekNCRBHveTAzOKe8TSqcLv4hZ Q==;
X-CSE-ConnectionGUID: BXRQzzmaSJWVkCijQvFMPQ==
X-CSE-MsgGUID: fW1zdEquR36SCRa/Q8Vn+g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7263848"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7263848"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:06:44 -0800
X-CSE-ConnectionGUID: 8KHg6DLrTtKxYZeJEWipkA==
X-CSE-MsgGUID: uN2ixwwtTUa4U66h2FhURA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="20953620"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 00:06:43 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v7 4/5] drm/i915/psr: Don't use the trans push with joiner
Date: Wed, 23 Dec 2026 08:06:34 +0000
Message-ID: <20261223080635.932158-5-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223080635.932158-1-mika.kahola@intel.com>
References: <20261223080635.932158-1-mika.kahola@intel.com>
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
v3: Use intel_psr_use_trans_push() in intel_psr_enable_source() and
    trans_vrr_push() (Jouni)

Fixes: 82a273802e29 ("drm/i915/psr: Allow Panel Replay and PSR2 with joiner")
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 6 +++++-
 drivers/gpu/drm/i915/display/intel_vrr.c | 2 +-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 92c1f4bd7819..191da79055a5 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -2152,7 +2152,7 @@ static void intel_psr_enable_source(struct intel_dp *intel_dp,
 
 	intel_alpm_configure(intel_dp, crtc_state);
 
-	if (HAS_PSR_TRANS_PUSH_FRAME_CHANGE(display))
+	if (intel_psr_use_trans_push(crtc_state))
 		intel_vrr_psr_frame_change_enable(crtc_state);
 }
 
@@ -4828,6 +4828,10 @@ bool intel_psr_use_trans_push(const struct intel_crtc_state *crtc_state)
 {
 	struct intel_display *display = to_intel_display(crtc_state);
 
+	/* FIXME the DSBs of the joined pipes are not synchronized for the trans push */
+	if (crtc_state->joiner_pipes)
+		return false;
+
 	return HAS_PSR_TRANS_PUSH_FRAME_CHANGE(display) && crtc_state->has_psr;
 }
 
diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index 99a9cad0703c..e52d5260d504 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -774,7 +774,7 @@ static u32 trans_vrr_push(const struct intel_crtc_state *crtc_state,
 	if (send_push)
 		trans_vrr_push |= TRANS_PUSH_SEND;
 
-	if (HAS_PSR_TRANS_PUSH_FRAME_CHANGE(display))
+	if (intel_psr_use_trans_push(crtc_state))
 		trans_vrr_push |= LNL_TRANS_PUSH_PSR_PR_EN;
 
 	return trans_vrr_push;
-- 
2.43.0

