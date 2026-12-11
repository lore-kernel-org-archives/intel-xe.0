Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2F0606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 08:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c7rjOsdo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 138E210E05F;
	Fri, 11 Dec 2026 08:29:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE4C710E05F
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 08:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796977756; x=1828513756;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=LXZ9J1e/Bj7QTkunUx/+Vdv/E2TG+l8N2YzvbTYtc4s=;
 b=c7rjOsdoPPukkdtCWFxyoH1hoxo9v2BpFVBimHKH79kHac0zN64SimdP
 scA9itLGJWWCxowvcCQ5iWofP+hOXtqX6RzRosTTXKaXbQg2NTFzTaZ+C
 lPbXHIbGSdZSxuJRmYjS07/mZ9saInkwt6gd60YmY/bGOUnBrc62t99I2
 RMExIfc7g5DDjJMLbntohT+UYN5OUW2HW1auGY/7q4E8u2n0T0JhfxwTU
 AxrqD8FXbIVIYKJD3NteXzjKI4dDk3pzVLOiQhTvhlafwKs3nDh3jDmY2
 vZZg0F7eF6zk3St9W2GZpc7zk7yqupmxIX0yyfAWTL9FpdEbUvLeYsAZN g==;
X-CSE-ConnectionGUID: YkwWZ0GkTwSxw2zP+sNZqA==
X-CSE-MsgGUID: lyN3cjHdRharW4k0BhVKJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6112809"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6112809"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:29:15 -0800
X-CSE-ConnectionGUID: s8PMEB90RbqTJHIuDVNmDg==
X-CSE-MsgGUID: mkz5U7svSwWt3AhJiCZvpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15997403"
Received: from bvivekan-desk.iind.intel.com ([10.190.238.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:29:14 -0800
From: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>,
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Subject: [PATCH] drm/xe: Enable read L3 caching for all engines
Date: Fri, 11 Dec 2026 14:10:06 +0530
Message-ID: <20261211084005.2115895-2-balasubramani.vivekanandan@intel.com>
X-Mailer: git-send-email 2.53.0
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

L3 caching for CS reads was enabled only for Compute as recommended by
the Bspec.
However, it was a typo in the Bspec. It should be enabled for all
engines. Bspec has been corrected.

Bspec: 72161
Fixes: 328e089bfb376 ("drm/xe: Leverage ComputeCS read L3 caching")
Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
---
 drivers/gpu/drm/xe/xe_hw_engine.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index 959661ecb1a26..ec97931ebcbe3 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -413,7 +413,7 @@ static u32 ring_cmd_cctl_val(struct xe_gt *gt, struct xe_hw_engine *hwe)
 	struct xe_device *xe = gt_to_xe(gt);
 	u8 mocs_read_idx = gt->mocs.uc_index;
 
-	if (hwe->class == XE_ENGINE_CLASS_COMPUTE && IS_DGFX(xe) &&
+	if (IS_DGFX(xe) &&
 	    (GRAPHICS_VER(xe) >= 20 || xe->info.platform == XE_PVC))
 		mocs_read_idx = gt->mocs.wb_index;
 
-- 
2.53.0

