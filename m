Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965A4606A31D
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SrkBpNMi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C7C510EAAB;
	Sat, 12 Dec 2026 00:12:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADCB710EF9B
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:12:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797034353; x=1828570353;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RrE7roQWdv/yl2eEAfPhjILcXWqy2GTzEL5g0Xz1aVE=;
 b=SrkBpNMiQaASjhUTLjeZgtZPj9PWHFRgNnT/y2CpJufk482ngRewZ+jr
 Vf4XifKPcJ70wA81Q+CowoCJMj9kFQu0jgciN1kPJASK0f4o23wbHR9lZ
 enLMF7i0+qd8kFsXRarYvhjwT0NpgJxxtDZT/IQ6BYtORyRYwMWV+BUmH
 ealYYR9Vi8+Z/1nYodzMfmI9/noPxeMMcBSx9s3z5vgfv8pOrHecGc51O
 0M9Oq5GKYRmZfbGzVC/M3K25TgikkzqnHK2m6T3vFyPO4/roDqYCMAlWc
 NbJi1Hyv8v+TwTQLMNy7L/WWCimUD01TevTaPu6BK4yXo0cAIvcpKJaOS g==;
X-CSE-ConnectionGUID: J9HJ4UNURI2ln6WK1/PxjQ==
X-CSE-MsgGUID: 6yf89lduSKyk32tmUVIIEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6012570"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6012570"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:31 -0800
X-CSE-ConnectionGUID: 9aFhSeBMRj29yECiodktug==
X-CSE-MsgGUID: iE7BES1gTDOr81OQA+nHvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16199447"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:31 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v4 4/7] drm/xe/uc: mark GSC as only available on the media GT
Date: Sat, 12 Dec 2026 00:12:21 +0000
Message-ID: <20261212001216.1421928-13-daniele.ceraolospurio@intel.com>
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
index f785b8406cb8..aae413b04a96 100644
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

