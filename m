Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3874D606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 05:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Er4pP+Nm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0A6510E825;
	Tue,  1 Dec 2026 05:40:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9B7710E825
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 05:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796103650; x=1827639650;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3oGWPnn4YvTrxZgj/hHmvD3jgKTKcvrh7d1BR7iJHMM=;
 b=Er4pP+NmiFStRowdyyHrKHX93CBKOU+4OfZv+yGjo7CNsVt1q0VR5dns
 fK1GEyMf31cZvGFAoWiZYXnZnGqbWxRpY2YqQC5C6e9yvbzVOr7qZDlPC
 YuScOob3OXfJ0kf4onoEj3mfRXEGuJONTrqRp1hBnGjpUIoA/ulqLDYXD
 t8sCyYvSukDicahzK53MGIxCtuNfgj9LvbqFetQJ75sJNaHlIQb0BvdU+
 h4cfbeSUpnOs14UFxKma0+jCmOLK39Eb5dnLT48+tr5O/2VlySjEocI1l
 Ae4mnfjW9xaoMxCisQWFtDor7WZFcCgqrE6hyR0XggFd/8xOaZCNbZz6Q w==;
X-CSE-ConnectionGUID: IlOroAv5ToGYMzLBmYDfgA==
X-CSE-MsgGUID: ab3egt02TA64S0v/W7+wlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4815063"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4815063"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 21:40:50 -0800
X-CSE-ConnectionGUID: rsdQ/vIVRfuLNPinEes36Q==
X-CSE-MsgGUID: u/NylzluQcmgKcFYOZKk4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13427266"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 21:40:48 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, raag.jadav@intel.com, anshuman.gupta@intel.com,
 mallesh.koujalagi@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v3] drm/xe/xe_ras: Downgrade software-caused core compute
 errors to info
Date: Tue,  1 Dec 2026 11:10:38 +0530
Message-Id: <20261201054038.2269189-1-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130084522.2247884-1-ravi.kishore.koppuravuri@intel.com>
References: <20261130084522.2247884-1-ravi.kishore.koppuravuri@intel.com>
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

For CORE_COMPUTE errors with fault code address range or page fault,
which are usually caused by software, log them with CPER_SEV_INFORMATIONAL.

Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
---
 drivers/gpu/drm/xe/xe_hw_error.c  |  2 +-
 drivers/gpu/drm/xe/xe_ras.c       | 13 ++++++++++---
 drivers/gpu/drm/xe/xe_ras_types.h |  4 ++++
 3 files changed, 15 insertions(+), 4 deletions(-)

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
index d14ee40d0440..2fc9ab2d308d 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -560,12 +560,19 @@ static u8 handle_core_compute_errors(struct xe_device *xe, struct xe_ras_error_a
 {
 	struct xe_ras_compute_error *error_info = (void *)arr->details;
 	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
-	u8 uncorr_type;
+	u8 uncorr_type, fault_code;
 
 	uncorr_type = FIELD_GET(CORE_COMPUTE_UNCORR_TYPE, error_info->log_header);
+	fault_code = FIELD_GET(XE_RAS_CORE_COMPUTE_FAULT_CODE, arr->counter.product.cause.cause);
 
-	xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
-		    "Uncorrectable error detected, type %u\n", uncorr_type);
+	if (fault_code == XE_RAS_CORE_COMPUTE_ADDRESS_RANGE ||
+	    fault_code == XE_RAS_CORE_COMPUTE_PAGE_FAULT)
+		xe_log_comp_info(xe, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
+				 "Uncorrectable software error detected, fault code %u\n",
+				 fault_code);
+	else
+		xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
+			    "Uncorrectable error detected, type %u\n", uncorr_type);
 
 	/* Request a reset if error is global */
 	if (uncorr_type == GLOBAL_UNCORR_ERROR)
diff --git a/drivers/gpu/drm/xe/xe_ras_types.h b/drivers/gpu/drm/xe/xe_ras_types.h
index 80f5d46d2dc2..a693b56334ea 100644
--- a/drivers/gpu/drm/xe/xe_ras_types.h
+++ b/drivers/gpu/drm/xe/xe_ras_types.h
@@ -20,6 +20,10 @@
 #define XE_RAS_MEMORY_DB_ECC			BIT(1)
 #define XE_RAS_MEMORY_POISON			BIT(2)
 #define XE_RAS_MEMORY_DATA_PARITY		BIT(5)
+/* Core compute fault codes */
+#define XE_RAS_CORE_COMPUTE_FAULT_CODE		GENMASK(11, 9)
+#define  XE_RAS_CORE_COMPUTE_ADDRESS_RANGE	2
+#define  XE_RAS_CORE_COMPUTE_PAGE_FAULT		3
 
 #define XE_RAS_INFO_QUEUE_MAX_CHUNK_SIZE	200
 #define XE_RAS_INFO_QUEUE_MAX_TOTAL_SIZE	5120
-- 
2.34.1

