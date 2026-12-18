Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA510606A336
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 19:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BQF6H0eK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACFA2113945;
	Fri, 18 Dec 2026 19:29:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7481113945
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 19:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797622186; x=1829158186;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yHId6ktcBQVgs9HUS7+9K6PSS7vNp/hNPiqays316ig=;
 b=BQF6H0eKugYkVpjrOu3ofdTsy/pi/YDWJNI3yiM91l+F/wHWyw5qOEat
 +5s2YwJ2sndh28jhuOxoqkvLa31mg0YkCeL4hhAs3wSu0XrC0jt2VxZu5
 AFe1c06PTM3ZZRJttLV5AIgU89dRj5czlZmTc+IaEW6xhh0eizuO5zmEt
 oRZWQuQmsRtjTbwmKHvrrZkT+pZmOSRfADb5XiNTQtpVvFQpwZAiMqM8K
 H3gKDpaO6WIdTVPUPSXOuhCAOyLVIw79lepDnMOF+LUpqL06UL6qAYKV+
 lXInpuI/2kGaRunJpmkJj0Siz4Fs0mfl0H64Rr/+qju3suOMG+EI8AX/E A==;
X-CSE-ConnectionGUID: kzuTSwa0SJeLCGo1sYsPNw==
X-CSE-MsgGUID: G3ybQn2nQwSkIzSp4e2s8A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6807309"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6807309"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
X-CSE-ConnectionGUID: hSATo/hgTwWxtTtKjd50Bg==
X-CSE-MsgGUID: 3GBxL7S5TT6VbP6oGnJvdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="17989557"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 11:29:35 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH 5/5] drm/xe/eu_stall: Enable EU stall data read even if EU
 stall is disabled.
Date: Fri, 18 Dec 2026 11:29:28 -0800
Message-ID: <5edca9da4a6ba7047aa6fe585ead695082516a68.1797621892.git.harish.chegondi@intel.com>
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

When EU stall is disabled in the middle of a workload, there can be
EU stall data writes in progress which will continue even after
EU stall has been disabled. Allow user space to read EU stall data
even if EU stall is disabled. Allow this only for non-blocking reads.

Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
---
 drivers/gpu/drm/xe/xe_eu_stall.c | 11 +++++------
 include/uapi/drm/xe_drm.h        |  4 ++--
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
index b213b1d89fe4..5fbf16f82713 100644
--- a/drivers/gpu/drm/xe/xe_eu_stall.c
+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
@@ -605,7 +605,7 @@ static ssize_t xe_eu_stall_stream_read_locked(struct xe_eu_stall_data_stream *st
 
 /*
  * Userspace must enable the EU stall stream with DRM_XE_OBSERVATION_IOCTL_ENABLE
- * before calling read().
+ * before calling blocking read().
  *
  * Returns: The number of bytes copied or a negative error code on failure.
  *	    -EIO if HW drops any EU stall data when the buffer is full.
@@ -621,12 +621,11 @@ static ssize_t xe_eu_stall_stream_read(struct file *file, char __user *buf,
 	if (aligned_count == 0)
 		return -EINVAL;
 
-	if (!stream->enabled) {
-		xe_gt_dbg(gt, "EU stall data stream not enabled to read\n");
-		return -EINVAL;
-	}
-
 	if (!(file->f_flags & O_NONBLOCK)) {
+		if (!stream->enabled) {
+			xe_gt_dbg(gt, "EU stall data stream not enabled to read\n");
+			return -EINVAL;
+		}
 		do {
 			ret = wait_event_interruptible(stream->poll_wq, stream->pollin);
 			if (ret)
diff --git a/include/uapi/drm/xe_drm.h b/include/uapi/drm/xe_drm.h
index 578f0c1eb43e..f104a3968327 100644
--- a/include/uapi/drm/xe_drm.h
+++ b/include/uapi/drm/xe_drm.h
@@ -2122,8 +2122,8 @@ enum drm_xe_pxp_session_type {
  *
  * With the file descriptor obtained from open, user space must enable
  * the EU stall stream fd with %DRM_XE_OBSERVATION_IOCTL_ENABLE before
- * calling read(). EIO errno from read() indicates HW dropped data
- * due to full buffer.
+ * calling blocking read(). EIO errno from read() indicates that the HW
+ * dropped data due to full buffer.
  */
 enum drm_xe_eu_stall_property_id {
 #define DRM_XE_EU_STALL_EXTENSION_SET_PROPERTY		0
-- 
2.43.0

