Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F12606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:03:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HLV39x19
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA62E10E445;
	Mon,  7 Dec 2026 14:03:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98B7210E445
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796652227; x=1828188227;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=SBihERjDfqnSKkzos+NXN9jWf8Uj+/Vm4O96tojCpBY=;
 b=HLV39x19AFsfjEs7ToAqkmeDU5QgvYbsJiaPPrRN4vURx2J2fsqv7lb5
 bxltYJrSNUnijkr1q6UIEb9R3I4VwVfLkNrAmBqNsBkv2UT861y7uTeq9
 lycKvD2HGXGfTT6CITThKZsB/aEBtn/1I79ShxHVmSip+JnlYvZejBH6O
 pD3VbGEWEpRnrk4wHr0o/DUrf0smSIl7d3GCnokDxjOBlfryPcxDCNTUa
 i0AIhf94mumgDJmzT+nyFd5P3qYfKBCRvsCtunqauIF+HWclaw4+EY6vJ
 UNSHKZMQIDoDKYC0leiYTZ8hudGqGy6AuCRON39OPNd+enshnEX1lDrDd Q==;
X-CSE-ConnectionGUID: MaPZ1xABQ4qSzzGlNW98YQ==
X-CSE-MsgGUID: O7ZEL8wmSpaLAfFQacfWYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5639369"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5639369"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:03:46 -0800
X-CSE-ConnectionGUID: UDMnnuLvRaGL3PTti6gJhg==
X-CSE-MsgGUID: BewcUcnoScSurGSeP15TBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14974882"
Received: from tilak-z690i-a-ultra-plus.iind.intel.com ([10.190.239.38])
 by fmviesa002.fm.intel.com with ESMTP; 07 Dec 2026 06:03:44 -0800
From: tilak.tirumalesh.tangudu@intel.com
To: tilak.tirumalesh.tangudu@intel.com, intel-xe@lists.freedesktop.org,
 niranjana.vishwanathapura@intel.com, daniele.ceraolospurio@intel.com
Subject: [PATCH] drm/xe/guc: Handle context fatal error G2H notification
Date: Mon,  7 Dec 2026 19:31:21 +0530
Message-ID: <20261207140121.2871576-1-tilak.tirumalesh.tangudu@intel.com>
X-Mailer: git-send-email 2.46.0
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

From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>

Add support for the GuC context fatal error notification. When the driver
opts in, the GuC reports a fatal context error to the KMD with a G2H
notification instead of resetting the engine itself, leaving the erroring
context's state untouched. Currently this is used for a watchdog timeout
on a MultiQ context with more than one queue.

The notification carries the error type and the index of the Q0 context
of the offending MultiQ group. Unlike an engine reset, the context is
still running on the hardware, so the queues must not be marked as reset
before it is taken off. Ban the whole MultiQ group and kick the TDR
instead, which disables the group before signalling its fences, as for a
job timeout. Only the MultiQ watchdog timeout error type is defined for
now; other types are reserved and ignored.

v2:
 - Don't mark the MultiQ group as reset from the handler. The GuC leaves
   the context running, so ban the group and let the TDR disable it
   before any fences are signalled (Sashiko)
 - Return -EPROTO if the reported context isn't a MultiQ queue

Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
---
 drivers/gpu/drm/xe/abi/guc_actions_abi.h | 16 +++++++++
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h    |  9 +++++
 drivers/gpu/drm/xe/xe_guc.c              |  5 +++
 drivers/gpu/drm/xe/xe_guc_ct.c           |  4 +++
 drivers/gpu/drm/xe/xe_guc_submit.c       | 44 ++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_submit.h       |  2 ++
 drivers/gpu/drm/xe/xe_trace.h            |  5 +++
 7 files changed, 85 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_actions_abi.h
index 520b771906cd..955a17b280f0 100644
--- a/drivers/gpu/drm/xe/abi/guc_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_actions_abi.h
@@ -144,6 +144,7 @@ enum xe_guc_action {
 	XE_GUC_ACTION_NOTIFY_MULTI_QUEUE_CONTEXT_CGP_SYNC_DONE = 0x4604,
 	XE_GUC_ACTION_NOTIFY_MULTI_QUEUE_CGP_CONTEXT_ERROR = 0x4605,
 	XE_GUC_ACTION_NOTIFY_CONTEXT_INVALID_SEMAPHORE_INSTRUCTION_FIELD = 0x460B,
+	XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR = 0x460C,
 	XE_GUC_ACTION_CLIENT_SOFT_RESET = 0x5507,
 	XE_GUC_ACTION_SET_ENG_UTIL_BUFF = 0x550A,
 	XE_GUC_ACTION_SET_DEVICE_ENGINE_ACTIVITY_BUFFER = 0x550C,
@@ -286,4 +287,19 @@ enum xe_guc_g2g_type {
 /* invalid type for XE_GUC_ACTION_NOTIFY_MEMORY_CAT_ERROR */
 #define XE_GUC_CAT_ERR_TYPE_INVALID 0xdeadbeef
 
+/*
+ * XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR message layout:
+ * msg[0]=ErrorType, msg[1]=ErrorContextIndex
+ */
+#define XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR_DATA_LEN 2
+
+/* Values for XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR ErrorType */
+enum xe_guc_ctx_fatal_error_type {
+	/*
+	 * Watchdog timeout error in a MultiQ context with more than one active
+	 * queue. ErrorContextIndex is the Q0 context of the MultiQ group.
+	 */
+	XE_GUC_CTX_FATAL_ERR_TYPE_MULTIQ_WATCHDOG_TIMEOUT = 0x1,
+};
+
 #endif
diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
index d6fa69f154b3..b84e6165d9a4 100644
--- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
@@ -176,6 +176,12 @@ enum  {
  *      from the CSB. If the check fails, the GuC removes the context, marks it
  *      as not runnable and notifies the driver via G2H message
  *      GUC_ACTION_GUC2HOST_CONTEXT_INVALID_SEMAPHORE_INSTRUCTION_FIELD.
+ *
+ * _`GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION` : 0x400B
+ *      Enable the GuC to send a XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR G2H
+ *      when a context encounters a fatal error and cannot continue to run,
+ *      instead of resetting the engine on its own. The GuC will not modify the
+ *      erroring context's state.
  */
 
 #define GUC_KLV_OPT_IN_FEATURE_EXT_CAT_ERR_TYPE_KEY 0x4001
@@ -190,6 +196,9 @@ enum  {
 #define GUC_KLV_OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK_KEY 0x400A
 #define GUC_KLV_OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK_LEN 0u
 
+#define GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION_KEY 0x400B
+#define GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION_LEN 0u
+
 /**
  * DOC: GuC Scheduling Policies KLVs
  *
diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
index 220103877413..b695f625b275 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -677,6 +677,11 @@ int xe_guc_opt_in_features_enable(struct xe_guc *guc)
 	    guc_to_gt(guc)->info.has_sem64)
 		klvs[count++] = PREP_GUC_KLV_TAG(OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK);
 
+	/* Only MultiQ contexts can report a fatal error, so skip GTs without them. */
+	if (xe_gt_has_multi_queue(guc_to_gt(guc)) &&
+	    GUC_SUBMIT_VER(guc) >= MAKE_GUC_VER(1, 47, 0))
+		klvs[count++] = PREP_GUC_KLV_TAG(OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION);
+
 	if (count) {
 		xe_assert(xe, count <= OPT_IN_MAX_DWORDS);
 
diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
index 121955ac4abf..5ca1a8c5c213 100644
--- a/drivers/gpu/drm/xe/xe_guc_ct.c
+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
@@ -1913,6 +1913,10 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
 		ret = xe_guc_context_invalid_semaphore_instruction_field_handler(guc, payload,
 										 adj_len);
 		break;
+	case XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR:
+		ret = xe_guc_exec_queue_context_fatal_error_handler(guc, payload,
+								    adj_len);
+		break;
 	default:
 		xe_gt_err(gt, "unexpected G2H action 0x%04x\n", action);
 	}
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..5acc66f8950c 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -3753,6 +3753,50 @@ int xe_guc_exec_queue_cgp_context_error_handler(struct xe_guc *guc, u32 *msg,
 	return 0;
 }
 
+/**
+ * xe_guc_exec_queue_context_fatal_error_handler - Context fatal error handler
+ * @guc: guc
+ * @msg: message from GuC
+ * @len: length of message
+ *
+ * Handle a GuC notification that a context hit a fatal error. Unlike an
+ * engine reset, the GuC leaves the context running on the hardware.
+ *
+ * Return: 0 on success, -EPROTO for malformed messages.
+ */
+int xe_guc_exec_queue_context_fatal_error_handler(struct xe_guc *guc, u32 *msg,
+						  u32 len)
+{
+	struct xe_gt *gt = guc_to_gt(guc);
+	struct xe_exec_queue *q;
+	u32 type, guc_id;
+
+	if (unlikely(len < XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR_DATA_LEN))
+		return -EPROTO;
+
+	type = msg[0];
+	guc_id = msg[1];
+
+	/* Other types are reserved for future use and must be ignored */
+	if (type != XE_GUC_CTX_FATAL_ERR_TYPE_MULTIQ_WATCHDOG_TIMEOUT)
+		return 0;
+
+	q = g2h_exec_queue_lookup(guc, guc_id);
+	if (unlikely(!q || !xe_exec_queue_is_multi_queue(q)))
+		return -EPROTO;
+
+	xe_gt_dbg(gt,
+		  "Context fatal error: MultiQ watchdog timeout, class=%s, logical_mask=0x%x, guc_id=%d",
+		  xe_hw_engine_class_to_str(q->class), q->logical_mask, guc_id);
+
+	trace_xe_exec_queue_context_fatal_error(q);
+
+	/* Still on HW: don't mark reset, let the TDR disable the group first */
+	xe_guc_exec_queue_group_trigger_cleanup(q);
+
+	return 0;
+}
+
 /**
  * xe_guc_exec_queue_cgp_sync_done_handler - CGP synchronization done handler
  * @guc: guc
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.h b/drivers/gpu/drm/xe/xe_guc_submit.h
index 3739215dfb0b..b344a12714db 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.h
+++ b/drivers/gpu/drm/xe/xe_guc_submit.h
@@ -43,6 +43,8 @@ int xe_guc_exec_queue_cgp_context_error_handler(struct xe_guc *guc, u32 *msg,
 						u32 len);
 int xe_guc_context_invalid_semaphore_instruction_field_handler(struct xe_guc *guc,
 							       u32 *msg, u32 len);
+int xe_guc_exec_queue_context_fatal_error_handler(struct xe_guc *guc, u32 *msg,
+						  u32 len);
 
 struct xe_guc_submit_exec_queue_snapshot *
 xe_guc_exec_queue_snapshot_capture(struct xe_exec_queue *q);
diff --git a/drivers/gpu/drm/xe/xe_trace.h b/drivers/gpu/drm/xe/xe_trace.h
index e52054eccc8d..6437e36cf7c1 100644
--- a/drivers/gpu/drm/xe/xe_trace.h
+++ b/drivers/gpu/drm/xe/xe_trace.h
@@ -228,6 +228,11 @@ DEFINE_EVENT(xe_exec_queue, xe_guc_invalid_semaphore_instruction_field,
 	     TP_ARGS(q)
 );
 
+DEFINE_EVENT(xe_exec_queue, xe_exec_queue_context_fatal_error,
+	     TP_PROTO(struct xe_exec_queue *q),
+	     TP_ARGS(q)
+);
+
 DEFINE_EVENT(xe_exec_queue, xe_exec_queue_stop,
 	     TP_PROTO(struct xe_exec_queue *q),
 	     TP_ARGS(q)
-- 
2.46.0

