Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB3E606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mVdjDtAi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EF5110E9A4;
	Tue, 22 Dec 2026 15:33:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1694510E9DD
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797953618; x=1829489618;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xQd6U59oehR8TtJ/nUfqP4xGem3a9SkksIASdhS70N0=;
 b=mVdjDtAiGv67rP62oySDA3t9XrnfsBUfKNg3M1EhtWQfm2oxODj1kasZ
 zBoay0VTntN+0LPcQOx3NnCCiMK2G983v8jeFrK84IHNvNyTbgkc+uHsp
 hfeBZikulch0WDN22C+NSyuS3z6rpkBGwpD8B/BAFanb7kGymlnBzBg3A
 2kiS/JKiYYP7LihVd7Q27/IW/LUaf8HnfcbCLnB2fMrki0ZY5sppCn9yM
 iF5N/bJ8N0fuzQGA1Lebm1hpUoarSVBkW4XusQn8P2PCvdPLWE9brgoE3
 dpph9QyfTuEI/SbJpXFOTZs7Q8tUGWbuO3AoinUWZFbA8AUYqIH+HTjVO Q==;
X-CSE-ConnectionGUID: 9UJy4r8+TmWbY8lO9ymn8g==
X-CSE-MsgGUID: XseoWgh8RluNLMKj4XYFrA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7035907"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7035907"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:33:38 -0800
X-CSE-ConnectionGUID: AGy5R7NZRK+EMgMGMaSu2A==
X-CSE-MsgGUID: TyJlWszdTNq3/23RnH1YmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18846391"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by orviesa004.jf.intel.com with ESMTP; 22 Dec 2026 07:33:36 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v5 3/7] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
Date: Tue, 22 Dec 2026 21:08:46 +0530
Message-ID: <20261222153843.2172841-12-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
context timestamp) until the engine class preempt timeout, plus the
margin GuC needs to reset the holder and run the job, has elapsed.

v2:
- Use the max preempt timeout of RCS and CCS for either class (Sashiko)
- Track hold-off by elapsed time instead of TDR count (Sashiko)
- Skip hold-off for a zero job timeout (Sashiko)
- Reset hold-off on job (re)submission (Sashiko)

v3:
- Add XE_PREEMPT_TIMEOUT_MARGIN_MS to the hold-off bound (Sashiko)

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c      | 39 +++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_sched_job_types.h |  3 ++
 2 files changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 7ffeb9a5f1d9..eb4ab8e2bf9f 100644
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
@@ -1476,6 +1477,37 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
 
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
+	/* Leave GuC time to reset the holder and run this job */
+	return ktime_us_delta(now, job->held_off_since) <=
+	       (s64)preempt_timeout_us + XE_PREEMPT_TIMEOUT_MARGIN_MS * USEC_PER_MSEC;
+}
+
 static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 {
 	struct xe_gt *gt = guc_to_gt(exec_queue_to_guc(q));
@@ -1485,6 +1517,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 	u64 running_time_ms;
 
 	if (!xe_sched_job_started(job)) {
+		if (job_held_off_by_preemption(q, job, timeout_ms))
+			return false;
+
 		xe_gt_warn(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, not started",
 			   xe_sched_job_seqno(job), xe_sched_job_lrc_seqno(job),
 			   q->guc->id);
@@ -1495,6 +1530,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 
 	ctx_timestamp = lower_32_bits(xe_lrc_timestamp(q->lrc[0]));
 	if (ctx_timestamp == job->sample_timestamp) {
+		if (job_held_off_by_preemption(q, job, timeout_ms))
+			return false;
+
 		if (IS_SRIOV_VF(gt_to_xe(gt)))
 			xe_gt_notice(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, timestamp stuck",
 				     xe_sched_job_seqno(job),
@@ -1507,6 +1545,7 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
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

