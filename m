Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284CF606A333
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CZblcTbu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C934F10F083;
	Wed, 23 Dec 2026 09:40:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32E3410E4D7;
 Wed, 23 Dec 2026 09:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798018805; x=1829554805;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=47p2OnQVhE7pkpn2DVmPG5qE3IbHCtecg/qidhLta0U=;
 b=CZblcTbus5F+aJQGztaHOFzYjTdT3YLVeB7oy0IpYs5cMWS7jnZchx0X
 gFUYFXwasfb9MIBwB0Xqt9/e8ENwQyQ2gZpDFC3X8jCSGxgfrPlnH2PSh
 hFr+dspOSMymrZ6hVRavcVeuT4fc/ZHptbndNIqzXUnfEXOXOAXdflHUY
 RqxxG6jl3KhKzH2VWu3oRhOyDG6Cg460LrdHCg09P+6cyqTEJ5G1SAaxR
 Fn3MotsmxrX8BG047EfByrPuZwwDxMgKUJ3ikPbcLjiR4QhtVXBfIi5Qz
 HaSM8hU/7RitmIYvJQwhZx5w9Vuf5FIfHgcxCpm4gfoZybqypoE29Qae3 w==;
X-CSE-ConnectionGUID: y+BVML23Sx6cm601U6uT/A==
X-CSE-MsgGUID: K7LsDJwGTGWLX1egKemwww==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="240280"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="240280"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:40:05 -0800
X-CSE-ConnectionGUID: zXDpzM92TjSV5rPVrZlaqw==
X-CSE-MsgGUID: Lajm5doTTo21WsYNQSA/yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16101194"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 01:40:02 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: imre.deak@intel.com, ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Maarten Lankhorst <dev@lankhorst.se>
Subject: [PATCH 4/4] drm/xe/display: Bind the initial FB at the firmware's
 GGTT address
Date: Wed, 23 Dec 2026 15:09:47 +0530
Message-Id: <20261223093947.2381297-5-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223093947.2381297-1-suraj.kandpal@intel.com>
References: <20261223093947.2381297-1-suraj.kandpal@intel.com>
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

Bind it at the GGTT address the firmware used instead, like i915 does.
The PTEs then keep pointing at the same pages and the plane doesn't
have to move. If that range doesn't fit in the GGTT, the BO goes
somewhere else without overlapping it.

Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Cc: Maarten Lankhorst <dev@lankhorst.se>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/xe/display/xe_initial_plane.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/display/xe_initial_plane.c b/drivers/gpu/drm/xe/display/xe_initial_plane.c
index 64993c7c0248..d9af73163ad1 100644
--- a/drivers/gpu/drm/xe/display/xe_initial_plane.c
+++ b/drivers/gpu/drm/xe/display/xe_initial_plane.c
@@ -121,8 +121,8 @@ initial_plane_bo(struct xe_device *xe,
 			    dma_addr, &phys_base);
 	}
 
-	bo = xe_bo_create_pin_map_at_novm(xe, tile0, size, phys_base,
-					  ttm_bo_type_kernel, flags, 0, false);
+	bo = xe_bo_create_pin_map_at_ggtt_novm(xe, tile0, size, phys_base, base,
+					       ttm_bo_type_kernel, flags, 0, false);
 	if (IS_ERR(bo)) {
 		drm_dbg_kms(&xe->drm,
 			    "Failed to create bo phys_base=%pa size %u with flags %x: %li\n",
@@ -130,6 +130,9 @@ initial_plane_bo(struct xe_device *xe,
 		return NULL;
 	}
 
+	drm_dbg_kms(&xe->drm, "Initial plane bound at GGTT 0x%x (firmware 0x%x)\n",
+		    xe_bo_ggtt_addr(bo), base);
+
 	return bo;
 }
 
-- 
2.34.1

