Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1C3606A320
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 15:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GLVXPjpR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F20EB10F14B;
	Mon, 30 Nov 2026 15:03:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82B5D10F0BF
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 15:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796051021; x=1827587021;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=r9YT42otZm1G9l1H3FPblBIL+PtBbB9cz4n5LxkZFUA=;
 b=GLVXPjpR3ueRMndQd9ZJ8X5PZ1kLYsseZO7P81i80LVJwQ16Sx4HoUAo
 ye1lBc56+GLElmIKIpdV7uuuCH/v1oHkGOOXYQPv0JhqQSaFLeJ0i0NMq
 NP9ngl1JYiL+W6PaFlm0z4iu9xYVKujvI+sfaXwYSltF30wYRs7mTat9M
 ZddJog/hgGVTGfcB5GCCvQQCM6A2VCcRTMB1nHRmh3ug3SoIrQmB//atm
 TSuTqKqvOZkFVyWW0mmLhtO7VkWETOJ3LnDi0dt0C/RWgtgRUiiQ2sSgK
 9EUuVBU2atyfogyy7NlAc1OAYe2zfecy1kHmotB8A2vpTu11Pkh3+3g7Y g==;
X-CSE-ConnectionGUID: tVKqzj31Slid+4ZHHo9A8Q==
X-CSE-MsgGUID: hDN65lVLTOmXADFs0aOphg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4765919"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4765919"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:40 -0800
X-CSE-ConnectionGUID: DaR2MeLDTu+zFjSebb7Wnw==
X-CSE-MsgGUID: x1firQh3SY6HPK5q42b19Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12827855"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 07:03:39 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, satyanarayana.k.v.p@intel.com,
 tomasz.lis@intel.com, raag.jadav@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 2/5] drm/xe/pf: Extract VF LMTT pages population into helper
Date: Mon, 30 Nov 2026 16:03:12 +0100
Message-ID: <20261130150315.1954064-3-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130150315.1954064-1-lukasz.laguna@intel.com>
References: <20261130150315.1954064-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move the LMTT pages population from pf_update_vf_lmtt() into a separate
pf_populate_lmtt_pages() helper, so it can be reused by VF LMTT
recovery.

No functional change.

Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 51 ++++++++++++++--------
 1 file changed, 34 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index ee8054cca183..c848dd9e0a0d 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -1620,16 +1620,42 @@ static void pf_reset_vf_lmtt(struct xe_device *xe, unsigned int vfid)
 	}
 }
 
+static int pf_populate_lmtt_pages(struct xe_tile *tile, unsigned int vfid)
+{
+	struct xe_lmtt *lmtt = &tile->sriov.pf.lmtt;
+	struct xe_device *xe = tile_to_xe(tile);
+	struct xe_gt *gt;
+	unsigned int gtid;
+	u64 offset;
+
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	offset = 0;
+	for_each_gt_with_type(gt, xe, gtid, BIT(XE_GT_TYPE_MAIN)) {
+		struct xe_gt_sriov_config *config;
+		struct xe_bo *bo;
+		int err;
+
+		config = pf_pick_vf_config(gt, vfid);
+		bo = config->lmem_obj;
+		if (!bo)
+			continue;
+
+		err = xe_lmtt_populate_pages(lmtt, vfid, bo, offset);
+		if (err)
+			return err;
+		offset += xe_bo_size(bo);
+	}
+
+	return 0;
+}
+
 static int pf_update_vf_lmtt(struct xe_device *xe, unsigned int vfid)
 {
-	struct xe_gt_sriov_config *config;
 	struct xe_tile *tile;
 	struct xe_lmtt *lmtt;
-	struct xe_bo *bo;
-	struct xe_gt *gt;
-	u64 total, offset;
-	unsigned int gtid;
 	unsigned int tid;
+	u64 total;
 	int err;
 
 	xe_assert(xe, xe_device_has_lmtt(xe));
@@ -1650,18 +1676,9 @@ static int pf_update_vf_lmtt(struct xe_device *xe, unsigned int vfid)
 		if (err)
 			goto fail;
 
-		offset = 0;
-		for_each_gt_with_type(gt, xe, gtid, BIT(XE_GT_TYPE_MAIN)) {
-			config = pf_pick_vf_config(gt, vfid);
-			bo = config->lmem_obj;
-			if (!bo)
-				continue;
-
-			err = xe_lmtt_populate_pages(lmtt, vfid, bo, offset);
-			if (err)
-				goto fail;
-			offset += xe_bo_size(bo);
-		}
+		err = pf_populate_lmtt_pages(tile, vfid);
+		if (err)
+			goto fail;
 	}
 
 	pf_force_lmtt_invalidate(xe);
-- 
2.43.0

