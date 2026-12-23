Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0A2606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 09:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fSzuUFKg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C06DA10E4E4;
	Wed, 23 Dec 2026 09:40:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D38E610E36F;
 Wed, 23 Dec 2026 09:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798018799; x=1829554799;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=iHt2kVUECvMcsbIp7IXwiMvz+YTIbLTUOhmDmv/9Z2w=;
 b=fSzuUFKgd1XdFNentUPbF3qY5/NUGMsCPSvrl285WS3Idrx1s547J3+g
 nz/gVBkwj8qhEnHTo1MyUr816Vx5sc/eh8xBtEDig0VvtIlAY0Y9z9dtM
 9izOP0J/6SM/mUHQAdYCReW4RH0xZ4uxxDoYDnRf85yBDJcs/jGW0n6P4
 SFo1WyiU6xikRGX+R4a3xWxy7bMMu8U1D1hMvuBRpCBfALzhaAmgcgIaI
 TtbJVSUD4/DGB7kInyPQi8dWUC61qUgG2zCZQ/IxAmUv3txOJMs9p882Z
 hqDP6P5uhp3WswsmBRVTTu2x1KaSuAauSO8N5ubUqtWkzvlQel+9SwX9e g==;
X-CSE-ConnectionGUID: ZiSQQzqnRHmlUmrWpsSLcQ==
X-CSE-MsgGUID: +f70+QG2QSu6vssVQ90PCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="240276"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="240276"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 01:39:59 -0800
X-CSE-ConnectionGUID: O7BB3q0ZR5OYdacCy2mHVw==
X-CSE-MsgGUID: GyJxzKwBSmKaOB7/nBFN8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="16101081"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 01:39:56 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: imre.deak@intel.com, ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, Suraj Kandpal <suraj.kandpal@intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH 2/4] drm/i915/display: Reuse a shared initial FB before
 allocating it again
Date: Wed, 23 Dec 2026 15:09:45 +0530
Message-Id: <20261223093947.2381297-3-suraj.kandpal@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the firmware scans out the same framebuffer on two pipes, we try
to allocate it a second time for the second pipe. That can't work, as
the first pipe already owns that memory, so xe logs a failed allocation
before we fall back to reusing the first pipe's FB.

Look for a pipe already using the same FB first, and only allocate one
when there is none.

Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 .../gpu/drm/i915/display/intel_initial_plane.c   | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_initial_plane.c b/drivers/gpu/drm/i915/display/intel_initial_plane.c
index 022798baf7e0..631a866d5f91 100644
--- a/drivers/gpu/drm/i915/display/intel_initial_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_initial_plane.c
@@ -123,6 +123,7 @@ intel_find_initial_plane_obj(struct intel_crtc *crtc,
 	struct intel_initial_plane_config *plane_config = &all_plane_configs->config[crtc->pipe];
 	struct intel_plane *plane = to_intel_plane(crtc->base.primary);
 	struct intel_plane_state *plane_state = to_intel_plane_state(plane->base.state);
+	const struct intel_plane_state *other_plane_state;
 	struct drm_framebuffer *fb;
 	struct i915_vma *vma;
 	int ret;
@@ -134,18 +135,15 @@ intel_find_initial_plane_obj(struct intel_crtc *crtc,
 	if (!plane_config->fb)
 		goto nofb;
 
-	if (intel_alloc_initial_plane_obj(display, plane_config)) {
+	other_plane_state = intel_reuse_initial_plane_obj(crtc, all_plane_configs);
+	if (other_plane_state) {
+		fb = other_plane_state->hw.fb;
+		vma = other_plane_state->ggtt_vma;
+	} else if (intel_alloc_initial_plane_obj(display, plane_config)) {
 		fb = plane_config->fb;
 		vma = plane_config->vma;
 	} else {
-		const struct intel_plane_state *other_plane_state;
-
-		other_plane_state = intel_reuse_initial_plane_obj(crtc, all_plane_configs);
-		if (!other_plane_state)
-			goto nofb;
-
-		fb = other_plane_state->hw.fb;
-		vma = other_plane_state->ggtt_vma;
+		goto nofb;
 	}
 
 	plane_state->uapi.rotation = plane_config->rotation;
-- 
2.34.1

