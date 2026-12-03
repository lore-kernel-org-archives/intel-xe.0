Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2D9606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ThxpHGiP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E34210E09F;
	Thu,  3 Dec 2026 07:49:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E73E10E454
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 07:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796284136; x=1827820136;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=9fLNJVP8BEPMdtmKBW11sPEHJg2nZB9wLaE+VL2QMok=;
 b=ThxpHGiPx5VGPnJiCOmUt8nN/B/O81xCgtwwL3F/7HY9/QNpWIqCmCHE
 prM5QPIj6NPabzKcAJ8+x+G8SD6Vp37Wa//1BJKZHoijsmVICapsXtY4y
 toaHIyh3+rE80n1RWqTDnJXVeh4ZZ/A2jd/KJPmt71rxUfJyZprJyUw+u
 h2I++o9h+v5lLTKiqavwZYaFIE0176GlXkSTErlYyX5cjDmf1/1TNhyFo
 Bfi5Ub97bS1mkwEn0fVRqv7sN4ZbLrCkGsj1HP8CqtMtQDNZ4UM2KdJZW
 HnrkoVdAj3eGeaBWbv82gambryjznseu4WCIAszI/Me5yXEZQeIBToxCq w==;
X-CSE-ConnectionGUID: wT0n5hh2SQKBFbPBErKhlA==
X-CSE-MsgGUID: fjZdh1KDTdqma0vaEjJMRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5245757"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5245757"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:48:56 -0800
X-CSE-ConnectionGUID: IEmVQlLLTUiY4zsxQE8W1w==
X-CSE-MsgGUID: xjWrRLDaQa6MdUWiOusAwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13986820"
Received: from gfx-coremm-kmd02.iind.intel.com ([10.190.238.86])
 by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 23:48:54 -0800
From: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Subject: [PATCH] drm/xe/hw_engine_group: Fix resume racing a pending suspend
Date: Thu,  3 Dec 2026 13:30:16 +0530
Message-ID: <20261203080016.3093097-1-krishnaiah.bommu@intel.com>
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

hw_engine_group_resume_lr_jobs_func() calls resume() on every queue with
lr.suspended set without checking that the queue's suspend has
completed. resume() asserts that suspend_pending is clear unless the
queue is killed, banned or wedged, so a queue that still has a suspend
in flight when the worker runs trips it:

  Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)' failed!
  WARNING: drivers/gpu/drm/xe/xe_guc_submit.c at __guc_exec_queue_resume
  Workqueue: xe-resume-lr-jobs-wq hw_engine_group_resume_lr_jobs_func

This is hit around a GT reset, in two windows:

1) The GuC is running but the suspend has not completed yet. Drain it
   with suspend_wait_blocking() before resuming, and skip queues whose
   wait failed or that are reset/killed/banned/wedged, in the same way
   the err_resume path of xe_hw_engine_group_suspend_faulting_lr_jobs()
   already does. The blocking variant is used because the queue may
   belong to a different process than the one that triggered the mode
   switch, so an interruptible wait could leave it suspended forever.

2) GuC submission is stopped. A queued SUSPEND message cannot run, so
   suspend_pending stays set, and guc_exec_queue_wait_suspend_done()
   returns success because its wait condition includes
   xe_guc_read_stopped(). The RESUME message is queued behind the
   pending SUSPEND and both are processed in order once submission
   restarts, so resuming is valid. Allow it in the assertion in
   __guc_exec_queue_resume(), as is already done for killed, banned and
   wedged queues.

Fixes: d16ef1a18e39 ("drm/xe/exec: Switch hw engine group execution mode upon job submission")
Assisted-by: LLM
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c      | 7 +++++--
 drivers/gpu/drm/xe/xe_hw_engine_group.c | 4 ++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..872ba426ae47 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2466,10 +2466,13 @@ static bool __guc_exec_queue_resume(struct xe_exec_queue *q)
 	xe_sched_msg_lock(sched);
 	/*
 	 * A killed, banned or wedged queue keeps suspend_pending set until it
-	 * is torn down, so only assert the flag is clear otherwise.
+	 * is torn down. While submission is stopped (GT reset) a queued SUSPEND
+	 * cannot run, so the flag stays set; it is processed before this RESUME
+	 * once submission restarts. Only assert the flag is clear otherwise.
 	 */
 	xe_gt_assert(guc_to_gt(guc), !ge->suspend_pending ||
-		     exec_queue_killed_or_banned_or_wedged(q));
+		     exec_queue_killed_or_banned_or_wedged(q) ||
+		     xe_guc_read_stopped(guc));
 	xe_gt_assert(guc_to_gt(guc), ge->suspend_count > 0);
 	last = (--ge->suspend_count == 0);
 	if (last) {
diff --git a/drivers/gpu/drm/xe/xe_hw_engine_group.c b/drivers/gpu/drm/xe/xe_hw_engine_group.c
index 418ff427ae30..4113ee52e840 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine_group.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine_group.c
@@ -44,6 +44,10 @@ hw_engine_group_resume_lr_jobs_func(struct work_struct *w)
 		if (!READ_ONCE(q->lr.suspended))
 			continue;
 
+		/* resume() asserts the suspend fence has signalled, so drain it first. */
+		if (q->ops->suspend_wait_blocking(q) || q->ops->reset_status(q))
+			continue;
+
 		WRITE_ONCE(q->lr.suspended, false);
 		q->ops->resume(q);
 	}
-- 
2.43.0

