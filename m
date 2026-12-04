Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACCC606A32D
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 14:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TQ9KlJtn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52FE3112FF8;
	Fri,  4 Dec 2026 14:47:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DF86112FE9
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 14:47:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796395660; x=1827931660;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=jWxONdfjwcpRmX4fOdG70kqnJejK2SkM4ADzDv8Xvnw=;
 b=TQ9KlJtn1pNg9rf/X4Q0AIbWX6oDACeFzrlDwb3gkszQp5ICjAnQL/u4
 NdSVLdbLrxQvKresmEmWaB0YcHVC/8qaq21m3Z26x5u3xr0PGS9SuEVr8
 6VYWuVKBIiJ9T20p0p3XTiqJq+5Nk+gQV2smzve6Tt4BIBHBRNRBknaDs
 sbh5a2m9GL1bt0JzAp399gojNiaufvwAOhFrXyqBb22WrcjTDzX1w/BwZ
 rnaZY5eTRUH9B7i7rjmKd64yMp3/qve/wmfyVc9p7CsdD3VwhMqy5FhNm
 XKETYJYX4VpjU15cavSt949dZWJ6UVeMaw56BBDzLsaOjEQv33mw2bfPt A==;
X-CSE-ConnectionGUID: 9x4n34lnTa+Q0fqSOSyyVQ==
X-CSE-MsgGUID: oE47IEOPRh+4Bhtve/jH1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5235302"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5235302"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:47:39 -0800
X-CSE-ConnectionGUID: QNMsCGvBQqGE/Vu+1baVow==
X-CSE-MsgGUID: Rs3k4jAeQlyy87Lxe4zaWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14095759"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by orviesa002.jf.intel.com with ESMTP; 04 Dec 2026 06:47:38 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: daniele.ceraolospurio@intel.com,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [RFC 11/11] drm/xe/guc: Process VF GuC error state captures
Date: Fri,  4 Dec 2026 20:17:24 +0530
Message-ID: <20261204144712.3520695-24-satyanarayana.k.v.p@intel.com>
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

Process the debug error state capture snapshot received from GuC for a VF.
Initialize the capture preallocated nodes for VFs and allow coredump
matching and engine snapshot collection to consume captures reported
for VF queues.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
---
 drivers/gpu/drm/xe/abi/guc_log_abi.h | 97 +++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_devcoredump.c  |  4 ++
 drivers/gpu/drm/xe/xe_guc_capture.c  | 76 +++++++++++++++++++---
 3 files changed, 168 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/abi/guc_log_abi.h b/drivers/gpu/drm/xe/abi/guc_log_abi.h
index fbf212d59a40..58706b0e80c4 100644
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
+ *  +===============================+	      0000h
+ *  |       Debug state header      |		^
+ *  +-------------------------------+ 32B	|
+ *  |                               |           |
+ *  |           Reserved            |		4KB
+ *  |                               |           |
+ *  |                               |		v
+ *  +===============================+ <--- EVENT_DATA_OFFSET
+ *  |                               |		^
+ *  |                               |		|
+ *  |                               |		|
+ *  |     Event logs(raw data)      | EVENT_DATA_BUFFER_SIZE
+ *  |                               |		|
+ *  |                               |		|
+ *  |                               |		v
+ *  +===============================+ Total: GUC_LOG_SIZE
+ *
+ *  +===============================+	      0000h
+ *  |    Crash dump state header    |		^
+ *  +-------------------------------+ 32B	|
+ *  |                               |		|
+ *  |            Reserved           |		4KB
+ *  |                               |		|
+ *  |                               |		v
+ *  +===============================+ <--- STATE_CAPTURE_OFFSET
+ *  |                               |		^
+ *  |                               |		|
+ *  | Error state capture(raw data) | STATE_CAPTURE_BUFFER_SIZE
+ *  |                               |		|
+ *  |                               |		v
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
+	struct version {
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
+#define	GUC_LOG_BUFFER_STATE_FULL	BIT(0)
+#define	GUC_LOG_BUFFER_STATE_OVERFLOW	BIT(1)
+	/** @log_entry_version: The Guc-Log-Entry format version */
+	u32 log_entry_version;
+} __packed;
+
 #endif
diff --git a/drivers/gpu/drm/xe/xe_devcoredump.c b/drivers/gpu/drm/xe/xe_devcoredump.c
index 7634246d7725..c9768842c643 100644
--- a/drivers/gpu/drm/xe/xe_devcoredump.c
+++ b/drivers/gpu/drm/xe/xe_devcoredump.c
@@ -678,6 +678,10 @@ static void devcoredump_snapshot(struct xe_devcoredump *coredump,
 
 	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FORCEWAKE_ALL);
 
+	/* We need request GuC log and keep it ready in the buffer */
+	if (xe_guc_log_vf_supported(&guc->log))
+		xe_guc_log_vf_request_snapshot(&guc->log);
+
 	cookie = dma_fence_begin_signalling();
 
 	other_gt = gt->tile->media_gt == gt ? gt->tile->primary_gt
diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
index 7e3b1bb23433..45bbc7cd4893 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.c
+++ b/drivers/gpu/drm/xe/xe_guc_capture.c
@@ -1151,6 +1151,8 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
 {
 #define GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX	3
 
+	struct iosys_map *src = IS_SRIOV_VF(guc_to_xe(guc)) ?
+		&guc->ads.bo->vmap : &guc->log.bo->vmap;
 	int fill_size = 0, tries = GUC_CAPTURE_LOG_BUF_COPY_RETRY_MAX;
 	int copy_size, avail;
 
@@ -1175,7 +1177,7 @@ guc_capture_log_remove_bytes(struct xe_guc *guc, struct __guc_capture_bufstate *
 
 		/* Only copy to u32 aligned data */
 		copy_size = avail < bytes_needed ? avail - misaligned : bytes_needed;
-		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, &guc->log.bo->vmap,
+		xe_map_memcpy_from(guc_to_xe(guc), out + fill_size, src,
 				   buf->data_offset + buf->rd, copy_size);
 		buf->rd += copy_size;
 		fill_size += copy_size;
@@ -1581,6 +1583,60 @@ static void __guc_capture_process_output(struct xe_guc *guc)
 	__guc_capture_flushlog_complete(guc);
 }
 
+static void guc_capture_process_output_vf(struct xe_guc *guc)
+{
+	struct guc_debug_snapshot_buffer_state_vf log_buf_state_local;
+	struct xe_uc *uc = container_of(guc, typeof(*uc), guc);
+	struct __guc_capture_bufstate buf;
+	u32 log_buf_state_offset;
+	u32 src_data_offset;
+	int ret;
+
+	log_buf_state_offset = 0;
+	src_data_offset = XE_GUC_LOG_EVENT_DATA_OFFSET;
+
+	/*
+	 * Make a copy of the state structure, inside GuC log buffer
+	 * (which is uncached mapped), on the stack to avoid reading
+	 * from it multiple times.
+	 */
+	xe_map_memcpy_from(guc_to_xe(guc), &log_buf_state_local, &guc->ads.bo->vmap,
+			   log_buf_state_offset, sizeof(struct guc_debug_snapshot_buffer_state_vf));
+
+	xe_gt_dbg(guc_to_gt(guc),
+		  "vf log-state: markers = 0x%08x,0x%08x ver = %u.%u start = 0x%08x end = 0x%08x\n",
+		  log_buf_state_local.marker[0], log_buf_state_local.marker[1],
+		  log_buf_state_local.version.major, log_buf_state_local.version.minor,
+		  log_buf_state_local.start_ptr, log_buf_state_local.end_ptr);
+	xe_gt_dbg(guc_to_gt(guc),
+		  "size = 0x%08x wrap = 0x%08x flags = 0x%08x logver = 0x%08x\n",
+		  log_buf_state_local.size, log_buf_state_local.wrap_offset,
+		  log_buf_state_local.flags, log_buf_state_local.log_entry_version);
+
+	/* Overflow and full count are for the dump parser. */
+	xe_gt_dbg(guc_to_gt(guc), "vf log-state: overflow = %lu full = %lu\n",
+		  FIELD_GET(GUC_LOG_BUFFER_STATE_FULL, log_buf_state_local.flags),
+		  FIELD_GET(GUC_LOG_BUFFER_STATE_OVERFLOW, log_buf_state_local.flags));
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
+	xe_map_wr(guc_to_xe(guc), &guc->ads.bo->vmap,
+		  log_buf_state_offset + offsetof(struct guc_debug_snapshot_buffer_state_vf,
+						  start_ptr), u32, log_buf_state_local.end_ptr);
+}
+
 /*
  * xe_guc_capture_process - Process GuC register captured data
  * @guc: The GuC object
@@ -1593,7 +1649,14 @@ static void __guc_capture_process_output(struct xe_guc *guc)
  */
 void xe_guc_capture_process(struct xe_guc *guc)
 {
-	if (guc->capture)
+	if (!guc->capture) {
+		xe_gt_warn(guc_to_gt(guc), "GuC capture not initialized\n");
+		return;
+	}
+
+	if (IS_SRIOV_VF(guc_to_xe(guc)))
+		guc_capture_process_output_vf(guc);
+	else
 		__guc_capture_process_output(guc);
 }
 
@@ -2024,9 +2087,6 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
 	if (!xe_device_uc_enabled(xe))
 		return NULL;
 
-	if (IS_SRIOV_VF(xe))
-		return NULL;
-
 	ss = &xe->devcoredump.snapshot;
 	if (ss->matched_node && ss->matched_node->source == XE_ENGINE_CAPTURE_SOURCE_GUC)
 		return ss->matched_node;
@@ -2079,9 +2139,6 @@ xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q)
 	enum xe_hw_engine_id id;
 	u32 adj_logical_mask = q->logical_mask;
 
-	if (IS_SRIOV_VF(xe))
-		return;
-
 	for_each_hw_engine(hwe, q->gt, id) {
 		if (hwe->class != q->hwe->class ||
 		    !(BIT(hwe->logical_instance) & adj_logical_mask)) {
@@ -2175,6 +2232,9 @@ int xe_guc_capture_init(struct xe_guc *guc)
 	INIT_LIST_HEAD(&guc->capture->outlist);
 	INIT_LIST_HEAD(&guc->capture->cachelist);
 
+	if (IS_SRIOV_VF(guc_to_xe(guc)))
+		guc_capture_create_prealloc_nodes(guc);
+
 	return 0;
 }
 
-- 
2.53.0

