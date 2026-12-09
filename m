Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C69606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KsDIE2Gk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFD9610E6F6;
	Wed,  9 Dec 2026 10:33:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B84D10E5AF
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796812377; x=1828348377;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=XHUYWCd+zzvlrE3eS163mcrNTjqIJpT2M9ray2NTQsY=;
 b=KsDIE2GkmZLoYWHx4/W2FtRKC3e9TBM/63aOr1bMev/eeM9wRpalFTqw
 MXiBmYM7Tuf38Rkc261lRYpeMpiEm4MMmEz4gXW3yJ7EDQf3kHluUWMNX
 XgoI0Wztrm/mt3jU7/l9inm4AcMW6xWv3rBwlkUrFnYKBHoTZc2tZH5XC
 xZ/r2EfSMgem/F6h1YQq9RdHVk4xEKtKYIpwjVIpndUDj5fC3wODL4g65
 cIxxqc6BfBLsTB/aDuHblX7E2SK71iWfzTLs+wSE+JfC7jwRuvUe7j6KZ
 TAupDPe+gQz0/S7hlb90zqOl43xtNBAHLUSSzrH81MnhLtoy2Zf8bUQ9O A==;
X-CSE-ConnectionGUID: L5TXZNPhR1S1XoImykl44Q==
X-CSE-MsgGUID: CAOxSZ0fQwKFv9vsJeuiUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5667094"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5667094"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:32:56 -0800
X-CSE-ConnectionGUID: BUX2RfbLTw+OxxLHnes8pw==
X-CSE-MsgGUID: e9ZIiLcCQoiIZxFerPnnjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15339784"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa003.fm.intel.com with ESMTP; 09 Dec 2026 02:32:54 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH 1/4] drm/xe: Clamp preempt timeout to job timeout for non-LR
 exec queues
Date: Wed,  9 Dec 2026 16:07:52 +0530
Message-ID: <20261209103750.3701714-7-himal.prasad.ghimiray@intel.com>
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

A dma-fence job is killed by its TDR once it runs for job_timeout_ms, so
a longer preempt timeout is never used by such a context. Clamp the
per-queue preempt timeout of non-LR exec queues to the job timeout and
notify once when this happens.

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_exec_queue.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
index b1a8ef66ea47..2163713beee1 100644
--- a/drivers/gpu/drm/xe/xe_exec_queue.c
+++ b/drivers/gpu/drm/xe/xe_exec_queue.c
@@ -202,6 +202,9 @@ static int alloc_dep_schedulers(struct xe_device *xe, struct xe_exec_queue *q)
 	return 0;
 }
 
+/* Slack for GuC to reset a non-yielding context and run the waiting job before its TDR fires */
+#define XE_PREEMPT_TIMEOUT_MARGIN_MS	1000
+
 static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
 						   struct xe_vm *vm,
 						   u32 logical_mask,
@@ -240,6 +243,20 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
 				hwe->eclass->sched_props.preempt_timeout_us;
 	q->sched_props.job_timeout_ms =
 				hwe->eclass->sched_props.job_timeout_ms;
+	if (!(vm && xe_vm_in_lr_mode(vm))) {
+		u32 job_timeout_ms = q->sched_props.job_timeout_ms;
+		u32 margin_ms = min_t(u32, XE_PREEMPT_TIMEOUT_MARGIN_MS,
+				      job_timeout_ms / 2);
+		u64 max_preempt_us = (u64)(job_timeout_ms - margin_ms) * USEC_PER_MSEC;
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
-- 
2.43.0

