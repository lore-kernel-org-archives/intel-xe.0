Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774F2606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dZXbWKqt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F61F10EA78;
	Sat, 12 Dec 2026 00:12:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92F4510EA78
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797034356; x=1828570356;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=gv8vDq6jlwTnOUf4yhggu3DMYcgO145lsPMjy35CLeo=;
 b=dZXbWKqtBlHLuY/b9g88BGlFNOcMhAaxg4Kg+g9Sf5lqlDMhy6lS5P5z
 MXOhoKcnH3HMRkXEDF5n1sG6KkjuiO/6Qoh0EhzO6blJG5dAZzRb6B6YN
 tlzq5E09rTszrtqm5l2MttbXwQLVNiENgizCOVaJPbCUgcjVPgH30jJqj
 /DSLMFPQ49F5K5CDyiC6dOMjixLz1v/NoagSjdonJ7Yop8bEPMTXDAlqg
 4/aaftRsRxF0OlAD+eTS8ZTn/DQOK/NXj40OQQ86h/XtgOVqUcfQemcvv
 JTbk8o3p8zmrFvDBSqOpUmeypLUsKx9zzsWJM1G8O2H3cKAD0VXX4ua5u g==;
X-CSE-ConnectionGUID: QenK8IEKQxyrpvk5E0gXvQ==
X-CSE-MsgGUID: og1/9OMgTzK+McAuWkUKyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6012573"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6012573"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:33 -0800
X-CSE-ConnectionGUID: AeVy42uPRb2uKI3c7cfGFA==
X-CSE-MsgGUID: /kWCr0tyQzC7CU2+V0z6bA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16199464"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:33 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v4 6/7] drm/xe/uc: Support fetching different FW files
 per-subplatform
Date: Sat, 12 Dec 2026 00:12:23 +0000
Message-ID: <20261212001216.1421928-15-daniele.ceraolospurio@intel.com>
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

WCL is a PTL subplatform with a different GSC FW, so we need to be able
to differentiate between the 2 platforms at fetch time.
For now we only support a FW being used on either a specific subplatform
or all of them since that's the only use-case we have, but we can extend
this in the future if needed.
Only the GSC macros have been modified for now to accept a subplatform
parameter. Since the next patch will add a new GSC define that will
require to add an extra tab before the version, we add that tab here
since we're modifying those lines anyway.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
---
v2: use just "ANY" instead of "SUBPLATFORM_ANY" to keep the line lenght
down, rename macro parameter
---
 drivers/gpu/drm/xe/xe_uc_fw.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
index 9a2982c04e83..d5282e8db2d8 100644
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
-	fw_def(NOVALAKE_P,	GT_TYPE_MEDIA,	major_ver(xe,	nvl,	108, 1, 0))	\
-	fw_def(NOVALAKE_S,	GT_TYPE_MEDIA,	major_ver(xe,	nvl,	108, 1, 0))	\
-	fw_def(PANTHERLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	ptl,	105, 1, 0))	\
-	fw_def(LUNARLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	lnl,	104, 1, 0))	\
-	fw_def(METEORLAKE,	GT_TYPE_MEDIA,	major_ver(i915,	mtl,	102, 1, 0))
+	fw_def(NOVALAKE_P,	ANY,			major_ver(xe,	nvl,	108, 1, 0))	\
+	fw_def(NOVALAKE_S,	ANY,			major_ver(xe,	nvl,	108, 1, 0))	\
+	fw_def(PANTHERLAKE,	ANY,			major_ver(xe,	ptl,	105, 1, 0))	\
+	fw_def(LUNARLAKE,	ANY,			major_ver(xe,	lnl,	104, 1, 0))	\
+	fw_def(METEORLAKE,	ANY,			major_ver(i915,	mtl,	102, 1, 0))
 
 #define MAKE_FW_PATH(dir__, uc__, shortname__, version__)			\
 	__stringify(dir__) "/" __stringify(shortname__) "_" __stringify(uc__) version__ ".bin"
@@ -179,16 +181,25 @@ struct fw_blobs_by_type {
 	  a, b, c }
 
 /* All blobs need to be declared via MODULE_FIRMWARE() */
-#define XE_UC_MODULE_FIRMWARE(platform__, gt_type__, fw_filename)		\
+#define XE_UC_MODULE_FIRMWARE(platform__, gt_type_or_subplat__, fw_filename)	\
 	MODULE_FIRMWARE(fw_filename);
 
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
+		.subplatform = XE_SUBPLATFORM_ ## subplatform__,		\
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

