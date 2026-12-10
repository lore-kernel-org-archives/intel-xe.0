Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36749606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cnyf4bhl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA8BC112910;
	Thu, 10 Dec 2026 09:36:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E2201128A6;
 Thu, 10 Dec 2026 09:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796895410; x=1828431410;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=WzBb0ppX4Sml/sOMfA1bDr/M9WsQZ190e1nIv5sKfgE=;
 b=cnyf4bhliSv3UsQ1v/Cov90ymU2vVjUU9UThoHzjjy8SVbOKDWTKZP8+
 v/0JRGt/P2i7Lv8unqnOAacoP5YNFzI2Xck47/4Q8RMdcbgdyahoUlI+X
 PQCj9Rrr+509dJ9YR30BE1ebeGAfrOkJxwJ+fKpgWYl0YZHeXNMdg+ff/
 EGo9wEMnfLfmDO26xqqhPFrPwn7zESdORblwOaAJKiPjK9dAZeWHd5Oht
 Nl6Cs8rnl/5w5w4SLpv1NPPoVUc2ac8VuXvnp/YazKX0FNxOZzEFPvc00
 2hUNubyMXaMq5bIyZPhKqyBP3Yd+YZZoguEq+rs5e+K9JoVAoGYaB/F6A Q==;
X-CSE-ConnectionGUID: Tj34VSUMTS+Zafbo8x6xUA==
X-CSE-MsgGUID: qyUTUaZVSp6E58qCprYvVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871714"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871714"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:36:50 -0800
X-CSE-ConnectionGUID: Xdk/b7nlSA6cU9webSUszQ==
X-CSE-MsgGUID: fYuA4HsJREuhteESSAf4EA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433919"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:47 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>
Subject: [PATCH v1 6/8] drm/i915/color: Mark plane color for update when the
 plane turns on
Date: Thu, 10 Dec 2026 14:43:31 +0530
Message-ID: <20261210091340.1257377-7-chaitanya.kumar.borah@intel.com>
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

A plane that turns on needs its color programmed even if userspace did
not touch any color property in that commit, so color_mgmt_changed
alone does not tell when the plane color needs programming.

Set the flag when the plane becomes visible. Don't use the modeset case
here, as a modeset can still be flagged after the planes are checked.

Nothing uses the flag yet, so there is no functional change.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_plane.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index 7ac0146fd0f6..7f29e45f511a 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -839,6 +839,9 @@ static int intel_plane_atomic_calc_changes(const struct intel_crtc_state *old_cr
 	turn_off = was_visible && (!visible || mode_changed);
 	turn_on = visible && (!was_visible || mode_changed);
 
+	if (visible && !was_visible)
+		new_plane_state->uapi.color_mgmt_changed = true;
+
 	drm_dbg_atomic(display->drm,
 		       "[CRTC:%d:%s] with [PLANE:%d:%s] visible %i -> %i, off %i, on %i, ms %i\n",
 		       crtc->base.base.id, crtc->base.name,
-- 
2.50.1

