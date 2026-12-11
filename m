Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15283606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 00:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JET9NMwP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF17210E419;
	Fri, 11 Dec 2026 00:10:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3409A10E11D
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 00:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796947848; x=1828483848;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ronQjWtCyDi1zM0qFqG1SqbbQVgNAHjaAceOEN2MwnM=;
 b=JET9NMwPUW4BqLcOS7WeW4bqNNV8JsWIsosg8uypIrcIlB2bDh3cow5k
 tnmQhuErlZwuwPi/yQF5MJ5ERejGhpLN/B7VoCtrbGFRGRWpkPYvpgws9
 W2rrY+BLwC3+O7iDadpZJL6UJye7WGQB6UfM7/PLOCZHCHLAj3lW+Gs3o
 0wG9RekJFPHxDWynprEiYMPTZdOIpTk8BuHDaYRUqlIJoNuCSDbkSl+c8
 +zoWQN+N0E23kCiRw9T921TwMXJFh7TM3RBEO3a1nfbEyJCeK1Pjc+cWK
 5Ve0ZJgnfUIkDUXXotbl8iKc95gxohYQM1KD+CnWt+yCakLVaL/pR1zZC w==;
X-CSE-ConnectionGUID: R/zhZLUXSbK4aBPks1Osnw==
X-CSE-MsgGUID: ZzYSKWJGSfumTuLRMCasfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5867142"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5867142"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 16:10:43 -0800
X-CSE-ConnectionGUID: KXRyamSXQsajkpEQTST61w==
X-CSE-MsgGUID: bPzJvfHlSBmibjVB7/EovA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15829064"
Received: from dut6290acmr.fm.intel.com ([10.36.24.111])
 by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 16:10:42 -0800
From: Brian Nguyen <brian3.nguyen@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.brost@intel.com,
	Brian Nguyen <brian3.nguyen@intel.com>
Subject: [PATCH v2 2/6] drm/xe: Move the TLB invalidation timeout capture to
 the backend
Date: Thu, 10 Dec 2026 16:10:44 -0800
Message-ID: <20261211001041.2772922-10-brian3.nguyen@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211001041.2772922-8-brian3.nguyen@intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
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

A GT devcoredump is captured when a TLB invalidation fence times out.
This is based on an assumption that tlb_inval is embedded in a GT with a
GuC backend.

Firmware coredumps belong to the backend, so handle them through the ops
rather than assuming a GT.

Add an optional timeout op, called by the frontend if implemented and
capture the GuC devcoredump there.

Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_tlb_inval.c   | 17 +++++++++++++++++
 drivers/gpu/drm/xe/xe_tlb_inval.c       | 20 ++++----------------
 drivers/gpu/drm/xe/xe_tlb_inval_types.h |  8 ++++++++
 3 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_tlb_inval.c b/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
index 7460e6b53193..7b03598bef0d 100644
--- a/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_guc_tlb_inval.c
@@ -5,6 +5,7 @@
 
 #include "abi/guc_actions_abi.h"
 
+#include "xe_devcoredump.h"
 #include "xe_device.h"
 #include "xe_exec_queue.h"
 #include "xe_exec_queue_types.h"
@@ -370,6 +371,20 @@ static long tlb_inval_timeout_delay(struct xe_tlb_inval *tlb_inval)
 	return hw_tlb_timeout + 2 * delay;
 }
 
+static void tlb_inval_timeout(struct xe_tlb_inval *tlb_inval, int seqno,
+			      int seqno_recv)
+{
+	struct xe_guc *guc = tlb_inval->private;
+
+	/*
+	 * Capture the GuC log and CT state so the firmware side of the hang
+	 * can be inspected; there is no queue or job to blame here.
+	 */
+	xe_devcoredump_gt(guc_to_gt(guc),
+			  "TLB invalidation fence timeout, seqno=%d recv=%d",
+			  seqno, seqno_recv);
+}
+
 static const struct xe_tlb_inval_ops guc_tlb_inval_asid_ops = {
 	.all = send_tlb_inval_all,
 	.ggtt = send_tlb_inval_ggtt,
@@ -378,6 +393,7 @@ static const struct xe_tlb_inval_ops guc_tlb_inval_asid_ops = {
 	.initialized = tlb_inval_initialized,
 	.flush = tlb_inval_flush,
 	.timeout_delay = tlb_inval_timeout_delay,
+	.timeout = tlb_inval_timeout,
 };
 
 static const struct xe_tlb_inval_ops guc_tlb_inval_ctx_ops = {
@@ -388,6 +404,7 @@ static const struct xe_tlb_inval_ops guc_tlb_inval_ctx_ops = {
 	.initialized = tlb_inval_initialized,
 	.flush = tlb_inval_flush,
 	.timeout_delay = tlb_inval_timeout_delay,
+	.timeout = tlb_inval_timeout,
 };
 
 /**
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
index a194ec7d9081..50380b1e15e1 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval.c
+++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
@@ -5,7 +5,6 @@
 
 #include <drm/drm_managed.h>
 
-#include "xe_devcoredump.h"
 #include "xe_device_types.h"
 #include "xe_force_wake.h"
 #include "xe_gt_stats.h"
@@ -31,12 +30,6 @@
 
 #define FENCE_STACK_BIT		DMA_FENCE_FLAG_USER_BITS
 
-/* The frontend is only ever embedded in a GT */
-static struct xe_gt *tlb_inval_to_gt(struct xe_tlb_inval *tlb_inval)
-{
-	return container_of(tlb_inval, struct xe_gt, tlb_inval);
-}
-
 static void xe_tlb_inval_fence_fini(struct xe_tlb_inval_fence *fence)
 {
 	if (WARN_ON_ONCE(!fence->tlb_inval))
@@ -126,16 +119,11 @@ static void xe_tlb_inval_fence_timeout(struct work_struct *work)
 	seqno_recv = tlb_inval->seqno_recv;
 	spin_unlock_irq(&tlb_inval->pending_lock);
 
-	/*
-	 * Capture the GuC log and CT state so the firmware side of the hang
-	 * can be inspected; there is no queue or job to blame here. Must be
-	 * outside pending_lock as the capture takes sleeping locks, hence
-	 * @seqno_recv is sampled above while the lock is still held.
-	 */
+	/* The backend may sleep, hence @seqno_recv sampled under pending_lock */
 	if (timedout_seqno) {
-		xe_devcoredump_gt(tlb_inval_to_gt(tlb_inval),
-				  "TLB invalidation fence timeout, seqno=%d recv=%d",
-				  timedout_seqno, seqno_recv);
+		if (tlb_inval->ops->timeout)
+			tlb_inval->ops->timeout(tlb_inval, timedout_seqno,
+						seqno_recv);
 		xe_pm_runtime_put(xe);
 	}
 }
diff --git a/drivers/gpu/drm/xe/xe_tlb_inval_types.h b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
index 80d2019fa20b..be0f8e99172e 100644
--- a/drivers/gpu/drm/xe/xe_tlb_inval_types.h
+++ b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
@@ -82,6 +82,14 @@ struct xe_tlb_inval_ops {
 	 * Return: Timeout delay for TLB invalidation in jiffies
 	 */
 	long (*timeout_delay)(struct xe_tlb_inval *tlb_inval);
+
+	/**
+	 * @timeout: Optional, called when fences time out, may sleep
+	 * @tlb_inval: TLB invalidation client
+	 * @seqno: Last timed out seqno
+	 * @seqno_recv: Last received seqno
+	 */
+	void (*timeout)(struct xe_tlb_inval *tlb_inval, int seqno, int seqno_recv);
 };
 
 /** struct xe_tlb_inval - TLB invalidation client (frontend) */
-- 
2.43.0

