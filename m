Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA33606A336
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sci+I5ib
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54A2910E88D;
	Thu, 10 Dec 2026 11:58:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB8EB10E88D
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 11:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796903917; x=1828439917;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=PONgTPGBNFOlnFGaObUJqhmePxbC3Ud68/R8UhoBXx0=;
 b=Sci+I5ibpuDkBQC3K88kO+a+7dk6gl6Trem9uCz+k1MxcV7jC79rSkn5
 xNeYno8oXLeinYM4C4RYm15/7I01EPBk8BZpxCFrNnImExvRNChyq8AqA
 Vpwgek+BtB3nxOBk0tBNn6DD/wkwWYCgaLl5xTH1NRRDBfXCYHDnbQNiB
 hUoAvVojOArA9k3Go63k+VulM+xPCW2XfLJKGTg9g5yEfc06tSUXhsPlI
 Eg4+eZBnT1o8FjftigOlExJrE6EvPdAsQHH3z++gba5BQHO1xtXH8rhls
 8e93muDQg4u2HaN/wZCYxxEv82IEROaTqanSoxGhR60eyCYlevaGn1D9k w==;
X-CSE-ConnectionGUID: h7DHVRg0Sr2WeYiM6r+UWA==
X-CSE-MsgGUID: Bo7QvPGUR0qWdDmPYnbaLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5771902"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5771902"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:58:36 -0800
X-CSE-ConnectionGUID: x27Vy5rESeqPKj21otqELQ==
X-CSE-MsgGUID: TULhfm+rThiuQW4HA2o63Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17217232"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa012.fm.intel.com with ESMTP; 10 Dec 2026 03:58:34 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v2 1/6] drm/xe: Keep preempt timeout below job timeout for
 non-LR exec queues
Date: Thu, 10 Dec 2026 17:33:33 +0530
Message-ID: <20261210120331.3741808-9-himal.prasad.ghimiray@intel.com>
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

A job waiting behind a non-yielding context only runs once GuC resets
that context at its preempt timeout. If that is not below the job
timeout, the waiting job's TDR fires first.

Clamp the preempt timeout of non-LR exec queues to the job timeout minus
min(1s, job_timeout_ms / 2) and notify once when this happens.

v2:
- Leave a margin below the job timeout
- Fix commit message

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_exec_queue.c | 20 ++++++++++++++++++--
 drivers/gpu/drm/xe/xe_hw_engine.h  |  2 ++
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
index b1a8ef66ea47..196de68d9d8e 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue.c
+++ b/drivers/gpu/drm/xe/xe_exec_queue.c
@@ -21,6 +21,7 @@
 #include "xe_gt.h"
 #include "xe_gt_sriov_pf.h"
 #include "xe_gt_sriov_vf.h"
+#include "xe_hw_engine.h"
 #include "xe_hw_engine_class_sysfs.h"
 #include "xe_hw_engine_group.h"
 #include "xe_irq.h"
@@ -237,9 +238,24 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
 
 	q->sched_props.timeslice_us = hwe->eclass->sched_props.timeslice_us;
 	q->sched_props.preempt_timeout_us =
-				hwe->eclass->sched_props.preempt_timeout_us;
+				READ_ONCE(hwe->eclass->sched_props.preempt_timeout_us);
 	q->sched_props.job_timeout_ms =
-				hwe->eclass->sched_props.job_timeout_ms;
+				READ_ONCE(hwe->eclass->sched_props.job_timeout_ms);
+	if (!(vm && xe_vm_in_lr_mode(vm))) {
+		u32 job_timeout_ms = q->sched_props.job_timeout_ms;
+		u32 margin_ms = min_t(u32, XE_PREEMPT_TIMEOUT_MARGIN_MS,
+				      job_timeout_ms / 2);
+		u64 max_preempt_us = (u64)(job_timeout_ms - margin_ms) *
+				     USEC_PER_MSEC;
+
+		if (q->sched_props.preempt_timeout_us > max_preempt_us) {
+			drm_notice_once(&xe->drm,
+					"%s: preempt_timeout_us %u too close to job_timeout_ms %u, clamping to %llu for non-LR exec queues\n",
+					hwe->name, q->sched_props.preempt_timeout_us,
+					job_timeout_ms, max_preempt_us);
+			q->sched_props.preempt_timeout_us = max_preempt_us;
+		}
+	}
 	if (q->flags & EXEC_QUEUE_FLAG_KERNEL &&
 	    q->flags & EXEC_QUEUE_FLAG_HIGH_PRIORITY)
 		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_KERNEL;
diff --git a/drivers/gpu/drm/xe/xe_hw_engine.h b/drivers/gpu/drm/xe/xe_hw_engine.h
index c3ee37f8cfc0..33d787636654 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.h
+++ b/drivers/gpu/drm/xe/xe_hw_engine.h
@@ -38,6 +38,8 @@ struct xe_exec_queue;
 #else
 #define XE_HW_ENGINE_PREEMPT_TIMEOUT (640 * 1000)
 #endif
+/* Slack for GuC to reset a non-yielding context and run the waiting job before its TDR fires */
+#define XE_PREEMPT_TIMEOUT_MARGIN_MS 1000
 #ifdef CONFIG_DRM_XE_PREEMPT_TIMEOUT_MIN
 #define XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN CONFIG_DRM_XE_PREEMPT_TIMEOUT_MIN
 #else
-- 
2.43.0

