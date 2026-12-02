Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9268606A325
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mS42vH6a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DF8810E549;
	Wed,  2 Dec 2026 09:29:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC06C10E549
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 09:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796203791; x=1827739791;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=K9sp6dp/aFbbKXtOlT429IDwLTAwnm/GBbb9kawCukU=;
 b=mS42vH6ajKdg0y9ysl7A3/Y7itZ0SA3dhXOJhhGCwu0ea7JOOtMoPqMp
 zCm5f2GPtYZwND6+TZgJVUyTOvwI0vy91XJ5tblvBu9871FErOLZqcCO7
 BKdKpXBKkudC/47y6yEV6aixg7PMJIYCMk0tCsH3DiIXGvtfHJRSiJtux
 WTXGhg/H+ZUlH8zTirPmXnlmqkhCSEmjD/4fmbXTw0zP/kPOTkMCRa3BC
 weAdm23IyLWD+glKyhiIgW0jEiFEvQgJmzgz11SMj74juE/9NJQOYG6PZ
 Xg38K37fbyQ4Pd2/N+Ft1gp6ew5RiUYkgZh7JBHTBRsg9NFRxchDEi2bX A==;
X-CSE-ConnectionGUID: BuXr750HRy2PwGoBJnCzHQ==
X-CSE-MsgGUID: OaHO3osjQFC5gAg72svtzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5223145"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5223145"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:29:21 -0800
X-CSE-ConnectionGUID: bawzqHsXQSWQgrr0Jmh3cQ==
X-CSE-MsgGUID: 8ASvnyVRTz+swK9MrWmOdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13339489"
Received: from rkoppura-z790i-aorus-ultra.iind.intel.com ([10.190.239.17])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:29:18 -0800
From: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, raag.jadav@intel.com, anshuman.gupta@intel.com,
 mallesh.koujalagi@intel.com,
 Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
Subject: [PATCH v4] drm/xe/xe_ras: Downgrade software-caused core compute
 errors to info
Date: Wed,  2 Dec 2026 14:59:04 +0530
Message-Id: <20261202092904.2423527-1-ravi.kishore.koppuravuri@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201054038.2269189-1-ravi.kishore.koppuravuri@intel.com>
References: <20261201054038.2269189-1-ravi.kishore.koppuravuri@intel.com>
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
v4:
  - Apply the downgrade only to local errors, using a new inline helper
    is_local_sw_error()
  - Use drm_dbg_ratelimited() instead of drm_dbg() for the non-fatal
    error notification in xe_hw_error.c
 
v3:
  - Move the fault code mask and values to xe_ras_types.h 
  - Drop the redundant words from the macro names 
  - Rename "page walker" to "page fault"
  - Other Cosmetic changes

v2:
  - Downgrade the cper severity to info for Uncorrectable local core
    compute errors for few explicit sw causes
  - Downgrade drm_err_ratelimited() to drm_dbg() for the non-fatal error
    notification in xe_hw_error.c
---
 drivers/gpu/drm/xe/xe_hw_error.c  |  2 +-
 drivers/gpu/drm/xe/xe_ras.c       | 20 +++++++++++++++++---
 drivers/gpu/drm/xe/xe_ras_types.h |  4 ++++
 3 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hw_error.c b/drivers/gpu/drm/xe/xe_hw_error.c
index 86b29f282837..de53fe831b61 100644
--- a/drivers/gpu/drm/xe/xe_hw_error.c
+++ b/drivers/gpu/drm/xe/xe_hw_error.c
@@ -460,7 +460,7 @@ static void hw_error_source_handler(struct xe_tile *tile, const enum hardware_er
 	 * system controller.
 	 */
 	if (xe->info.has_sysctrl) {
-		drm_err_ratelimited(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
+		drm_dbg_ratelimited(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
 		schedule_work(&tile->hw_error_work);
 		return;
 	}
diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index f8113530068d..1fd81e138072 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -39,6 +39,7 @@
  * 2 - Global Uncorrectable Error
  * 3 - Informational Error
  */
+#define  LOCAL_UNCORR_ERROR		1
 #define  GLOBAL_UNCORR_ERROR		2
 
 /* Severity of detected errors  */
@@ -556,16 +557,29 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
 	xe_drm_ras_event(xe, drm_component, drm_severity, value);
 }
 
+static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
+{
+	return uncorr_type == LOCAL_UNCORR_ERROR &&
+	       (fault_code == XE_RAS_CORE_COMPUTE_ADDRESS_RANGE ||
+		fault_code == XE_RAS_CORE_COMPUTE_PAGE_FAULT);
+}
+
 static u8 handle_core_compute_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
 {
 	struct xe_ras_compute_error *error_info = (void *)arr->details;
 	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
-	u8 uncorr_type;
+	u8 uncorr_type, fault_code;
 
 	uncorr_type = FIELD_GET(CORE_COMPUTE_UNCORR_TYPE, error_info->log_header);
+	fault_code = FIELD_GET(XE_RAS_CORE_COMPUTE_FAULT_CODE, arr->counter.product.cause.cause);
 
-	xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
-		    "Uncorrectable error detected, type %u\n", uncorr_type);
+	if (is_local_sw_error(uncorr_type, fault_code))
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

