Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011EA606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 09:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MUXFrHCe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC60310E971;
	Tue,  1 Dec 2026 09:46:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2C9210E971
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 09:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796118369; x=1827654369;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=oojeWyHFbbMe3idNCN879k6XoHMVw34g580UKE1eDTE=;
 b=MUXFrHCeCwdPZtUDx4Gg2fu0HtwDmeMwp26MMO1bg6k9UXAxjQ8MvWfE
 pXXtGDV/n0XJpLc+B1Jzfsn7ea5ERsppxyXslWUm6M8+tSu4OTdJ9mwIz
 CuCwJ7ajaC4Q4btzuiGOhxD41b6SlyDiDAx5G/oRgIDVwL/p/bRi6Oakh
 Ay7AY8Bduv/pbMdlFIM0kj/8W/WdBcZsyc2dvh+1bRcK/2u4NxzN2g8L9
 8f6IEcL3oyIvlZYffUseOR8NYcV1d4dg0nTFh2A3Vp6f7ZqCQLRMg/43V
 NNaIMDe6GjJaT/z3h9LRisSatbtDP71aNc6ZZL7WsufnqxSW1De38XW4c A==;
X-CSE-ConnectionGUID: DIiKaJ8bStedeOrfufOBlw==
X-CSE-MsgGUID: kylxir1kSKuP72LbIVSBbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4872295"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4872295"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:46:09 -0800
X-CSE-ConnectionGUID: KNooTBjPRiy+Tn/87/nx0Q==
X-CSE-MsgGUID: fD6NHHr6RCazycRM2umJFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13487313"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 01:46:07 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, ravi.kishore.koppuravuri@intel.com,
 mallesh.koujalagi@intel.com, soham.purkait@intel.com,
 tejas.upadhyay@intel.com
Subject: [PATCH v5 2/4] drm/xe/ras: Wedge for Critical BO page offline failures
Date: Tue,  1 Dec 2026 15:15:52 +0530
Message-ID: <20261201094549.3158286-8-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261201094549.3158286-6-riana.tauro@intel.com>
References: <20261201094549.3158286-6-riana.tauro@intel.com>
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

handle_page_offline() can fail with -EIO, when the faulty address belongs
to critical BOs or with -ENOMEM, when no BO can be allocated to
soft-offline the page.

Move the wedge into handle_page_offline() so every caller gets the same
recovery: declare the device wedged with DRM_WEDGE_RECOVERY_BUS_RESET
for critical bos and memory unavailability.

Fixes: b6bd6c613fd5 ("drm/xe: Add support for wa_14028434957")
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
---
v2: fail probe if wedged due to critical bo failure
---
 drivers/gpu/drm/xe/xe_ras.c | 70 ++++++++++++++++++++++---------------
 1 file changed, 42 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index b75294401af8..d77bf2f38e06 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -347,7 +347,7 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 		break;
 	case -EIO:
 		xe_err(xe, "[RAS]: Page address 0x%llx belongs to critical BO\n", page_address);
-		return ret;
+		break;
 	case -EEXIST:
 		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
 		       page_address);
@@ -355,15 +355,24 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 			action = XE_RAS_PAGE_ACTION_REMOVE;
 		else
 			action = XE_RAS_PAGE_ACTION_OFFLINE;
-		break;
+		goto notify;
 	case -ENOMEM:
+		break;
 	default:
 		xe_err(xe, "[RAS]: Failed to offline page address 0x%llx: %d\n", page_address, ret);
-		/* Only allocation failure is propagated, other errors are not actionable */
-		return ret == -ENOMEM ? ret : 0;
+		return 0;
+	}
+
+	/*
+	 * Wedge the device with a bus reset for critical BOs and memory unavailability.
+	 * TODO: Trigger SBR using pci_reset_bus
+	 */
+	if (ret) {
+		xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET);
+		return -ENOTRECOVERABLE;
 	}
 
- notify:
+notify:
 	if (notify_fw) {
 		ret = send_page_offline_cmd(xe, page_address, action);
 		if (ret)
@@ -395,9 +404,9 @@ static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class
  * Fetch and process offline list and queue from firmware via mailbox. @notify_fw controls
  * whether firmware is notified of the offline/remove action.
  */
-static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size_t req_size,
-				  void *resp, size_t resp_size,
-				  struct xe_ras_offline_common *common, bool notify_fw)
+static int process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size_t req_size,
+				 void *resp, size_t resp_size,
+				 struct xe_ras_offline_common *common, bool notify_fw)
 {
 	struct xe_sysctrl_mailbox_command command = {0};
 	struct xe_ras_offline_list_request *list_req;
@@ -422,14 +431,14 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 		if (ret) {
 			xe_err(xe, "sysctrl: failed to get page offline data %d, cmd=%#x\n", ret,
 			       cmd);
-			return;
+			return ret;
 		}
 
 		if (rlen != resp_size) {
 			xe_err(xe,
 			       "sysctrl: unexpected page offline response length %zu (expected %zu), cmd=%#x\n",
 			       rlen, resp_size, cmd);
-			return;
+			return -EIO;
 		}
 
 		/* Populate the maximum number of pages from offline list */
@@ -438,9 +447,12 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 				((struct xe_ras_offline_list_response *)resp)->max_entries;
 
 		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
-			handle_page_offline(xe, common->page_addresses[i], notify_fw);
+			ret = handle_page_offline(xe, common->page_addresses[i], notify_fw);
+			if (ret == -ENOTRECOVERABLE)
+				return ret;
+
 			/* The pages are already offlined by firmware */
-			if (!notify_fw) {
+			if (!ret && !notify_fw) {
 				index = common->page_addresses[i] >> XE_PTE_SHIFT;
 				ret = xa_err(xa_store(&state->offlined_pages, index,
 						      XE_RAS_PAGE_OFFLINED, GFP_KERNEL));
@@ -460,34 +472,37 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 		if (count > total_pages) {
 			xe_err(xe, "sysctrl: pages returned %u exceed total pages %u, cmd=%#x\n",
 			       count, total_pages, cmd);
-			return;
+			return -EINVAL;
 		}
 	} while (common->additional_data);
+
+	return 0;
 }
 
 /*
  * Retrieve firmware queued pages from warm-retained SRAM during probe. Handle and soft-offline
  * each page as required.
  */
-static void get_offline_queue(struct xe_device *xe)
+static int get_offline_queue(struct xe_device *xe)
 {
 	struct xe_ras_offline_common response = {0};
 
-	process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_QUEUE, NULL, 0, &response,
-			      sizeof(response), &response, true);
+	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_QUEUE, NULL, 0, &response,
+				     sizeof(response), &response, true);
 }
 
 /*
  * Retrieve permanently offlined pages from firmware's non-volatile storage during probe,
  * allowing the driver to soft-offline them before kernel allocations begin.
  */
-static void get_offline_list(struct xe_device *xe)
+static int get_offline_list(struct xe_device *xe)
 {
 	struct xe_ras_offline_list_response response = {0};
 	struct xe_ras_offline_list_request request = {0};
 
-	process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &request, sizeof(request),
-			      &response, sizeof(response), &response.common, false);
+	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &request,
+				     sizeof(request), &response, sizeof(response),
+				     &response.common, false);
 }
 
 static void ras_usp_aer_init(struct xe_device *xe)
@@ -673,14 +688,8 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
 			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
 			    "Double-bit ECC error detected at sw address 0x%llx\n",
 			    info->sw_address);
-		/*
-		 * Wedge the device with a bus reset for errors that require SBR to recover.
-		 * TODO: Trigger SBR using pci_reset_bus
-		 */
-		if (ret) {
-			xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET);
+		if (ret)
 			return XE_RAS_RECOVERY_ACTION_RESET;
-		}
 		break;
 	default:
 		xe_log_comp(xe, cper_sev, DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
@@ -1516,8 +1525,13 @@ int xe_ras_init(struct xe_device *xe)
 		return ret;
 
 	/* Fetch the offline list before queue to avoid duplication */
-	get_offline_list(xe);
-	get_offline_queue(xe);
+	ret = get_offline_list(xe);
+	if (ret == -ENOTRECOVERABLE)
+		return ret;
+
+	ret = get_offline_queue(xe);
+	if (ret == -ENOTRECOVERABLE)
+		return ret;
 
 	/*
 	 * During probe, process and log any errors detected by firmware while the driver was not
-- 
2.47.1

