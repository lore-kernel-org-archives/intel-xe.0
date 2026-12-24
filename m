Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9B6606A31F
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 03:54:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cIB8+hlL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21A0010E9AC;
	Thu, 24 Dec 2026 03:54:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C9A410E629;
 Thu, 24 Dec 2026 03:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798084473; x=1829620473;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ZLrOPNfY28HCzoqVMSKwtqBRP5nf2JScbrR9u2kZ+40=;
 b=cIB8+hlLNlTpp8yOA2N9UQMs1hSKWBKeU4bbJPNL//jRlgYWJAWY+YRg
 NrH5Twbl0s6Vr4FL7ALuVYMXVh2r9sjVOnoe+oVlHu2FU8AgiOW6xfKbo
 IrS6J+tXKM10SrXdG71cFMCdN+RbFKmiS/pDR/WUOocXeErc/bSVm2r8e
 TwOr3LHM+yXpSD+pXJ40/8caY3wDLmPb+1JRSRoPG5rs62jPitKHXtICj
 clkPUycnwjw9lxXaNqxTvLKDf8WDd3kCWP4ZConUZvhCFAxJZl4QHkHLR
 a1uk3ckU5gWppQGUeebbE/K0Okmp7yTEmGgVTvz45ex7qgaCivs0vL4sF g==;
X-CSE-ConnectionGUID: fHq11NdeTRWajaBgMBwP4A==
X-CSE-MsgGUID: w/6z/wEfT1eTdO2tEZIgrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7109139"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7109139"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:54:33 -0800
X-CSE-ConnectionGUID: zFnpBG/aQ56t9ooZXHI2qg==
X-CSE-MsgGUID: c1/s7iOlTb6rCf74OC4xKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="16080662"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa002.fm.intel.com with ESMTP; 23 Dec 2026 19:54:32 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Maarten Lankhorst <dev@lankhorst.se>
Subject: [PATCH v2 4/4] drm/xe/display: Don't bind the initial FB over the
 firmware's GGTT range
Date: Thu, 24 Dec 2026 09:24:12 +0530
Message-Id: <20261224035412.3035032-5-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224035412.3035032-1-suraj.kandpal@intel.com>
References: <20261224035412.3035032-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the initial FB isn't assumed to be mapped 1:1 anymore, its new
GGTT binding can end up overlapping the range the plane still scans out
from, and overwrite live PTEs before the plane gets moved.

Keep the binding clear of that range instead, and low in the GGTT if it
fits below it, like i915 does. The plane then gets moved to the new
binding as before.

Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Cc: Maarten Lankhorst <dev@lankhorst.se>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
v1 -> v2:
- Bind the FB below or above the firmware's range instead of at it, so
  a high firmware FB ends up low in the GGTT, and freeing the BO on an
  error can't clear the PTEs the plane still uses (Sashiko)
- Correct what the commit message says about i915 (Sashiko)
- Rename from "drm/xe/display: Bind the initial FB at the firmware's
  GGTT address"

 drivers/gpu/drm/xe/display/xe_initial_plane.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/display/xe_initial_plane.c b/drivers/gpu/drm/xe/display/xe_initial_plane.c
index 64993c7c0248..8b2d7406b840 100644
--- a/drivers/gpu/drm/xe/display/xe_initial_plane.c
+++ b/drivers/gpu/drm/xe/display/xe_initial_plane.c
@@ -121,8 +121,9 @@ initial_plane_bo(struct xe_device *xe,
 			    dma_addr, &phys_base);
 	}
 
-	bo = xe_bo_create_pin_map_at_novm(xe, tile0, size, phys_base,
-					  ttm_bo_type_kernel, flags, 0, false);
+	bo = xe_bo_create_pin_map_at_novm_avoid_ggtt(xe, tile0, size, phys_base,
+						     base, ttm_bo_type_kernel,
+						     flags, 0, false);
 	if (IS_ERR(bo)) {
 		drm_dbg_kms(&xe->drm,
 			    "Failed to create bo phys_base=%pa size %u with flags %x: %li\n",
@@ -130,6 +131,9 @@ initial_plane_bo(struct xe_device *xe,
 		return NULL;
 	}
 
+	drm_dbg_kms(&xe->drm, "Initial plane bound at GGTT 0x%x (firmware 0x%x)\n",
+		    xe_bo_ggtt_addr(bo), base);
+
 	return bo;
 }
 
-- 
2.34.1

