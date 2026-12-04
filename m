Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8693C606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g+2/NkLe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EA0C10E87C;
	Fri,  4 Dec 2026 14:12:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8A4E112FA9
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796393564; x=1827929564;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8lGpzy1EtFVK5kE4s60PVrE0x2KTsokXM4QuZf3tq/Y=;
 b=g+2/NkLeKEzxP8urW2MoYpmCmUI8gr1zqkwekRuaROwwX6VMVFICKhAm
 O0yq9rBlRFgVmviGuqYRLGUm1YxaGhFL1+/pQx7aO/TMbbHC9FvU0oN59
 hwbViiwIdbqeBh19MgnK4qE/Sjeo6YvyCkg8ZFsniUgf+9ewn2Wr+4gJz
 eh7iVgwyw9rCd9nRXnYttrWhUWrhaH9iMdyQPOby3/0fQ7ou++gEAwJCM
 MGYGkPmEXchfDjQlFYAnax6s/TB0e8WyX6QIhbf3lcEy8G+Ao8q31Jm6/
 m2IHMN7zJPhV7s44L58eN40+faoswxhiJYjIbcSxY+zuLKR07lorinNaF g==;
X-CSE-ConnectionGUID: 7YyBMUthS5q1nMUzHGo6HA==
X-CSE-MsgGUID: 8EuajZC+TNmY5hswFQ+QyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5381251"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5381251"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:08:06 -0800
X-CSE-ConnectionGUID: Y/rVvhc6RL+E7ivBwWWR3Q==
X-CSE-MsgGUID: KJkdTsAjTV+X5F8OcUZnww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14478473"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa009.jf.intel.com with ESMTP; 04 Dec 2026 06:08:03 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v3 3/3] drm/xe/ras: Suppress reports for repeated DB-ECC errors
Date: Fri,  4 Dec 2026 19:37:52 +0530
Message-ID: <20261204140748.2397546-8-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204140748.2397546-5-mallesh.koujalagi@intel.com>
References: <20261204140748.2397546-5-mallesh.koujalagi@intel.com>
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

Repeated DB-ECC errors can be reported for pages that have already been
hard-offlined. Such errors are not actionable, but they still generate
log messages, error events, and CPER records.

Skip reporting when a repeated error on a hard-offlined page is handled
successfully. Continue reporting error handling fails.

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Suggested-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
v2:
- Let the memory handler decide whether to skip the reports and send the
  event after the handler. (Rodrigo)
- Remove info log from xe_ras_process_errors(). (Riana)

v3:
- Set quiet flag in handle_page_offline(). (Riana)
- Change xe_info to xe_dbg.
- Handle DRM-RAS event properly. (Sashiko)
---
 drivers/gpu/drm/xe/xe_ras.c | 70 ++++++++++++++++++++++++-------------
 1 file changed, 45 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index df1e3901b4e0..b91ea158879a 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -301,7 +301,7 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 	}
 
 	if (action == XE_RAS_PAGE_ACTION_OFFLINE) {
-		xe_info(xe, "[RAS]: Page address 0x%llx offlined\n", page_address);
+		xe_dbg(xe, "[RAS]: Page address 0x%llx offlined\n", page_address);
 		ret = xa_err(xa_store(&state->offlined_pages,
 				      page_address >> XE_PTE_SHIFT,
 				      XE_RAS_PAGE_OFFLINED, GFP_KERNEL));
@@ -312,13 +312,14 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 		xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, removed from queue\n",
 		       page_address);
 	} else {
-		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
+		xe_dbg(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
 	}
 
 	return 0;
 }
 
-static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw)
+static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw,
+			       bool *quiet)
 {
 	enum xe_ras_page_action action;
 	u64 addr;
@@ -364,10 +365,12 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 	case -EEXIST:
 		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
 		       page_address);
-		if (page_is_hard_offlined(xe, page_address))
+		if (page_is_hard_offlined(xe, page_address)) {
 			action = XE_RAS_PAGE_ACTION_REMOVE;
-		else
+			*quiet = true;
+		} else {
 			action = XE_RAS_PAGE_ACTION_OFFLINE;
+		}
 		break;
 	case -ENOMEM:
 	default:
@@ -379,8 +382,10 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
  notify:
 	if (notify_fw) {
 		ret = send_page_offline_cmd(xe, page_address, action);
-		if (ret)
+		if (ret) {
+			*quiet = false;
 			return ret;
+		}
 	}
 
 	return 0;
@@ -451,7 +456,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 				((struct xe_ras_offline_list_response *)resp)->max_entries;
 
 		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
-			handle_page_offline(xe, common->page_addresses[i], notify_fw);
+			bool quiet = false;
+
+			handle_page_offline(xe, common->page_addresses[i], notify_fw, &quiet);
 			/* The pages are already offlined by firmware */
 			if (!notify_fw) {
 				index = common->page_addresses[i] >> XE_PTE_SHIFT;
@@ -569,6 +576,18 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
 	xe_drm_ras_event(xe, drm_component, drm_severity, value);
 }
 
+static void ras_send_error_event_once(struct xe_device *xe, struct xe_ras_error_class *counter,
+				      u8 *sent)
+{
+	u8 component = counter->common.component;
+
+	if (*sent & BIT(component))
+		return;
+
+	*sent |= BIT(component);
+	ras_send_error_event(xe, counter->common.severity, component);
+}
+
 static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
 {
 	return uncorr_type == LOCAL_UNCORR_ERROR &&
@@ -609,7 +628,8 @@ static void punit_error_handler(struct xe_device *xe)
 	xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_COLD_RESET);
 }
 
-static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
+static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_array *arr,
+				     u8 *sent)
 {
 	struct xe_ras_soc_error *info = (void *)arr->details;
 	struct xe_ras_soc_error_source *source = &info->source;
@@ -631,6 +651,7 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
 		if (csc_error->hec_fw_error) {
 			xe_log_comp_fatal(xe, SOC_INTERNAL, &arr->counter, sizeof(arr->counter),
 					  "CSC error detected: 0x%08x\n", csc_error->hec_fw_error);
+			ras_send_error_event_once(xe, &arr->counter, sent);
 			xe_survivability_mode_runtime_enable(xe);
 			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
 		}
@@ -641,6 +662,7 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
 			xe_log_comp_fatal(xe, SOC_INTERNAL, &arr->counter, sizeof(arr->counter),
 					  "PUNIT error detected: 0x%08x\n",
 					  ieh_error->global_error_status);
+			ras_send_error_event_once(xe, &arr->counter, sent);
 			punit_error_handler(xe);
 			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
 		}
@@ -654,7 +676,8 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
 	return XE_RAS_RECOVERY_ACTION_RESET;
 }
 
-static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
+static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr,
+				      bool *quiet, u8 *sent)
 {
 	struct xe_ras_memory_error *info = (void *)arr->details;
 	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
@@ -694,16 +717,18 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			break;
 		}
 
-		ret = handle_page_offline(xe, info->sw_address, true);
-		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
-			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
-			    "Double-bit ECC error detected at sw address 0x%llx\n",
-			    info->sw_address);
+		ret = handle_page_offline(xe, info->sw_address, true, quiet);
+		if (!*quiet)
+			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
+				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
+				    "Double-bit ECC error detected at sw address 0x%llx\n",
+				    info->sw_address);
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
 		 */
 		if (ret) {
+			ras_send_error_event_once(xe, &arr->counter, sent);
 			xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET);
 			return XE_RAS_RECOVERY_ACTION_RESET;
 		}
@@ -892,6 +917,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 			struct xe_ras_error_array *arr = &response.arr[i];
 			enum xe_ras_recovery_action action;
 			u8 component, severity;
+			bool quiet = false;
 
 			component = arr->counter.common.component;
 			severity = arr->counter.common.severity;
@@ -899,24 +925,15 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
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
 				break;
 			case XE_RAS_COMP_SOC_INTERNAL:
-				action = handle_soc_internal_errors(xe, arr);
+				action = handle_soc_internal_errors(xe, arr, &sent);
 				break;
 			case XE_RAS_COMP_DEVICE_MEMORY:
-				action = handle_device_memory_errors(xe, arr);
+				action = handle_device_memory_errors(xe, arr, &quiet, &sent);
 				break;
 			case XE_RAS_COMP_FABRIC:
 				xe_log_comp(xe, ras_sev_to_cper_sev(severity), FABRIC,
@@ -929,6 +946,9 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 				break;
 			}
 
+			if (!quiet)
+				ras_send_error_event_once(xe, &arr->counter, &sent);
+
 			/* Process and log all errors and then trigger highest recovery action */
 			if (action > final_action)
 				final_action = action;
-- 
2.48.1

