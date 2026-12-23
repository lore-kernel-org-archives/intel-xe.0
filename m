Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05050606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 23:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hs+23EGO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C263510E56D;
	Wed, 23 Dec 2026 23:04:30 +0000 (UTC)
Received: from mgamail.intel.com (unknown [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1261E10E56D
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 23:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798067066; x=1829603066;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=g2yDNqDGkP6TmfDbibcJFZDqbLoXQcNnAjT++YwT4Nw=;
 b=hs+23EGOLwtN6eJhzt8VVDSjhMwwuo37pc3p1PVOYGZsUwJJWdN6UJGO
 eAAb6EgpLnpOMItd/NK/PDE+PzYLpcm28fx24AvaU8j38VTtrVYDnfJw2
 uA0/P4n4ujsvcm7LsBcSGr4cy9M6mBvr2sgzebk1H6PJrdO9Ci9LBR1TS
 d/zv2tQ2UdU14VEUwzrlVCM6JK8VKH/1JGCyT3a5wyFMZou+Wcv/nTWC7
 Y+6XXa9gFyartxo2AyVd6xAyWSszwqubWImmG4ggf7ZuRDcD8ehV0vQIP
 F0cinSoDCjZI7SeC20h27K/S5RJMm9s+jx0U9ffwvgTno4GwEQv9kKo0o g==;
X-CSE-ConnectionGUID: 5iEVefBaSaiDn5Jm6ptlwA==
X-CSE-MsgGUID: lKu3muN9TlS7uBhaaYFwIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7181848"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7181848"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:03 -0800
X-CSE-ConnectionGUID: OZ8NUUW2TXOdNDt43HLPVg==
X-CSE-MsgGUID: DqXyNEu3RxeNc00jed3FiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="21057916"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:02 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v5 1/7] drm/xe/pxp: Fix PTL GSC version check for PXP support
Date: Wed, 23 Dec 2026 23:03:46 +0000
Message-ID: <20261223230344.241619-10-daniele.ceraolospurio@intel.com>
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

