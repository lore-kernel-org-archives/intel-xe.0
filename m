Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A59E606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bQAS2vRA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C06FF112FE5;
	Fri,  4 Dec 2026 14:47:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9CA3112FE3
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395647; x=1827931647;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Tt1FepZfm5NyGHJYyY0Fj2RpBB9qCSf3HV/DUCrxbi0=;
 b=bQAS2vRAksDIYNrMCWe5pCn7Uhq7qkZa85NXyWN5sCr2YLKBV/PmW7bq
 Ws6C5x7fZM3rGtoud2zz0Uq6syRZPGE+/IF57g6inCuzv3+DF13J1ubbG
 Z2aklvqhvrPM5Vtu+QbtYRJIi1l4tqULozyZyyu4ycb6CtG8Vw/GO4FP2
 ExCZn89vxYYvlXPGBU9kWjcgZQGTPwfmI+xUpGPWfdcT8dHEV2Px01tyA
 uOTtw8uUe7EPnWV3B0JnCEvVOieLIo+bYcQxVpXCgqBU2O4KwthhNtz7o
 tTJ55zQ/7ZxESvfyBehT7fdAlx1incCH/hE0XoiViaAp1JlOG53O181/D w==;
X-CSE-ConnectionGUID: 1ko7vP+oQn+/5YeMgngwEw==
X-CSE-MsgGUID: T619311BR+iyijF1vtrmgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235273"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235273"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:26 -0800
X-CSE-ConnectionGUID: RFVCa2QOQa2hSdgySL32+A==
X-CSE-MsgGUID: J9PKrO7cS0ay2FUL1d9noQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095725"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:25 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC 03/11] drm/xe/guc: Add KLV definitions for GuC log and debug
 state capture
Date: Fri,  4 Dec 2026 20:17:16 +0530
Message-ID: <20261204144712.3520695-16-satyanarayana.k.v.p@intel.com>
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

Starting with GuC 70.84.0 (VF compatibility version 1.47.0), a VF can
be given access to its own GuC log and debug state capture buffers.
Add the GuC ABI definitions required to support this.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
---
 drivers/gpu/drm/xe/abi/guc_actions_abi.h |  4 ++
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h    | 56 +++++++++++++++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/abi/guc_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_actions_abi.h
index 520b771906cd..053af1efa74e 100644
--- a/drivers/gpu/drm/xe/abi/guc_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_actions_abi.h
@@ -149,6 +149,10 @@ enum xe_guc_action {
 	XE_GUC_ACTION_SET_DEVICE_ENGINE_ACTIVITY_BUFFER = 0x550C,
 	XE_GUC_ACTION_SET_FUNCTION_ENGINE_ACTIVITY_BUFFER = 0x550D,
 	XE_GUC_ACTION_OPT_IN_FEATURE_KLV = 0x550E,
+	XE_GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS = 0x5511,
+	XE_GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO = 0x5512,
+	XE_GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY = 0x5513,
+	XE_GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE = 0x5514,
 	XE_GUC_ACTION_NOTIFY_MEMORY_CAT_ERROR = 0x6000,
 	XE_GUC_ACTION_REPORT_PAGE_FAULT_REQ_DESC = 0x6002,
 	XE_GUC_ACTION_PAGE_FAULT_RES_DESC = 0x6003,
diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
index f3c721abca8b..7aacb1dd4436 100644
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
+ *	Requires GuC ABI 1.47+
+ *
+ * _`GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE` : 0x3005
+ *	Reports the required debug state capture buffer size in bytes that a VF
+ *	must allocate for its debug state capture buffer. VF should query this
+ *	KLV before registering the debug state capture buffer address to determine
+ *	the correct allocation size.
+ *	A returned value of 0 indicates that access to debug state capture is not
+ *	available because debug state capture has not been enabled for the VF.
+ *	Requires GuC ABI 1.47+
  */
 
 #define GUC_KLV_GLOBAL_CFG_GMD_ID_KEY			0x3000u
@@ -70,11 +86,29 @@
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
  * `GuC KLV`_ keys available for use with HOST2GUC_SELF_CFG_.
  *
+ * _`GUC_KLV_SELF_CONFIG_DEBUG_STATE_CAPTURE_ENABLE` : 0x0600
+ *	This KLV is configured only by PF to enable debug state capture for a
+ *	specific VF during provisioning. When set, debug state capture is enabled
+ *	for this VF and when cleared, debug state capture is disabled by default.
+ *	This KLV is independent of GUC_KLV_OPT_IN_FEATURE_GUC_LOG_ENABLE and
+ *	does not enable or disable GuC log access.
+ *
+ * _`GUC_KLV_SELF_CONFIG_GUC_LOG_ENABLE` : 0x0601
+ *	This KLV is configured only by PF to enable GuC log access for a specific
+ *	VF during provisioning. When set, GuC log access is enabled for this VF
+ *	and when cleared, GuC log access is disabled by default.
+ *
  * _`GUC_KLV_SELF_CFG_MEMIRQ_STATUS_ADDR` : 0x0900
  *      Refers to 64 bit Global Gfx address (in bytes) of memory based interrupts
  *      status vector for use by the GuC.
@@ -106,8 +140,22 @@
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
 
+#define GUC_KLV_SELF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY	0x0600u
+#define GUC_KLV_SELF_CFG_DEBUG_STATE_CAPTURE_ENABLE_LEN	1u
+
+#define GUC_KLV_SELF_CFG_GUC_LOG_ENABLE_KEY		0x0601u
+#define GUC_KLV_SELF_CFG_GUC_LOG_ENABLE_LEN		1u
+
 #define GUC_KLV_SELF_CFG_MEMIRQ_STATUS_ADDR_KEY		0x0900
 #define GUC_KLV_SELF_CFG_MEMIRQ_STATUS_ADDR_LEN		2u
 
@@ -132,6 +180,12 @@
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
@@ -150,7 +204,7 @@ enum  {
  *
  * `GuC KLV`_ keys available for use with OPT_IN_FEATURE_KLV
  *
- *  _`GUC_KLV_OPT_IN_FEATURE_EXT_CAT_ERR_TYPE` : 0x4001
+ * _`GUC_KLV_OPT_IN_FEATURE_EXT_CAT_ERR_TYPE` : 0x4001
  *      Adds an extra dword to the XE_GUC_ACTION_NOTIFY_MEMORY_CAT_ERROR G2H
  *      containing the type of the CAT error. On HW that does not support
  *      reporting the CAT error type, the extra dword is set to 0xdeadbeef.
-- 
2.53.0

