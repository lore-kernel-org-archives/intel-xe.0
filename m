Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93CD5606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 13:28:24 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CC5C10E774;
	Mon, 14 Dec 2026 13:28:24 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6230810E774;
 Mon, 14 Dec 2026 13:28:23 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/guc=3A_Fix_suspend?=
 =?utf-8?q?_wait_racing_a_GT_reset_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Shuicheng Lin" <shuicheng.lin@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 13:28:23 -0000
Message-ID: <179725490339.7188.1347827538458143923@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <cover.1797239233.git.shuicheng.lin@intel.com>
In-Reply-To: <cover.1797239233.git.shuicheng.lin@intel.com>
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: intel-xe@lists.freedesktop.org
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: drm/xe/guc: Fix suspend wait racing a GT reset (rev2)
URL   : https://patchwork.freedesktop.org/series/181425/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
f56d643d727e9ff0d3bb67916b2e0ac33290c04c
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit e8b1acbdbc032a55adfd60ddf59e7a8097962baa
Author: Shuicheng Lin <shuicheng.lin@intel.com>
Date:   Mon Dec 14 03:34:36 2026 -0800

    drm/xe/guc: Don't end a suspend wait while a GT reset is pending
    
    guc_exec_queue_wait_suspend_done() returns as soon as GuC submission is
    stopped, assuming the GT reset completes the pending suspend when it
    walks the queues. But submission is stopped before the walk, and a
    suspend can also be issued after it. The caller then resumes a queue
    whose suspend is still pending:
    
      Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)` failed!
      ... hw_engine_group_resume_lr_jobs_func
    
    Drop the stopped check and wait for the suspend to complete, or for the
    queue to be killed or wedged. A suspend issued after the walk stays
    queued and is processed once submission restarts.
    
    So that a slow reset doesn't time the wait out and ban the queue, first
    wait for an in-flight GT reset to restart submission, then restart the
    suspend timeout. Bound the total time spent waiting for resets to one
    suspend timeout, so a stuck reset can't block the preempt fence worker
    or the hw engine group indefinitely. Wake the waiter when a queue is
    wedged without a reset, and when a suspend completes or a queue is
    killed while submission is stopped; the reset walk and wedging without a
    reset wake the waiters for the reset once rather than for each queue.
    When undoing a failed mode switch, skip a queue that is already reset or
    banned, e.g. by the failed wait, instead of waiting for it again.
    
    A stopped GuC no longer ends the wait, so make sure a user exec queue
    can't be created on a device that is being wedged: such a queue is
    neither wedged nor killed by the wedge, and a suspend of it would only
    end at the timeout.
    
    v2:
    - Only allow the extra timeout for a stopped GuC on a device that is not
      wedged and with reset budget left, but also if a reset was queued in
      the meantime (Sashiko)
    - Wake the waiters for the reset once after the reset walk and wedging
      without a reset, rather than for each queue (Sashiko)
    - Fail creating a user exec queue that raced with wedging (Sashiko)
    
    Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
    Cc: Matthew Brost <matthew.brost@intel.com>
    Cc: stable@vger.kernel.org
    Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
    Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
    Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358
    Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
+ /mt/dim checkpatch 5c9cb59de7ead3d210b5670a2bf39e9e81140a18 drm-intel
063e3df61eae drm/xe/guc: Don't spin in the VF suspend wait when a signal is pending
d27f77911639 drm/xe/guc: Drop a stale SUSPEND when the reset walk completes a suspend
e8b1acbdbc03 drm/xe/guc: Don't end a suspend wait while a GT reset is pending
-:13: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#13: 
  Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)` failed!

total: 0 errors, 1 warnings, 0 checks, 373 lines checked


