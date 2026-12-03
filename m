Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE0E606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:55:53 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A203710E133;
	Thu,  3 Dec 2026 07:55:53 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE31010E133;
 Thu,  3 Dec 2026 07:55:51 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/hw=5Fengine=5Fgrou?=
 =?utf-8?q?p=3A_Fix_resume_racing_a_pending_suspend?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 07:55:51 -0000
Message-ID: <179628455183.32190.8529768050038278561@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261203080016.3093097-1-krishnaiah.bommu@intel.com>
In-Reply-To: <20261203080016.3093097-1-krishnaiah.bommu@intel.com>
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

Series: drm/xe/hw_engine_group: Fix resume racing a pending suspend
URL   : https://patchwork.freedesktop.org/series/180395/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
3009867cd31863246e4afc138520a7a8bd37bb11
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 369719bf803cb18c0de44aaf15e91d13a0ae81d5
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
Date:   Thu Dec 3 13:30:16 2026 +0530

    drm/xe/hw_engine_group: Fix resume racing a pending suspend
    
    hw_engine_group_resume_lr_jobs_func() calls resume() on every queue with
    lr.suspended set without checking that the queue's suspend has
    completed. resume() asserts that suspend_pending is clear unless the
    queue is killed, banned or wedged, so a queue that still has a suspend
    in flight when the worker runs trips it:
    
      Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)' failed!
      WARNING: drivers/gpu/drm/xe/xe_guc_submit.c at __guc_exec_queue_resume
      Workqueue: xe-resume-lr-jobs-wq hw_engine_group_resume_lr_jobs_func
    
    This is hit around a GT reset, in two windows:
    
    1) The GuC is running but the suspend has not completed yet. Drain it
       with suspend_wait_blocking() before resuming, and skip queues whose
       wait failed or that are reset/killed/banned/wedged, in the same way
       the err_resume path of xe_hw_engine_group_suspend_faulting_lr_jobs()
       already does. The blocking variant is used because the queue may
       belong to a different process than the one that triggered the mode
       switch, so an interruptible wait could leave it suspended forever.
    
    2) GuC submission is stopped. A queued SUSPEND message cannot run, so
       suspend_pending stays set, and guc_exec_queue_wait_suspend_done()
       returns success because its wait condition includes
       xe_guc_read_stopped(). The RESUME message is queued behind the
       pending SUSPEND and both are processed in order once submission
       restarts, so resuming is valid. Allow it in the assertion in
       __guc_exec_queue_resume(), as is already done for killed, banned and
       wedged queues.
    
    Fixes: d16ef1a18e39 ("drm/xe/exec: Switch hw engine group execution mode upon job submission")
    Assisted-by: LLM
    Cc: Matthew Brost <matthew.brost@intel.com>
    Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
    Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
+ /mt/dim checkpatch 603e34c221bc99919ea015472f0388e4de983efd drm-intel
369719bf803c drm/xe/hw_engine_group: Fix resume racing a pending suspend
-:12: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#12: 
  Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)' failed!

-:36: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#36: 
Assisted-by: LLM

-:36: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#36: 
Assisted-by: LLM

total: 1 errors, 2 warnings, 0 checks, 25 lines checked


