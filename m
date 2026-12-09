Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C3C606A334
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 08:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SaN4opfi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B526112018;
	Wed,  9 Dec 2026 08:29:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B00E611203A;
 Wed,  9 Dec 2026 08:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796804983; x=1828340983;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=mnstTpRjGxF/N6dy+7bcABHDlsWtivhydLPSgtAcYjU=;
 b=SaN4opfiWVCZdGlCatMDTjOyvD/fQFJTL8Pu2cW7HoC1v/TPbQTB8I6E
 gKU6YIRoSz7YN0+U3p548/f+Z76JX6/7W+x37HX+sFhlbB0X0SUv683QN
 KBm/fpPkkmkgEpkn/w4DC7cR++oEkzOLR6lNDEg7C4PyQqPv1wniShPJN
 pLEpW/YurQUE+G2vDyyorOWTFGt90j3sTy++3l3aTSaPuQSXa0sekTO87
 yAqS8gN6GrqAy21q8Fjfd/QV3h206viuvMrFM6i7lvR4v7YfPemHzDR8d
 wOePh0Q8P+bDTgT7dLdZH3SlRTsBOij4SyOd3dUumGwasf4sP2pBI7i0M Q==;
X-CSE-ConnectionGUID: WeECgLgXSmWuGvfszPQong==
X-CSE-MsgGUID: 7PpJQhIkQTCZVIDHm52qAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5687227"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5687227"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 00:29:39 -0800
X-CSE-ConnectionGUID: 9KrmosMOQpOHxsrWZtICmA==
X-CSE-MsgGUID: O/u/hJ6mToaCrbDi3uryPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15230051"
Received: from dut-2a59.iind.intel.com ([10.190.239.113])
 by orviesa002.jf.intel.com with ESMTP; 09 Dec 2026 00:29:39 -0800
From: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Subject: [PATCH v2 4/5] drm/i915/color: Don't skip 3D LUT programming on a
 stale READY bit
Date: Wed,  9 Dec 2026 13:36:41 +0530
Message-ID: <20261209080642.370926-5-chaitanya.kumar.borah@intel.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209080642.370926-1-chaitanya.kumar.borah@intel.com>
References: <20261209080642.370926-1-chaitanya.kumar.borah@intel.com>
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

The MMIO path skips loading the 3D LUT values and writing LUT_3D_CTL
while LUT_3D_READY is set, whereas the DSB path programs the LUT
regardless. READY is only cleared by hardware, so if the load from the
previous commit has not completed, the MMIO path would carry that over
and skip programming the LUT until hardware clears it.

Log an error but program the LUT anyway, as the DSB path does, so that
a problem with the previous commit's load does not stop the current
commit from programming the LUT. If that load is still copying, a frame
can use a mix of the previous and current commit's LUT values until the
next load completes. Vblank evasion should avoid this situation by
keeping a commit's writes within one frame.

Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
---
 drivers/gpu/drm/i915/display/intel_color.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
index f1d9b5572049..4c4bf595d7c4 100644
--- a/drivers/gpu/drm/i915/display/intel_color.c
+++ b/drivers/gpu/drm/i915/display/intel_color.c
@@ -4119,11 +4119,9 @@ static void glk_load_lut_3d(struct intel_dsb *dsb,
 			LUT_3D_SIZE * LUT_3D_SIZE * LUT_3D_SIZE))
 		return;
 
-	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
-		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not loading LUTs\n",
+	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
+		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, loading LUTs anyway\n",
 			crtc->base.base.id, crtc->base.name);
-		return;
-	}
 
 	/*
 	 * The hardware walks the table with blue as the fastest axis, the
@@ -4149,11 +4147,9 @@ static void glk_lut_3d_commit(struct intel_dsb *dsb, struct intel_crtc *crtc, bo
 	enum pipe pipe = crtc->pipe;
 	u32 val = 0;
 
-	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY) {
-		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, not committing change\n",
+	if (!dsb && intel_de_read(display, LUT_3D_CTL(pipe)) & LUT_3D_READY)
+		drm_err(display->drm, "[CRTC:%d:%s] 3D LUT not ready, committing change anyway\n",
 			crtc->base.base.id, crtc->base.name);
-		return;
-	}
 
 	if (enable)
 		val = LUT_3D_ENABLE | LUT_3D_READY | LUT_3D_BIND_PLANE_1;
-- 
2.50.1

