Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AF3606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SwNaWBNU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8502D112155;
	Wed,  2 Dec 2026 11:47:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59F6D10E54E
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796212032; x=1827748032;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=7rAp9EmDDNW/hInuAvoOWrMKvYLAfQGBiEZs8ZEu2nw=;
 b=SwNaWBNUO/NenD2qxnEEhWZwTrosbOEHttgCwwWaPn2jBDTLwqAE+Pmh
 5l9jtIGtYwLBdPum5sgS7sUTYjPC/dUIzQJqyKaP1HMigaCG/V6Cu8fwS
 1zhZoorDeh/hwFg8U7BkCeVwEW1FDEK9UMyIGmYlkomFVviCghBzcG9pm
 Odk5usOCAwVEFIVilJqCU5VMZhgySb3etNaSjAd1LCg7JSrJYo7F+fz8U
 KeWCXoJW5jmAXftHFtNHcGiv/hS5puWnNIKOsEb+Oz9AV1Z6tv/uajzMw
 69nuPhFuMpfFGqMzQoUS/D5CaMO+uPxF3HShn2rGGcVjNi7HlMkdnpnwb w==;
X-CSE-ConnectionGUID: DKao2jc8TOW+Ka4Ksx7WCA==
X-CSE-MsgGUID: XhVL2SRcTNSscKizW8dfvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5147191"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5147191"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:47:12 -0800
X-CSE-ConnectionGUID: 5BJwjmsEQomVXGSISaXShg==
X-CSE-MsgGUID: t+5JbCu3QaqvDMPAJCDZUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13703928"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by orviesa001.jf.intel.com with ESMTP; 02 Dec 2026 03:47:12 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v2] drm/xe/guc: Restore TDR timeout when resubmitting jobs
 after GT reset
Date: Wed,  2 Dec 2026 17:22:02 +0530
Message-ID: <20261202115201.3232012-2-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_sched_tdr_queue_imm() permanently zeroes the scheduler timeout.
Kernel queues survive a GT reset and have their jobs replayed, but the
timeout is never restored, so the TDR fires on the replayed job
immediately and burns its retry budget, eventually wedging the device.

Recompute the timeout from the queue's sched_props before resubmitting
jobs on kernel queues. Other queues that had their timeout zeroed are
banned or killed and are not resubmitted, so leave them untouched.

v2:
- avoid xe_sched_reinit(), which is not available on stable kernels (Raag)
- Restrict the restore to kernel queues so it cannot clobber the
  immediate TDR of a concurrent userspace kill (Sashiko)

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Reviewed-by: Matthew Brost <matthew.brost@intel.com>(#v1)
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 3b8c0e84d632..b29584b8cc11 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2152,6 +2152,12 @@ static const struct xe_sched_backend_ops xe_sched_ops = {
 	.process_msg = guc_exec_queue_process_msg,
 };
 
+static long guc_exec_queue_job_timeout(struct xe_exec_queue *q)
+{
+	return (q->vm && xe_vm_in_lr_mode(q->vm)) ? MAX_SCHEDULE_TIMEOUT :
+		msecs_to_jiffies(q->sched_props.job_timeout_ms);
+}
+
 static int guc_exec_queue_init(struct xe_exec_queue *q)
 {
 	struct xe_gpu_scheduler *sched;
@@ -2179,8 +2185,7 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
 	for (i = 0; i < MAX_STATIC_MSG_TYPE; ++i)
 		INIT_LIST_HEAD(&ge->static_msgs[i].link);
 
-	timeout = (q->vm && xe_vm_in_lr_mode(q->vm)) ? MAX_SCHEDULE_TIMEOUT :
-		  msecs_to_jiffies(q->sched_props.job_timeout_ms);
+	timeout = guc_exec_queue_job_timeout(q);
 
 	err = alloc_guc_id(guc, q);
 	if (err)
@@ -3157,6 +3162,9 @@ static void guc_exec_queue_start(struct xe_exec_queue *q)
 						     xe_lrc_ring_head(q->lrc[i]));
 			}
 		}
+		/* Only kernel queues survive a TDR with a zeroed timeout */
+		if (q->flags & EXEC_QUEUE_FLAG_KERNEL)
+			sched->base.timeout = guc_exec_queue_job_timeout(q);
 		xe_sched_resubmit_jobs(sched);
 	}
 
-- 
2.43.0

