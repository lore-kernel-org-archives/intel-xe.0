Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545FF606A31C
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 21:24:20 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D5B910F69D;
	Mon,  7 Dec 2026 21:24:20 +0000 (UTC)
Received: from 04efc21d0ff1 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 399AE10F69D;
 Mon,  7 Dec 2026 21:24:19 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/hw=5Fengine=5Fgrou?=
 =?utf-8?q?p=3A_Fix_resume_racing_a_pending_suspend_=28rev5=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 07 Dec 2026 21:24:19 -0000
Message-ID: <179667865923.6907.2760259985784235476@04efc21d0ff1>
X-Patchwork-Hint: ignore
References: <20261207161215.452222-1-krishnaiah.bommu@intel.com>
In-Reply-To: <20261207161215.452222-1-krishnaiah.bommu@intel.com>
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

Series: drm/xe/hw_engine_group: Fix resume racing a pending suspend (rev5)
URL   : https://patchwork.freedesktop.org/series/180395/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
25040e3654c74c4727bd167bb14eb5499593d6b0
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 5f5d8099f30495171d98c72e4ad5aedd476eac6c
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
Date:   Mon Dec 7 21:42:14 2026 +0530

    drm/xe/hw_engine_group: Fix resume racing a pending suspend
    
    hw_engine_group_resume_lr_jobs_func() calls resume() on every queue with
    lr.suspended set without checking that the queue's suspend has
    completed. resume() requires the suspend to be done and asserts that
    suspend_pending is clear unless the queue is killed, banned or wedged,
    so a queue that still has a suspend in flight when the worker runs trips
    it:
    
      Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)' failed!
      WARNING: drivers/gpu/drm/xe/xe_guc_submit.c at __guc_exec_queue_resume
      Workqueue: xe-resume-lr-jobs-wq hw_engine_group_resume_lr_jobs_func
    
    This is hit around a GT reset: a SUSPEND queued while GuC submission is
    stopped cannot run, yet the wait for it returns early.
    
    Make the worker wait for the suspend, sitting out the reset with a
    bounded wait, then always resume. If a reset left an earlier RESUME
    queued, cancel the SUSPEND that never ran instead of queueing a second
    RESUME.
    
    Fixes: d16ef1a18e39 ("drm/xe/exec: Switch hw engine group execution mode upon job submission")
    Assisted-by: LLM
    Cc: Matthew Brost <matthew.brost@intel.com>
    Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
    Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
+ /mt/dim checkpatch f8c4c7083b544e407fc49706ea3bc41f84d41be1 drm-intel
5f5d8099f304 drm/xe/hw_engine_group: Fix resume racing a pending suspend
-:13: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#13: 
  Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)' failed!

-:26: WARNING:BAD_SIGN_OFF: Non-standard signature: Assisted-by:
#26: 
Assisted-by: LLM

-:26: ERROR:BAD_SIGN_OFF: Unrecognized email address: 'LLM'
#26: 
Assisted-by: LLM

total: 1 errors, 2 warnings, 0 checks, 239 lines checked


