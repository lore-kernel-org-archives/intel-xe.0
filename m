Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A663E606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XlY/1pGP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CD0410E2CE;
	Thu, 10 Dec 2026 09:36:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F77311294F;
 Thu, 10 Dec 2026 09:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796895403; x=1828431403;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ofO4G1F/S1UaqGn3DfEtn4qylyQEwvgEsHNPDQj0NL4=;
 b=XlY/1pGPRH+JPt0pPtshfOvDpJRDx+hhD88HDPt8yroRZNKPeJHMATVq
 wcnDkGLlu7xHMBSE7dfu+Cg/2zn4myyj3ppd+g8bgnhDdnH4i2vVNYFap
 tZPH/acEA0iR8kQLgNXwEUVFm2Z31fuW0+3SSs8fPLdxuC49c93iEjg3h
 s011NaruBlZNDRy2hDlapyhqFUf/vZPBkv1l1cLckXWiOUGQGEGg1LfNh
 nyk6C+uiZTu2V7LGNGPB7WuwphYnSGi8brMsuUEpaoJGTFLGU6Or+Fvrl
 8nn5zDs1yTyRnyqk1dldt8DXz3+GoDwq0jPeCL8d57xVasr2wi9krLvRw g==;
X-CSE-ConnectionGUID: QqWYC7bNQ4m4WTj74HSkrw==
X-CSE-MsgGUID: tbkofIUgQD2k5C61z3o8gA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871691"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871691"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:36:43 -0800
X-CSE-ConnectionGUID: m9Etjzc3Q4iMVkr3+GJMOg==
X-CSE-MsgGUID: qEmsG7fgS2G7ksz6gp0sdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433895"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:40 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>
Subject: [PATCH v1 3/8] drm/i915/color:
 s/plane_color_changed/need_plane_color_dsb_space
Date: Thu, 10 Dec 2026 14:43:28 +0530
Message-ID: <20261210091340.1257377-4-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

plane_color_changed is only used to pick the size of the commit DSB,
so that it has room for the plane LUT and CSC writes. Rename it to say
what it is used for.

Not every plane color change needs the extra space, e.g. the fixed
matrix CSC only changes bits in a register that is written anyway, so
the flag tracks only the color blobs.

No functional change.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_atomic.c        | 2 +-
 drivers/gpu/drm/i915/display/intel_display.c       | 2 +-
 drivers/gpu/drm/i915/display/intel_display_types.h | 4 ++--
 drivers/gpu/drm/i915/display/intel_plane.c         | 2 +-
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_atomic.c b/drivers/gpu/drm/i915/display/intel_atomic.c
index 0f810461d3fd..396d8a0c49e8 100644
--- a/drivers/gpu/drm/i915/display/intel_atomic.c
+++ b/drivers/gpu/drm/i915/display/intel_atomic.c
@@ -269,7 +269,7 @@ intel_crtc_duplicate_state(struct drm_crtc *crtc)
 	crtc_state->update_wm_post = false;
 	crtc_state->fifo_changed = false;
 	crtc_state->preload_luts = false;
-	crtc_state->plane_color_changed = false;
+	crtc_state->need_plane_color_dsb_space = false;
 	crtc_state->wm.need_postvbl_update = false;
 	crtc_state->do_async_flip = false;
 	crtc_state->fb_bits = 0;
diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29..55470ce93e5c 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -7559,7 +7559,7 @@ commit_dsb_max_cmds(const struct intel_crtc_state *crtc_state)
 	 * ~4913 registers for 3DLUT
 	 * ~200 color registers * 3 HDR planes
 	 */
-	if (crtc_state->plane_color_changed)
+	if (crtc_state->need_plane_color_dsb_space)
 		return 8192;
 	else
 		return 1024;
diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
index 514ca067e139..8ca8038b1c64 100644
--- a/drivers/gpu/drm/i915/display/intel_display_types.h
+++ b/drivers/gpu/drm/i915/display/intel_display_types.h
@@ -1461,8 +1461,8 @@ struct intel_crtc_state {
 		u8 lfps_half_cycle_num_of_syms;
 	} alpm_state;
 
-	/* to track changes in plane color blocks */
-	bool plane_color_changed;
+	/* commit DSB needs room for plane LUT/CSC writes */
+	bool need_plane_color_dsb_space;
 };
 
 enum intel_pipe_crc_source {
diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index 6e122eaf0b06..8fe51418e107 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -558,7 +558,7 @@ intel_plane_color_copy_uapi_to_hw_state(struct intel_atomic_state *state,
 	}
 
 	if (new_crtc_state && changed)
-		new_crtc_state->plane_color_changed = true;
+		new_crtc_state->need_plane_color_dsb_space = true;
 }
 
 void intel_plane_copy_uapi_to_hw_state(struct intel_atomic_state *state,
-- 
2.50.1

