Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB8A606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RPoYDs6F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0115C10E689;
	Wed,  9 Dec 2026 10:33:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D585B11209B
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796812379; x=1828348379;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=KPNxmEoWMZ72WARdySNlweaTh+ySb2wRsDF4ksrxyho=;
 b=RPoYDs6Fb/ShO8iW93JzgyfwwdNKDTMkbcJEnZQCHtIVFubQ9nQ9WIpO
 4v6hGlJP8iZr7nNBcGg6N8nb1Amt7UDPJtzaQkIwz7rfuyon3xSaQckVt
 0SUhQBfE0//Zcg0pm3QiP2qV4E9w+hGLhT3UF0FSe1/7ubMl/HajpFzg7
 ti8fVsoAdPk99S6M2u/Glfk4J8tgrXBRIVuSPTIHKp5YvCl+s3KLvelBG
 D26TSJfC/+KtzKIosax2d86TJTFhBIfOWEhPzA7Vh7N4Qh2y063C2IuAv
 LZ3CmJbf13hbyPG7RmyW6ImVFPbLIO2QzhRMWg4NILt9CAp1g6hadR1Xc w==;
X-CSE-ConnectionGUID: EBgjWcskQbi4NuhTzQqykw==
X-CSE-MsgGUID: Z1WiPei2QJiXClVlaqryyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5667095"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5667095"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:32:59 -0800
X-CSE-ConnectionGUID: 6IaAShsdSXqgYemqKLk+Fg==
X-CSE-MsgGUID: RUJ2GlPGTUW9fKGS1vVy0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15339791"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa003.fm.intel.com with ESMTP; 09 Dec 2026 02:32:57 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH 2/4] drm/xe: Let the TDR wait out the preempt timeout before
 escalating
Date: Wed,  9 Dec 2026 16:07:53 +0530
Message-ID: <20261209103750.3701714-8-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
References: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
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

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c      | 20 ++++++++++++++++++++
 drivers/gpu/drm/xe/xe_sched_job_types.h |  2 ++
 2 files changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..a61f2b2d2d36 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1472,6 +1472,19 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
 
 #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
 
+/* GuC may keep a context off the engine for up to the preempt timeout of another */
+static bool job_held_off_by_preemption(struct xe_exec_queue *q,
+				       struct xe_sched_job *job, u32 timeout_ms)
+{
+	u32 preempt_timeout_ms =
+		DIV_ROUND_UP(READ_ONCE(q->hwe->eclass->sched_props.preempt_timeout_us),
+			     USEC_PER_MSEC);
+
+	job->held_off_timeouts++;
+
+	return (u64)job->held_off_timeouts * timeout_ms <= preempt_timeout_ms;
+}
+
 static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 {
 	struct xe_gt *gt = guc_to_gt(exec_queue_to_guc(q));
@@ -1481,6 +1494,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 	u64 running_time_ms;
 
 	if (!xe_sched_job_started(job)) {
+		if (job_held_off_by_preemption(q, job, timeout_ms))
+			return false;
+
 		xe_gt_warn(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, not started",
 			   xe_sched_job_seqno(job), xe_sched_job_lrc_seqno(job),
 			   q->guc->id);
@@ -1491,6 +1507,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 
 	ctx_timestamp = lower_32_bits(xe_lrc_timestamp(q->lrc[0]));
 	if (ctx_timestamp == job->sample_timestamp) {
+		if (job_held_off_by_preemption(q, job, timeout_ms))
+			return false;
+
 		if (IS_SRIOV_VF(gt_to_xe(gt)))
 			xe_gt_notice(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, timestamp stuck",
 				     xe_sched_job_seqno(job),
@@ -1503,6 +1522,7 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
 		return xe_sched_invalidate_job(job, 0);
 	}
 
+	job->held_off_timeouts = 0;
 	job->sample_timestamp = ctx_timestamp;
 	ctx_job_timestamp = xe_lrc_ctx_job_timestamp(q->lrc[0]);
 
diff --git a/drivers/gpu/drm/xe/xe_sched_job_types.h b/drivers/gpu/drm/xe/xe_sched_job_types.h
index c8cdbe68843f..4460e18e71c6 100644
--- a/drivers/gpu/drm/xe/xe_sched_job_types.h
+++ b/drivers/gpu/drm/xe/xe_sched_job_types.h
@@ -96,6 +96,8 @@ struct xe_sched_job {
 	u32 migrate_flush_flags;
 	/** @sample_timestamp: Sampling of job timestamp in TDR */
 	u64 sample_timestamp;
+	/** @held_off_timeouts: consecutive TDR expirations without job progress */
+	u32 held_off_timeouts;
 	/** @ulls: ULLS state of this job */
 	enum xe_ulls_state ulls;
 	/** @ring_ops_flush_tlb: The ring ops need to flush TLB before payload. */
-- 
2.43.0

