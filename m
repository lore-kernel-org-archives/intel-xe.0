Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46309606A6A5
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 19:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aB6hEoQr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CF2F10EC73;
	Fri,  4 Dec 2026 19:42:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8CA7113170
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 19:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796413346; x=1827949346;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PVO8SDeqC80B95drD8pRF4TzsqEsYLp/8xmbwwKwERc=;
 b=aB6hEoQr6N+H3h0whqm0Wz2TXKJCMVY2SsFknFk/+Gkyd2IBBOQ6ZHd9
 j7IVnoSv9z+vlP/yVbZji8CYQCJ1WtZmm6OBZh9u/jcR2Lka174/uRJkH
 Y4JWOFIg6MHj5NCGywlyjzOatVIJROVgqOCFCmURNHyK3X1RzZC7xq2sK
 hcQBoXysZQHIii3FZUYjNAiB5FfvQWX18NNSV+fdNX7Z7srvwIKoGJvnr
 2Oxduug0T3wzwEShGzveiigDt0o7dLA34c/4jCX1pPV8yQL1sp6DRy3+s
 FkY+QRIhAcIz7ELod+Ec1FNzd2ZClQE0Caj6m4zCw9ityV56m5GnSLm1P Q==;
X-CSE-ConnectionGUID: O+l/cNPuTHuw15SZVqrQeA==
X-CSE-MsgGUID: Ftr9k7V0RMOQ+bE+cSsfzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="20205"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="20205"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:35:15 -0800
X-CSE-ConnectionGUID: yEsLigocTPCDeLV/L0RxOA==
X-CSE-MsgGUID: MYW+resqQiaCpxXSM4tPrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13974353"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:35:15 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v3 5/6] drm/xe/uc: Support fetching different FW files
 per-subplatform
Date: Fri,  4 Dec 2026 19:35:02 +0000
Message-ID: <20261204193456.1035581-13-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
References: <20261204193456.1035581-8-daniele.ceraolospurio@intel.com>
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WCL is a PTL subplatform with a different GSC FW, so we need to be able
to differentiate between the 2 platforms at fetch time.
For now we only support a FW being used on either a specific subplatform
or all of them since that's the only use-case we have, but we can extend
this in the future if needed.
Only the GSC macros have been modified for now to accept a subplatform
parameter.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
Reviewed-by: Alan Previn <alan.previn.teres.alexis@intel.com>
---
 drivers/gpu/drm/xe/xe_uc_fw.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
index cfbfce420887..0e892d55b830 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw.c
+++ b/drivers/gpu/drm/xe/xe_uc_fw.c
@@ -94,6 +94,7 @@
 
 struct uc_fw_entry {
 	enum xe_platform platform;
+	enum xe_subplatform subplatform;
 	enum xe_gt_type gt_type;
 
 	struct {
@@ -114,6 +115,7 @@ struct fw_blobs_by_type {
  * Add an "ANY" define just to convey the meaning it's given here.
  */
 #define XE_GT_TYPE_ANY XE_GT_TYPE_UNINITIALIZED
+#define XE_SUBPLATFORM_ANY XE_SUBPLATFORM_UNINITIALIZED
 
 #define XE_GUC_FIRMWARE_DEFS(fw_def, mmp_ver, major_ver)					\
 	fw_def(NOVALAKE_P,	GT_TYPE_MAIN,	major_ver(xe,	guc,	nvlpg,	70, 83, 0))	\
@@ -147,11 +149,11 @@ struct fw_blobs_by_type {
 
 /* for the GSC FW we match the compatibility version and not the release one */
 #define XE_GSC_FIRMWARE_DEFS(fw_def, major_ver)		\
-	fw_def(NOVALAKE_P,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
-	fw_def(NOVALAKE_S,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
-	fw_def(PANTHERLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	ptl,	105, 1, 0))	\
-	fw_def(LUNARLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	lnl,	104, 1, 0))	\
-	fw_def(METEORLAKE,	GT_TYPE_MEDIA,	major_ver(i915,	gsc,	mtl,	102, 1, 0))
+	fw_def(NOVALAKE_P,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
+	fw_def(NOVALAKE_S,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
+	fw_def(PANTHERLAKE,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	ptl,	105, 1, 0))	\
+	fw_def(LUNARLAKE,	SUBPLATFORM_ANY,	major_ver(xe,	gsc,	lnl,	104, 1, 0))	\
+	fw_def(METEORLAKE,	SUBPLATFORM_ANY,	major_ver(i915,	gsc,	mtl,	102, 1, 0))
 
 #define MAKE_FW_PATH(dir__, uc__, shortname__, version__)			\
 	__stringify(dir__) "/" __stringify(shortname__) "_" __stringify(uc__) version__ ".bin"
@@ -185,10 +187,19 @@ struct fw_blobs_by_type {
 #define XE_UC_FW_ENTRY(platform__, gt_type__, entry__)				\
 	{									\
 		.platform = XE_ ## platform__,					\
+		.subplatform = XE_SUBPLATFORM_ANY,				\
 		.gt_type = XE_ ## gt_type__,					\
 		entry__,							\
 	},
 
+#define XE_GSC_FW_ENTRY(platform__, subplatform__, entry__)			\
+	{									\
+		.platform = XE_ ## platform__,					\
+		.subplatform = XE_ ## subplatform__,				\
+		.gt_type = XE_GT_TYPE_MEDIA,					\
+		entry__,							\
+	},
+
 XE_GUC_FIRMWARE_DEFS(XE_UC_MODULE_FIRMWARE,
 		     fw_filename_mmp_ver, fw_filename_major_ver)
 XE_HUC_FIRMWARE_DEFS(XE_UC_MODULE_FIRMWARE,
@@ -247,7 +258,7 @@ uc_fw_auto_select(struct xe_device *xe, struct xe_uc_fw *uc_fw)
 				     uc_fw_entry_no_ver)
 	};
 	static const struct uc_fw_entry entries_gsc[] = {
-		XE_GSC_FIRMWARE_DEFS(XE_UC_FW_ENTRY, uc_fw_entry_gsc)
+		XE_GSC_FIRMWARE_DEFS(XE_GSC_FW_ENTRY, uc_fw_entry_gsc)
 	};
 	static const struct fw_blobs_by_type blobs_all[XE_UC_FW_NUM_TYPES] = {
 		[XE_UC_FW_TYPE_GUC] = { entries_guc, ARRAY_SIZE(entries_guc) },
@@ -270,6 +281,10 @@ uc_fw_auto_select(struct xe_device *xe, struct xe_uc_fw *uc_fw)
 		if (p != entries[i].platform)
 			continue;
 
+		if (entries[i].subplatform != XE_SUBPLATFORM_ANY &&
+		    entries[i].subplatform != xe->info.subplatform)
+			continue;
+
 		if (entries[i].gt_type != XE_GT_TYPE_ANY &&
 		    entries[i].gt_type != gt->info.type)
 			continue;
-- 
2.53.0

