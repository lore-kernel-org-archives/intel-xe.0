Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A39B606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 08:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HrkOXiIT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4137D10E5A3;
	Wed, 23 Dec 2026 08:06:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 742D110E5A3;
 Wed, 23 Dec 2026 08:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798013204; x=1829549204;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3nlaC6Nej5uyZc/FY6qphZIWOeRomgTt52ampm/TzAo=;
 b=HrkOXiITbtEYtwCR0ZBTcwdhogd8jo+9KCQ2IsoR144fL2c1HGfadXJ1
 KW8D0AgifRALFu8Yfngu/wnOzxZzaulCmLG6wSSyGrRfD1c32X42jq9Sq
 /EcU44kpofhiRtbKFXWnis0j6oD6BrjuV9uDr0iMTeoV15kFZhnx3zqT7
 pJOyaui2j/HUyJK4ugPdr0tdbwApBDGEasz7iuQqLPxbqc3YxvHkZW18u
 cT00NwB2gjPsq4KJfWBw0hJ/uEH8i+SKLhkmImO4eu4JRqhWMWyrEr9Vz
 cXcybTtjxHLjvDN6Bp0kioEW30ePmg+5hJw1nWuTRxznVohD3uKZLEpE+ A==;
X-CSE-ConnectionGUID: 0j/JHm9UTua20Br3cO8TBw==
X-CSE-MsgGUID: U1ifkhFcQe6X57QQnXLIrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7263845"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7263845"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:06:43 -0800
X-CSE-ConnectionGUID: 2y6RxEToQEymdY0pSUTQ7g==
X-CSE-MsgGUID: 0r4iOAIzQnO9F7Hw76kBig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="20953613"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 00:06:42 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, jouni.hogander@intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v7 3/5] drm/i915/wm: Add all planes of a selective fetch pipe
 when the ddb changes
Date: Wed, 23 Dec 2026 08:06:33 +0000
Message-ID: <20261223080635.932158-4-mika.kahola@intel.com>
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

Selective fetch is computed from all the planes of the pipe, so they
are added to the atomic state before the plane check. A pipe that is
added later by the ddb allocation gets only the planes whose ddb
changes, and a joined peer gets none. On Lunar Lake, enabling a third
pipe next to a joined PSR2 panel added the joiner primary without any
of its planes.

Add all the enabled planes of the joined pipes in
intel_psr2_sel_fetch_update() before the SU area is computed.

v2: Add the planes in the selective fetch code (Ville)

Fixes: 0d173898b111 ("drm/i915/display: Add enabled pipe planes into state for selective fetch")
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index dd660cee387a..92c1f4bd7819 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -52,6 +52,7 @@
 #include "intel_frontbuffer.h"
 #include "intel_hdmi.h"
 #include "intel_pipelock.h"
+#include "intel_plane.h"
 #include "intel_psr.h"
 #include "intel_psr_regs.h"
 #include "intel_quirks.h"
@@ -3225,6 +3226,13 @@ int intel_psr2_sel_fetch_update(struct intel_atomic_state *state,
 
 	joined_pipes = intel_crtc_joined_pipe_mask(crtc_state);
 
+	/* A pipe added after the plane check can be missing its planes */
+	for_each_intel_crtc_in_pipe_mask(display, joined_crtc, joined_pipes) {
+		ret = intel_plane_add_affected(state, joined_crtc);
+		if (ret)
+			return ret;
+	}
+
 	for_each_intel_crtc_in_pipe_mask(display, joined_crtc, joined_pipes) {
 		psr2_sel_fetch_compute_su_area(state, joined_crtc, &full_update);
 
-- 
2.43.0

