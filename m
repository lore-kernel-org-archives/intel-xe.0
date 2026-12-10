Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F46F606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NFtYS/E6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14A4C112959;
	Thu, 10 Dec 2026 09:36:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 240B1112945;
 Thu, 10 Dec 2026 09:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796895400; x=1828431400;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2DnQK2H0NR7rctGHaOcqo+7+zIfC8j5yC9MbKgauges=;
 b=NFtYS/E6YaDExRtwsyUKgDJap1RZqObdCHa8Y0OlH/LYmEs+qb/QSfaN
 ecmXWVeiuSBvou3y3FaEUSQ02VeObcKN4/LjrYS10B/OBo2N6LbmpCCzz
 J8q9k2Tb+PWCkMZ8wu8G/ROAtR2MtfLwbDoKTmCow2LuZQ3QNseGTqJot
 DEyFv7WdMtAvbOpDMyCxLfl7dsAkbmexBKiR8Airo+oom+geTD2yLegK0
 ia80Mifnagb1g1ahh97bxzZ/7ln8LN2ZWEMQdl6tn6fTW8RtsN62MISMY
 P6Ddog+2Prgq9xBdZ3eod3n9/mZGerKfIqmAYCiBR7kcGq8mTxjI5H6+I A==;
X-CSE-ConnectionGUID: PaB392HdQhu14NZ0sYxRMg==
X-CSE-MsgGUID: +pcgxoCoSI6eac0PH/rQJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871687"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871687"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:36:40 -0800
X-CSE-ConnectionGUID: EwJNZiUGR46YO97bzwWwIg==
X-CSE-MsgGUID: ADz+1A7UTtiTJ40ktnxQvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433886"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:38 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, stable@vger.kernel.org
Subject: [PATCH v1 2/8] drm/i915/color: Pull the plane's colorops into the
 atomic state
Date: Thu, 10 Dec 2026 14:43:27 +0530
Message-ID: <20261210091340.1257377-3-chaitanya.kumar.borah@intel.com>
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

intel_plane_copy_uapi_to_hw_state() clears the plane hw state and
rebuilds the color part of it from the colorop states in the atomic
state. But a colorop is only added to the state when userspace sets
one of its properties, so a commit that doesn't touch color (e.g. a
plain flip) rebuilds the hw state without the untouched colorops and
the plane loses its color pipeline.

Add all of the plane's colorops to the state before rebuilding the hw
state. On joiner the colorops belong to the primary pipe's plane, so
add those.

Fixes: a78f1b6baf4d ("drm/i915/color: Add framework to program CSC")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_plane.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/intel_plane.c b/drivers/gpu/drm/i915/display/intel_plane.c
index 4a430d6a0ba9..6e122eaf0b06 100644
--- a/drivers/gpu/drm/i915/display/intel_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_plane.c
@@ -974,6 +974,7 @@ static int plane_atomic_check(struct intel_atomic_state *state,
 		intel_atomic_get_old_crtc_state(state, crtc);
 	struct intel_crtc_state *new_crtc_state =
 		intel_atomic_get_new_crtc_state(state, crtc);
+	int ret;
 
 	if (new_crtc_state && intel_crtc_is_joiner_secondary(new_crtc_state)) {
 		struct intel_crtc *primary_crtc =
@@ -994,6 +995,13 @@ static int plane_atomic_check(struct intel_atomic_state *state,
 					   old_primary_crtc_plane_state,
 					   new_primary_crtc_plane_state);
 
+	if (new_primary_crtc_plane_state->uapi.color_pipeline) {
+		ret = drm_atomic_add_affected_colorops(&state->base,
+						       new_primary_crtc_plane_state->uapi.plane);
+		if (ret)
+			return ret;
+	}
+
 	intel_plane_copy_uapi_to_hw_state(state,
 					  new_plane_state,
 					  new_primary_crtc_plane_state,
-- 
2.50.1

