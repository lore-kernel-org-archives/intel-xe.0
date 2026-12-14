Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8A2606A697
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FqdgLTnB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 870C910F517;
	Mon, 14 Dec 2026 11:34:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DDC310F517
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:34:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797248085; x=1828784085;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/L+9RS1cSv6ZRLqdtea4AZAEPMQfMJej2tWImSOiYz4=;
 b=FqdgLTnBaKg4F5DG5uPp1lAyBiq1iWUiPmaq8/Ohc6++qFZAQ2D/CmNy
 Roe9VEFyhkdkkBROhPWl8T5WtIGWKRIz2vM+NmX/2FNoS1E2GEcerWzSP
 T6udx2TMqwS+t+zht4r6kYzOYC3p0ExzPmWcYB03o87/xdLbe7amagiaM
 skmkmdo1xC3L0aFU7I7i4/oGY3BFEO7uOOy0s58mKXkxokFcmfiXP0Rb7
 3opO4mMIv/SWzb+lni2NHIld430tysgo1GKU+N1WPQkoj7+rgQpJV3N5N
 A2r2cS5mrCmdH4GPqp/e9+5gXEvh7TLeR6L7XRExz+GW+83LiZ+BXFdR7 A==;
X-CSE-ConnectionGUID: 6q8IH4qnQ2e9vZwaq7DKEA==
X-CSE-MsgGUID: kz5jPNmDTESdu0bo3ow+Rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6288566"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6288566"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:34:44 -0800
X-CSE-ConnectionGUID: mWBA3HXGQsOl/NjV1MRX3g==
X-CSE-MsgGUID: 1saOikIwTZK1B++i6CHrTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16372237"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 03:34:44 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, stable@vger.kernel.org
Subject: [PATCH v2 2/3] drm/xe/guc: Drop a stale SUSPEND when the reset walk
 completes a suspend
Date: Mon, 14 Dec 2026 03:34:35 -0800
Message-ID: <77f3cc3edadc2ed43d2e6ce33f2683ee73e9fefe.1797239233.git.shuicheng.lin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797239233.git.shuicheng.lin@intel.com>
References: <cover.1797239233.git.shuicheng.lin@intel.com>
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
walk completes the suspend. Keep a RESUME if the queue has been resumed
since, which can happen while a suspend wait still ends early on a
stopped GuC, so that it enables the queue again after the restart.

The stale message dates back to the initial driver, where the next
suspend re-added the still queued SUSPEND and corrupted the message list.
Since commit d79fdaef2b55 ("drm/xe: Allow suspend / resume to be safely
called multiple times") that suspend is dropped instead, and commit
3c316b09072c ("drm/xe/guc: Add suspend refcount to exec queue ops")
turned it into the assert above.

v2:
- Keep the RESUME if the queue has already been resumed again, which
  can happen without the next patch (Sashiko)

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 731189c5fcf7..b2188eebe523 100644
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
@@ -2802,10 +2821,29 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
 	}
 	xe_sched_msg_lock(sched);
 	if (q->guc->suspend_pending) {
+		/*
+		 * The suspend is completed here, so drop its SUSPEND message if
+		 * it has not been processed yet. Left queued, it would keep its
+		 * slot busy for the next suspend after a resume.
+		 *
+		 * While the queue is still suspended, a RESUME can only be
+		 * queued ahead of the SUSPEND, so drop it too, or it would
+		 * re-enable the queue after the restart. Once the queue has
+		 * been resumed since, e.g. because a suspend wait ended early
+		 * or the queue was killed, keep the RESUME, so that it enables
+		 * the queue again.
+		 */
+		put_pm += guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
+							   STATIC_MSG_SUSPEND);
+		if (q->guc->suspend_count)
+			put_pm += guc_exec_queue_cancel_msg_locked(q, q->guc->static_msgs +
+								   STATIC_MSG_RESUME);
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

