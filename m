Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B3C606A329
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gx7UgMjs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28D92112944;
	Thu, 10 Dec 2026 09:37:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81E571128FE;
 Thu, 10 Dec 2026 09:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796895415; x=1828431415;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pVsJvDhfogAycOY++3MtGjIsHCvBWAy3vJhsYYz493I=;
 b=Gx7UgMjsxT+o9acgNkpY/f7vcnLyuW5cj1vV+YKobHRvtAjYqpqXU46Z
 fduLPK3ZrC6EjnNtaScI+JniiAagLNZ3du49dEAJ+x9Dwbj1J+1FwqA1b
 Deo+uK7zKWA4ig85Qjm80+O8LI9jWt4fDEGCvpboH/dNVbu6WWzuMFU7O
 8QpSV8Ip6GIwwR4r1b3bmU55nTw7o/FbsBMtE8+iPMdmXU9F23UpIGYMd
 k0yh0KORDLRfUIq5o6cgO8Uzg1zJLauUBWjO6fpr/Rw5K7cUS7d6J8LfK
 6MG1L0iREKrwhspuuDpJPeOtuPkttqBQPr0JhbMvDlcgFkZm07sXU1J/9 w==;
X-CSE-ConnectionGUID: Eo8/z3mgTbmIHu5Go3yLdw==
X-CSE-MsgGUID: mJ4QstJQTsGQ8W0OhilLVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871725"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871725"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:36:55 -0800
X-CSE-ConnectionGUID: 7aCXwgPRQxuRnqaiAgawog==
X-CSE-MsgGUID: Fij5NKoyS/eBwQlGuEoPUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433931"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:52 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>
Subject: [PATCH v1 8/8] drm/i915/color: Skip plane color pipeline programming
 when unchanged
Date: Thu, 10 Dec 2026 14:43:33 +0530
Message-ID: <20261210091340.1257377-9-chaitanya.kumar.borah@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The plane LUTs, CSC and 3D LUT are written on every plane update, even
when the color didn't change. That is a lot of register writes (about
4900 for the 3D LUT alone) and makes the commit DSB larger than needed.

Program them only when the plane's color_mgmt_changed is set, which
also covers the plane turning on and force_black changing, or when the
pipe is in a modeset. The modeset is checked at commit time as it can
still be flagged after intel_plane_atomic_check(), e.g. for a cdclk
change. The 3D LUT control register is still written on every update,
only the table writes are skipped.

Request the extra DSB space from the same flag, so it is requested
exactly when the color gets programmed. Modeset and fastset commits
write by MMIO, not through the DSB, so the flag has no effect on them.
This replaces the blob comparison in the colorop copy, which reported a
change for every blob as the hw state is cleared first. The blob is
still replaced to take a reference, its result is no longer needed.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_plane.c    | 34 ++++++++-----------
 .../drm/i915/display/skl_universal_plane.c    |  4 ++-
 2 files changed, 18 insertions(+), 20 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index e08be893cff6..d323fe4c40f4 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -458,21 +458,19 @@ intel_plane_copy_uapi_plane_damage(struct intel_plane_state *new_plane_state,
 		*damage = drm_plane_state_src(&new_uapi_plane_state->uapi);
 }
 
-static bool
+static void
 intel_plane_colorop_replace_blob(struct intel_plane_state *plane_state,
 				 struct intel_colorop *intel_colorop,
 				 struct drm_property_blob *blob)
 {
 	if (intel_colorop->id == INTEL_PLANE_CB_CSC)
-		return drm_property_replace_blob(&plane_state->hw.ctm, blob);
+		drm_property_replace_blob(&plane_state->hw.ctm, blob);
 	else if (intel_colorop->id == INTEL_PLANE_CB_PRE_CSC_LUT)
-		return	drm_property_replace_blob(&plane_state->hw.degamma_lut, blob);
+		drm_property_replace_blob(&plane_state->hw.degamma_lut, blob);
 	else if (intel_colorop->id == INTEL_PLANE_CB_POST_CSC_LUT)
-		return drm_property_replace_blob(&plane_state->hw.gamma_lut, blob);
+		drm_property_replace_blob(&plane_state->hw.gamma_lut, blob);
 	else if (intel_colorop->id == INTEL_PLANE_CB_3DLUT)
-		return	drm_property_replace_blob(&plane_state->hw.lut_3d, blob);
-
-	return false;
+		drm_property_replace_blob(&plane_state->hw.lut_3d, blob);
 }
 
 static u32
@@ -514,17 +512,13 @@ fixedmatrix_colorop_to_range(enum drm_colorop_fixed_matrix_type fm_type)
 static void
 intel_plane_color_copy_uapi_to_hw_state(struct intel_atomic_state *state,
 					struct intel_plane_state *plane_state,
-					const struct intel_plane_state *from_plane_state,
-					struct intel_crtc *crtc)
+					const struct intel_plane_state *from_plane_state)
 {
 	struct drm_colorop *iter_colorop, *colorop;
 	struct drm_colorop_state *new_colorop_state;
 	struct intel_colorop *intel_colorop;
 	struct drm_property_blob *blob;
-	struct intel_crtc_state *new_crtc_state = state ?
-		intel_atomic_get_new_crtc_state(state, crtc) : NULL;
 	enum drm_colorop_fixed_matrix_type fm_type;
-	bool changed = false;
 	int i = 0;
 
 	if (!state)
@@ -548,17 +542,14 @@ intel_plane_color_copy_uapi_to_hw_state(struct intel_atomic_state *state,
 				} else {
 					blob = new_colorop_state->bypass ?
 						NULL : new_colorop_state->data;
-					changed |= intel_plane_colorop_replace_blob(plane_state,
-									    intel_colorop,
-									    blob);
+					intel_plane_colorop_replace_blob(plane_state,
+									 intel_colorop,
+									 blob);
 				}
 			}
 		}
 		iter_colorop = iter_colorop->next;
 	}
-
-	if (new_crtc_state && changed)
-		new_crtc_state->need_plane_color_dsb_space = true;
 }
 
 void intel_plane_copy_uapi_to_hw_state(struct intel_atomic_state *state,
@@ -591,7 +582,7 @@ void intel_plane_copy_uapi_to_hw_state(struct intel_atomic_state *state,
 	plane_state->uapi.src = drm_plane_state_src(&from_plane_state->uapi);
 	plane_state->uapi.dst = drm_plane_state_dest(&from_plane_state->uapi);
 
-	intel_plane_color_copy_uapi_to_hw_state(state, plane_state, from_plane_state, crtc);
+	intel_plane_color_copy_uapi_to_hw_state(state, plane_state, from_plane_state);
 }
 
 static void intel_plane_y_copy_hw_state(struct intel_plane_state *y_plane_state,
@@ -843,6 +834,11 @@ static int intel_plane_atomic_calc_changes(const struct intel_crtc_state *old_cr
 	    new_plane_state->force_black != old_plane_state->force_black)
 		new_plane_state->uapi.color_mgmt_changed = true;
 
+	if (new_plane_state->uapi.color_mgmt_changed &&
+	    (new_plane_state->hw.degamma_lut || new_plane_state->hw.gamma_lut ||
+	     new_plane_state->hw.ctm || new_plane_state->hw.lut_3d))
+		new_crtc_state->need_plane_color_dsb_space = true;
+
 	drm_dbg_atomic(display->drm,
 		       "[CRTC:%d:%s] with [PLANE:%d:%s] visible %i -> %i, off %i, on %i, ms %i\n",
 		       crtc->base.base.id, crtc->base.name,
diff --git a/drivers/gpu/drm/i915/display/skl_universal_plane.c b/drivers/gpu/drm/i915/display/skl_universal_plane.c
index 9fe9c6e213fc..aa8e0f8cda97 100644
--- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
+++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
@@ -1580,7 +1580,9 @@ icl_plane_update_noarm(struct intel_dsb *dsb,
 	plane_color_ctl = plane_state->color_ctl |
 		glk_plane_color_ctl_crtc(crtc_state);
 
-	intel_color_plane_program_pipeline(dsb, plane_state);
+	if (plane_state->uapi.color_mgmt_changed ||
+	    intel_crtc_needs_modeset(crtc_state))
+		intel_color_plane_program_pipeline(dsb, plane_state);
 
 	/* The scaler will handle the output position */
 	if (plane_state->scaler_id >= 0) {
-- 
2.50.1

