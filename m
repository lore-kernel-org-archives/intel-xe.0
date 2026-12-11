Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A722606A327
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 18:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UK52VCsp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C353210EE90;
	Fri, 11 Dec 2026 18:40:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63AFE10EE87
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 18:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797014417; x=1828550417;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=dIHU+4aVpF13CpU4YlUsQ1L5Adxd+GSz8Jzu9l1Ecbs=;
 b=UK52VCspDGd+fB5Ue97wQc2Cm03Hb0wSj1x2tgoIDXMUHOVrnfvAvzS3
 uINqqP5OBWxNRqZ6/NZ50Xn1D2mP7CwQTsIp+Gz9pUUq0VZ8ZOW6IsHZl
 9bHhWrunCXnFagGGo5ZO2PBilh6fsB80pKmlsiBr9sz0pmP8yhDSR+S+y
 kaYx0dliIS6kJKNvld5qQkxXfXGBifSDG/XLaHP4o+8FTypzNAT4Rh61X
 FTcIX4CM5yOtyUffA6UyyvuMLOqRdeOvvuIdoF7b+X/cfb1WvBYEQOPQv
 IlT0Wawh5uPqjP2Vs95z+xpMfpUj91JJZr3UC/tUuG/wZSjMogMqmBElT w==;
X-CSE-ConnectionGUID: eZJukDpMR1C5q1suyHFrpQ==
X-CSE-MsgGUID: hSej3s5sTByMyaXiXEOZJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="105841"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="105841"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
X-CSE-ConnectionGUID: S5r/dxhaQKylvoa0A0OFjA==
X-CSE-MsgGUID: R+9n7ggRQTyDLwsSwo8NpA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15831193"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Date: Fri, 11 Dec 2026 10:40:00 -0800
Subject: [PATCH v2 4/5] drm/xe/mcr: Determine OADDRM steering from first
 engine's SCMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-engines_per_scmi-v2-4-ded0c1b7b363@intel.com>
References: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
In-Reply-To: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2171;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=dIHU+4aVpF13CpU4YlUsQ1L5Adxd+GSz8Jzu9l1Ecbs=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrHEOFTiuWQCtWU+3K3ftT/1VD6lHmIolui2kFR
 UD0o/cJvRaJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaxxDhQAKCRBNeSQFyHKQ
 BKdKEACOr4o1PWvdZlZJwhcwf5d+HKQ3ayw6F6emGa3iPK3ID3q0xwbfS3duLaWQmJaj5Ul2MnH
 /zp14SP9Dnha8xJ3GmiYm23oP9gVKw91T/GVWCOGsPbKWl8Ohvx+UUPnSM3JcJnTvhqSniXuc9S
 YlVKxtkxyrJjhSTAVAhlKRauvPB0W5AObdgkjXMWSJx1To5Pw8TL1vyNG4tgsW3jKjFiBafxkHE
 9TNysCHCKjk328sOCYWQvOdjffqg79RbgWssM9T3igymFvnI3jUPeGbqWOpxiRKj0rXKqyWax1p
 PS42VAYeDu261hD4jc2JJAmABR7TUS1Co5lW2GklpELnLY+etVFp8+mu7+WVir1fyVcu9h8zTWW
 Pli9Nhqig0oqKFyGhSj0JwZaZ1HjRjx+vn3/2wp0EB/P5L21yF5pqtVCaYpzh2BF4tFiuc8f5dg
 nMBf0B55bLOzj86uArbOJzJdSXfDM5i1Abx6J3UBphX5O1m8sWaw1kE2K45jZHw8UYFOTcXduQ6
 Ko+PZoi3AGXkgCJgcDfvSRpUU6c7KnI23fAEewfkZcnNvKnfAKSy0UJGtnGW7a4LFJoBRtKm7DN
 kf/S+kq2dvHK3LVt4OOUCcwGXQYMPsqO2GV+6RkMxzaGjp6WYp/OrJ7K3PBKDjYQxSbfpoZ0lJq
 oeDisQYL7myukJQ==
X-Developer-Key: i=matthew.d.roper@intel.com; a=openpgp;
 fpr=C267C309447FEB4F3F216DAC4D792405C8729004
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

The groupid used for steering of OADDRM register ranges corresponds to
the SCMI number; the simplest way to find a non-terminated steering
target is to just use the SCMI number associated with the first media
engine.

If we somehow wind up with _all_ media engines fused off, then it
doesn't matter what target we pick since all SCMIs are fused off and all
possible targets will result in terminated MCR reads.

Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_mcr.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_mcr.c b/drivers/gpu/drm/xe/xe_gt_mcr.c
index 1949bf7d370ac..3119b11270acd 100644
--- a/drivers/gpu/drm/xe/xe_gt_mcr.c
+++ b/drivers/gpu/drm/xe/xe_gt_mcr.c
@@ -443,19 +443,23 @@ static void init_steering_dss(struct xe_gt *gt)
 
 static void init_steering_oaddrm(struct xe_gt *gt)
 {
-	u64 hwe_mask = XE_HW_ENGINE_VCS0 | XE_HW_ENGINE_VECS0;
+	u32 vcs_mask = gt->info.engine_mask & XE_HW_ENGINE_VCS_MASK;
+	u32 vecs_mask = gt->info.engine_mask & XE_HW_ENGINE_VECS_MASK;
 
-	/* TODO: Add 'VD per SCMI' and 'VE per SCMI' values into 'struct xe_media_desc' */
-	if (MEDIA_VERx100(gt_to_xe(gt)) >= 3500)
-		hwe_mask |= XE_HW_ENGINE_VCS1 | XE_HW_ENGINE_VECS1;
 	/*
-	 * First instance is only terminated if the entire first media slice
-	 * is absent (i.e., no engines in hwe_mask).
+	 * If all media engines are fused off, OADDRM steering doesn't matter
+	 * since all register instances will be terminated.
 	 */
-	if (gt->info.engine_mask & hwe_mask)
-		gt->steering[OADDRM].group_target = 0;
-	else
-		gt->steering[OADDRM].group_target = 1;
+	if (!vcs_mask && !vecs_mask)
+		return;
+
+	/*
+	 * OADDRM steering group targets the SCMI number.  Just use the
+	 * SCMI associated with the first non-fused-off media engine.
+	 */
+	gt->steering[OADDRM].group_target = vcs_mask ?
+		__ffs(vcs_mask >> XE_HW_ENGINE_VCS0) / gt->info.physical_vd_per_scmi :
+		__ffs(vecs_mask >> XE_HW_ENGINE_VECS0) / gt->info.physical_ve_per_scmi;
 
 	gt->steering[OADDRM].instance_target = 0;	/* unused */
 }

-- 
2.43.0

