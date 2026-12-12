Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775CA606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lP+pAna7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40AC210EAF0;
	Sat, 12 Dec 2026 00:12:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B734110E438
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797034356; x=1828570356;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Ch6Rg3JlyGcOZLxBcBGwfQ0S4ZFfKggFbro43djLKV0=;
 b=lP+pAna7JO3MCPIFSbI5t5PHKr3pCTe/dAA/6VhH4TecuT0MHzjb4p5U
 vCmQfDcTcWjYj38YdeTSBJAyoiprCMlJdoWRcycoJSrgZNBhP0JJN+w5V
 DyFlkKr46UNX6KyOYjpuYEGvF1wlOJ5SK4W34CrZO/wAjxM/v/cdU8AeU
 WfFKv1VtEPNLRiQi+QaCJ7NRB0+aOihcNTPwQODePAQMj2sM6harlppQ1
 sXyjsvRSsyN1M+EOw7zJIGNedEXTyl9RtrWRuplX+uYs+ltOUos0D+QLu
 M1ih+WxzLupK6DCU73S91sEJUumNYut0Zt5U6jHh/Wm/ziQXQxGCBKyix g==;
X-CSE-ConnectionGUID: IfyVkydMSxKBs73LqYgtEg==
X-CSE-MsgGUID: gTmz+I8JS8akBhvmK8MRQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6012572"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6012572"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:32 -0800
X-CSE-ConnectionGUID: 3kO7z+gRS5qvnEbZdeC3tw==
X-CSE-MsgGUID: m3XWnYvrRsqAsWkL/0N4nQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16199456"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:32 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v4 5/7] drm/xe/uc: Drop gsc uc name from definition table
Date: Sat, 12 Dec 2026 00:12:22 +0000
Message-ID: <20261212001216.1421928-14-daniele.ceraolospurio@intel.com>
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

The GSC uses custom macros to generate the FW name and path, so we can
just embed the "gsc" name in there instead of passing it as a parameter.
The aim is to shorten the line a little bit, so it stays below 100
character when a follow up patch increases its length.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
---
 drivers/gpu/drm/xe/xe_uc_fw.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
index aae413b04a96..9a2982c04e83 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw.c
+++ b/drivers/gpu/drm/xe/xe_uc_fw.c
@@ -147,11 +147,11 @@ struct fw_blobs_by_type {
 
 /* for the GSC FW we match the compatibility version and not the release one */
 #define XE_GSC_FIRMWARE_DEFS(fw_def, major_ver)		\
-	fw_def(NOVALAKE_P,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
-	fw_def(NOVALAKE_S,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	nvl,	108, 1, 0))	\
-	fw_def(PANTHERLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	ptl,	105, 1, 0))	\
-	fw_def(LUNARLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	gsc,	lnl,	104, 1, 0))	\
-	fw_def(METEORLAKE,	GT_TYPE_MEDIA,	major_ver(i915,	gsc,	mtl,	102, 1, 0))
+	fw_def(NOVALAKE_P,	GT_TYPE_MEDIA,	major_ver(xe,	nvl,	108, 1, 0))	\
+	fw_def(NOVALAKE_S,	GT_TYPE_MEDIA,	major_ver(xe,	nvl,	108, 1, 0))	\
+	fw_def(PANTHERLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	ptl,	105, 1, 0))	\
+	fw_def(LUNARLAKE,	GT_TYPE_MEDIA,	major_ver(xe,	lnl,	104, 1, 0))	\
+	fw_def(METEORLAKE,	GT_TYPE_MEDIA,	major_ver(i915,	mtl,	102, 1, 0))
 
 #define MAKE_FW_PATH(dir__, uc__, shortname__, version__)			\
 	__stringify(dir__) "/" __stringify(shortname__) "_" __stringify(uc__) version__ ".bin"
@@ -162,8 +162,8 @@ struct fw_blobs_by_type {
 	MAKE_FW_PATH(dir_, uc_, shortname_, "_" __stringify(a))
 #define fw_filename_no_ver(dir_, uc_, shortname_)				\
 	MAKE_FW_PATH(dir_, uc_, shortname_, "")
-#define fw_filename_gsc(dir_, uc_, shortname_, a, b, c)				\
-	MAKE_FW_PATH(dir_, uc_, shortname_, "_" __stringify(b))
+#define fw_filename_gsc(dir_, shortname_, a, b, c)				\
+	MAKE_FW_PATH(dir_, gsc, shortname_, "_" __stringify(b))
 
 #define uc_fw_entry_mmp_ver(dir_, uc_, shortname_, a, b, c)			\
 	{ fw_filename_mmp_ver(dir_, uc_, shortname_, a, b, c),			\
@@ -174,8 +174,8 @@ struct fw_blobs_by_type {
 #define uc_fw_entry_no_ver(dir_, uc_, shortname_)				\
 	{ fw_filename_no_ver(dir_, uc_, shortname_),				\
 	  0, 0 }
-#define uc_fw_entry_gsc(dir_, uc_, shortname_, a, b, c)				\
-	{ fw_filename_gsc(dir_, uc_, shortname_, a, b, c),			\
+#define uc_fw_entry_gsc(dir_, shortname_, a, b, c)				\
+	{ fw_filename_gsc(dir_, shortname_, a, b, c),				\
 	  a, b, c }
 
 /* All blobs need to be declared via MODULE_FIRMWARE() */
-- 
2.53.0

