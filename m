Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D818D606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 10:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=It5XnzyE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9BD8A10F78E;
	Tue,  1 Dec 2026 10:36:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A4F010E031
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 10:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796121388; x=1827657388;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ko2vLDknAfuMPZVOzGCFBEKj5SsYy+LCcem830q50vw=;
 b=It5XnzyEXK/VAnY4CcaHeEQCPmVBI8XyST6U5QOym32qyI74X5CznoUv
 8lnfsRkrDu85enPyqRhHVZv/69PNouaNCbtc64P9ord4lZ2ALzwTM7RLP
 RF4C95e7MxM2S8HtC4PWLhY2VE4R1A9/7aY7T2HY97BDHE99WvMM9RlLJ
 yg+4iq/yriACLV36bxWRWKrqdvzKogr4aXYfx9l9kkKwyOrjeZn+XInBK
 cG+4M2a+1DviwQoLLOsUjYE+LoK6gNRGb2rmTg2hEW0AtnDJjDKYVE+SB
 hb4N+dITszgBu+xgk0scUqJHCWphmq4rrfwOkd8YPtRvRvttPO7FJjJMF A==;
X-CSE-ConnectionGUID: X0fPPZsXQOWIJmVY8nP43g==
X-CSE-MsgGUID: pNFhCS3kSnaXML2xkkhMTw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4981229"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4981229"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 02:36:24 -0800
X-CSE-ConnectionGUID: U1wRoKxQToWkliI5nKdEbQ==
X-CSE-MsgGUID: 22pTlYiPQlWu+eaJnV0HZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="14839295"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa012.fm.intel.com with ESMTP; 01 Dec 2026 02:36:20 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v1] drm/xe/ras: Suppress recurrent DB-ECC reports for
 hard-offlined pages
Date: Tue,  1 Dec 2026 16:06:05 +0530
Message-ID: <20261201103604.2253707-2-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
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

From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>

Repeated DB-ECC errors can be reported again for addresses that were
already hard-offlined by firmware. These recurrent reports are not
actionable and cause duplicate dmesg noise and extra reporting/CPER
traffic.

Keep the firmware queue flow intact, but suppress recurrent reporting:
- continue handling repeated page faults and notify firmware so entries are
  removed from the offline queue
- suppress per-page action logs for recurrent hard-offlined pages
- suppress component-level "detected" logging/event signaling for recurrent
  hard-offlined DB-ECC records
- suppress DB-ECC xe_log_comp emission for those recurrent records

This preserves first/second occurrence behavior while avoiding repeated
logging and CPER emission for the same already hard-offlined page.

Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
---
 drivers/gpu/drm/xe/xe_ras.c | 76 ++++++++++++++++++++++++++++---------
 1 file changed, 58 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index f8113530068d..e25b4cdb8d9a 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -255,7 +255,8 @@ static inline const char *comp_to_str(u8 component)
 }
 
 static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
-				 enum xe_ras_page_action action)
+				 enum xe_ras_page_action action,
+				 bool log_action)
 {
 	struct xe_sysctrl_mailbox_command command = {0};
 	struct xe_ras_page_offline_request request = {0};
@@ -295,7 +296,8 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 	}
 
 	if (action == XE_RAS_PAGE_ACTION_OFFLINE) {
-		xe_info(xe, "[RAS]: Page address 0x%llx offlined\n", page_address);
+		if (log_action)
+			xe_info(xe, "[RAS]: Page address 0x%llx offlined\n", page_address);
 		ret = xa_err(xa_store(&state->offlined_pages,
 				      page_address >> XE_PTE_SHIFT,
 				      XE_RAS_PAGE_OFFLINED, GFP_KERNEL));
@@ -303,16 +305,28 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 			xe_err(xe, "[RAS]: Failed to store offlined page 0x%llx: %d\n",
 			       page_address, ret);
 	} else {
-		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
+		if (log_action)
+			xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n",
+				page_address);
 	}
 
 	return 0;
 }
 
-static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw)
+static bool page_is_hard_offlined(struct xe_device *xe, u64 page_address)
+{
+	if (!IS_ALIGNED(page_address, XE_PAGE_SIZE))
+		return false;
+
+	return !!xa_load(&xe->ras.state.offlined_pages, page_address >> XE_PTE_SHIFT);
+}
+
+static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw,
+			       bool suppress_recurrent_report)
 {
 	struct xe_ras_state *state = &xe->ras.state;
 	enum xe_ras_page_action action;
+	bool recurrent_hard_offlined = false;
 	u64 addr;
 	int ret;
 
@@ -349,12 +363,14 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 		xe_err(xe, "[RAS]: Page address 0x%llx belongs to critical BO\n", page_address);
 		return ret;
 	case -EEXIST:
-		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
-		       page_address);
-		if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
+		if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT)) {
+			recurrent_hard_offlined = true;
 			action = XE_RAS_PAGE_ACTION_REMOVE;
-		else
+		} else {
+			xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
+			       page_address);
 			action = XE_RAS_PAGE_ACTION_OFFLINE;
+		}
 		break;
 	case -ENOMEM:
 	default:
@@ -365,7 +381,10 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 
  notify:
 	if (notify_fw) {
-		ret = send_page_offline_cmd(xe, page_address, action);
+		bool log_action;
+
+		log_action = !(suppress_recurrent_report && recurrent_hard_offlined);
+		ret = send_page_offline_cmd(xe, page_address, action, log_action);
 		if (ret)
 			return ret;
 	}
@@ -438,7 +457,7 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 				((struct xe_ras_offline_list_response *)resp)->max_entries;
 
 		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
-			handle_page_offline(xe, common->page_addresses[i], notify_fw);
+			handle_page_offline(xe, common->page_addresses[i], notify_fw, false);
 			/* The pages are already offlined by firmware */
 			if (!notify_fw) {
 				index = common->page_addresses[i] >> XE_PTE_SHIFT;
@@ -632,6 +651,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 {
 	struct xe_ras_memory_error *info = (void *)arr->details;
 	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
+	bool recurrent_hard_offlined;
 	int ret;
 
 	/*
@@ -668,11 +688,13 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			break;
 		}
 
-		ret = handle_page_offline(xe, info->sw_address, true);
-		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
-			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
-			    "Double-bit ECC error detected at sw address 0x%llx\n",
-			    info->sw_address);
+		recurrent_hard_offlined = page_is_hard_offlined(xe, info->sw_address);
+		ret = handle_page_offline(xe, info->sw_address, true, true);
+		if (ret || !recurrent_hard_offlined)
+			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
+				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
+				    "Double-bit ECC error detected at sw address 0x%llx\n",
+				    info->sw_address);
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
@@ -691,6 +713,20 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 	return XE_RAS_RECOVERY_ACTION_RECOVERED;
 }
 
+static bool suppress_recurrent_db_ecc_report(struct xe_device *xe,
+					     struct xe_ras_error_array *arr)
+{
+	struct xe_ras_memory_error *info = (void *)arr->details;
+
+	if (arr->counter.common.component != XE_RAS_COMP_DEVICE_MEMORY)
+		return false;
+
+	if (info->category != XE_RAS_MEMORY_DB_ECC)
+		return false;
+
+	return page_is_hard_offlined(xe, info->sw_address);
+}
+
 void xe_ras_counter_threshold_crossed(struct xe_device *xe,
 				      struct xe_sysctrl_event_response *response)
 {
@@ -865,6 +901,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 		for (int i = 0; i < response.num_errors && i < XE_RAS_NUM_ERROR_ARR; i++) {
 			struct xe_ras_error_array *arr = &response.arr[i];
 			enum xe_ras_recovery_action action;
+			bool suppress_report;
 			u8 component, severity;
 
 			component = arr->counter.common.component;
@@ -873,11 +910,14 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 			if (!ras_counter_is_valid(xe, &arr->counter))
 				continue;
 
-			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
-				sev_to_str(severity));
+			suppress_report = suppress_recurrent_db_ecc_report(xe, arr);
+
+			if (!suppress_report)
+				xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
+					sev_to_str(severity));
 
 			/* Send event once per component */
-			if (!(sent & BIT(component))) {
+			if (!suppress_report && !(sent & BIT(component))) {
 				sent |= BIT(component);
 				ras_send_error_event(xe, severity, component);
 			}
-- 
2.48.1

