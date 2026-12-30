Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BF7606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mcfLgFhT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA2F310E4AF;
	Wed, 30 Dec 2026 09:28:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A6D910E380;
 Wed, 30 Dec 2026 09:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798622873; x=1830158873;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=hKn+tJ1pQ69Ht64PkE3TXCcfyXDM1DPX7WnsOkTU0To=;
 b=mcfLgFhTfKJevhBK/lUj+RHFJBiUvh2UWnrFbP6DDcRIFU14yRpAuZoq
 ac2re1dRpouPREPfQN5rIqmsMlZNaUB8mavn/FNs0A/sI860Cacf5XjC7
 uvG3aEEpBXvqwJkXlRJ2BKRrt1CHd6iDZU4LQTep+DB3Mran9tDaqVygr
 S3gh5brGpO+YBSw9qdxqbyuxcbVqNas4CmlnPfxAVtQtIY/JctaprpmSP
 O17cWunF5Z1hDxdf3FiZ9LCex1zfEX/R1WJSlonalmcyxXqrHBmSz4d0q
 aDmAjgx16u0AXaMki/zIyS5g/K0OnaFiKkGCrDAiGEcLiriJdhzjJovVT g==;
X-CSE-ConnectionGUID: 8N7Y/6o/Qh6hqibsjFb5Sw==
X-CSE-MsgGUID: wHtSoFcDRqyuf/qgI3KJbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7422332"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7422332"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:27:53 -0800
X-CSE-ConnectionGUID: pGA+TPdEQziSCoCui3Do/w==
X-CSE-MsgGUID: BLf5A7xAT3uVdiejXo9jyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20637020"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa004.fm.intel.com with ESMTP; 30 Dec 2026 01:27:50 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Date: Wed, 30 Dec 2026 14:51:24 +0530
Subject: [PATCH 1/2] drm/i915/display: Export intel_plane_is_scaled() and
 handle rotation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-nv12-odd-ysize-v1-1-7614626309f4@intel.com>
References: <20261230-nv12-odd-ysize-v1-0-7614626309f4@intel.com>
In-Reply-To: <20261230-nv12-odd-ysize-v1-0-7614626309f4@intel.com>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Juha-pekka Heikkila <juha-pekka.heikkila@intel.com>, 
 Gustavo Sousa <gustavo.sousa@intel.com>, uma.shankar@intel.com, 
 20261230065553.650283-1-arun.r.murthy@intel.com, 
 Arun R Murthy <arun.r.murthy@intel.com>
X-Mailer: b4 0.15-dev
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export intel_plane_is_scaled() so that it can be used outside of
intel_plane.c. The source rectangle is in framebuffer orientation
whereas the destination rectangle is in pipe orientation. With 90/270
rotation an unscaled plane therefore has src_w == dst_h and
src_h == dst_w, which was reported as scaled.
Swap the destination dimensions for 90/270 rotation before comparing.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 drivers/gpu/drm/i915/display/intel_plane.c | 6 +++++-
 drivers/gpu/drm/i915/display/intel_plane.h | 1 +
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index 59fb769417d06d62fd4c39a84b7d0d5ace7b6168..ff1e899c47ef886b5f06c49229d87d54fd270922 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -656,13 +656,17 @@ void intel_plane_set_invisible(struct intel_crtc_state *crtc_state,
 	plane_state->uapi.visible = false;
 }
 
-static bool intel_plane_is_scaled(const struct intel_plane_state *plane_state)
+bool intel_plane_is_scaled(const struct intel_plane_state *plane_state)
 {
 	int src_w = drm_rect_width(&plane_state->uapi.src) >> 16;
 	int src_h = drm_rect_height(&plane_state->uapi.src) >> 16;
 	int dst_w = drm_rect_width(&plane_state->uapi.dst);
 	int dst_h = drm_rect_height(&plane_state->uapi.dst);
 
+	/* src is in fb orientation, dst in pipe orientation */
+	if (drm_rotation_90_or_270(plane_state->hw.rotation))
+		swap(dst_w, dst_h);
+
 	return src_w != dst_w || src_h != dst_h;
 }
 
diff --git a/drivers/gpu/drm/i915/display/intel_plane.h b/drivers/gpu/drm/i915/display/intel_plane.h
index dba2be24aae299f0af6d4e238230ec6e66911532..9604f0ad08e102d90a82458003c95e4e688c0ecd 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.h
+++ b/drivers/gpu/drm/i915/display/intel_plane.h
@@ -81,6 +81,7 @@ int intel_plane_check_clipping(struct intel_plane_state *plane_state,
 			       int min_scale, int max_scale,
 			       bool can_position);
 int intel_plane_check_src_coordinates(struct intel_plane_state *plane_state);
+bool intel_plane_is_scaled(const struct intel_plane_state *plane_state);
 void intel_plane_set_invisible(struct intel_crtc_state *crtc_state,
 			       struct intel_plane_state *plane_state);
 void intel_plane_helper_add(struct intel_plane *plane);

-- 
2.25.1

