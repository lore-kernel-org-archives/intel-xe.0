Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5FB606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hqn69jvk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 206C710E19E;
	Wed, 16 Dec 2026 13:35:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 676EE1125A0
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797428101; x=1828964101;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=7lCybyt0LQ07jckoDNOy2WhSc4IKW6DnwhqZAVDiUDc=;
 b=Hqn69jvks47BH9ZTIYE5EBfAu9buUhEq9wDlFzp9jmHy+Sd0puH9wyeA
 eVt18ygST8dT9ZRYN0lWzdFLWtYq5QzBkQRxoGyOXRdi9HYZ0Za0VQi21
 /1Wc2qxgbNFl/ciROKzojNzMAY2gcf6q4mM0qfWaWqyZTg/p/VABzlARf
 ImRxzXse0r4ZyKxdByX5ltN7ggeRLPWtkdQZ4vb816id8yBFgs20EvTW8
 R+Y08AnfiLfcx+sMiKsEhcegnhFvLsq8OblCIXvYNeSrzdA2p7RLVCVdP
 VeiqYDnvJDdXblZeVSyv7xXa9EAM6JRD5zSsKPLpqzcYMaA+yLnqhv/Us w==;
X-CSE-ConnectionGUID: GurovLe4R16N0gh0YIo3IQ==
X-CSE-MsgGUID: meAiD/77R16L4HCHoUZuvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6418767"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6418767"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:35:01 -0800
X-CSE-ConnectionGUID: ekYX0pvNTUGrAfQ8GU3w9g==
X-CSE-MsgGUID: 39QFoaZFSeSSMLtsxp9WRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19069397"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:34:59 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC 13/15] drm/xe/guc: Handle GuC debug state capture notification
 for VF
Date: Wed, 16 Dec 2026 19:04:40 +0530
Message-ID: <20261216133426.526063-30-satyanarayana.k.v.p@intel.com>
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

GuC sends debug state capture notification to a VF when data is ready.
Install a new handler to process this notification and extract the error
state capture data.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

---
V1 -> V2:
- Used the same guc handler for both PF and VF (Daniele).
---
 drivers/gpu/drm/xe/abi/guc_log_abi.h | 97 +++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_capture.c  | 52 ++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_capture.h  |  1 +
 drivers/gpu/drm/xe/xe_guc_ct.c       |  1 +
 4 files changed, 149 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/abi/guc_log_abi.h b/drivers/gpu/drm/xe/abi/guc_log_abi.h
index fbf212d59a40..31d353b6d426 100644
--- a/drivers/gpu/drm/xe/abi/guc_log_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_log_abi.h
@@ -9,7 +9,7 @@
 #include <linux/types.h>
 
 /**
- * DOC: GuC Log buffer Layout
+ * DOC: GuC Log buffer Layout for native / PF
  *
  * The in-memory log buffer layout is as follows::
  *
@@ -42,6 +42,44 @@
  *  +===============================+ Total: GUC_LOG_SIZE
  */
 
+/**
+ * DOC: GuC Log buffer and capture dump state Layout for VF
+ *
+ * The in-memory log buffer layout is as follows::
+ *
+ *  +===============================+         0000h
+ *  |       Debug state header      |           ^
+ *  +-------------------------------+ 32B       |
+ *  |                               |           |
+ *  |           Reserved            |           4KB
+ *  |                               |           |
+ *  |                               |           v
+ *  +===============================+ <--- EVENT_DATA_OFFSET
+ *  |                               |           ^
+ *  |                               |           |
+ *  |                               |           |
+ *  |     Event logs(raw data)      | EVENT_DATA_BUFFER_SIZE
+ *  |                               |           |
+ *  |                               |           |
+ *  |                               |           v
+ *  +===============================+ Total: GUC_LOG_SIZE
+ *
+ *  +===============================+         0000h
+ *  |    Crash dump state header    |           ^
+ *  +-------------------------------+ 32B       |
+ *  |                               |           |
+ *  |            Reserved           |           4KB
+ *  |                               |           |
+ *  |                               |           v
+ *  +===============================+ <--- STATE_CAPTURE_OFFSET
+ *  |                               |           ^
+ *  |                               |           |
+ *  | Error state capture(raw data) | STATE_CAPTURE_BUFFER_SIZE
+ *  |                               |           |
+ *  |                               |           v
+ *  +===============================+ Total: STATE_CAPTURE_SIZE
+ */
+
 /* GuC logging buffer types */
 enum guc_log_type {
 	GUC_LOG_TYPE_EVENT_DATA,
@@ -106,4 +144,61 @@ struct guc_log_buffer_state {
 	u32 version;
 } __packed;
 
+/**
+ * struct guc_debug_snapshot_buffer_state_vf - guc debug capture snapshot
+ *
+ * Below state structure is used for coordination of retrieval of debug state
+ * capture of debug state from GuC firmware. This is a circular buffer where
+ * start_ptr points to the oldest valid byte and end_ptr points to one past
+ * the newest valid byte. In case if the buffer has wrapped around, wrap_offset
+ * indicates the byte offset one past the last valid byte before the wraparound.
+ * The flags field indicates whether the buffer is full or if an overflow has
+ * occurred. The log_entry_version field indicates the version of the log entry
+ * format.
+ */
+struct guc_debug_snapshot_buffer_state_vf {
+	/** @marker: buffer state start marker */
+	u32 marker[2];
+	/** @version: The version of the this structure */
+	struct {
+		/** @version.minor: Minor version number  */
+		u32 minor:8;
+		/** @version.major: Major version number */
+		u32 major:8;
+		/** @version.reserved: Reserved for future use */
+		u32 reserved:16;
+	} __packed version;
+	/**
+	 * @start_ptr: Byte offset of the first (oldest) valid byte of data
+	 * in the data region.
+	 */
+	u32 start_ptr;
+	/**
+	 * @end_ptr: Byte offset one past the last (newest) valid byte of data
+	 * in the data region.
+	 */
+	u32 end_ptr;
+	/** @size: Log buffer size in bytes */
+	u32 size;
+	/**
+	 * @wrap_offset: wraparound offset.
+	 * Byte offset one past the last valid byte of data before a wraparound.
+	 * If start_ptr >= end_ptr, the valid data is [start_ptr, wrap_offset)
+	 * followed by [0, end_ptr).
+	 */
+	u32 wrap_offset;
+	/**
+	 * @flags: Buffer full or overflow.
+	 * full: When set, start_ptr == end_ptr means the region is full.
+	 * When clear, start_ptr == end_ptr means the region is empty.
+	 * overflow: When set, unread data was overwritten before the snapshot
+	 * was taken, so data has been lost.
+	 */
+	u32 flags;
+#define        GUC_LOG_BUFFER_STATE_FULL       BIT(0)
+#define        GUC_LOG_BUFFER_STATE_OVERFLOW   BIT(1)
+	/** @log_entry_version: The Guc-Log-Entry format version */
+	u32 log_entry_version;
+} __packed;
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
index 57ebd1129818..ea47aa3ee35c 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.c
+++ b/drivers/gpu/drm/xe/xe_guc_capture.c
@@ -1153,6 +1153,9 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
 {
 #define GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX	3
 
+	struct iosys_map *src = IS_SRIOV_VF(guc_to_xe(guc)) ?
+		&guc_to_gt(guc)->sriov.vf.debug_log.capture.bo->vmap :
+		&guc->log.bo->vmap;
 	int fill_size = 0, tries = GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX;
 	int copy_size, avail;
 
@@ -1177,7 +1180,7 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
 
 		/* Only copy to u32 aligned data */
 		copy_size = avail < bytes_needed ? avail - misaligned : bytes_needed;
-		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, &guc->log.bo->vmap,
+		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, src,
 				   buf->data_offset + buf->rd, copy_size);
 		buf->rd += copy_size;
 		fill_size += copy_size;
@@ -1502,6 +1505,48 @@ static int __guc_capture_flushlog_complete(struct xe_guc *guc)
 	return xe_guc_ct_send_g2h_handler(&guc->ct, action, ARRAY_SIZE(action));
 }
 
+static void guc_capture_process_output_vf(struct xe_guc *guc)
+{
+	struct guc_debug_snapshot_buffer_state_vf log_buf_state_local;
+	struct xe_uc *uc = container_of(guc, typeof(*uc), guc);
+	u32 src_data_offset = XE_GUC_LOG_EVENT_DATA_OFFSET;
+	struct __guc_capture_bufstate buf;
+	struct xe_gt *gt = guc_to_gt(guc);
+	int ret;
+
+	xe_gt_assert(gt, xe_gt_sriov_vf_debug_log_supported(gt));
+	xe_gt_assert(gt, gt->sriov.vf.debug_log.capture.bo);
+	xe_gt_assert(gt, gt->sriov.vf.debug_log.capture.enabled);
+
+	/*
+	 * Make a copy of the state structure, inside GuC log buffer
+	 * (which is uncached mapped), on the stack to avoid reading
+	 * from it multiple times.
+	 */
+	xe_map_memcpy_from(guc_to_xe(guc), &log_buf_state_local,
+			   &gt->sriov.vf.debug_log.capture.bo->vmap,
+			   0,
+			   sizeof(struct guc_debug_snapshot_buffer_state_vf));
+
+	buf.size = log_buf_state_local.size;
+	buf.rd = log_buf_state_local.start_ptr;
+	buf.wr = log_buf_state_local.end_ptr;
+	buf.data_offset = src_data_offset;
+
+	if (!xe_guc_read_stopped(guc)) {
+		do {
+			ret = guc_capture_extract_reglists(guc, &buf);
+			if (ret && ret != -ENODATA)
+				xe_gt_dbg(guc_to_gt(guc), "Capture extraction failed:%d\n", ret);
+		} while (ret >= 0);
+	}
+
+	/* Make start_ptr same as end_ptr */
+	xe_map_wr(guc_to_xe(guc), &gt->sriov.vf.debug_log.capture.bo->vmap,
+		  offsetof(struct guc_debug_snapshot_buffer_state_vf,
+			   start_ptr), u32, log_buf_state_local.end_ptr);
+}
+
 static void __guc_capture_process_output(struct xe_guc *guc)
 {
 	unsigned int buffer_size, read_offset, write_offset, full_count;
@@ -1513,6 +1558,11 @@ static void __guc_capture_process_output(struct xe_guc *guc)
 	u32 log_buf_state_offset;
 	u32 src_data_offset;
 
+	if (IS_SRIOV_VF(guc_to_xe(guc))) {
+		guc_capture_process_output_vf(guc);
+		return;
+	}
+
 	log_buf_state_offset = sizeof(struct guc_log_buffer_state) * GUC_LOG_TYPE_STATE_CAPTURE;
 	src_data_offset = XE_GUC_LOG_STATE_CAPTURE_OFFSET;
 
diff --git a/drivers/gpu/drm/xe/xe_guc_capture.h b/drivers/gpu/drm/xe/xe_guc_capture.h
index cf33d40ddcfa..5194294c57eb 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.h
+++ b/drivers/gpu/drm/xe/xe_guc_capture.h
@@ -60,5 +60,6 @@ void xe_guc_capture_steered_list_init(struct xe_guc *guc);
 void xe_guc_capture_put_matched_nodes(struct xe_guc *guc);
 int xe_guc_capture_init(struct xe_guc *guc);
 int xe_guc_capture_vf_init(struct xe_guc *guc);
+int xe_guc_capture_vf_handler(struct xe_guc *guc, u32 *msg, u32 len);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
index 7b0f49cc4229..aff6a3ce88be 100644
--- a/drivers/gpu/drm/xe/xe_guc_ct.c
+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
@@ -1858,6 +1858,7 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
 		/* Selftest only at the moment */
 		break;
 	case XE_GUC_ACTION_STATE_CAPTURE_NOTIFICATION:
+	case GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE:
 		ret = xe_guc_error_capture_handler(guc, payload, adj_len);
 		break;
 	case XE_GUC_ACTION_NOTIFY_FLUSH_LOG_BUFFER_TO_FILE:
-- 
2.53.0

