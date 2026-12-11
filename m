Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A02D606A689
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 08:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dUUWvset
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0143210E2BD;
	Fri, 11 Dec 2026 08:51:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 874D410E352
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 08:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796979110; x=1828515110;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=a5wwyJnHjaXjFURjBveMOeLdsX/k/PEB0Ki9AKcbBP0=;
 b=dUUWvsetxRzVxalwbVNBin7m3jeKeEkPvOx3sQ1sY/DokWqvvpXe4Bwu
 FcqEAzdWaIVtZyzgeqv+XxCGWAYFhNWOKP28vJRGi8fTGxSPDqkyDghlg
 elPFMrHq5UOq8muzjA0DvS9OCMydYAiuPgK1CPLb8ZGYPnvsfzTyvDiWs
 hvrdtsDZH8ImSRjZQdT0u2qe+3Es0slvpJWL5shVJACz9Ka6kzvBLD4pp
 V+qn7lYKgVhHOK8myFtNazzGKRek9OOAiqu+wVqd1SaTiYgPb0WvUxYGs
 JPRUFiIxqdujXmg7w99VxbASEMFOp50eoyFVdlsVUooDupGIX+WCjWq6H A==;
X-CSE-ConnectionGUID: Y4dM43juS4qQIYzWW8OKew==
X-CSE-MsgGUID: fgeBppaVTZu7OnZoE9iJDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6014887"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6014887"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:51:49 -0800
X-CSE-ConnectionGUID: t+o+mNReQfOJbxvVEidc6w==
X-CSE-MsgGUID: rPXwhe2/TYyYcJfSO4Ok3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16389755"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 00:51:47 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v8 2/2] drm/xe/ras: Fail probe if page offline list is full
Date: Fri, 11 Dec 2026 14:21:34 +0530
Message-ID: <20261211085131.2869788-6-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211085131.2869788-4-soham.purkait@intel.com>
References: <20261211085131.2869788-4-soham.purkait@intel.com>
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

During probe, the driver reads the permanently offlined pages from the
firmware's offline list. If the list has reached its maximum number of
entries, the firmware cannot offline any more pages, so further memory
errors cannot be contained by page offlining.

Fail probe in this case, as manual intervention is required.

Signed-off-by: Soham Purkait <soham.purkait@intel.com>
---
v1:
 - Add consistent dmesg. (Riana)
v2:
 - Fail probe if page offline list is full. (Aravind)
 - Add CPER log. (Riana)
v3:
 - Check list full only if VRAM page offline is
   enabled. (sashiko)
 - Fail probe if page offline list is full while
   processing offline queue. (sashiko)
 - Use common exit path for list full error.
v4:
 - Use sw CPER SYSCTRL
---

fail probe
---
 drivers/gpu/drm/xe/xe_ras.c | 60 ++++++++++++++++++++++++++-----------
 1 file changed, 42 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 372bbc3ec08f..2ce4fc10b545 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -400,10 +400,12 @@ static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class
 /*
  * Fetch and process offline list and queue from firmware via mailbox. @notify_fw controls
  * whether firmware is notified of the offline/remove action.
+ *
+ * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.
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
@@ -428,14 +430,14 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 		if (ret) {
 			xe_err(xe, "sysctrl: failed to get page offline data %d, cmd=%#x\n", ret,
 			       cmd);
-			return;
+			return 0;
 		}
 
 		if (rlen != resp_size) {
 			xe_err(xe,
 			       "sysctrl: unexpected page offline response length %zu (expected %zu), cmd=%#x\n",
 			       rlen, resp_size, cmd);
-			return;
+			return 0;
 		}
 
 		/* Populate the maximum number of pages from offline list */
@@ -443,8 +445,18 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 			state->max_pages =
 				((struct xe_ras_offline_list_response *)resp)->max_entries;
 
+		if (!total_pages)
+			total_pages = common->total_pages;
+
+		if (list_req && xe_ras_get_enable_vram_page_offline(xe) && state->max_pages &&
+		    total_pages >= state->max_pages)
+			goto list_full;
+
 		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
-			handle_page_offline(xe, common->page_addresses[i], notify_fw);
+			ret = handle_page_offline(xe, common->page_addresses[i], notify_fw);
+			if (ret == -ENOSPC)
+				goto list_full;
+
 			/* The pages are already offlined by firmware */
 			if (!notify_fw) {
 				index = common->page_addresses[i] >> XE_PTE_SHIFT;
@@ -460,40 +472,47 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 		if (!common->pages_returned)
 			break;
 
-		if (!total_pages)
-			total_pages = common->total_pages;
-
 		if (count > total_pages) {
 			xe_err(xe, "sysctrl: pages returned %u exceed total pages %u, cmd=%#x\n",
 			       count, total_pages, cmd);
-			return;
+			return 0;
 		}
 	} while (common->additional_data);
+
+	return 0;
+
+list_full:
+	xe_log_err(xe, SYSCTRL, -ENOSPC, "page offline list is full\n");
+	return -ENOSPC;
 }
 
 /*
  * Retrieve firmware queued pages from warm-retained SRAM during probe. Handle and soft-offline
  * each page as required.
+ *
+ * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.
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
+ *
+ * Return: 0 in all cases except -ENOSPC, which is returned if the page offline list is full.
  */
-static void get_offline_list(struct xe_device *xe)
+static int get_offline_list(struct xe_device *xe)
 {
 	struct xe_ras_offline_list_response response = {0};
 	struct xe_ras_offline_list_request request = {0};
 
-	process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &request, sizeof(request),
-			      &response, sizeof(response), &response.common, false);
+	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &request, sizeof(request),
+				     &response, sizeof(response), &response.common, false);
 }
 
 static void ras_usp_aer_init(struct xe_device *xe)
@@ -1565,8 +1584,13 @@ int xe_ras_init(struct xe_device *xe)
 		return ret;
 
 	/* Fetch the offline list before queue to avoid duplication */
-	get_offline_list(xe);
-	get_offline_queue(xe);
+	ret = get_offline_list(xe);
+	if (ret == -ENOSPC)
+		return ret;
+
+	ret = get_offline_queue(xe);
+	if (ret == -ENOSPC)
+		return ret;
 
 	xe_drm_ras_register_retired_pages(xe);
 
-- 
2.43.0

