Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0C6606A33C
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ev99tIHa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 475AB113A2E;
	Fri, 18 Dec 2026 19:29:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A190D113A2E
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797622186; x=1829158186;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=TgYABlbqQCIDMWHBzEUJnKWC7cH/p1qRzOBxPnP65Oc=;
 b=ev99tIHaxoRp1d8AR7X+3s+L7OqRw9tkBHVkbwO0DXMIf7z2Hu8Pvj9+
 jKPcP/1CedzQnVUHTGb6pcZhjdShcNHZtBk5brMPw7IkifY8EVtx2wlUP
 Szax4FgbDG6ZQyOQyVhkwCatToGKjjx1/2GAW6c/GTsUvO/uCk76ZX41D
 /CBblrNDZFVXUmQzz7ucpy9cwA2d3vLNuh/GVce6p8FnWo5A6ckVjzulc
 sWx+uMccXM6HkyjEKEGE+rJIn+djEQhY3sH/ES0Fm3KTgigJARTbPQqyl
 UzfZwcWuh1lozlPoAZAo94cPnabOq6b5824IoZ6Naf/csRAU4h2TcsWE0 g==;
X-CSE-ConnectionGUID: 0Hlf8L/ySXuED9lPgPRTcA==
X-CSE-MsgGUID: pWP4ielSR9+0sOFvt0wXwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6807308"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6807308"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
X-CSE-ConnectionGUID: dvNr8UzOQFmxNj5MNSxTiQ==
X-CSE-MsgGUID: rOKZ9+P3TFywSgbkhPhOKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="17989554"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH 4/5] drm/xe/eu_stall: After disable,
 poll write ptrs until they stop changing
Date: Fri, 18 Dec 2026 11:29:27 -0800
Message-ID: <79986f7ef794c3f5ba2a6f0c1d33e88ce1d74bec.1797621892.git.harish.chegondi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797621892.git.harish.chegondi@intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When EU stall is disabled in the middle of a workload execution, there
can be EU stall data writes in progress which will continue even after
EU stall is disabled. When the data gets written to the memory, write
pointers will be updated. After EU stall is disabled and asynchronous
write pointer update has been cancelled, poll and update write pointers
until they stop updating. It will stop when there are at least two
consecutive scans of the write pointers in which write pointers haven't
moved. This is not guaranteed to capture all the write pointer updates
after EU stall has been disabled. This is a good effort to capture the
write pointer updates after EU stall disable that will enable the user
to read any EU stall data even after EU stall has been disabled.

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
---
 drivers/gpu/drm/xe/xe_eu_stall.c | 52 ++++++++++++++++++++++----------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
index b6ef43b75623..b213b1d89fe4 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -403,25 +403,15 @@ static u32 buf_data_size(size_t buf_size, u32 read_ptr, u32 write_ptr)
 	return size;
 }
 
-/**
- * eu_stall_data_buf_poll - Poll for EU stall data in the buffer.
- *
- * @stream: xe EU stall data stream instance
- *
- * Returns: true if the EU stall buffer contains minimum stall data as
- *	    specified by the event report count, else false.
- */
-static bool eu_stall_data_buf_poll(struct xe_eu_stall_data_stream *stream)
+static u32 update_eu_stall_buf_write_pointers(struct xe_eu_stall_data_stream *stream)
 {
 	u32 read_ptr, write_ptr_reg, write_ptr, total_data = 0;
 	u32 buf_size = stream->per_xecore_buf_size;
 	struct per_xecore_buf *xecore_buf;
 	struct xe_gt *gt = stream->gt;
-	bool min_data_present = false;
 	u16 group, instance;
 	unsigned int xecore;
 
-	mutex_lock(&stream->xecore_buf_lock);
 	for_each_dss_steering(xecore, gt, group, instance) {
 		xecore_buf = &stream->xecore_buf[xecore];
 		read_ptr = xecore_buf->read;
@@ -430,15 +420,33 @@ static bool eu_stall_data_buf_poll(struct xe_eu_stall_data_stream *stream)
 		write_ptr = REG_FIELD_GET(XEHPC_EUSTALL_REPORT_WRITE_PTR_MASK, write_ptr_reg);
 		write_ptr <<= 6;
 		write_ptr &= ((buf_size << 1) - 1);
-		if (!min_data_present) {
-			total_data += buf_data_size(buf_size, read_ptr, write_ptr);
-			if (num_data_rows(total_data) >= stream->wait_num_reports)
-				min_data_present = true;
-		}
+		total_data += buf_data_size(buf_size, read_ptr, write_ptr);
 		if (write_ptr_reg & XEHPC_EUSTALL_REPORT_OVERFLOW_DROP)
 			set_bit(xecore, stream->data_drop.mask);
 		xecore_buf->write = write_ptr;
 	}
+	return total_data;
+}
+
+/**
+ * eu_stall_data_buf_poll - Poll for EU stall data in the buffer.
+ *
+ * @stream: xe EU stall data stream instance
+ *
+ * Returns: true if the EU stall buffer contains minimum stall data as
+ *	    specified by the event report count, else false.
+ */
+static bool eu_stall_data_buf_poll(struct xe_eu_stall_data_stream *stream)
+{
+	struct xe_gt *gt = stream->gt;
+	bool min_data_present = false;
+	u32 total_data = 0;
+
+	mutex_lock(&stream->xecore_buf_lock);
+	total_data = update_eu_stall_buf_write_pointers(stream);
+	if (num_data_rows(total_data) >= stream->wait_num_reports)
+		min_data_present = true;
+
 	/* If a GT or engine reset happens during EU stall sampling,
 	 * all EU stall registers get reset to 0 and the cached values of
 	 * the EU stall data buffers' read pointers are out of sync with
@@ -875,6 +883,7 @@ static int xe_eu_stall_enable_locked(struct xe_eu_stall_data_stream *stream)
 static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 {
 	struct xe_gt *gt = stream->gt;
+	u32 old_data_size, data_size;
 	int ret = 0;
 
 	if (!stream->enabled)
@@ -885,6 +894,17 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
 	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
 
 	cancel_delayed_work_sync(&stream->buf_poll_work);
+	/*
+	 * EU stall buffer write pointers can move even after EU stall
+	 * is disabled if there are any writes in progress at the time
+	 * of disable. Poll write pointers until they stop moving.
+	 */
+	data_size = update_eu_stall_buf_write_pointers(stream);
+	do {
+		msleep(POLL_PERIOD_MS);
+		old_data_size = data_size;
+		data_size = update_eu_stall_buf_write_pointers(stream);
+	} while (old_data_size != data_size);
 
 	return ret;
 }
-- 
2.43.0

