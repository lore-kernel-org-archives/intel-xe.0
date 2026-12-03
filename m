Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E9F606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 10:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZsPnDUbw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA37311275F;
	Thu,  3 Dec 2026 10:44:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B597112799
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 10:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796294638; x=1827830638;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=lFC23v4qeE9bMP11D39wJ7yeYkZVHwC02lrHXzUm9Ts=;
 b=ZsPnDUbw2Ae/NQZG/vRY4Zkn6dHvI/znY7rN3HnSUMaF4CgSQaptj9y0
 Oyak5TIB8KsnaEAJXZGQauGEPsFK89lYzYveDmheKokOx6AhqqXa7S3Mi
 OTwQb2eS5M6zjrMm7yy8JxWk0f3q8xk4oQBM9uck3xQt31l55ziKWnV5F
 CUN4oq3cFnFWwT7XjWX9uRRtT97TLLeMs0hViTJvKdpR/b9UKd6dLn7hN
 Q4eP8fOwDfTwoOdZvjGhYO/PpBonZ7fvOmoDgMqtH0NP2o5Ndjr/F9JBy
 4+qCZcU4CduCGdBlqExPKybGQiemh4h7lxmqkXUGyVqRTDJPZc/A4GU4Z A==;
X-CSE-ConnectionGUID: DDrnz9fkSWGciNGKYsPjiw==
X-CSE-MsgGUID: p6xNBHzLSAa9f8iHhYwBDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="1816"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="1816"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:36:50 -0800
X-CSE-ConnectionGUID: b8UgjdwFQJO8fKI3vDkW4A==
X-CSE-MsgGUID: MHth6zJsR2CWqmjv0FXMew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13853458"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa005.fm.intel.com with ESMTP; 03 Dec 2026 02:36:47 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v2 3/3] drm/xe/ras: Suppress reports for repeated DB-ECC errors
Date: Thu,  3 Dec 2026 16:06:36 +0530
Message-ID: <20261203103632.2379654-8-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203103632.2379654-5-mallesh.koujalagi@intel.com>
References: <20261203103632.2379654-5-mallesh.koujalagi@intel.com>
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

Repeated DB-ECC errors can be reported for pages that have already been
hard-offlined. Such errors are not actionable, but they still generate
log messages, error events, and CPER records.

Skip reporting when a repeated error on a hard-offlined page is handled
successfully. Continue reporting when page offlining is disabled or
error handling fails.

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Suggested-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
v2:
- Remove info log from xe_ras_process_errors(). (Riana)
---
 drivers/gpu/drm/xe/xe_ras.c | 39 +++++++++++++++++++++++--------------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index df1e3901b4e0..645ff6363444 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -654,12 +654,16 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
 	return XE_RAS_RECOVERY_ACTION_RESET;
 }
 
-static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
+static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr,
+				      bool *quiet)
 {
 	struct xe_ras_memory_error *info = (void *)arr->details;
 	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
+	bool recurrent;
 	int ret;
 
+	*quiet = false;
+
 	/*
 	 * For memory errors, the recovery action depends on the error category
 	 *
@@ -694,11 +698,18 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			break;
 		}
 
+		/* Check if the page was already hard-offlined */
+		recurrent = xe_ras_get_enable_vram_page_offline(xe) &&
+			    page_is_hard_offlined(xe, info->sw_address);
 		ret = handle_page_offline(xe, info->sw_address, true);
-		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
-			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
-			    "Double-bit ECC error detected at sw address 0x%llx\n",
-			    info->sw_address);
+
+		/* Suppress reporting for repeated errors on hard-offlined pages */
+		*quiet = recurrent && !ret;
+		if (!*quiet)
+			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
+				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
+				    "Double-bit ECC error detected at sw address 0x%llx\n",
+				    info->sw_address);
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
@@ -892,6 +903,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 			struct xe_ras_error_array *arr = &response.arr[i];
 			enum xe_ras_recovery_action action;
 			u8 component, severity;
+			bool quiet = false;
 
 			component = arr->counter.common.component;
 			severity = arr->counter.common.severity;
@@ -899,15 +911,6 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 			if (!ras_counter_is_valid(xe, &arr->counter))
 				continue;
 
-			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
-				sev_to_str(severity));
-
-			/* Send event once per component */
-			if (!(sent & BIT(component))) {
-				sent |= BIT(component);
-				ras_send_error_event(xe, severity, component);
-			}
-
 			switch (component) {
 			case XE_RAS_COMP_CORE_COMPUTE:
 				action = handle_core_compute_errors(xe, arr);
@@ -916,7 +919,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 				action = handle_soc_internal_errors(xe, arr);
 				break;
 			case XE_RAS_COMP_DEVICE_MEMORY:
-				action = handle_device_memory_errors(xe, arr);
+				action = handle_device_memory_errors(xe, arr, &quiet);
 				break;
 			case XE_RAS_COMP_FABRIC:
 				xe_log_comp(xe, ras_sev_to_cper_sev(severity), FABRIC,
@@ -929,6 +932,12 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 				break;
 			}
 
+			/* Send event once per component, except for quiet repeats */
+			if (!quiet && !(sent & BIT(component))) {
+				sent |= BIT(component);
+				ras_send_error_event(xe, severity, component);
+			}
+
 			/* Process and log all errors and then trigger highest recovery action */
 			if (action > final_action)
 				final_action = action;
-- 
2.48.1

