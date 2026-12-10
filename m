Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B993A606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QYbS3zYN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F7F1112A2A;
	Thu, 10 Dec 2026 11:58:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B41510E02F
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 11:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796903921; x=1828439921;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=5BIpUdJS3r5xUfFH1sz6aUGFfxdPoL1DiVBxh9LFnk0=;
 b=QYbS3zYNfzrQz5H8zwdWU3edqleuAABMRBv3eenloxlYpsXqgN6NHgHZ
 5eITZSIzdpWwu+euO54LJYqgJRKQJbci/XEh2wJM8z32QoGCrz3l6UWaP
 uVlH5gHz/rApgc5sPinOEmnmcu+9uhIw6+SGvwoQQ/X1aXRt345OptT67
 c+7mMXas8thrDy5rXONPLsg53OhL97hOBuSgFtLAKmgU6GHd2JRtrtn6Q
 wml7rvMp+EINDZ2FEHarntGzSENbCCjes/bJkmzTaD3AEA0R+W5ge59Uy
 SHHUFZmUnHAsO11UDINZ4ZxIre4xLIqjeNazSFWt6+RCPNs/gGnsfg6ld A==;
X-CSE-ConnectionGUID: aSw+HDPfRg+9hw23q/WLXA==
X-CSE-MsgGUID: vhHa30O5SEOCAW15SnmWrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5771906"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5771906"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:58:41 -0800
X-CSE-ConnectionGUID: ZuG298wpQwWN9LyieZixzA==
X-CSE-MsgGUID: P8CqXIkSRxm0QUDz9TEmRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17217239"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa012.fm.intel.com with ESMTP; 10 Dec 2026 03:58:39 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v2 3/6] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
Date: Thu, 10 Dec 2026 17:33:35 +0530
Message-ID: <20261210120331.3741808-11-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A job queued behind a context that is slow to preempt, e.g. an LR
compute kernel, can legitimately wait up to that context's preempt
timeout. When this exceeds the job timeout, the TDR of the waiting
non-LR job fires first, sees the job as not started and escalates to a
GT reset, killing healthy queues.

Rearm the TDR while a job has made no progress (not started or stuck
context timestamp) until the engine class preempt timeout has elapsed.

v2:
- Use the max preempt timeout of RCS and CCS for either class (Sashiko)
- Track hold-off by elapsed time instead of TDR count (Sashiko)
- Skip hold-off for a zero job timeout (Sashiko)
- Reset hold-off on job (re)submission (Sashiko)

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c      | 37 +++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_sched_job_types.h |  3 ++
 2 files changed, 40 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..8ebd2485e168 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1340,6 +1340,7 @@ guc_exec_queue_run_job(struct drm_sched_job *drm_job)
 			register_exec_queue(q, GUC_CONTEXT_NORMAL);
 		if (!job->restore_replay)
 			q->ring_ops->emit_job(job);
+		job->held_off_since = 0;
 		submit_exec_queue(q, job);
 		job->restore_replay = false;
 	}
@@ -1472,6 +1473,35 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
 
 #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
 
+/* GuC may keep a context off the engine for up to the preempt timeout of another */
+static bool job_held_off_by_preemption(struct xe_exec_queue *q,
+				       struct xe_sched_job *job, u32 timeout_ms)
+{
+	u32 preempt_timeout_us = READ_ONCE(q->hwe->eclass->sched_props.preempt_timeout_us);
+	ktime_t now = ktime_get();
+
+	/* A zero job timeout would rearm the TDR back to back */
+	if (!timeout_ms)
+		return false;
+
+	/* GuC may serialize RCS and CCS, so either class can hold off the other */
+	if (q->class == XE_ENGINE_CLASS_RENDER ||
+	    q->class == XE_ENGINE_CLASS_COMPUTE) {
+		struct xe_hw_engine_class_intf *eclass = q->gt->eclass;
+
+		preempt_timeout_us =
+			max3(preempt_timeout_us,
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_us),
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout_us));
+	}
+
+	/* The job had already waited timeout_ms when its TDR first fired */
+	if (!job->held_off_since)
+		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
+
+	return ktime_us_delta(now, job->held_off_since) <= preempt_timeout_us;
+}
+
 static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 {
 	struct xe_gt *gt = guc_to_gt(exec_queue_to_guc(q));
@@ -1481,6 +1511,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 	u64 running_time_ms;
 
 	if (!xe_sched_job_started(job)) {
+		if (job_held_off_by_preemption(q, job, timeout_ms))
+			return false;
+
 		xe_gt_warn(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, not started",
 			   xe_sched_job_seqno(job), xe_sched_job_lrc_seqno(job),
 			   q->guc->id);
@@ -1491,6 +1524,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 
 	ctx_timestamp = lower_32_bits(xe_lrc_timestamp(q->lrc[0]));
 	if (ctx_timestamp == job->sample_timestamp) {
+		if (job_held_off_by_preemption(q, job, timeout_ms))
+			return false;
+
 		if (IS_SRIOV_VF(gt_to_xe(gt)))
 			xe_gt_notice(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, timestamp stuck",
 				     xe_sched_job_seqno(job),
@@ -1503,6 +1539,7 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 		return xe_sched_invalidate_job(job, 0);
 	}
 
+	job->held_off_since = 0;
 	job->sample_timestamp = ctx_timestamp;
 	ctx_job_timestamp = xe_lrc_ctx_job_timestamp(q->lrc[0]);
 
diff --git a/drivers/gpu/drm/xe/xe_sched_job_types.h b/drivers/gpu/drm/xe/xe_sched_job_types.h
index c8cdbe68843f..b7a78dead363 100644
--- a/drivers/gpu/drm/xe/xe_sched_job_types.h
+++ b/drivers/gpu/drm/xe/xe_sched_job_types.h
@@ -7,6 +7,7 @@
 #define _XE_SCHED_JOB_TYPES_H_
 
 #include <linux/kref.h>
+#include <linux/ktime.h>
 
 #include <drm/gpu_scheduler.h>
 
@@ -96,6 +97,8 @@ struct xe_sched_job {
 	u32 migrate_flush_flags;
 	/** @sample_timestamp: Sampling of job timestamp in TDR */
 	u64 sample_timestamp;
+	/** @held_off_since: start of the current TDR hold-off without job progress, 0 if none */
+	ktime_t held_off_since;
 	/** @ulls: ULLS state of this job */
 	enum xe_ulls_state ulls;
 	/** @ring_ops_flush_tlb: The ring ops need to flush TLB before payload. */
-- 
2.43.0

