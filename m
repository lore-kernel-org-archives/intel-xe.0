Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0253A606A338
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 23:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QgGBHxNW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFAC110E734;
	Wed, 23 Dec 2026 23:04:36 +0000 (UTC)
Received: from mgamail.intel.com (unknown [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D65D10E734
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 23:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798067071; x=1829603071;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=4pnUwLLcYPtFSQr6xxFZ9pFx2OqL6T0ND4PLqU09FVo=;
 b=QgGBHxNW2gsCfm8e9omE54dnZt3Gz7p3JqsyaD2Tvcz3AqIzpNVyp4Ev
 8H6zQvTzF+K6Tn5/Kr2Uzc0BS4wU7iRHR7sE1kd7Hoi4MzoApEjex9WHo
 RE5djGvx6IONcC1ZuZJe33KjAbrf9FXVEABAKE6hEJnisrGsAe9Cm7vi8
 Tdt9zBtyOq26DiyuXcTibXyZdkoFTHKa6FD9lS3TVKB7TdjaRKecTYM+X
 hzowksMSlFwYshPPMPcnamHtv152HkxsISxC5BvJtlY3xsT2USB5a37BF
 MJjCCHJExg0qDvkUA7Jk9v+0+rO31ln3EodOilQg5I0UhVPYAU6zWIL87 A==;
X-CSE-ConnectionGUID: 1qVs2s24QViRrWBncnzK3w==
X-CSE-MsgGUID: NI25oSh5TcmGJQYSZ8ZjGA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7181849"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7181849"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:04 -0800
X-CSE-ConnectionGUID: sstMThvTSi2UliKGUliysQ==
X-CSE-MsgGUID: 8v27S59cRuS1AKxfyuw3kw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="21057925"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:03 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>
Subject: [PATCH v5 2/7] drm/xe: Define WCL as a PTL subplatform
Date: Wed, 23 Dec 2026 23:03:47 +0000
Message-ID: <20261223230344.241619-11-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WCL will support a different GSC binary than PTL, so we need to be able
to distinguish the two platforms.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Matt Roper <matthew.d.roper@intel.com>
Reviewed-by: Alan Previn <alan.previn.teres.alexis@intel.com> #v1
---
v2: rename WCL subplatform enum (Sashiko)
---
 drivers/gpu/drm/xe/xe_pci.c            | 6 ++++++
 drivers/gpu/drm/xe/xe_platform_types.h | 1 +
 2 files changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 8341b3233ff8..e63775d36f3a 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -454,6 +454,8 @@ static const struct xe_device_desc bmg_desc = {
 	.vm_max_level = 4,
 };
 
+static const u16 wcl_ids[] = { INTEL_WCL_IDS(NOP), 0 };
+
 static const struct xe_device_desc ptl_desc = {
 	PLATFORM(PANTHERLAKE),
 	.dma_mask_size = 46,
@@ -466,6 +468,10 @@ static const struct xe_device_desc ptl_desc = {
 	MULTI_LRC_MASK,
 	.needs_scratch = true,
 	.needs_shared_vf_gt_wq = true,
+	.subplatforms = (const struct xe_subplatform_desc[]) {
+		{ XE_SUBPLATFORM_PANTHERLAKE_WCL, "WCL", wcl_ids },
+		{ }
+	},
 	.va_bits = 48,
 	.vm_max_level = 4,
 };
diff --git a/drivers/gpu/drm/xe/xe_platform_types.h b/drivers/gpu/drm/xe/xe_platform_types.h
index 3447848b74e3..e87fecb52ad5 100644
--- a/drivers/gpu/drm/xe/xe_platform_types.h
+++ b/drivers/gpu/drm/xe/xe_platform_types.h
@@ -38,6 +38,7 @@ enum xe_subplatform {
 	XE_SUBPLATFORM_DG2_G11,
 	XE_SUBPLATFORM_DG2_G12,
 	XE_SUBPLATFORM_BATTLEMAGE_G21,
+	XE_SUBPLATFORM_PANTHERLAKE_WCL,
 };
 
 #endif
-- 
2.53.0

