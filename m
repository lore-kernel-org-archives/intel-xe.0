Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5E2606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 09:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g/Cv0Qhc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8EAA10ED7A;
	Mon, 28 Dec 2026 09:54:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F19CF10ED7A
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 09:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798451673; x=1829987673;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=b6tf+dsNxWG77BRH5tWwjHeljcuc5JPLJUkMAdHSIfs=;
 b=g/Cv0Qhc/SZ3WT8bIoqWfL44pFbDUFjEqA8GY5AEyQlRxh6p8Ck+khir
 iUGfmLeqY281xih0v9RHja7ny6VjC88Vgq/FrKUHmQJOWaYWlV5WN/saZ
 uHrz8ha516ugJKI0jtBh8vqFq8RUhRq0j2ZJlcxkacnH/AoOEF/hSR4Ss
 ufF3/gp556ZkZ2i8d0t54j7MmThDfluBqRQlbaIVCXPvQN46gu9mmjxak
 daNyWVi6AbpAMQHkPE+j1jGvR9xW8sEwZZId0nNeaMkyfmeDsLC0MH3NJ
 XTlVOowZgzHAHoO37fF5246d8oeSJLcJAd8hmPT7j1iOTVEyq4n0ZRz76 w==;
X-CSE-ConnectionGUID: 0t40QDbFQ0m4Xpl3LtqzPg==
X-CSE-MsgGUID: 3Z4oa485RoarwBsW9uFArg==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7406161"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7406161"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 01:54:32 -0800
X-CSE-ConnectionGUID: 5+tWA8h+R+aBeEj8cV8nTQ==
X-CSE-MsgGUID: hNbDEwyOTSSIUbJtvsPMuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20532629"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa007.fm.intel.com with ESMTP; 28 Dec 2026 01:54:32 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH] drm/xe: Don't escalate stalled jobs of low priority exec
 queues
Date: Mon, 28 Dec 2026 15:31:24 +0530
Message-ID: <20261228100123.34103-2-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

XE_EXEC_QUEUE_PRIORITY_LOW maps to GUC_CLIENT_PRIORITY_NORMAL, below the
KMD_NORMAL priority of default exec queues. GuC schedules by strict
priority, so normal or high priority queues, e.g. compositors, fully
using the engines may legitimately keep a low priority job off the
engine for an unbounded time, well past the preempt timeout based
hold-off bound. Its TDR then sees the job as not started or its
timestamp stuck and escalates to a GT reset, killing healthy queues.

As an interim workaround, keep rearming the TDR of a low priority queue
while its job makes no progress. A job that runs is still bounded by the
job timeout, and a dead GuC is still caught by the TDR of other queues
and the H2G/G2H response timeouts.

A robust replacement requires GuC to report whether a waiting context is
legitimately blocked, tracked separately.

Suggested-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2d4134a2c4e0..13edad9ff28d 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1489,12 +1489,17 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
 static bool job_held_off_by_preemption(struct xe_exec_queue *q,
 				       struct xe_sched_job *job, u32 timeout_ms)
 {
+	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
 	ktime_t now = ktime_get();
 
 	/* A zero job timeout would rearm the TDR back to back */
 	if (!timeout_ms)
 		return false;
 
+	/* FIXME: Higher priority queues may starve a low priority one indefinitely */
+	if (READ_ONCE(primary->sched_props.priority) == XE_EXEC_QUEUE_PRIORITY_LOW)
+		return true;
+
 	/* The job had already waited timeout_ms when its TDR first fired */
 	if (!job->held_off_since)
 		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
-- 
2.43.0

