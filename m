Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A82F606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 03:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBhcn+Vx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1067910E088;
	Thu, 24 Dec 2026 03:54:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BEB010E4A0;
 Thu, 24 Dec 2026 03:54:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798084468; x=1829620468;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=g9cILT1+fMYs4F5FlUVUzwHDZhc+G+tSnvoUGnDXPno=;
 b=BBhcn+VxIHyI0m1lIarwqaP5UKN2a/0238MRZG2TQb14iEZUqdSowDXt
 iqegm7Ryi2A2BTH5GqLfm0xgxuVxf+FLa4BH1+QtEFpr3+6EVSTo+Fdww
 z5JRDgDrBkIsjVMAt4ezKJrSDNkadeIHgAtzvdXvZP4SLh3fG/Qcn2oS1
 mC90XI6u5lf81rDPQQ8Nm4ixJyKYfWXBScnzsIS1MM9Mc7d13/cNyb4a2
 4eGSXD6unn8PToQzdr4ds60I6/Nnty6TF3AFihfgyaD3obHxyJT7hLvRP
 I+Brtq09mZ3u+8tehNovY/pGRLnd0AG82cCEKVqeh4DK1NPPxLS8kUrza w==;
X-CSE-ConnectionGUID: a3E3v6FZSx2R5cSuTplHPw==
X-CSE-MsgGUID: 5vb5Z2HdSB+r3DKw1esnDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7109132"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7109132"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:54:28 -0800
X-CSE-ConnectionGUID: aJosFRR6S5CDxT5XPk1MbA==
X-CSE-MsgGUID: R/53vNAOT7S85ixnsNeKQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="16080643"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa002.fm.intel.com with ESMTP; 23 Dec 2026 19:54:27 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, chaitanya.kumar.borah@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>
Subject: [PATCH v2 2/4] drm/i915/display: Reuse a shared initial FB before
 allocating it again
Date: Thu, 24 Dec 2026 09:24:10 +0530
Message-Id: <20261224035412.3035032-3-suraj.kandpal@intel.com>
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

