Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980CC606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bxLfMijj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60D5910EFB3;
	Tue, 29 Dec 2026 11:28:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46A6710E236
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543683; x=1830079683;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xeHJAVEWxD1Y6M8Rm6DewfZqr1XRJNIe3H79dZ4KS0U=;
 b=bxLfMijjSKTKvsy8tBQW6kX2WZP9VLh6Z1K+GEfSmwi7IYTEHnDx4mWE
 9VRT/+a0jkRXE1NxQiRPVHQW6VRjMq1w4s0YSyjbRIBrTZeApLUffTZuk
 sQeRzs/hT+efIC1f9s0lO5VRCx3a9sFQu85FdWqES4gaK9XqHcuIOO1dj
 L7L8QChuIUnlGbW9cTnNsMcX4qlDTV7rv/WA3SUI3awe+kzQ08SZsOw7H
 P7Faz0E5FIdg/1ss3W136o4jEN1ufdI7tV2+ESQt1VC7FIUgHocbj+Vbd
 sK4bCYDz9cB7K4bG+38oH+SRQ9w3+ZibPKyoR4VWiypCvpyFthnL3mJ7x w==;
X-CSE-ConnectionGUID: HaEq5T/7S8iuQLGLpz3CRQ==
X-CSE-MsgGUID: t2rshwaZSDe1iJWMTOHh+w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476580"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476580"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:28:01 -0800
X-CSE-ConnectionGUID: rEsVVlU7QxmMMETqid83Tg==
X-CSE-MsgGUID: IRJmPHIlT3WzAT1lnxxbAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392412"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:28:00 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC v3 02/11] drm/xe/guc: Add GuC actions and KLV definitions for VF
 debug logs
Date: Tue, 29 Dec 2026 16:57:48 +0530
Message-ID: <20261229112745.3342836-15-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
V2 -> V3:
- Fixed review comments (Sashiko, Daniele).

V1 -> V2:
- Moved new guc action to guc_actions_sriov_abi.h file (Sashiko).
- Added new case entries in xe_guc_klv_key_to_string() (Sashiko).
---
 .../gpu/drm/xe/abi/guc_actions_sriov_abi.h    | 134 ++++++++++++++++++
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h         |  54 +++++++
 drivers/gpu/drm/xe/xe_guc_klv_helpers.c       |   8 ++
 3 files changed, 196 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h b/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
index d9f21202e1a9..b65188a9f0ee 100644
--- a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
@@ -703,4 +703,138 @@
 #define VF2GUC_RESFIX_START_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
 #define VF2GUC_RESFIX_START_RESPONSE_MSG_0_MBZ		GUC_HXG_RESPONSE_MSG_0_DATA0
 
+/**
+ * DOC: GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS
+ *
+ * This action is used by VF to request GuC logs from the GuC firmware.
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
+ *  |   | 15:0  | ACTION = _`GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS` = 0x5511      |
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
+ * DOC: GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO
+ *
+ * This action is used by VF to request GuC logs from the GuC firmware via MMIO.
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
+ *  |   | 15:0  | ACTION = _`GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO` = 0x5512 |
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
+ * DOC: GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY
+ *
+ * GuC notifies the VF that GuC logs are ready.
+ *
+ * This G2H message must be sent as `CTB HXG Message`_.
+ *
+ * Available since GuC VF compatibility 1.48.0.
+ *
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
+#define GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY			0x5513u
+
+#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_LEN			GUC_HXG_EVENT_MSG_MIN_LEN
+#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_0_MBZ			GUC_HXG_EVENT_MSG_0_DATA0
+
+/**
+ * DOC: GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE
+ *
+ * GuC notifies the VF that debug state capture is ready.
+ *
+ * This G2H message must be sent as `CTB HXG Message`_.
+ *
+ * Available since GuC VF compatibility 1.48.0.
+ *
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
+ *  | 1 |  31:8 | DATA1 = MBZ                                                           |
+ *  |   +-------+-----------------------------------------------------------------------|
+ *  |   |  7:0  | DATA1 = Capture Status                                                |
+ *  +---+-------+-----------------------------------------------------------------------+
+ */
+#define GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE		0x5514u
+
+#define GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_LEN		(GUC_HXG_EVENT_MSG_MIN_LEN + 1u)
+#define GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_0_MBZ		GUC_HXG_EVENT_MSG_0_DATA0
+
 #endif
diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
index d6fa69f154b3..a75bfa5c831c 100644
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
@@ -70,6 +86,12 @@
 #define GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_KEY	0x3003u
 #define GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_LEN	1u
 
+#define GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY		0x3004u
+#define GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_LEN		1u
+
+#define GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY	0x3005u
+#define GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_LEN	1u
+
 /**
  * DOC: GuC Self Config KLVs
  *
@@ -106,6 +128,14 @@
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
@@ -132,6 +162,12 @@
 #define GUC_KLV_SELF_CFG_G2H_CTB_SIZE_KEY		0x0907
 #define GUC_KLV_SELF_CFG_G2H_CTB_SIZE_LEN		1u
 
+#define GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY	0x090B
+#define GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_LEN	2u
+
+#define GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_KEY	0x090C
+#define GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_LEN	2u
+
 /*
  * Per context scheduling policy update keys.
  */
@@ -318,6 +354,18 @@ enum  {
  *      :0: no doorbells (default)
  *      :1-255: number of doorbells (Gen12)
  *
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
+ *
  * _`GUC_KLV_VF_CFG_EXEC_QUANTUM` : 0x8A01
  *      This config sets the VFs-execution-quantum in milliseconds.
  *      GUC will attempt to obey the maximum values as much as HW is capable
@@ -470,6 +518,12 @@ enum  {
 #define GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY	0x0006
 #define GUC_KLV_VF_CFG_NUM_DOORBELLS_LEN	1u
 
+#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY		0x0600u
+#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_LEN		1u
+
+#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY	0x0601u
+#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_LEN	1u
+
 #define GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY		0x8a01
 #define GUC_KLV_VF_CFG_EXEC_QUANTUM_LEN		1u
 #define GUC_KLV_VF_CFG_EXEC_QUANTUM_MAX_VALUE	100000u
diff --git a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
index 055ff1220645..664699b0ea0b 100644
--- a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
+++ b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
@@ -47,6 +47,10 @@ const char *xe_guc_klv_key_to_string(u16 key)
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
@@ -83,6 +87,10 @@ const char *xe_guc_klv_key_to_string(u16 key)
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

