Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FAE606A322
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 12:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VbzhqzHe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2CB110FE84;
	Tue, 15 Dec 2026 12:44:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FEE910FE7F;
 Tue, 15 Dec 2026 12:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797338689; x=1828874689;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RAju+KpyQgqXAzw9sOYIKFATRu9KmKGOddNWI7e2/cI=;
 b=VbzhqzHe8uGJHhUsQ08YLAzG8tVJ7CTkIpS8DPk8bvajbJLsKiqCMP4o
 ojq5dAaKRGG0dQvekMGxBKH8y5xpv7ZWeXna/ReaIOemmg7WA/nE3FHfo
 cC340lXzlzr4IfmPwDTHtW2nEhrRJYcGgBY6AQJjwKVh7ujqgtRGFW9bh
 /RcfMoVnUh9rB9BJ1rITvucNZSUDwaM1GWYBjDLUGBMHSmf7St+6H72OC
 WSnl11EjC9bjHQ95uXY4WPWEggg1rYVzoahKlqu+4Z9N58zVYCQPghRyW
 j2JYsUQHUlcg9CygBLz2QVsWPbOhECR/n6Vx+i6VNLNB1WU84XZvKUnN8 w==;
X-CSE-ConnectionGUID: rtRY5oSvSayi7LKXILXSuA==
X-CSE-MsgGUID: tsLbYFjTTzWRgdtxzSjM9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6377874"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6377874"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:44:48 -0800
X-CSE-ConnectionGUID: XkkhG5ryQ0ufKVB5IisPKQ==
X-CSE-MsgGUID: pg0jFmEJRcm+oDtLyYl+WQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17240865"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 04:44:46 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v5 3/5] drm/i915/display: Leave the PSR frame change to the
 joiner primary
Date: Tue, 15 Dec 2026 12:44:27 +0000
Message-ID: <20261215124429.2987831-4-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215124429.2987831-1-mika.kahola@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <20261215124429.2987831-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With PSR2 on joined pipes the secondary's DSB also sends the trans push
and polls the PSR2 status of the primary's transcoder. The poll gets no
response:

 [CRTC:354:pipe B] DSB 0 response timeout

Both are per transcoder and the primary already does them. Skip them
on the secondary. Do it in intel_vrr_send_push() and
intel_psr_wait_for_idle_dsb() so that the color DSB and the MMIO commit
are covered too. The color DSB of the secondary fails the same way:

 [CRTC:354:pipe B] DSB 1 response timeout

intel_vrr_send_push() sends the VRR push too, so that is also left to
the primary. VRR is not enabled with joiner, so nothing changes for it
today.

The DSBs of the joined pipes are not synchronised with each other, so
nothing guarantees that the secondary has armed its update before the
primary pushes. That is not changed here.

v2: Use intel_crtc_is_joiner_secondary() (Ville)
    Check inside intel_vrr_send_push() and
    intel_psr_wait_for_idle_dsb() (Sashiko)
v3: Add the Fixes tag (Sashiko)
    Note that the DSBs are not synchronised (Sashiko)

Fixes: 82a273802e29 ("drm/i915/psr: Allow Panel Replay and PSR2 with joiner")
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 4 ++++
 drivers/gpu/drm/i915/display/intel_vrr.c | 5 +++++
 2 files changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 6c68d63a2c55..37ca8dae1b2b 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -3515,6 +3515,10 @@ void intel_psr_wait_for_idle_dsb(struct intel_dsb *dsb,
 	if (!new_crtc_state->has_psr || new_crtc_state->has_panel_replay)
 		return;
 
+	/* The joined pipes drive one transcoder, so wait once from the primary. */
+	if (intel_crtc_is_joiner_secondary(new_crtc_state))
+		return;
+
 	if (new_crtc_state->has_sel_update)
 		_psr2_ready_for_pipe_update_locked(new_crtc_state, dsb);
 	else
diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
index e59345bd1d33..349bd3220186 100644
--- a/drivers/gpu/drm/i915/display/intel_vrr.c
+++ b/drivers/gpu/drm/i915/display/intel_vrr.c
@@ -19,6 +19,7 @@
 #include "intel_de.h"
 #include "intel_dip.h"
 #include "intel_dip_regs.h"
+#include "intel_display.h"
 #include "intel_display_limits.h"
 #include "intel_display_regs.h"
 #include "intel_display_types.h"
@@ -773,6 +774,10 @@ void intel_vrr_send_push(struct intel_dsb *dsb,
 	if (!crtc_state->vrr.enable && !intel_psr_use_trans_push(crtc_state))
 		return;
 
+	/* The joined pipes drive one transcoder, so push once from the primary. */
+	if (intel_crtc_is_joiner_secondary(crtc_state))
+		return;
+
 	if (dsb)
 		intel_dsb_nonpost_start(dsb);
 
-- 
2.43.0

