Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFB6606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 23:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hStmx2yX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 014D410EB20;
	Wed, 23 Dec 2026 23:04:48 +0000 (UTC)
Received: from mgamail.intel.com (unknown [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47B0710E984
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 23:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798067076; x=1829603076;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=HAQLjBIP7TQECnr8q6jG/CUrWzuNa7Dh/9pwb9SDNQU=;
 b=hStmx2yXbJk65G8ll2modmnxiT97osd3jNoExYn90vENpxD+SZhvxd3C
 AIRXh/P1Z9tgOpDEWJek+HRtbFhogbSZqYSfNR36OgWl5ZM+ZELP6E1OZ
 vuzXGa6bdd7txPJB08taJHkPGX0M8W0NLPtB+np+hExecqh6UgaK6fmHp
 ehjAY67QlryiUYayf3JxyQfIGQBn7+9CS5zYFlspQbdr0Jbd4+SkJnPjE
 6M13OWy+ch8ziaYRr7CVU6FnJ+MkTScCaIwQ0rfU7dXlnRKc8gA1ESswe
 3dIFUeyPXnyHEXGaMCoZzFH1yo7UY7mFSF9zdFOqZUlHUg6jdOIqB6mXe Q==;
X-CSE-ConnectionGUID: 3eUsGpMcRnibwaCYkAIjcA==
X-CSE-MsgGUID: qwUTxkkrRy+Q+lmTIWx2Og==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7181853"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7181853"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:06 -0800
X-CSE-ConnectionGUID: 9nYVOYF3T9ye/A7URBiaKw==
X-CSE-MsgGUID: tj8F2v+TT2+ikht3relq4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="21057959"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 15:04:05 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v5 5/7] drm/xe/uc: Drop gsc uc name from definition table
Date: Wed, 23 Dec 2026 23:03:50 +0000
Message-ID: <20261223230344.241619-14-daniele.ceraolospurio@intel.com>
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
index 08b033145ad5..fb697f0b6260 100644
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

