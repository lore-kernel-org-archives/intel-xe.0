Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECC7606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nNXnpxKC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E88910E96B;
	Sat, 12 Dec 2026 00:12:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9106310EF93
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797034348; x=1828570348;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=g2yDNqDGkP6TmfDbibcJFZDqbLoXQcNnAjT++YwT4Nw=;
 b=nNXnpxKCeclBgpwaEVx4sdb9gMvN/mCAsjgegzp1eiq81VdKBDDXsM8b
 OREkqNHfODonVHAx7szrEbs6CPShI4X9xy2bFFpn3DqhZr/JgYi69+RNv
 2yer0eUGE+SyX4b/uZz+VCm6umHaGuAgVYvBEE6dV3u2fGI7PbJtt8VJY
 M4iGUM/AjA3KBDC9FwCVJbrcB6IBUxDM2AX+WSiFWUypF7IYG4Oa0+9Zi
 G8R4Qi8nraRO8pGCFJrta5oxlozWOnOmrCpTNa6pvRQtDYxPJFaAtrSpI
 yRumxnnsKeGZ7sBpdNoJkS1tHOOYKTm0x86BsFvjLMhV2cXoFxtilFXNX A==;
X-CSE-ConnectionGUID: N/zTMnDUSW+ZwXxnFKOlpQ==
X-CSE-MsgGUID: N6VSrFXQQA60jzTvYrd7wQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6012567"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6012567"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:28 -0800
X-CSE-ConnectionGUID: X263+rx5RA+GNZYpzEKBvA==
X-CSE-MsgGUID: vVByXUUbSrqGAy7kNYh2Fg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16199423"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:28 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4 1/7] drm/xe/pxp: Fix PTL GSC version check for PXP support
Date: Sat, 12 Dec 2026 00:12:18 +0000
Message-ID: <20261212001216.1421928-10-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
References: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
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

The GSC build count has been reset for the WCL GSC, with an increase in
minor and patch numbers. WCL also supports using the PTL GSC, so we want
the check to execute on the platform, but we want it to pass on the WCL
GSC, so rework it to validate all version numbers and not just the build
one.

Fixes: 6eb04caaa972 ("drm/xe/pxp: Don't allow PXP on older PTL GSC FWs")
Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_pxp.c | 39 +++++++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_pxp.c b/drivers/gpu/drm/xe/xe_pxp.c
index 2f3632ac201a..9b7e9b70218e 100644
--- a/drivers/gpu/drm/xe/xe_pxp.c
+++ b/drivers/gpu/drm/xe/xe_pxp.c
@@ -391,6 +391,34 @@ static void pxp_fini(void *arg)
 	/* no need to explicitly disable KCR since we're going to do an FLR */
 }
 
+static bool ptl_gsc_supports_pxp(struct xe_gt *gt)
+{
+	struct xe_uc_fw_version *ver = &gt->uc.gsc.fw.versions.found[XE_UC_FW_VER_RELEASE];
+
+	/*
+	 * On PTL, older GSC FWs have a bug that can cause them to crash during
+	 * PXP invalidation events, which leads to a complete loss of power
+	 * management on the media GT. Therefore, we can't use PXP on FWs that
+	 * have this bug, which was fixed in PTL GSC build 105.0.0.1396.
+	 */
+
+	/* PTL GSC must have version 105.x.x */
+	if (ver->major != 105)
+		return false;
+
+	/* The bug only affects PTL GSC 105.0.0.xxxx builds*/
+	if (ver->minor > 0 || ver->patch > 0)
+		return true;
+
+	if (ver->build < 1396) {
+		drm_info(&gt_to_xe(gt)->drm,
+			 "PXP requires PTL GSC build 105.0.0.1396 or newer\n");
+		return false;
+	}
+
+	return true;
+}
+
 /**
  * xe_pxp_init - initialize PXP support
  * @xe: the xe_device structure
@@ -432,17 +460,8 @@ int xe_pxp_init(struct xe_device *xe)
 		return 0;
 	}
 
-	/*
-	 * On PTL, older GSC FWs have a bug that can cause them to crash during
-	 * PXP invalidation events, which leads to a complete loss of power
-	 * management on the media GT. Therefore, we can't use PXP on FWs that
-	 * have this bug, which was fixed in PTL GSC build 1396.
-	 */
-	if (xe->info.platform == XE_PANTHERLAKE &&
-	    gt->uc.gsc.fw.versions.found[XE_UC_FW_VER_RELEASE].build < 1396) {
-		drm_info(&xe->drm, "PXP requires PTL GSC build 1396 or newer\n");
+	if (xe->info.platform == XE_PANTHERLAKE && !ptl_gsc_supports_pxp(gt))
 		return 0;
-	}
 
 	pxp = drmm_kzalloc(&xe->drm, sizeof(struct xe_pxp), GFP_KERNEL);
 	if (!pxp) {
-- 
2.53.0

