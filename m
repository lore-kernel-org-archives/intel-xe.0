Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2F1606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Bm2I0PbT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8899410E4C3;
	Wed,  9 Dec 2026 10:04:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC1EA10E4C3
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796810635; x=1828346635;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5hrUZlMfNTm+NasMTDUmU6l6uJo139PEgAFvTmAXs6E=;
 b=Bm2I0PbThsy6G5KZJ+XJr8KFBYb2RtGzTuPG34y01fReRTBum8oy0ldu
 PLgTX9FEZbTgai8AsIENliGvwKK8x1oRQIGs7WWGTZJoHQt7ToN4GFTX5
 s9nFcPOsjMIEmyj0hMkTTtEG3Q/x0bhubv3CCMDOdIboOd7pRhe8r/8Ra
 Kvj1njkb+MkdizBQHB8bvlUjxBalSWP6MlQbbHNVabe1ZpYNa4oxKfhsR
 IXL9sYLjfgFkGZpjvT12CiqSVrq2GMMcJQfd6yfNcx8kTRaJB7DAweJ/x
 Bk8vqX+R8VVyhLLionDuJN/CR52yLUd+ypu7RUlXBU1v886vIfZreya0e Q==;
X-CSE-ConnectionGUID: KDXVgV3MQY2UBJwgwqs+nA==
X-CSE-MsgGUID: /Z3pGuk4QoixYXoeS8JwLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5793278"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5793278"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:03:55 -0800
X-CSE-ConnectionGUID: 2IayoKfIRWGxR7K2Sa8kZA==
X-CSE-MsgGUID: KRUZJE24QwOtORDZz4OXmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15446355"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa001.jf.intel.com with ESMTP; 09 Dec 2026 02:03:52 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, himal.prasad.ghimiray@intel.com,
 tejas.upadhyay@intel.com, aravind.iddamsetty@linux.intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v5 2/2] drm/xe/ras: Skip reports for repeated DB-ECC errors
Date: Wed,  9 Dec 2026 15:33:02 +0530
Message-ID: <20261209100259.2440988-6-mallesh.koujalagi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209100259.2440988-4-mallesh.koujalagi@intel.com>
References: <20261209100259.2440988-4-mallesh.koujalagi@intel.com>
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

v5:
- Add is_page_hard_offlined() function and remove first patch. (Riana)
- Move xe_log_comp() CPER emit function in handle_page_offline().
---
 drivers/gpu/drm/xe/xe_ras.c | 33 ++++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 148353db5655..4c0ac21a114a 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -313,7 +313,8 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
 	return 0;
 }
 
-static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw)
+static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw,
+			       struct xe_ras_error_class *counter)
 {
 	struct xe_ras_state *state = &xe->ras.state;
 	enum xe_ras_page_action action;
@@ -325,6 +326,12 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 		return -EINVAL;
 	}
 
+	/* Suppress reports for already hard-offlined pages */
+	if (counter && !xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
+		xe_log_comp(xe, ras_sev_to_cper_sev(counter->common.severity), DEVICE_MEMORY,
+			    counter, sizeof(*counter),
+			    "Double-bit ECC error detected at sw address 0x%llx\n", page_address);
+
 	/* User policy set to disable page offlining */
 	if (!xe_ras_get_enable_vram_page_offline(xe)) {
 		action = XE_RAS_PAGE_ACTION_REMOVE;
@@ -447,7 +454,7 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 				((struct xe_ras_offline_list_response *)resp)->max_entries;
 
 		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
-			handle_page_offline(xe, common->page_addresses[i], notify_fw);
+			handle_page_offline(xe, common->page_addresses[i], notify_fw, NULL);
 			/* The pages are already offlined by firmware */
 			if (!notify_fw) {
 				index = common->page_addresses[i] >> XE_PTE_SHIFT;
@@ -565,6 +572,17 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
 	xe_drm_ras_event(xe, drm_component, drm_severity, value);
 }
 
+static bool is_page_hard_offlined(struct xe_device *xe, const struct xe_ras_error_array *arr)
+{
+	const struct xe_ras_memory_error *info = (const void *)arr->details;
+
+	return arr->counter.common.component == XE_RAS_COMP_DEVICE_MEMORY &&
+	       info->category == XE_RAS_MEMORY_DB_ECC &&
+	       IS_ALIGNED(info->sw_address, XE_PAGE_SIZE) &&
+	       xe_ras_get_enable_vram_page_offline(xe) &&
+	       xa_load(&xe->ras.state.offlined_pages, info->sw_address >> XE_PTE_SHIFT);
+}
+
 static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
 {
 	return uncorr_type == LOCAL_UNCORR_ERROR &&
@@ -690,11 +708,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			break;
 		}
 
-		ret = handle_page_offline(xe, info->sw_address, true);
-		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
-			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
-			    "Double-bit ECC error detected at sw address 0x%llx\n",
-			    info->sw_address);
+		ret = handle_page_offline(xe, info->sw_address, true, &arr->counter);
 		/*
 		 * Wedge the device with a bus reset for errors that require SBR to recover.
 		 * TODO: Trigger SBR using pci_reset_bus
@@ -908,11 +922,8 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 			if (!ras_counter_is_valid(xe, &arr->counter))
 				continue;
 
-			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
-				sev_to_str(severity));
-
 			/* Send event once per component */
-			if (!(sent & BIT(component))) {
+			if (!is_page_hard_offlined(xe, arr) && !(sent & BIT(component))) {
 				sent |= BIT(component);
 				ras_send_error_event(xe, severity, component);
 			}
-- 
2.48.1

