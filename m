Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 247DC606A326
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 16:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZwvwhGDo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEEE210EA02;
	Wed, 16 Dec 2026 16:40:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E97510EA02
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 16:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797439199; x=1828975199;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=5HsMaK0sa/5MSC1tb9dyuFYe+JwV1nYsgPIstRua+h4=;
 b=ZwvwhGDokKVebGLa2izKJKhzDp1YVxiLmx5r6EESpmJixZQQCrSa4SKu
 N7DPuJSQmDTXPeeioJPTuggsovIJnJtWgZoHGofGUqzXGpqRjYtRZZjRc
 8MnYdR7QdE4BN2apXognGOlmtcjSNOb4CupVi23/fS+9PcYLMtQZUWR4q
 CjeXZp6F9F2B7CReq4KQ1YlX0cwBXf05IOYxjX4bXPthnXJEWX1XpqQjO
 10M5FWaj4iFREVF+2/KrJ1NA0c/tB6bLmQulv/lAjnu5/Nat8rf0Zj+r1
 KjedMBFblnowwyBJjzfwAEUzIihc/XBm2Rpnx8ydEXUCCBotLsV98RSJm g==;
X-CSE-ConnectionGUID: L1CycbiRSeW/sxEW17gyCA==
X-CSE-MsgGUID: 9g2GjaNHTTKNmC7dRfKE7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6528433"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6528433"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 08:39:40 -0800
X-CSE-ConnectionGUID: eIvEEJpyS/2IjSzC9Jtwew==
X-CSE-MsgGUID: ygs8iBuGRkSpMiuUHHP6yA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="8921317"
Received: from tilak-z690i-a-ultra-plus.iind.intel.com ([10.190.239.38])
 by orviesa010.jf.intel.com with ESMTP; 16 Dec 2026 08:39:37 -0800
From: tilak.tirumalesh.tangudu@intel.com
To: tilak.tirumalesh.tangudu@intel.com, intel-xe@lists.freedesktop.org,
 niranjana.vishwanathapura@intel.com, daniele.ceraolospurio@intel.com
Subject: [PATCH v3] drm/xe/guc: Handle context fatal error G2H notification
Date: Wed, 16 Dec 2026 22:07:13 +0530
Message-ID: <20261216163713.685068-1-tilak.tirumalesh.tangudu@intel.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
on a multi-queue context with more than one queue.

The notification carries the error type and the index of the primary
(Q0) context of the offending multi-queue group. Handle it as a memory
CAT error: mark the multi-queue group as reset and kick the timeout
handler of each of its queues, which takes the group off the hardware
and fails its jobs.

Unlike for a CAT error, the GuC hasn't reset the engine, so the group is
still running when it is marked as reset. The preempt fences of its
queues can then signal before the timeout handler has taken the group off
the hardware, as they already can for a queue that is killed or banned.
That is an existing problem of all these paths and will be fixed
separately.

Only the multi-queue watchdog timeout error type is defined for now;
other types are reserved and ignored.

v2:
 - Don't mark the multi-queue group as reset from the handler. The GuC
   leaves the context running, so ban the group and let the TDR disable
   it before any fences are signalled (Sashiko)
 - Return -EPROTO if the reported context isn't a multi-queue queue

v3:
 - Mark the group as reset and handle the notification like a CAT error
   (Niranjana). Note that the preempt fences can still signal before the
   group is off the hardware, as for killed and banned queues, which
   will be fixed separately (Sashiko)
 - Use the GuC name of the G2H in the KLV doc, note the GuC release that
   added the opt-in, say multi-queue instead of MultiQ, error out if the
   reported queue isn't a multi-queue primary and log the error at info
   level (Niranjana)

Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
---

The fixes for the earlier Sashiko findings on the timeout handler and
the preempt fences also cover killed and banned queues, so they will
follow as a separate series.

 drivers/gpu/drm/xe/abi/guc_actions_abi.h | 17 ++++++++
 drivers/gpu/drm/xe/abi/guc_klvs_abi.h    |  9 +++++
 drivers/gpu/drm/xe/xe_guc.c              | 10 +++++
 drivers/gpu/drm/xe/xe_guc_ct.c           |  4 ++
 drivers/gpu/drm/xe/xe_guc_submit.c       | 50 ++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_submit.h       |  2 +
 drivers/gpu/drm/xe/xe_trace.h            |  5 +++
 7 files changed, 97 insertions(+)

diff --git a/drivers/gpu/drm/xe/abi/guc_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_actions_abi.h
index 520b771906cd..650cf825b46f 100644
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
@@ -286,4 +287,20 @@ enum xe_guc_g2g_type {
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
+	 * Watchdog timeout error in a multi-queue context with more than one
+	 * active queue. ErrorContextIndex is the primary (Q0) context of the
+	 * multi-queue group.
+	 */
+	XE_GUC_CTX_FATAL_ERR_TYPE_MULTI_QUEUE_WATCHDOG_TIMEOUT = 0x1,
+};
+
 #endif
diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
index d6fa69f154b3..c3409b50b736 100644
--- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
@@ -176,6 +176,12 @@ enum  {
  *      from the CSB. If the check fails, the GuC removes the context, marks it
  *      as not runnable and notifies the driver via G2H message
  *      GUC_ACTION_GUC2HOST_CONTEXT_INVALID_SEMAPHORE_INSTRUCTION_FIELD.
+ *
+ * _`GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION` : 0x400B
+ *      Enable the GuC to send a GUC_ACTION_GUC2HOST_CONTEXT_FATAL_ERROR G2H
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
index 220103877413..753fbf6a2ef2 100644
--- a/drivers/gpu/drm/xe/xe_guc.c
+++ b/drivers/gpu/drm/xe/xe_guc.c
@@ -677,6 +677,16 @@ int xe_guc_opt_in_features_enable(struct xe_guc *guc)
 	    guc_to_gt(guc)->info.has_sem64)
 		klvs[count++] = PREP_GUC_KLV_TAG(OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK);
 
+	/*
+	 * The context fatal error notification opt-in was added in GuC
+	 * v70.84.0, which maps to compatibility version v1.47.0. Only
+	 * multi-queue contexts can report a fatal error, so skip GTs without
+	 * them.
+	 */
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
index a92d99026191..6e5e168cfcab 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -3761,6 +3761,56 @@ int xe_guc_exec_queue_cgp_context_error_handler(struct xe_guc *guc, u32 *msg,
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
+	if (type != XE_GUC_CTX_FATAL_ERR_TYPE_MULTI_QUEUE_WATCHDOG_TIMEOUT)
+		return 0;
+
+	q = g2h_exec_queue_lookup(guc, guc_id);
+	if (unlikely(!q))
+		return -EPROTO;
+
+	if (unlikely(!xe_exec_queue_is_multi_queue_primary(q))) {
+		xe_gt_err(gt, "Context fatal error: guc_id=%d is not a multi-queue primary",
+			  guc_id);
+		return -EPROTO;
+	}
+
+	xe_gt_info(gt,
+		   "Context fatal error: multi-queue watchdog timeout, class=%s, logical_mask=0x%x, guc_id=%d",
+		   xe_hw_engine_class_to_str(q->class), q->logical_mask, guc_id);
+
+	trace_xe_exec_queue_context_fatal_error(q);
+
+	/* Still on the HW: the timeout handler takes it off before fences signal */
+	xe_guc_exec_queue_reset_trigger_cleanup(q);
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

