Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9C5606A337
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 08:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EO8ncj9x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C81F10EDB2;
	Mon, 30 Nov 2026 08:46:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A938110EDB2
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 08:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796028359; x=1827564359;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TbuyynIL7l63BpmM2R5nTdDU+jisEAZhjTAHjKeK+sw=;
 b=EO8ncj9xqQVW9njryg8FxsASDVjNBwEgxehkUqgu1QHSV7ToTSp6zjnT
 nwweGxIGteOxoFjdFDd2XruoPvnYhYo40EWHTEs8DshaHqagdwk3pQzTf
 VUGZiPbeB/YALh8skSvXPm/AdzZ7u+Pi6N9OmOB+MdOfhz9mbOE9/ef6V
 jrA5Yo9t8RrTnKAVV8GWyPseNZGQl+jmw3MVfrFnXyvFNs4as6Ddg7sMy
 eymvWmld6dkQx5rJs5B3BrQKQx6YTuB3QarVOpImVX4rZQgwn6Y+0lILL
 VEcqrb+/FTHrUEdtOM7hQZxgG8wT5RhxhgEerPPAhV46IYyZcB8/hnkCy Q==;
X-CSE-ConnectionGUID: 7WRnN4aNQVGhE8ahrpXopA==
X-CSE-MsgGUID: GX+ZZH36SPerUyMPqK3LxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4898712"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4898712"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 00:45:59 -0800
X-CSE-ConnectionGUID: 9v2sUuH+QuSHDfSXylvrJA==
X-CSE-MsgGUID: FncvIkZpSl+Sm15T/RbDjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13256350"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 00:45:57 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, raag.jadav@intel.com, anshuman.gupta@intel.com,
 mallesh.koujalagi@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v2] drm/xe/xe_ras: Downgrade software-caused core compute
 errors to info
Date: Mon, 30 Nov 2026 14:15:22 +0530
Message-Id: <20261130084522.2247884-1-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261123091356.1877750-1-ravi.kishore.koppuravuri@intel.com>
References: <20261123091356.1877750-1-ravi.kishore.koppuravuri@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unhandled application page faults are reported by the hardware as local
core compute uncorrectable errors. Users reading the resulting SIGID 203
log treat it as a hardware failure, although it is a software error.

For CORE_COMPUTE errors with cause address range error or page walker
error, which are usually caused by application programming, log them
with CPER_SEV_INFORMATIONAL

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
v2: Downgraded software-caused core compute errors to info severity
---
 drivers/gpu/drm/xe/xe_hw_error.c |  2 +-
 drivers/gpu/drm/xe/xe_ras.c      | 19 ++++++++++++++++---
 2 files changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hw_error.c b/drivers/gpu/drm/xe/xe_hw_error.c
index 86b29f282837..713a7c7435e3 100644
--- a/drivers/gpu/drm/xe/xe_hw_error.c
+++ b/drivers/gpu/drm/xe/xe_hw_error.c
@@ -460,7 +460,7 @@ static void hw_error_source_handler(struct xe_tile *tile, const enum hardware_er
 	 * system controller.
 	 */
 	if (xe->info.has_sysctrl) {
-		drm_err_ratelimited(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
+		drm_dbg(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
 		schedule_work(&tile->hw_error_work);
 		return;
 	}
diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index d14ee40d0440..ddcdc2394e03 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -41,6 +41,11 @@
  */
 #define  GLOBAL_UNCORR_ERROR		2
 
+/* Cause of core compute errors */
+#define CORE_COMPUTE_CAUSE_TYPE		GENMASK(11, 9)
+#define  CAUSE_ADDRESS_RANGE_ERROR	2
+#define  CAUSE_PAGE_WALKER_ERROR	3
+
 /* Severity of detected errors  */
 enum xe_ras_severity {
 	XE_RAS_SEV_NOT_SUPPORTED = 0,
@@ -560,12 +565,20 @@ static u8 handle_core_compute_errors(struct xe_device *xe, struct xe_ras_error_a
 {
 	struct xe_ras_compute_error *error_info = (void *)arr->details;
 	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
-	u8 uncorr_type;
+	u32 cause = arr->counter.product.cause.cause;
+	u8 uncorr_type, cause_type;
 
 	uncorr_type = FIELD_GET(CORE_COMPUTE_UNCORR_TYPE, error_info->log_header);
+	cause_type = FIELD_GET(CORE_COMPUTE_CAUSE_TYPE, cause);
 
-	xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
-		    "Uncorrectable error detected, type %u\n", uncorr_type);
+	if (cause_type == CAUSE_ADDRESS_RANGE_ERROR || cause_type == CAUSE_PAGE_WALKER_ERROR) {
+		xe_log_comp_info(xe, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
+				 "Uncorrectable error detected: considered a software error,"
+				 " usually caused by application programming\n");
+	} else {
+		xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
+			    "Uncorrectable error detected, type %u\n", uncorr_type);
+	}
 
 	/* Request a reset if error is global */
 	if (uncorr_type == GLOBAL_UNCORR_ERROR)
-- 
2.34.1

