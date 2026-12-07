Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E983606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 09:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V8y4WoNU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12E4A893ED;
	Mon,  7 Dec 2026 09:16:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11E2E10F0D6
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 09:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796635001; x=1828171001;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ejBNdn/XpHd0T9EqD3R+g6LC5qxG37qk9573wCvReRY=;
 b=V8y4WoNUVUyTDsnCX7hv2p+JVi18dPlUr5DogUSkE4cfM9Crt/Sbz3rx
 DyyGFnFK4TMNqutri3H+WfFoGzRSQlID1Bz/Opv+5XX0HXoO32YxlpV77
 PenWSa4zAyGOucvTJxtj3mWQTtBxREV6VsgW5z98Lz0M5QlG5TVHRBpxT
 2mO7hnuIDrLguL6V+X8fLByXjsb2GPzMW1VdBgu18eQeyDGV0Jns5w7fx
 6Xp3oEMT5xlhUUmSKI/iDdR6TdkTIQSkBo5ByR8gr+KWTeE2cXmUiKeSU
 4rcjZ3v3JIQnFQddtl3XwDdY1VufbE7CjRXFYu8AJP9lttQL9I1syc8K7 Q==;
X-CSE-ConnectionGUID: WdW177eGTB++edxZSU4/QQ==
X-CSE-MsgGUID: Qnv2fPLcRHaACsKjbeQ/OQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5522065"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5522065"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:16:41 -0800
X-CSE-ConnectionGUID: D8KoucspTvuF7lhT6TURCg==
X-CSE-MsgGUID: 251wezbMS+203LVyNzUI9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14911225"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 01:16:38 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v4 4/4] drm/xe/ras: Skip reports for repeated DB-ECC errors
Date: Mon,  7 Dec 2026 14:46:25 +0530
Message-ID: <20261207091620.2425242-10-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
References: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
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

Repeated DB-ECC errors can be reported for pages that have already been
hard-offlined. These reports are not actionable but still generate
logs, CPER records, and DRM-RAS events.

Suppress reporting when the repeated error is handled successfully.
Continue to report failures so they remain visible.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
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
- Handle DRM-RAS event properly. (Sashiko)

v4:
- Use is_page_hard_offline() in xe_ras_process_errors(). (Riana)
---
 drivers/gpu/drm/xe/xe_ras.c | 44 +++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index fb78bc1f7743..fcb7f001641c 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -318,7 +318,8 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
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
@@ -569,6 +576,16 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
 	xe_drm_ras_event(xe, drm_component, drm_severity, value);
 }
 
+static bool is_page_hard_offline(struct xe_device *xe, const struct xe_ras_error_array *arr)
+{
+	const struct xe_ras_memory_error *info = (const void *)arr->details;
+
+	return arr->counter.common.component == XE_RAS_COMP_DEVICE_MEMORY &&
+	       info->category == XE_RAS_MEMORY_DB_ECC &&
+	       IS_ALIGNED(info->sw_address, XE_PAGE_SIZE) &&
+	       page_is_hard_offlined(xe, info->sw_address);
+}
+
 static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
 {
 	return uncorr_type == LOCAL_UNCORR_ERROR &&
@@ -658,6 +675,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 {
 	struct xe_ras_memory_error *info = (void *)arr->details;
 	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
+	bool quiet = false;
 	int ret;
 
 	/*
@@ -694,11 +712,12 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			break;
 		}
 
-		ret = handle_page_offline(xe, info->sw_address, true);
-		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
-			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
-			    "Double-bit ECC error detected at sw address 0x%llx\n",
-			    info->sw_address);
+		ret = handle_page_offline(xe, info->sw_address, true, &quiet);
+		if (!quiet)
+			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
+				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
+				    "Double-bit ECC error detected at sw address 0x%llx\n",
+				    info->sw_address);
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
@@ -912,11 +931,8 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 			if (!ras_counter_is_valid(xe, &arr->counter))
 				continue;
 
-			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
-				sev_to_str(severity));
-
 			/* Send event once per component */
-			if (!(sent & BIT(component))) {
+			if (!(sent & BIT(component)) && !is_page_hard_offline(xe, arr)) {
 				sent |= BIT(component);
 				ras_send_error_event(xe, severity, component);
 			}
-- 
2.48.1

