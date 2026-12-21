Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5851F606A688
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BnHggAeI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BC4C10F54A;
	Mon, 21 Dec 2026 10:49:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F006510F535;
 Mon, 21 Dec 2026 10:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797850167; x=1829386167;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=SY8TTs9kTkRf0QDis6vkf8572uugkcobv/a5OleNOtg=;
 b=BnHggAeIFSaCzO7yaIPhD2efcggaMCVrA9wDuBI63mXeasKd+1xEcN5O
 aU3hmnnndyWAp02CciDMFPkP0E/LevU1A9AvN1P9v3JHcijZ5l8c3Euhw
 fw0mPecodu1JETR4U2FTOWdeY23m8Nz5/+hLBn2fyN9vISPr+Dqe5h6wY
 P8+6R8TNMcp7JBWJEMDcmc9mE2ReY7Pj7x9aQvVcaVPK37flC/LTzAtFH
 Wf7oq0VHBi0798tqjtiuK94Dpq0hDdpKEMAPdX5CfZkwSml5KPn78k6Lt
 vEVMx+mhpuHDBY58XJb2wjbS3gTp2eiHXcWZx0bqtQyRNRuUeV3UlHhIj Q==;
X-CSE-ConnectionGUID: 40yKyTgnR/2mMguuB8Z+1A==
X-CSE-MsgGUID: RUA0+vSuQF6q2JodohYS5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6848370"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6848370"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:49:25 -0800
X-CSE-ConnectionGUID: fuCV23ygQCSpaJwHNJusxg==
X-CSE-MsgGUID: mCiL9aGPSVmFb92wbK0V8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18851692"
Received: from display-adls.igk.intel.com ([10.211.131.198])
 by orviesa007.jf.intel.com with ESMTP; 21 Dec 2026 02:49:24 -0800
From: Mika Kahola <mika.kahola@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: jouni.hogander@intel.com, ville.syrjala@linux.intel.com,
 Mika Kahola <mika.kahola@intel.com>
Subject: [PATCH v6 3/5] drm/i915/wm: Add all planes of a selective fetch pipe
 when the ddb changes
Date: Mon, 21 Dec 2026 10:49:13 +0000
Message-ID: <20261221104915.289330-4-mika.kahola@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221104915.289330-1-mika.kahola@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Selective fetch is computed from all the planes of the pipe, so they
are added to the atomic state before the plane check. A pipe that is
added later by the ddb allocation gets only the planes whose ddb
changes, and a joined pipe that is added with its peer gets none. The
SU area is then computed without those planes and they keep their old
selective fetch area.

On Lunar Lake, enabling a third pipe next to a joined PSR2 panel added
the joiner primary to the atomic state without any of its planes.

Add all the enabled planes of such a pipe as well.

Fixes: 0d173898b111 ("drm/i915/display: Add enabled pipe planes into state for selective fetch")
Signed-off-by: Mika Kahola <mika.kahola@intel.com>
---
 drivers/gpu/drm/i915/display/skl_watermark.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/i915/display/skl_watermark.c b/drivers/gpu/drm/i915/display/skl_watermark.c
index 3163d565eb9a..08af646e9bbf 100644
--- a/drivers/gpu/drm/i915/display/skl_watermark.c
+++ b/drivers/gpu/drm/i915/display/skl_watermark.c
@@ -2604,6 +2604,13 @@ skl_compute_ddb(struct intel_atomic_state *state)
 		ret = skl_ddb_add_affected_planes(state, crtc);
 		if (ret)
 			return ret;
+
+		/* Selective fetch is computed from all the planes of the pipe */
+		if (new_crtc_state->enable_psr2_sel_fetch) {
+			ret = intel_plane_add_affected(state, crtc);
+			if (ret)
+				return ret;
+		}
 	}
 
 	return 0;
-- 
2.43.0

