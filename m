Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B67606A332
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fn9JEVAu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11AE510F552;
	Mon, 21 Dec 2026 10:49:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC36C10F53F;
 Mon, 21 Dec 2026 10:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797850168; x=1829386168;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RAju+KpyQgqXAzw9sOYIKFATRu9KmKGOddNWI7e2/cI=;
 b=fn9JEVAuJWCop4IFMYXZi+MAk+7ggtm6OL9U1vJaQHp2VQ6S3c0kJRGS
 wcS9qpyY4t1TitSe3vsjbJD4rz2P8PklAX/0G+ll8MlqxCSz9Raw71Lco
 cFkUDCJa3iTiQ2LzY3OO8vSE1jph2+V0FUZxFsnsfkzSCTUaDzu8ZH4mq
 otMRh1hDfmtyfL09qqc/x1/0Tb7BAGTNv+e0lOt48eVPCpJuGJcuR0lE5
 kmEWz3MOza0eH63q9ymtLnt46NK7GtpGVCwcUn8V0s+DOQvK9ItZhgG7X
 lhpMRoAuqxUg47hFka8pnhwQJSCEfmLz4dwcQBZF3P8Vy1GYRpulO0tgc w==;
X-CSE-ConnectionGUID: vyuiQPyVRaeTsdsP+e9R9Q==
X-CSE-MsgGUID: pMqWdxEeQim1ZP/QZeXzow==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6848373"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6848373"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:49:27 -0800
X-CSE-ConnectionGUID: /Pd0+F++TDySooIHbXRCYw==
X-CSE-MsgGUID: Jgz6J+JPQjyG0pAaUJ4z4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18851715"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa007.jf.intel.com with ESMTP; 21 Dec 2026 02:49:26 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jouni.hogander@intel.com, ville.syrjala@linux.intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v6 4/5] drm/i915/display: Leave the PSR frame change to the
 joiner primary
Date: Mon, 21 Dec 2026 10:49:14 +0000
Message-ID: <20261221104915.289330-5-mika.kahola@intel.com>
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

