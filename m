Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6F4606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S55bUVVw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 617871128F6;
	Thu, 10 Dec 2026 09:36:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6B7B112941;
 Thu, 10 Dec 2026 09:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796895405; x=1828431405;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=77c0whoMdcYVoe/1Oeexe0W33CmQdOkMemhU4MC73io=;
 b=S55bUVVwtdbkDWLZtzRCvJyJJrrAPX1RKBxFBD1a9mz+v5H93sHCtGpt
 1SR2d/amdaSfu6DF9LYvEx81aXTky5PTi3p0ZHc9qgFxr96XJ+JSBBF/R
 ME3+tRoeZv9zLV9yKeEvRZ7U0bfaiI+fqVU4q62Y2yvPhxaxZqiDGFb/I
 fRotc3AyCYgog4Af0FlQSYVNUpF7qh7g7u8E7lRLMEKgYZSLBLPYLyOu9
 nh59dPh1vf/Upp7tO9Y9E592KE+xjsyZuScolE1E+m0VtIUxGwHMHS9BY
 SK8OdOkKVjji4b0bh7KSDKY8cvnfu+V1G17ItQGCZAP5TWK2EVzu5QsqQ A==;
X-CSE-ConnectionGUID: 7ObKpz6CTNG3r78rPIyeKw==
X-CSE-MsgGUID: lIAwYP+nTmeh+sa5a6FrTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871698"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5871698"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 01:36:45 -0800
X-CSE-ConnectionGUID: KExg9LLySvijv2oqjr+u9A==
X-CSE-MsgGUID: I/1Xw3/6SsqEfyPohW4azA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15433904"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 01:36:43 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>
Subject: [PATCH v1 4/8] drm/i915/color: Don't enable plane color stages on the
 NV12 Y plane
Date: Thu, 10 Dec 2026 14:43:29 +0530
Message-ID: <20261210091340.1257377-5-chaitanya.kumar.borah@intel.com>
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

When linking an NV12 Y plane to its UV plane, the UV plane's
PLANE_COLOR_CTL is copied to the Y plane. That includes the pre-CSC
LUT, CSC and post-CSC LUT enables, which are derived from the UV
plane's color blobs. The Y plane gets no color blobs, so its LUTs and
CSC are never programmed, yet they end up enabled.

Clear those enables on the Y plane.

This seems to be harmless as the rest of the color pipeline goes
through the UV plane, but there is no reason to enable stages that
were never programmed.

Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/skl_universal_plane.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/skl_universal_plane.c b/drivers/gpu/drm/i915/display/skl_universal_plane.c
index def4798f8502..9fe9c6e213fc 100644
--- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
+++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
@@ -2459,6 +2459,11 @@ void icl_link_nv12_planes(struct intel_plane_state *uv_plane_state,
 
 	y_plane_state->ctl |= PLANE_CTL_YUV420_Y_PLANE;
 
+	y_plane_state->color_ctl &= ~(PLANE_COLOR_PRE_CSC_GAMMA_ENABLE |
+				      PLANE_COLOR_PLANE_CSC_ENABLE |
+				      PLANE_COLOR_POST_CSC_GAMMA_MULTSEG_ENABLE);
+	y_plane_state->color_ctl |= PLANE_COLOR_PLANE_GAMMA_DISABLE;
+
 	if (icl_is_hdr_plane(display, uv_plane->id)) {
 		switch (y_plane->id) {
 		case PLANE_7:
-- 
2.50.1

