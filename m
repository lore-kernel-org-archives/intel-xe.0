Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F382A606A330
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b8Icvb5E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7FA710EFA9;
	Tue, 29 Dec 2026 11:28:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BDE110ED9D
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543694; x=1830079694;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=JskH4Z5uyW96Q9XTK9GRkfu5MmatmiQfsaNuQtPM1Io=;
 b=b8Icvb5ECot7cZV5fw8k2lKSspNsz5AxluIqS4UDNPl1xpa7HAXyL6Y8
 LZqVwIdqF4fVyhHjdZI2Q95UbtC/zkyYBBx3H0t6V0sYGijgbczaz/OxR
 FY/k0rc6EyIcpyUjfckOXJg9/Uszan6G8xMpJqEHvHXzCIw7AIHdpjrx5
 /rNUXe+bSnq06eSEspuAhoibOvA9CYoiTxcSB6h0fu/TVFTgU03HUBJcU
 tnFU6Kvd7SW+Ve87A0M2j0IeFbby8AZsd8Arb40V5k4R2q4yaL7QsXd7b
 aESLk6tkSPVkvXE1+nwPdcLmMlCjmOlJoAQwcpwspk3Mnxowp2wd+kNej Q==;
X-CSE-ConnectionGUID: o7BPUQLxSwaEZ+GBQAJAbw==
X-CSE-MsgGUID: ib04+h8MRbOx3/LnJX9zMw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476596"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476596"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:28:13 -0800
X-CSE-ConnectionGUID: +cS3mCUiSImEoYOCHlLBpw==
X-CSE-MsgGUID: Hk34q8kMR7i7jss7HQ0k6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392438"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:28:12 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Subject: [RFC v3 09/11] drm/xe/guc: Handle debug state capture notifications
 for VFs
Date: Tue, 29 Dec 2026 16:57:55 +0530
Message-ID: <20261229112745.3342836-22-satyanarayana.k.v.p@intel.com>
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

GuC firmware sends GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE
notification when debug state capture data is available to a VF. Route
this notification through the existing GuC error capture handler and
process the VF-specific capture snapshot.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
V2 -> V3:
- Fixed review comments (Daniele & Sashiko).
- Updated commit message.

V1 -> V2:
- Used the same guc handler for both PF and VF (Daniele).
---
 drivers/gpu/drm/xe/abi/guc_log_abi.h |  97 ++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_capture.c  | 114 ++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_guc_ct.c       |   1 +
 3 files changed, 210 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/abi/guc_log_abi.h b/drivers/gpu/drm/xe/abi/guc_log_abi.h
index fbf212d59a40..f47e52881718 100644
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
+ *  +-------------------------------+ 36B       |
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
index 66ecd665eeb1..95fad3762090 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.c
+++ b/drivers/gpu/drm/xe/xe_guc_capture.c
@@ -1148,6 +1148,9 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
 {
 #define GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX	3
 
+	struct iosys_map *src = IS_SRIOV_VF(guc_to_xe(guc)) ?
+		&guc_to_gt(guc)->sriov.vf.debug.capture.bo->vmap :
+		&guc->log.bo->vmap;
 	int fill_size = 0, tries = GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX;
 	int copy_size, avail;
 
@@ -1172,7 +1175,7 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
 
 		/* Only copy to u32 aligned data */
 		copy_size = avail < bytes_needed ? avail - misaligned : bytes_needed;
-		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, &guc->log.bo->vmap,
+		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, src,
 				   buf->data_offset + buf->rd, copy_size);
 		buf->rd += copy_size;
 		fill_size += copy_size;
@@ -1497,6 +1500,102 @@ static int __guc_capture_flushlog_complete(struct xe_guc *guc)
 	return xe_guc_ct_send_g2h_handler(&guc->ct, action, ARRAY_SIZE(action));
 }
 
+static void guc_capture_process_output_vf(struct xe_guc *guc)
+{
+	struct guc_debug_snapshot_buffer_state_vf log_buf_state_local;
+	struct __guc_capture_bufstate buf;
+	struct xe_gt *gt = guc_to_gt(guc);
+	struct xe_bo *bo = gt->sriov.vf.debug.capture.bo;
+	u32 head_len = 0;
+	int ret;
+
+	xe_gt_assert(gt, xe_gt_sriov_vf_debug_log_supported(gt));
+
+	if (!bo)
+		return;
+
+	/*
+	 * Make a copy of the state structure, inside GuC log buffer
+	 * (which is uncached mapped), on the stack to avoid reading
+	 * from it multiple times.
+	 */
+	xe_map_memcpy_from(guc_to_xe(guc), &log_buf_state_local, &bo->vmap,
+			   0, sizeof(log_buf_state_local));
+
+	if (log_buf_state_local.flags & GUC_LOG_BUFFER_STATE_OVERFLOW)
+		xe_gt_sriov_notice(gt, "VF capture buffer overflow, data lost\n");
+
+	buf.size = log_buf_state_local.size;
+	buf.rd = log_buf_state_local.start_ptr;
+	buf.wr = log_buf_state_local.end_ptr;
+	buf.data_offset = XE_GUC_LOG_EVENT_DATA_OFFSET;
+
+	if (buf.rd == buf.wr &&
+	    !(log_buf_state_local.flags & GUC_LOG_BUFFER_STATE_FULL)) {
+		xe_gt_sriov_notice(gt, "State capture was notified with empty state\n");
+		return;
+	}
+
+	/*
+	 * VF snapshots wrap between capture groups. The diagrams show the
+	 * initial offsets. Save end_ptr in head_len, then read two ranges:
+	 *
+	 *   (1) Tail: buf.rd = start_ptr, buf.wr = wrap_offset
+	 *   (2) Head: buf.rd = 0,         buf.wr = head_len (end_ptr)
+	 *
+	 *               buf.wr        buf.rd
+	 * 0             end_ptr       start_ptr     wrap_offset   size
+	 * +-------------+-------------+-------------+-------------+
+	 * |  head (2)   |   unused    |  tail (1)   |    stale    |
+	 * +-------------+-------------+-------------+-------------+
+	 *
+	 * With FULL set and equal pointers, there is no gap:
+	 *
+	 *               buf.rd == buf.wr
+	 * 0             start_ptr == end_ptr        wrap_offset   size
+	 * +-------------+---------------------------+-------------+
+	 * |  head (2)   |         tail (1)          |    stale    |
+	 * +-------------+---------------------------+-------------+
+	 */
+	if (buf.rd >= buf.wr) {
+		head_len = buf.wr;
+		buf.wr = log_buf_state_local.wrap_offset;
+	}
+
+	if (unlikely(!buf.wr || buf.rd > buf.wr || buf.wr > buf.size ||
+		     buf.size > INT_MAX || (u64)buf.data_offset + buf.size > xe_bo_size(bo))) {
+		xe_gt_err(gt, "Invalid VF capture buffer: start=%u end=%u wrap=%u size=%u\n",
+			  buf.rd, log_buf_state_local.end_ptr, log_buf_state_local.wrap_offset,
+			  buf.size);
+		return;
+	}
+
+	if (!xe_guc_read_stopped(guc)) {
+		while (buf.rd < buf.wr || head_len) {
+			/*
+			 * Once the tail is exhausted, read [0, end_ptr).
+			 * Clear head_len to avoid wrapping a second time.
+			 */
+			if (buf.rd == buf.wr) {
+				buf.rd = 0;
+				buf.wr = head_len;
+				head_len = 0;
+			}
+
+			ret = guc_capture_extract_reglists(guc, &buf);
+			if (ret) {
+				xe_gt_dbg(gt, "Capture extraction failed:%d\n", ret);
+				break;
+			}
+		}
+	}
+
+	/* Make start_ptr same as end_ptr */
+	xe_map_wr(guc_to_xe(guc), &bo->vmap,
+		  offsetof(struct guc_debug_snapshot_buffer_state_vf,
+			   start_ptr), u32, log_buf_state_local.end_ptr);
+}
+
 static void __guc_capture_process_output(struct xe_guc *guc)
 {
 	unsigned int buffer_size, read_offset, write_offset, full_count;
@@ -1508,6 +1607,11 @@ static void __guc_capture_process_output(struct xe_guc *guc)
 	u32 log_buf_state_offset;
 	u32 src_data_offset;
 
+	if (IS_SRIOV_VF(guc_to_xe(guc))) {
+		guc_capture_process_output_vf(guc);
+		return;
+	}
+
 	log_buf_state_offset = sizeof(struct guc_log_buffer_state) * GUC_LOG_TYPE_STATE_CAPTURE;
 	src_data_offset = XE_GUC_LOG_STATE_CAPTURE_OFFSET;
 
@@ -2039,6 +2143,12 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
 		u16 guc_id = q->guc->id;
 		u32 lrca = xe_lrc_ggtt_addr(q->lrc[0]);
 
+		/*
+		 * If capture BO is not populated, do not look for capture nodes.
+		 */
+		if (!guc->capture)
+			goto out_no_capture;
+
 		/*
 		 * Look for a matching GuC reported error capture node from
 		 * the internal output link-list based on engine, guc id and
@@ -2053,6 +2163,8 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
 			}
 		}
 	}
+
+out_no_capture:
 	return NULL;
 }
 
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

