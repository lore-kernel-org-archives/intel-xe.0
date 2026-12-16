Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46F4606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UfwD/neA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A42910E45E;
	Wed, 16 Dec 2026 06:38:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBD8C10E361
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 06:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797403070; x=1828939070;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=wfPWd9Jy6cIsnQURIh7l4A9Z/kUw9wwl7bxVpchNZJs=;
 b=UfwD/neAj1BZh/cdQbsQJVqZ355EZgRilkucev4QrrGU16gNy07hqagX
 IY/6ZryMqkLtAiZFwMFDicgbBa2YeCNOXOYlIbrYGfnv2oRAgXgBeGxB5
 BbIhACok8kVw+Q5C2Yf8M46GyVxxg81k3ee2MntpV6pJEdefwu91MClv6
 pR6h+lJ+TM1cNaGW9IHHWtuvhNUqAD7KZXaoSqj4uw3dGYwpm2dnkB8od
 uqbMAwjgGR/5t3k0bwsGX0YgVIg5t73HmhUWXmN+X1pnnw28OJMjRk7tY
 4xOZvHXw1KHnwOa96CYbrqccSkmqHg+CKtZLiL6EnllAIcRHjdLNByG9G Q==;
X-CSE-ConnectionGUID: psB8IkagSSSYv9fpfv3MTg==
X-CSE-MsgGUID: IfdivVkkS5KvX6T9fvVg0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6355479"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6355479"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:37:50 -0800
X-CSE-ConnectionGUID: oG+5Kq3NR86KO0r7WJx2/A==
X-CSE-MsgGUID: 4qN7U6RXTrqrxHHItGEHMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17735589"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:37:48 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com,
 mallesh.koujalagi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v11 3/3] drm/xe/ras: Fail probe if page offline list is full
Date: Wed, 16 Dec 2026 12:07:36 +0530
Message-ID: <20261216063732.922450-8-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216063732.922450-5-soham.purkait@intel.com>
References: <20261216063732.922450-5-soham.purkait@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
v5:
 - Cosmetic changes. (Riana)
v6:
 - Rebased
---
 drivers/gpu/drm/xe/xe_ras.c | 55 ++++++++++++++++++++++++-------------
 1 file changed, 36 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 7760a0d77804..e4630b1b690b 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -411,9 +411,9 @@ static bool ras_counter_is_valid(struct xe_device *xe, struct xe_ras_error_class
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
@@ -424,7 +424,7 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 	int ret, i;
 
 	if (!xe_ras_get_enable_vram_page_offline(xe))
-		return;
+		return 0;
 
 	list_req = req;
 
@@ -441,14 +441,14 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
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
@@ -456,8 +456,17 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 			state->max_pages =
 				((struct xe_ras_offline_list_response *)resp)->max_entries;
 
+		if (!total_pages)
+			total_pages = common->total_pages;
+
+		if (list_req && state->max_pages && total_pages >= state->max_pages)
+			goto list_full;
+
 		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
-			handle_page_offline(xe, common->page_addresses[i], notify_fw, NULL);
+			ret = handle_page_offline(xe, common->page_addresses[i], notify_fw, NULL);
+			if (ret == -ENOSPC)
+				goto list_full;
+
 			/* The pages are already offlined by firmware */
 			if (!notify_fw) {
 				index = common->page_addresses[i] >> XE_PTE_SHIFT;
@@ -473,40 +482,43 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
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
+	return process_offline_pages(xe, XE_SYSCTRL_CMD_GET_OFFLINE_LIST, &request, sizeof(request),
+				     &response, sizeof(response), &response.common, false);
 }
 
 static void ras_usp_aer_init(struct xe_device *xe)
@@ -1582,8 +1594,13 @@ int xe_ras_init(struct xe_device *xe)
 		return ret;
 
 	/* Fetch the offline list before queue to avoid duplication */
-	get_offline_list(xe);
-	get_offline_queue(xe);
+	ret = get_offline_list(xe);
+	if (ret)
+		return ret;
+
+	ret = get_offline_queue(xe);
+	if (ret)
+		return ret;
 
 	xe_drm_ras_register_retired_pages(xe);
 
-- 
2.43.0

