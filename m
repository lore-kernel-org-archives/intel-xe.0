Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6BE606A334
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 07:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mjJL/BzF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25B8610F0E0;
	Mon, 14 Dec 2026 07:48:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9637010E180
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 07:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797234486; x=1828770486;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=lXuaSDwPNBBASQ7zflSu26yRVNl74cb9+aoHu5b767I=;
 b=mjJL/BzFh2gLAkpJM0IlPlPqzshrxkCla5anqxoql8YYevkBx2pe3G9+
 H9VbitFfv4uvkt2PB3J0mqKPn/KKIL5R1vtARuVq3OjrDbty6LIEhFZUK
 Cs46TxA8kD2miYNkd5LUsPmZybhR6vTR5wK7jfF0NA7BPiZGITUHLgbbC
 wRj9ymUdniN9MxfFcqVnmNhTtEwGD17HTls/cDJhw+JHSMmD/oYrzbSZy
 BRKfhubdXplZJw1T9JukpmYAT6QRR3SXAi6182Sr9rM1rla8Nxf36iiLU
 V0YLKsZwzV06uTwSnKDOZYayWnUpXY2ECZ4k3S42ELIgpyDvDumVpqccm A==;
X-CSE-ConnectionGUID: N5eMIuLxTE6bXh9aPYiYZA==
X-CSE-MsgGUID: SU/nO/uYSv+lyiQP5bxRYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="567464"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="567464"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:48:06 -0800
X-CSE-ConnectionGUID: 4wLR9FK8QlmZ4EEnUXLqbQ==
X-CSE-MsgGUID: vgvFhRZYSweuIHX2KyhQxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16312705"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa008.jf.intel.com with ESMTP; 13 Dec 2026 23:48:06 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, stable@vger.kernel.org
Subject: [PATCH 2/3] drm/xe/guc: Drop a stale SUSPEND when the reset walk
 completes a suspend
Date: Sun, 13 Dec 2026 23:47:27 -0800
Message-ID: <ff84b046d828a4a1f8660132c88eefe630f9a0d7.1797228394.git.shuicheng.lin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797228394.git.shuicheng.lin@intel.com>
References: <cover.1797228394.git.shuicheng.lin@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the GT reset walk completes a pending suspend, guc_exec_queue_stop()
leaves its SUSPEND message queued. If the queue is resumed and suspended
again before that message is processed, the next suspend finds the slot
still busy:

  Assertion `added` failed!
  WARNING: ... at __guc_exec_queue_suspend

and after the restart the stale SUSPEND and RESUME run in the wrong
order, re-enabling a queue that should be suspended.

Drop the SUSPEND message, and any RESUME queued ahead of it, when the
walk completes the suspend.

The stale message dates back to the initial driver, where the next
suspend re-added the still queued SUSPEND and corrupted the message list.
Since commit d79fdaef2b55 ("drm/xe: Allow suspend / resume to be safely
called multiple times") that suspend is dropped instead, and commit
3c316b09072c ("drm/xe/guc: Add suspend refcount to exec queue ops")
turned it into the assert above.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 731189c5fcf7..b384948d842f 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2328,6 +2328,24 @@ static bool guc_exec_queue_try_add_msg(struct xe_exec_queue *q,
 	return true;
 }
 
+/*
+ * Remove @msg from the message queue if it is queued. Returns true if the
+ * caller must drop the runtime PM reference the message held, after releasing
+ * msg_lock.
+ */
+static bool guc_exec_queue_cancel_msg_locked(struct xe_exec_queue *q,
+					     struct xe_sched_msg *msg)
+{
+	lockdep_assert_held(&q->guc->sched.msg_lock);
+
+	if (list_empty(&msg->link))
+		return false;
+
+	list_del_init(&msg->link);
+
+	return msg->opcode & MSG_PM_REF;
+}
+
 #define STATIC_MSG_CLEANUP	0
 #define STATIC_MSG_SUSPEND	1
 #define STATIC_MSG_RESUME	2
@@ -2791,6 +2809,7 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 {
 	struct xe_gpu_scheduler *sched = &q->guc->sched;
 	bool do_destroy = false;
+	int put_pm = 0;
 
 	/* Stop scheduling + flush any DRM scheduler operations */
 	xe_sched_submission_stop(sched);
@@ -2802,10 +2821,24 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 	}
 	xe_sched_msg_lock(sched);
 	if (q->guc->suspend_pending) {
+		/*
+		 * The suspend is completed here, so drop its SUSPEND message if
+		 * it has not been processed yet, and any RESUME, which unless
+		 * the queue is killed, banned or wedged can only be queued ahead
+		 * of it. Left queued, the SUSPEND would keep its slot busy for
+		 * the next suspend after a resume, and the RESUME would
+		 * re-enable the queue after the restart while it is suspended.
+		 */
+		put_pm += guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
+							   STATIC_MSG_SUSPEND);
+		put_pm += guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
+							   STATIC_MSG_RESUME);
 		set_exec_queue_suspended(q);
 		suspend_fence_signal(q);
 	}
 	xe_sched_msg_unlock(sched);
+	while (put_pm--)
+		xe_pm_runtime_put(guc_to_xe(guc));
 	atomic_and(EXEC_QUEUE_STATE_WEDGED | EXEC_QUEUE_STATE_BANNED |
 		   EXEC_QUEUE_STATE_KILLED | EXEC_QUEUE_STATE_DESTROYED |
 		   EXEC_QUEUE_STATE_SUSPENDED,
-- 
2.43.0

