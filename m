Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5F6606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WG8eahpF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43F06112FE9;
	Fri,  4 Dec 2026 14:47:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9920C112FE4
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395658; x=1827931658;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QfxS0LVfJp0X76FWBAvx6QJOvFM6BoqlvhWBIczNinE=;
 b=WG8eahpFaFOYohgbNQk9VtO9Ydm2lLY1OhjQMU34jq6lwI3++lFCfzmM
 N7LYBo3zAWjSoBDbNP/p72BxoCs1ti7aNJEVQU+6vYxA7FVt86Can9G3p
 IwIpn50S+VkOtY6U2CZRBw43taZbPDnvO3fE7V1cgpj/+CnYRCliygw4E
 vAsMKxkOlgoKTtqSYQBLToDYqE2pVNePseHjngojOkzE961VAigjtD8UU
 BYIV0alF95htNlc2XyjYAAnpAST0DscY9MVbz8KGDABjPt7s+iNXWsbrz
 32n75GKGgL1i2MVeiPDVRwlqw9N8/FOOFgFGotZ6kEoYVMy3e927nHWG8 A==;
X-CSE-ConnectionGUID: ye4Jv3xrSYeDYLE9onmh7g==
X-CSE-MsgGUID: Br41WEK5SAaZRDCwObTd5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235299"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235299"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:37 -0800
X-CSE-ConnectionGUID: /Ot43tAfQ+Cejf9LHS+nEg==
X-CSE-MsgGUID: 2r1yrFKKSHW1F8emoG0eNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095756"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:36 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [RFC 10/11] drm/xe/guc: Handle GuC debug state capture notifications
 for VF
Date: Fri,  4 Dec 2026 20:17:23 +0530
Message-ID: <20261204144712.3520695-23-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

GuC sends debug state capture notification to a VF when data is ready.
Install a new handler to process this notification and extract the error
state capture data.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_capture.c | 20 ++++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_capture.h |  1 +
 drivers/gpu/drm/xe/xe_guc_ct.c      |  4 ++++
 3 files changed, 25 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
index 49a15f86eca8..7e3b1bb23433 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.c
+++ b/drivers/gpu/drm/xe/xe_guc_capture.c
@@ -1566,6 +1566,9 @@ static void __guc_capture_process_output(struct xe_guc *guc)
 		  log_buf_state_offset + offsetof(struct guc_log_buffer_state, read_ptr), u32,
 		  write_offset);
 
+	if (IS_SRIOV_VF(guc_to_xe(guc)))
+		return;
+
 	/*
 	 * Clear the flush_to_file from local first, the local was loaded by above
 	 * xe_map_memcpy_from, then write out the "updated local" through
@@ -2174,3 +2177,20 @@ int xe_guc_capture_init(struct xe_guc *guc)
 
 	return 0;
 }
+
+/**
+ * xe_guc_capture_vf_handler - Handle G2H notification for debug error state
+ * capture for VF.
+ * @guc: The GuC object
+ * @msg: The message from GuC
+ * @len: The length of the message
+ *
+ * Process debug error state capture messages from GuC for a VF.
+ *
+ * Returns: 0 on success.
+ */
+int xe_guc_capture_vf_handler(struct xe_guc *guc, u32 *msg, u32 len)
+{
+	xe_guc_capture_process(guc);
+	return 0;
+}
diff --git a/drivers/gpu/drm/xe/xe_guc_capture.h b/drivers/gpu/drm/xe/xe_guc_capture.h
index fcd4f1298536..3ed9d147ac63 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.h
+++ b/drivers/gpu/drm/xe/xe_guc_capture.h
@@ -59,5 +59,6 @@ void xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q);
 void xe_guc_capture_steered_list_init(struct xe_guc *guc);
 void xe_guc_capture_put_matched_nodes(struct xe_guc *guc);
 int xe_guc_capture_init(struct xe_guc *guc);
+int xe_guc_capture_vf_handler(struct xe_guc *guc, u32 *msg, u32 len);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
index 3cc1851b96ad..15706cc798d5 100644
--- a/drivers/gpu/drm/xe/xe_guc_ct.c
+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
@@ -25,6 +25,7 @@
 #include "xe_gt_sriov_pf_control.h"
 #include "xe_gt_sriov_pf_monitor.h"
 #include "xe_guc.h"
+#include "xe_guc_capture.h"
 #include "xe_guc_log.h"
 #include "xe_guc_pagefault.h"
 #include "xe_guc_relay.h"
@@ -1866,6 +1867,9 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
 	case XE_GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY:
 		ret = xe_guc_log_vf_handler(&guc->log, payload, adj_len);
 		break;
+	case XE_GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE:
+		ret = xe_guc_capture_vf_handler(guc, payload, adj_len);
+		break;
 	case XE_GUC_ACTION_NOTIFY_MEMORY_CAT_ERROR:
 		ret = xe_guc_exec_queue_memory_cat_error_handler(guc, payload,
 								 adj_len);
-- 
2.53.0

