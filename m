Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B517606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IDu2OdxU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A25A10ED58;
	Wed, 16 Dec 2026 13:35:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 421421128D3
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:34:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428091; x=1828964091;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=pbXPDS7hqRnr1q1q+Nm7Bn6sFVzQS7LTF5hN8oxNCks=;
 b=IDu2OdxU3di4vq8tW6EO+f7zR7atOFNoTfPAlZcbOtK21CDvwsGywlZc
 8j2vC7pGtxhvurUp71QRL8Z5qg8Kv5T3NRf8LzoYAJvBywvYqwkcQ9feo
 eRiLjXO+0lqHqWGtP+VlseucinSutlQQ2LnsFssVui8Hhmmm0HQiMjR2h
 unUk83+5eckWGdzcT7D5vPzjCHhX6+LuDa7QCTyhpWVVUl8+7WWqqvy04
 ueMPicoV1OmqTlF8/j5mp0riklY252UqQa2w9RrrLMjwAq51A0A+yMEPf
 ziw4N8BoBQge46T1kpbp0nfPAvjUbJjqBmJlycQwtZxNFchOyNwpOO4b0 A==;
X-CSE-ConnectionGUID: NqdVORgaRZ+V1TbV5wdtUg==
X-CSE-MsgGUID: +MeYL3c4RjCJH0EmrDpVMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418746"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418746"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:34:51 -0800
X-CSE-ConnectionGUID: oNKiQDpQQa6xUbin5ZotNA==
X-CSE-MsgGUID: pAvq9brdRTSzoOK+xt3BtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069372"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:49 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 08/15] drm/xe/guc: Request GuC log snapshots from VFs
Date: Wed, 16 Dec 2026 19:04:35 +0530
Message-ID: <20261216133426.526063-25-satyanarayana.k.v.p@intel.com>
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

Expose guc_log debugfs option for VF as well as GuC log can be captured
from VF now. Guc log can be captured either by using CTB or by using MMIO
when CTB is unavailable. Since we need to wait for GuC's response, there
is a timeout of 2 seconds both in case of CTB and MMIO.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

---
V1 -> V2:
- Use the same guc_log option for both PF and VF (Daniele)
---
 drivers/gpu/drm/xe/xe_guc_ct.c        |   3 +
 drivers/gpu/drm/xe/xe_guc_debugfs.c   |   5 +-
 drivers/gpu/drm/xe/xe_guc_log.c       | 176 +++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_log.h       |   5 +-
 drivers/gpu/drm/xe/xe_guc_log_types.h |   6 +
 5 files changed, 188 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
index 121955ac4abf..7b0f49cc4229 100644
--- a/drivers/gpu/drm/xe/xe_guc_ct.c
+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
@@ -1891,6 +1891,9 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
 	case GUC_ACTION_GUC2PF_ADVERSE_EVENT:
 		ret = xe_gt_sriov_pf_monitor_process_guc2pf(gt, hxg, hxg_len);
 		break;
+	case GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY:
+		ret = xe_guc_log_vf_handler(&guc->log, payload, adj_len);
+		break;
 	case XE_GUC_ACTION_NOTIFY_CRASH_DUMP_POSTED:
 		guc_handle_crash_dump_msg(ct);
 		break;
diff --git a/drivers/gpu/drm/xe/xe_guc_debugfs.c b/drivers/gpu/drm/xe/xe_guc_debugfs.c
index 2f23119686d4..cf87ef6af748 100644
--- a/drivers/gpu/drm/xe/xe_guc_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_guc_debugfs.c
@@ -76,8 +76,7 @@ static int guc_debugfs_show(struct seq_file *m, void *data)
 
 static int guc_log(struct xe_guc *guc, struct drm_printer *p)
 {
-	xe_guc_log_print(&guc->log, p);
-	return 0;
+	return xe_guc_log_print(&guc->log, p);
 }
 
 static int guc_log_lfd(struct xe_guc *guc, struct drm_printer *p)
@@ -112,6 +111,7 @@ static int guc_pc(struct xe_guc *guc, struct drm_printer *p)
 static const struct drm_info_list vf_safe_debugfs_list[] = {
 	{ "guc_info", .show = guc_debugfs_show, .data = xe_guc_print_info },
 	{ "guc_ctb", .show = guc_debugfs_show, .data = guc_ctb },
+	{ "guc_log", .show = guc_debugfs_show, .data = guc_log },
 };
 
 /* For GuC debugfs files that require the SLPC support */
@@ -121,7 +121,6 @@ static const struct drm_info_list slpc_debugfs_list[] = {
 
 /* everything else should be added here */
 static const struct drm_info_list pf_only_debugfs_list[] = {
-	{ "guc_log", .show = guc_debugfs_show, .data = guc_log },
 	{ "guc_log_lfd", .show = guc_debugfs_show, .data = guc_log_lfd },
 	{ "guc_log_dmesg", .show = guc_debugfs_show, .data = guc_log_dmesg },
 };
diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index 44898ad139a4..a3155978b251 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -13,6 +13,7 @@
 #include <linux/utsname.h>
 #include <drm/drm_managed.h>
 
+#include "abi/guc_actions_sriov_abi.h"
 #include "abi/guc_lfd_abi.h"
 #include "regs/xe_guc_regs.h"
 #include "xe_bo.h"
@@ -22,6 +23,7 @@
 #include "xe_gt_sriov_printk.h"
 #include "xe_gt_types.h"
 #include "xe_guc.h"
+#include "xe_guc_ct.h"
 #include "xe_map.h"
 #include "xe_mmio.h"
 #include "xe_module.h"
@@ -224,8 +226,15 @@ struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log,
 
 	snapshot->ktime = ktime_get_boottime_ns();
 	snapshot->level = log->level;
-	snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
-	snapshot->ver_want = guc->fw.versions.wanted;
+
+	if (!IS_SRIOV_VF(xe)) {
+		snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
+		snapshot->ver_want = guc->fw.versions.wanted;
+	} else {
+		snapshot->ver_found = gt->sriov.vf.guc_version;
+		snapshot->ver_want = gt->sriov.vf.wanted_guc_version;
+	}
+
 	snapshot->path = guc->fw.path;
 
 	return snapshot;
@@ -781,15 +790,67 @@ void xe_guc_log_print_dmesg(struct xe_guc_log *log)
 	drm_printf(&lp, "Done.\n");
 }
 
+static size_t guc_log_vf_size(struct xe_guc_log *log)
+{
+	return xe_guc_log_vf_supported(log) ? xe_bo_size(log->bo) : 0;
+}
+
+static int guc_log_vf_capture(struct xe_guc_log *log, struct drm_printer *p)
+{
+	size_t size = guc_log_vf_size(log);
+	struct seq_file *m = p->arg;
+	char *buf;
+
+	if (!IS_SRIOV_VF(log_to_xe(log)))
+		return 0;
+
+	size = guc_log_vf_size(log);
+	if (!size) {
+		drm_printf(p, "GuC log capture from VF is not supported!!!\n");
+		return -EOPNOTSUPP;
+	}
+
+#if IS_ENABLED(CONFIG_DRM_XE_COMPRESS_DUMP)
+	size = max(size, zstd_compress_bound(size));
+#endif
+
+	/*
+	 * Check the remaining space before asking the GuC to copy the log.
+	 * seq_file treats an exactly full buffer as overflow. Mark it as
+	 * overflowed and return -EFBIG to skip capture on this pass rather
+	 * than request a new snapshot each time seq_file grows the buffer.
+	 */
+	if (seq_get_buf(m, &buf) <= size) {
+		seq_commit(m, -1);
+		return -EFBIG;
+	}
+
+	return xe_guc_log_vf_request_snapshot(log);
+}
 /**
  * xe_guc_log_print - dump a copy of the GuC log to some useful location
  * @log: GuC log structure
  * @p: the printer object to output to
  */
-void xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p)
+int xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p)
 {
 	struct xe_guc_log_snapshot *snapshot;
 	struct xe_gt *gt = log_to_gt(log);
+	int err;
+
+	err = guc_log_vf_capture(log, p);
+	if (err == -EOPNOTSUPP || err == -EFBIG) {
+		/*
+		 * Unsupported capture has already printed a message. On -EFBIG,
+		 * return success so seq_file retries the overflowed buffer
+		 * instead of passing the error to the reader.
+		 */
+		return 0;
+	} else if (err) {
+		/* Error during Guc Log capture. So, just return from here */
+		drm_printf(p, "Capturing Guc log failed with error: %d\n", err);
+		return 0;
+	}
 
 	drm_printf(p, "**** GuC Log ****\n");
 
@@ -797,6 +858,8 @@ void xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p)
 	drm_printf(p, "CS reference clock: %u\n", gt->info.reference_clock);
 	xe_guc_log_snapshot_print(snapshot, p, gt);
 	xe_guc_log_snapshot_free(snapshot);
+
+	return 0;
 }
 
 /**
@@ -863,10 +926,20 @@ int xe_guc_log_init(struct xe_guc_log *log)
 	struct xe_tile *tile = gt_to_tile(gt);
 	size_t size = guc_log_size(gt);
 	struct xe_bo *bo;
+	int err;
 
 	if (!size)
 		return 0;
 
+	if (IS_SRIOV_VF(xe)) {
+		err = drmm_mutex_init(&xe->drm, &log->vf_log_capture_lock);
+		if (err) {
+			gt->sriov.vf.debug_log.guc_log_enabled = false;
+			return err;
+		}
+		init_completion(&log->vf_log_ready);
+	}
+
 	bo = xe_managed_bo_create_pin_map(xe, tile, size,
 					  XE_BO_FLAG_SYSTEM |
 					  XE_BO_FLAG_GGTT |
@@ -938,3 +1011,100 @@ int xe_guc_log_init_vf(struct xe_guc_log *log)
 
 	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
 }
+
+/**
+ * xe_guc_log_vf_handler - Handle GuC notifications for VF log messages
+ * @log: The log object.
+ * @msg: The message received from the GuC.
+ * @len: The length of the message.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len)
+{
+	xe_gt_assert(log_to_gt(log), IS_SRIOV_VF(log_to_xe(log)));
+
+	if (READ_ONCE(log->vf_log_ready.done))
+		complete(&log->vf_log_ready);
+
+	return 0;
+}
+
+static int guc_log_vf_request_snapshot_mmio_locked(struct xe_guc_log *log)
+{
+	struct xe_guc *guc = log_to_guc(log);
+	struct xe_gt *gt = log_to_gt(log);
+	int ret;
+	u32 request[GUC_HXG_REQUEST_MSG_MIN_LEN] = {
+		FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
+			FIELD_PREP(GUC_HXG_MSG_0_TYPE,  GUC_HXG_TYPE_REQUEST) |
+			FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
+				   GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO),
+	};
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+	xe_gt_info(gt, "Requesting Guc log using MMIO mode\n");
+
+	ret = xe_guc_mmio_send(guc, request, ARRAY_SIZE(request));
+
+	return ret > 0 ? -EPROTO : ret;
+}
+
+#define GUC_LOG_VF_READY_TIMEOUT	(2 * HZ)
+static int guc_log_vf_request_snapshot_ct_locked(struct xe_guc_log *log)
+{
+	struct xe_guc *guc = log_to_guc(log);
+	struct xe_gt *gt = log_to_gt(log);
+	int ret;
+	u32 action[] = {
+		GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS,
+	};
+
+	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
+	xe_gt_info(gt, "Requesting Guc log using CTB mode\n");
+
+	reinit_completion(&log->vf_log_ready);
+	ret = xe_guc_ct_send(&guc->ct, action, ARRAY_SIZE(action), 0, 0);
+	if (ret < 0) {
+		xe_gt_err(gt, "Failed to request GuC log snapshot from GuC: %d\n", ret);
+		return ret;
+	}
+
+	ret = wait_for_completion_interruptible_timeout(&log->vf_log_ready,
+							GUC_LOG_VF_READY_TIMEOUT);
+	if (ret == -ERESTARTSYS) {
+		xe_gt_err(gt, "Guc log capture is interrupted!\n");
+		return -ERESTART;
+	} else if (ret) {
+		xe_gt_err(gt, "Timedout waiting for Guc log capture!\n");
+		return -ETIMEDOUT;
+	}
+	return 0;
+}
+
+/**
+ * xe_guc_log_vf_request_snapshot - Request GuC log from the VF.
+ * @log: The log object.
+ *
+ * If CTB mode is enabled, it will use the CTB method; otherwise,
+ * it will use MMIO.
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log)
+{
+	struct xe_guc *guc = log_to_guc(log);
+
+	xe_gt_assert(guc_to_gt(guc), IS_SRIOV_VF(guc_to_xe(guc)));
+
+	if (!xe_guc_log_vf_supported(log))
+		return 0;
+
+	guard(mutex)(&log->vf_log_capture_lock);
+
+	if (xe_guc_ct_enabled(&guc->ct))
+		return guc_log_vf_request_snapshot_ct_locked(log);
+	else
+		return guc_log_vf_request_snapshot_mmio_locked(log);
+}
+
diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
index 48114580c18f..05665b7574ab 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.h
+++ b/drivers/gpu/drm/xe/xe_guc_log.h
@@ -56,7 +56,7 @@ struct xe_gt;
 #define GUC_LOG_LEVEL_MAX GUC_VERBOSITY_TO_LOG_LEVEL(GUC_LOG_VERBOSITY_MAX)
 
 int xe_guc_log_init(struct xe_guc_log *log);
-void xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p);
+int xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p);
 void xe_guc_log_print_lfd(struct xe_guc_log *log, struct drm_printer *p);
 void xe_guc_log_print_dmesg(struct xe_guc_log *log);
 struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log, bool atomic);
@@ -83,4 +83,7 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
 
 bool xe_guc_log_vf_supported(struct xe_guc_log *log);
 int xe_guc_log_init_vf(struct xe_guc_log *log);
+int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len);
+int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log);
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc_log_types.h b/drivers/gpu/drm/xe/xe_guc_log_types.h
index a38e9619c95d..cce96b35a7e0 100644
--- a/drivers/gpu/drm/xe/xe_guc_log_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_log_types.h
@@ -6,6 +6,8 @@
 #ifndef _XE_GUC_LOG_TYPES_H_
 #define _XE_GUC_LOG_TYPES_H_
 
+#include <linux/completion.h>
+#include <linux/mutex.h>
 #include <linux/types.h>
 #include "abi/guc_log_abi.h"
 
@@ -72,6 +74,10 @@ struct xe_guc_log {
 		u32 overflow;
 		u32 flush;
 	} stats[GUC_LOG_BUFFER_TYPE_MAX];
+	/** @vf_log_capture_lock: serializes VF log requests. */
+	struct mutex vf_log_capture_lock;
+	/** @vf_log_ready: signalled when GuC notifies the VF that log is ready */
+	struct completion vf_log_ready;
 };
 
 #endif
-- 
2.53.0

