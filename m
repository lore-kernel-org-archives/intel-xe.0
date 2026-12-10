Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD44F606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bcIt5A0B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74D9B10E8A4;
	Thu, 10 Dec 2026 11:58:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63109112A12
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 11:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796903923; x=1828439923;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=IRUPnenBPdFkoABnD70U5kreqoEOW0qo6KxRS8uDofY=;
 b=bcIt5A0BZMPssX9hv7COFvNpL/mmADzpJ675sKVznDkdKAA41DAEfMjo
 55kmkv612yWZNLXsl1LrqOdRDc3F9/YxPsQwRHbqMg1g1R5KrSjT9xF0m
 yL7WdCJQysy1bxuhNGHm0YrUMXaeP3gODFjKGGOBecYL9p0U1DBvWMbfq
 If29drsBrdt85ytr0KX0LCEl6qc2f2h8+RUksLCi5ENk8bECubLn4UkeI
 QNzPEvVqcngzs+EEiRrd8C7CApu/DBi43SqZH7+jmSNjn0+Gnnq7zd4ge
 b122I5m3cnxZgcb65wDMsK1MjqISZkF0ykQpeSYsSgKDJ/FcIHsGlsZ0o g==;
X-CSE-ConnectionGUID: CEAPzAGBQSij+ZBdT+7/mQ==
X-CSE-MsgGUID: pFeC8n1ITo2LOCwmJ1ks6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5771909"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5771909"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:58:43 -0800
X-CSE-ConnectionGUID: IL0w056tTFGBEBAERF+pcw==
X-CSE-MsgGUID: VhVpIUOGSTayS7sbAYSatg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17217245"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa012.fm.intel.com with ESMTP; 10 Dec 2026 03:58:41 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v2 4/6] drm/xe: Scale schedule-disable waits with the preempt
 timeout
Date: Thu, 10 Dec 2026 17:33:36 +0530
Message-ID: <20261210120331.3741808-12-himal.prasad.ghimiray@intel.com>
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

A schedule disable is only acked by GuC once the context is preempted,
which may take up to its preempt timeout. The TDR and deregister paths
wait a fixed 5s for that ack and trigger a GT reset when it expires, so
a preempt timeout above 5s, whether from the engine class default, sysfs
or the exec queue property, turns every timed out job of such a context
into a GT reset.

Wait for the preempt timeout plus a 1s margin, keeping 5s as the minimum
so the wait is unchanged for preempt timeouts up to 4s.

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 8ebd2485e168..c613c2750388 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1375,6 +1375,17 @@ static void handle_deregister_done(struct xe_guc *guc, struct xe_exec_queue *q);
 		GUC_CONTEXT_##enable_disable,				\
 	}
 
+/* GuC may take up to the preempt timeout to ack a schedule disable */
+static long sched_disable_wait_timeout(struct xe_exec_queue *q)
+{
+	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
+	u32 preempt_ms = DIV_ROUND_UP(READ_ONCE(primary->sched_props.preempt_timeout_us),
+				      USEC_PER_MSEC);
+
+	return msecs_to_jiffies(max_t(u32, 5 * MSEC_PER_SEC,
+				      preempt_ms + XE_PREEMPT_TIMEOUT_MARGIN_MS));
+}
+
 static void disable_scheduling_deregister(struct xe_guc *guc,
 					  struct xe_exec_queue *q)
 {
@@ -1390,7 +1401,7 @@ static void disable_scheduling_deregister(struct xe_guc *guc,
 				  !exec_queue_pending_disable(q)) ||
 					 xe_guc_read_stopped(guc) ||
 					 vf_recovery(guc),
-				 HZ * 5);
+				 sched_disable_wait_timeout(q));
 	if (!ret && !vf_recovery(guc)) {
 		struct xe_gpu_scheduler *sched = &q->guc->sched;
 
@@ -1742,7 +1753,8 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 						 (!exec_queue_pending_enable(primary) &&
 						  !exec_queue_pending_disable(primary)) ||
 						 xe_guc_read_stopped(guc) ||
-						 vf_recovery(guc), HZ * 5);
+						 vf_recovery(guc),
+						 sched_disable_wait_timeout(primary));
 			if (vf_recovery(guc))
 				goto handle_vf_resume;
 			if (!ret || xe_guc_read_stopped(guc))
@@ -1764,7 +1776,8 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 					 !xe_uc_fw_is_running(&guc->fw) ||
 					 !exec_queue_pending_disable(primary) ||
 					 xe_guc_read_stopped(guc) ||
-					 vf_recovery(guc), HZ * 5);
+					 vf_recovery(guc),
+					 sched_disable_wait_timeout(primary));
 		if (vf_recovery(guc))
 			goto handle_vf_resume;
 		if (!ret || xe_guc_read_stopped(guc)) {
-- 
2.43.0

