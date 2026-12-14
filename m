Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD18C606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 07:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IRTcuBuL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 745EC10F2CC;
	Mon, 14 Dec 2026 07:49:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FBFD10F261
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 07:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797234590; x=1828770590;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=nm7f+p89fIRrUvIBQHFWXglba/6AX1+KOqYUWx1+uZs=;
 b=IRTcuBuL7CislO3vu/baxZ1kB0slVVuMUCSJRhpOmA+ThHds5YyHE4f+
 DnRp0CxFFccmvqhQjJXCyh6lSnAj5iuclH7XUDh8PVZ0sKT2EXdMNfxX4
 zq/dey8GrByE9mv+dOgV2Z8t0318h1eSQQGSx6c5eW230FPwIqrSpTQYh
 DZ7VkA2NiUZlDjF+ICAN2a3tLYnqYWMVIqebnWHZBCw4nYh79EqACvbPk
 dHyYwuDg6WQe1Dix/aLYNRbc6ousAKHWlvFUkAPS9O5KPChUeIbGtIiRD
 G2k0oMFueR7f3ucXL8u6KrsiCMS0LQhafVaOmKueyLKa0fNDcJzBiTuis Q==;
X-CSE-ConnectionGUID: XZCikunZTtmY95F8OgflBg==
X-CSE-MsgGUID: 3MuCR2cZRTqMbayJSkEPEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6168189"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6168189"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:49:50 -0800
X-CSE-ConnectionGUID: 0AVNQveMQqexYU9TZzFprA==
X-CSE-MsgGUID: amRO2WLrT6CluLZpTo+bPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16457027"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa004.fm.intel.com with ESMTP; 13 Dec 2026 23:49:48 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v3 4/6] drm/xe: Scale schedule-disable waits with the preempt
 timeout
Date: Mon, 14 Dec 2026 13:24:41 +0530
Message-ID: <20261214075436.4095065-12-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
References: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A schedule disable is only acked by GuC once the context is preempted,
which may take up to its preempt timeout. The TDR and deregister paths
wait a fixed 5s for that ack and trigger a GT reset when it expires, so
a preempt timeout above 5s, whether from the engine class default or
sysfs, turns every timed out job of such a context into a GT reset.

Wait 5s plus the queue's preempt timeout, as
guc_exec_queue_wait_suspend_done() already does.

v2:
- Keep the full 5s GuC response slack and use usecs_to_jiffies() to
  avoid a 32-bit overflow (Sashiko)
- Drop the stale exec queue property reference (Sashiko)

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 8ebd2485e168..6071ca25bdd9 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1375,6 +1375,15 @@ static void handle_deregister_done(struct xe_guc *guc, struct xe_exec_queue *q);
 		GUC_CONTEXT_##enable_disable,				\
 	}
 
+/* GuC may take up to the preempt timeout to ack a schedule disable */
+static long sched_disable_wait_timeout(struct xe_exec_queue *q)
+{
+	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
+
+	return HZ * 5 +
+		usecs_to_jiffies(READ_ONCE(primary->sched_props.preempt_timeout_us));
+}
+
 static void disable_scheduling_deregister(struct xe_guc *guc,
 					  struct xe_exec_queue *q)
 {
@@ -1390,7 +1399,7 @@ static void disable_scheduling_deregister(struct xe_guc *guc,
 				  !exec_queue_pending_disable(q)) ||
 					 xe_guc_read_stopped(guc) ||
 					 vf_recovery(guc),
-				 HZ * 5);
+				 sched_disable_wait_timeout(q));
 	if (!ret && !vf_recovery(guc)) {
 		struct xe_gpu_scheduler *sched = &q->guc->sched;
 
@@ -1742,7 +1751,8 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 						 (!exec_queue_pending_enable(primary) &&
 						  !exec_queue_pending_disable(primary)) ||
 						 xe_guc_read_stopped(guc) ||
-						 vf_recovery(guc), HZ * 5);
+						 vf_recovery(guc),
+						 sched_disable_wait_timeout(primary));
 			if (vf_recovery(guc))
 				goto handle_vf_resume;
 			if (!ret || xe_guc_read_stopped(guc))
@@ -1764,7 +1774,8 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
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

