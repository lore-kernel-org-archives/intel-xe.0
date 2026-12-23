Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17360606A334
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 23:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UR+JLLS5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D363910E7CB;
	Wed, 23 Dec 2026 23:04:40 +0000 (UTC)
Received: from mgamail.intel.com (unknown [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3788010E7CB
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 23:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798067076; x=1829603076;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=YaP/DZi4b8KFJkypCvvA/HxkDOE6lcOvbDQNHVvY8OQ=;
 b=UR+JLLS5Qzo8e3X/f0xN837wqCUerKR4AfHxP/eedH789dVIJGnWGOvZ
 NKsMyMgtyffY1B37IjMrikR4EJfmg1KhOy2/aJ8+MO/EMzR176wQDYhke
 bECywmjy0TrJUjhTdBaCaTWMM23XLEVaQL8ndPGXMwihMJLFMciNt2UFC
 4i64wJ+wpflOVLV8NSb2coKFOZIv2TDqFUZ7j1hg0hPnZ5RGRTWMwTDe4
 MhD1JCqXBcI4lbN3wMfX0dNacj4omF3HqZaxEsnrKZyjy+wZCOsOFL4eI
 2KWAXltKoZ5A+lLhQ7fgJXvtzqnDllB8+z9+FZ7AO3RtBnF2Dqw9DqpQf g==;
X-CSE-ConnectionGUID: N2wsWwjqT3mgFkzCOjC9Zg==
X-CSE-MsgGUID: Ts6WqEsPRL+pC12zmHGG6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7181852"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7181852"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:05 -0800
X-CSE-ConnectionGUID: N0xe6VreQA6WmJ7R1pOHNg==
X-CSE-MsgGUID: arSqzH3UQP+dDbtD48HmGA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="21057948"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:05 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v5 4/7] drm/xe/uc: mark GSC as only available on the media GT
Date: Wed, 23 Dec 2026 23:03:49 +0000
Message-ID: <20261223230344.241619-13-daniele.ceraolospurio@intel.com>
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

The GSC was introduced together with the media GT and only ever existed
there, so we can limit the FW selection code to that GT type.
This is mainly needed to make things simpler for a follow-up patch, but
it also allows us to drop gt-type checks during GSC init, because
uc_fw_init will now return "not supported" on the primary GT on
platforms that have a media GT. Since the selection code will now run on
the primary GT, we also need to add a check to the path override
handling.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
---
v2: improve commit message
v3: fix override handling (Sashiko), limit to GSC
---
 drivers/gpu/drm/xe/xe_gsc.c   |  7 -------
 drivers/gpu/drm/xe/xe_uc_fw.c | 14 ++++++++------
 2 files changed, 8 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
index 8edb8cee3cbd..f8ce76ca0575 100644
--- a/drivers/gpu/drm/xe/xe_gsc.c
+++ b/drivers/gpu/drm/xe/xe_gsc.c
@@ -402,19 +402,12 @@ void xe_gsc_hwe_irq_handler(struct xe_hw_engine *hwe, u16 intr_vec)
 int xe_gsc_init(struct xe_gsc *gsc)
 {
 	struct xe_gt *gt = gsc_to_gt(gsc);
-	struct xe_tile *tile = gt_to_tile(gt);
 	int ret;
 
 	gsc->fw.type = XE_UC_FW_TYPE_GSC;
 	INIT_WORK(&gsc->work, gsc_work);
 	spin_lock_init(&gsc->lock);
 
-	/* The GSC uC is only available on the media GT */
-	if (tile->media_gt && (gt != tile->media_gt)) {
-		xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_NOT_SUPPORTED);
-		return 0;
-	}
-
 	/*
 	 * Starting from BMG the GSC is no longer needed for MC6 entry, so the
 	 * only missing features if the FW is lacking would be the content
diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
index 0f519aced99a..08b033145ad5 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw.c
+++ b/drivers/gpu/drm/xe/xe_uc_fw.c
@@ -147,11 +147,11 @@ struct fw_blobs_by_type {
 
 /* for the GSC FW we match the compatibility version and not the release one */
 #define XE_GSC_FIRMWARE_DEFS(fw_def, major_ver)		\
-	fw_def(NOVALAKE_P,	GT_TYPE_ANY,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
-	fw_def(NOVALAKE_S,	GT_TYPE_ANY,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
-	fw_def(PANTHERLAKE,	GT_TYPE_ANY,	major_ver(xe,	gsc,	ptl,	105, 1, 0))	\
-	fw_def(LUNARLAKE,	GT_TYPE_ANY,	major_ver(xe,	gsc,	lnl,	104, 1, 0))	\
-	fw_def(METEORLAKE,	GT_TYPE_ANY,	major_ver(i915,	gsc,	mtl,	102, 1, 0))
+	fw_def(NOVALAKE_P,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
+	fw_def(NOVALAKE_S,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
+	fw_def(PANTHERLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	ptl,	105, 1, 0))	\
+	fw_def(LUNARLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	lnl,	104, 1, 0))	\
+	fw_def(METEORLAKE,	GT_TYPE_MEDIA,	major_ver(i915,	gsc,	mtl,	102, 1, 0))
 
 #define MAKE_FW_PATH(dir__, uc__, shortname__, version__)			\
 	__stringify(dir__) "/" __stringify(shortname__) "_" __stringify(uc__) version__ ".bin"
@@ -325,7 +325,9 @@ uc_fw_override(struct xe_uc_fw *uc_fw)
 		path_override = xe_modparam.huc_firmware_path;
 		break;
 	case XE_UC_FW_TYPE_GSC:
-		path_override = xe_modparam.gsc_firmware_path;
+		/* GSC is only supported on the media GT */
+		if (xe_gt_is_media_type(uc_fw_to_gt(uc_fw)))
+			path_override = xe_modparam.gsc_firmware_path;
 		break;
 	default:
 		break;
-- 
2.53.0

