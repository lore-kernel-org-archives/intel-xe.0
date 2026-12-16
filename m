Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FB6606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EpNFCu1D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8A0110E968;
	Wed, 16 Dec 2026 13:34:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8714010E19E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428081; x=1828964081;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5ASWBB13cX9fzLYCMr8lg6ZOxzqOgyXZgQ6BqMTst70=;
 b=EpNFCu1DHnWMzLKiYQ/T9XlaFq3tkZhCsOzNtr3LLsOgmgd5iTwOL6ea
 mdu4BovQKku3X973pnutfVYn0/EFqe5Dzz8M0p26XI9zSAfKcq2BfkMUA
 wsdmQxegEtKQryyQRc6bhcA70nQY7nlhIwSY2VOOfJhAv6QsKWqvGUOvo
 E0ORhQOPRE4c0j+F3blkA5QyIneNuOl/T4w2zLujciIpdv2NFhleJwdoK
 fwRo1XSDVmCJDqBcxAA8L0L9YTNgtrX3P7n43OpNOrf9JswpzCsDNSKbS
 pYrjmHTikRKRjX2yge0AYWgUqxaDnj30az2tuxO3Dl2ZBdH/cF0JQrciK A==;
X-CSE-ConnectionGUID: zbcsGXTjSUieesMPqeDL/A==
X-CSE-MsgGUID: nl8gVSMsRsmAUuO5nb8Izg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418732"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418732"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:41 -0800
X-CSE-ConnectionGUID: EyBBDRVFTg6fclsd6I2gTA==
X-CSE-MsgGUID: Ee+zYybvT+imzXQxBZkWHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069293"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:39 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 03/15] drm/xe/guc: Add GuC actions and KLV definitions for VF
 debug logs
Date: Wed, 16 Dec 2026 19:04:30 +0530
Message-ID: <20261216133426.526063-20-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Starting with GuC 70.85.0 (VF compatibility version 1.48.0), a VF can
be given access to its own GuC log and debug state capture buffers.
Add the GuC ABI definitions required to support this.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>

---
V1 -> V2:
- Moved new guc action to guc_actions_sriov_abi.h file (Sashiko).
- Added new case entries in xe_guc_klv_key_to_string() (Sashiko).
---
 .../gpu/drm/xe/abi/guc_actions_sriov_abi.h    | 128 ++++++++++++++++++
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h         |  59 ++++++++
 drivers/gpu/drm/xe/xe_guc_klv_helpers.c       |   8 ++
 3 files changed, 195 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h b/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
index d9f21202e1a9..c8569e25f98d 100644
--- a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
@@ -703,4 +703,132 @@
 #define VF2GUC_RESFIX_START_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
 #define VF2GUC_RESFIX_START_RESPONSE_MSG_0_MBZ		GUC_HXG_RESPONSE_MSG_0_DATA0
 
+/**
+ * GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS - Request GuC logs from the GuC firmware
+ *
+ * This message must be sent as `CTB HXG Message`_.
+ *
+ * Available since GuC VF compatibility 1.48.0.
+ *
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 27:16 | DATA0 = MBZ                                                  |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 15:0  | ACTION = `GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS` = 0x5511       |
+ *  +---+-------+--------------------------------------------------------------+
+ *
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                 |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  27:0 | DATA0 = MBZ                                                  |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS			0x5511u
+
+#define VF2GUC_REQUEST_GUC_LOGS_REQUEST_MSG_LEN		GUC_HXG_REQUEST_MSG_MIN_LEN
+#define VF2GUC_REQUEST_GUC_LOGS_REQUEST_MSG_0_MBZ		GUC_HXG_REQUEST_MSG_0_DATA0
+
+#define VF2GUC_REQUEST_GUC_LOGS_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
+#define VF2GUC_REQUEST_GUC_LOGS_RESPONSE_MSG_0_MBZ		GUC_HXG_RESPONSE_MSG_0_DATA0
+
+/**
+ * GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO - Request GuC logs from the GuC firmware via MMIO
+ *
+ * This message must be sent as `MMIO HXG Message`_.
+ *
+ * Available since GuC VF compatibility 1.48.0.
+ *
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 27:16 | DATA0 = MBZ                                                  |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 15:0  | ACTION = `GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO` = 0x5512  |
+ *  +---+-------+--------------------------------------------------------------+
+ *
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                 |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  27:0 | DATA0 = MBZ                                                  |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+#define GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO		0x5512u
+
+#define VF2GUC_REQUEST_GUC_LOGS_MMIO_REQUEST_MSG_LEN		GUC_HXG_REQUEST_MSG_MIN_LEN
+#define VF2GUC_REQUEST_GUC_LOGS_MMIO_REQUEST_MSG_0_MBZ		GUC_HXG_REQUEST_MSG_0_DATA0
+
+#define VF2GUC_REQUEST_GUC_LOGS_MMIO_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
+#define VF2GUC_REQUEST_GUC_LOGS_MMIO_RESPONSE_MSG_0_MBZ	GUC_HXG_RESPONSE_MSG_0_DATA0
+
+/**
+ * GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY - Notify the VF that GuC logs are ready
+ *
+ * This G2H message must be sent as `CTB HXG Message`_.
+ *
+ * Available since GuC VF compatibility 1.48.0.
+ *
+ * Response message format:
+ *  +---+-------+--------------------------------------------------------------+
+ *  |   | Bits  | Description                                                  |
+ *  +===+=======+==============================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                 |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                   |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   | 27:16 | DATA0 = MBZ                                                  |
+ *  |   +-------+--------------------------------------------------------------+
+ *  |   |  15:0 | ACTION = _`GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY` = 0x5513  |
+ *  +---+-------+--------------------------------------------------------------+
+ */
+
+#define GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY			0x5513u
+
+#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_LEN			GUC_HXG_REQUEST_MSG_MIN_LEN
+#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_0_MBZ			GUC_HXG_REQUEST_MSG_0_DATA0
+
+#define GUC2PF_RELAY_FROM_VF_EVENT_MSG_0_MBZ			GUC_HXG_EVENT_MSG_0_DATA0
+
+/**
+ * GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE - Notify the VF that debug state capture is ready
+ *
+ * This G2H message must be sent as `CTB HXG Message`_.
+ *
+ * Available since GuC VF compatibility 1.48.0.
+ *
+ * Response message format:
+ *  +---+-------+-----------------------------------------------------------------------+
+ *  |   | Bits  | Description                                                           |
+ *  +===+=======+=======================================================================+
+ *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                          |
+ *  |   +-------+-----------------------------------------------------------------------+
+ *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                            |
+ *  |   +-------+-----------------------------------------------------------------------+
+ *  |   | 27:16 | DATA0 = MBZ                                                           |
+ *  |   +-------+-----------------------------------------------------------------------+
+ *  |   |  15:0 | ACTION = _`GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE` = 0x5514     |
+ *  +---+-------+-----------------------------------------------------------------------+
+ */
+
+#define GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE		0x5514u
+
+#define GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_LEN		GUC_HXG_REQUEST_MSG_MIN_LEN
+#define GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_0_MBZ		GUC_HXG_REQUEST_MSG_0_DATA0
+
 #endif
diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
index d6fa69f154b3..16209d46739e 100644
--- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
@@ -59,6 +59,22 @@
  *      Paging engine logical instances are guaranteed to be dense starting at
  *      index 0.
  *      Requires GuC ABI 1.36+
+ *
+ * _`GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE` : 0x3004
+ *	Reports the required GuC log buffer size in bytes that a VF must allocate
+ *	for its GuC log buffer. VF should query this KLV before registering the
+ *	log buffer address to determine the correct allocation size. A returned
+ *	value of 0 indicates that GuC log access has not been enabled for the VF.
+ *	Requires GuC ABI 1.48+
+ *
+ * _`GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE` : 0x3005
+ *	Reports the required debug state capture buffer size in bytes that a VF
+ *	must allocate for its debug state capture buffer. VF should query this
+ *	KLV before registering the debug state capture buffer address to determine
+ *	the correct allocation size.
+ *	A returned value of 0 indicates that access to debug state capture is not
+ *	available because debug state capture has not been enabled for the VF.
+ *	Requires GuC ABI 1.48+
  */
 
 #define GUC_KLV_GLOBAL_CFG_GMD_ID_KEY			0x3000u
@@ -70,6 +86,35 @@
 #define GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_KEY	0x3003u
 #define GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_LEN	1u
 
+#define GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY		0x3004u
+#define GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_LEN		1u
+
+#define GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY	0x3005u
+#define GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_LEN	1u
+
+/**
+ * DOC: GuC VF Configuration KLVs
+ *
+ * `GUC_KLV_VF_CFG_`_ keys available for use with HOST2GUC_VF_CFG_.
+ *
+ * _`GUC_KLV_VF_CFG_GUC_LOG_ENABLE` : 0x0600
+ *	This KLV is configured only by PF to enable GuC log access for a specific
+ *	VF during provisioning. When set, GuC log access is enabled for this VF
+ *	and when cleared, GuC log access is disabled by default.
+ *
+ * _`GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE` : 0x0601
+ *	This KLV is configured only by PF to enable debug state capture for a
+ *	specific VF during provisioning. When set, debug state capture is enabled
+ *	for this VF and when cleared, debug state capture is disabled by default.
+ *	This KLV is independent of GUC_KLV_VF_CFG_GUC_LOG_ENABLE and does not
+ *	enable or disable GuC log access.
+ */
+#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY		0x0600u
+#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_LEN		1u
+
+#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY	0x0601u
+#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_LEN	1u
+
 /**
  * DOC: GuC Self Config KLVs
  *
@@ -106,6 +151,14 @@
  * _GUC_KLV_SELF_CFG_G2H_CTB_SIZE : 0x0907
  *      Refers to size of G2H `CT Buffer`_ in bytes.
  *      Should be a multiple of 4K.
+ *
+ * _`GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR` : 0x090B
+ *	Refers to the 64-bit Global Gfx address of the VF's GuC log buffer. Must
+ *	be 64-byte aligned and registered by VF.
+ *
+ * _`GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR` : 0x090C
+ *	Refers to the 64-bit Global Gfx address of the VF's debug state capture
+ *	buffer. Must be 64-byte aligned.
  */
 
 #define GUC_KLV_SELF_CFG_MEMIRQ_STATUS_ADDR_KEY		0x0900
@@ -132,6 +185,12 @@
 #define GUC_KLV_SELF_CFG_G2H_CTB_SIZE_KEY		0x0907
 #define GUC_KLV_SELF_CFG_G2H_CTB_SIZE_LEN		1u
 
+#define GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY     0x090B
+#define GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_LEN     2u
+
+#define GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_KEY    0x090C
+#define GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_LEN    2u
+
 /*
  * Per context scheduling policy update keys.
  */
diff --git a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
index dafb5b74e450..fd05215bcb53 100644
--- a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
+++ b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
@@ -39,6 +39,10 @@ const char *xe_guc_klv_key_to_string(u16 key)
 		return "group_scheduling_available";
 	case GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_KEY:
 		return "num_paging_engine_instances";
+	case GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY:
+		return "guc_log_buff_size";
+	case GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY:
+		return "guc_debug_capture_buff_size";
 	/* VGT POLICY keys */
 	case GUC_KLV_VGT_POLICY_SCHED_IF_IDLE_KEY:
 		return "sched_if_idle";
@@ -75,6 +79,10 @@ const char *xe_guc_klv_key_to_string(u16 key)
 		return "sched_groups_exec_quantum";
 	case GUC_KLV_VF_CFG_ENGINE_GROUP_PREEMPT_TIMEOUT_KEY:
 		return "sched_groups_preempt_timeout";
+	case GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY:
+		return "guc_log_enable";
+	case GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY:
+		return "debug_state_capture_enable";
 
 	/* VF CFG threshold keys */
 #define define_threshold_key_to_string_case(TAG, NAME, ...)	\
-- 
2.53.0

