Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8E0606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SRKbbgzx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5467611268D;
	Wed,  9 Dec 2026 20:50:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D3F3112691
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 20:50:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796849424; x=1828385424;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8MfDM4e4+iXWQG18kQCIsTJWySm12cuLPKkqhK0fr+k=;
 b=SRKbbgzxviEi7KVWX4uy7kroqpNgHyWa9n92z4WfntH3fgmcDWH+BxLX
 wZrBWKbEdbrAgyABzJc03TYtrx9f3Aahy/PAlG6dII6C6Xy6c6AQ+CaNP
 mt6xsIfneW1uJY/LLpbknTeOWPRl6PI0nW1ncgtlaUMUqe2ht5vITJfB3
 UCKuHhSOvqjnOttN2tjS8yJSk71II+Qd2BUXMIgsaroRbJ3oSbnyO7Iu1
 Qf0dYKMgxjBkvkEk7pGb4XM9E9OaaOPsFghUOdhtDVXKeSkD/mnY1+uQY
 eFJISrWTI0FQhNAjofCefjOPfjkoPQLZJNH9VrhiD7TXb/nKBFBKyHIH+ Q==;
X-CSE-ConnectionGUID: NGTowbpKS4qzwX8CPGzEbg==
X-CSE-MsgGUID: e2DzvuNvRHKDLz8sx+4rhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5822074"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5822074"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 12:50:24 -0800
X-CSE-ConnectionGUID: 19RE2IwMTxW4cjSKTt902w==
X-CSE-MsgGUID: FSafMeTSQgWdA/TJGKQGwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17135258"
Received: from psoham-ms-7e03.iind.intel.com ([10.223.55.64])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 12:50:21 -0800
From: Soham Purkait <soham.purkait@intel.com>
To: intel-xe@lists.freedesktop.org, riana.tauro@intel.com,
 anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
 badal.nilawar@intel.com, raag.jadav@intel.com, rodrigo.vivi@intel.com
Cc: soham.purkait@intel.com
Subject: [PATCH v6 2/2] drm/xe/ras: Fail probe if page offline list is full
Date: Thu, 10 Dec 2026 02:20:11 +0530
Message-ID: <20261209205008.2664910-6-soham.purkait@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209205008.2664910-4-soham.purkait@intel.com>
References: <20261209205008.2664910-4-soham.purkait@intel.com>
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
---
 drivers/gpu/drm/xe/xe_ras.c | 40 +++++++++++++++++++++++++------------
 1 file changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 6c93b757a3c2..b3531085deff 100644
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
@@ -443,6 +445,14 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
 			state->max_pages =
 				((struct xe_ras_offline_list_response *)resp)->max_entries;
 
+		if (!total_pages)
+			total_pages = common->total_pages;
+
+		if (list_req && state->max_pages && total_pages >= state->max_pages) {
+			xe_log_err(xe, DEVICE_MEMORY, -ENOSPC, "page offline list is full\n");
+			return -ENOSPC;
+		}
+
 		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
 			handle_page_offline(xe, common->page_addresses[i], notify_fw);
 			/* The pages are already offlined by firmware */
@@ -460,15 +470,14 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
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
 }
 
 /*
@@ -486,14 +495,16 @@ static void get_offline_queue(struct xe_device *xe)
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
@@ -1565,7 +1576,10 @@ int xe_ras_init(struct xe_device *xe)
 		return ret;
 
 	/* Fetch the offline list before queue to avoid duplication */
-	get_offline_list(xe);
+	ret = get_offline_list(xe);
+	if (ret == -ENOSPC)
+		return ret;
+
 	get_offline_queue(xe);
 
 	xe_drm_ras_register_retired_pages(xe);
-- 
2.43.0

