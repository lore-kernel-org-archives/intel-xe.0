Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FD5606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 09:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dY4CXIqZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2880B10E96F;
	Tue, 29 Dec 2026 09:03:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C12A10F440
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 09:03:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798535017; x=1830071017;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=+fH9qexqQHDXiaSfBa2eIJIsvfccHjVIUj9Vuo59c3A=;
 b=dY4CXIqZYrClTK7ZxaZg2shsC03EdJ0YjKHFNSi+x1lmy+4V8r9bd3du
 LKyyPxYDRQ3kdyv3TRFexlO2GaqBgMKxnTji56W/55oCsK+mNq3NYL9gm
 XMdNHRKDYs49agyqLiPXY1p3dMdOm+q18A1bDXL+a8NqFjRlFVKjxfbc+
 pYNuNaWTRPWNI0P00MzH7twMGKqezV7rMV3w5RFtUSlZ3zXy5LkNH8xLM
 hjilhszjqCnVXDIEXsoytKwmp2xIPsKfAxwi5iwhpkqceirjtUTGDnXC9
 zSgGPW/lAbwlrOZkcygOX1rJNFo/IdP1zL9HI4IW3WwqPeJvfA+WTNM6D w==;
X-CSE-ConnectionGUID: BIGHqihMR6K6ZgvpZKt3Hg==
X-CSE-MsgGUID: zPVwaO2YQRa+dar2+E88uQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7466727"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7466727"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 01:03:37 -0800
X-CSE-ConnectionGUID: kjT4mwujTe6wMKKMhuKGDQ==
X-CSE-MsgGUID: k+QKgrnmQUeCFO/ZW8l10A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22367198"
Received: from dbhadane-mobl1.iind.intel.com ([10.190.239.58])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 01:03:35 -0800
From: Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>
Subject: [PATCH] drm/xe/guc: Stale notification for stop/reset queue
Date: Tue, 29 Dec 2026 14:33:33 +0530
Message-ID: <20261229090333.282481-1-dnyaneshwar.bhadane@intel.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reset/stop paths intentionally clear pending state before late
SCHED_DONE notifications are fully drained from GuC. Treat these
terminal/reset notifications as stale rather than protocol errors.

Signed-off-by: Dnyaneshwar Bhadane <dnyaneshwar.bhadane@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2d4134a2c4e0..b3e0c2bc20a8 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -3568,6 +3568,15 @@ int xe_guc_sched_done_handler(struct xe_guc *guc, u32 *msg, u32 len)
 
 	if (unlikely(!exec_queue_pending_enable(q) &&
 		     !exec_queue_pending_disable(q))) {
+		if (exec_queue_killed(q) || exec_queue_destroyed(q) ||
+		    exec_queue_wedged(q) || xe_guc_read_stopped(guc)) {
+			xe_gt_dbg(guc_to_gt(guc),
+				  "SCHED_DONE: stale notification state=0x%04x, guc_id=%d, runnable_state=%u",
+				  atomic_read(&q->guc->state), q->guc->id,
+				  runnable_state);
+			return 0;
+		}
+
 		xe_gt_err(guc_to_gt(guc),
 			  "SCHED_DONE: Unexpected engine state 0x%04x, guc_id=%d, runnable_state=%u",
 			  atomic_read(&q->guc->state), q->guc->id,
-- 
2.54.0

