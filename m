Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A99606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 04:52:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 476AE10E44B;
	Mon,  7 Dec 2026 04:52:16 +0000 (UTC)
Received: from 04efc21d0ff1 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EE2D10E44B;
 Mon,  7 Dec 2026 04:52:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe/hw=5Fengine=5Fgrou?=
 =?utf-8?q?p=3A_Fix_resume_racing_a_pending_suspend_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Bommu Krishnaiah" <krishnaiah.bommu@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 07 Dec 2026 04:52:15 -0000
Message-ID: <179661913532.895.2629355296707599468@04efc21d0ff1>
X-Patchwork-Hint: ignore
References: <20261207045630.313395-1-krishnaiah.bommu@intel.com>
In-Reply-To: <20261207045630.313395-1-krishnaiah.bommu@intel.com>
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

Series: drm/xe/hw_engine_group: Fix resume racing a pending suspend (rev2)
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
commit 3cf35a967c78c6572acc730eab544bb52f7c80e0
Author: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
Date:   Mon Dec 7 10:26:29 2026 +0530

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
    
    This is hit around a GT reset. While GuC submission is stopped, a queued
    SUSPEND cannot run, yet the wait for it returns early because it also
    completes on xe_guc_read_stopped(), so the queue is resumed before its
    suspend ran.
    
    Drain the suspend in the worker with suspend_wait_blocking(), and make
    that wait on bare metal keep waiting while the GuC is stopped, as the
    SUSPEND runs once submission restarts. Always resume afterwards and
    clear lr.suspended: a timeout bans the queue, which resume() tolerates,
    and skipping it would leave the suspend counts unbalanced.
    
    Fixes: d16ef1a18e39 ("drm/xe/exec: Switch hw engine group execution mode upon job submission")
    Cc: Matthew Brost <matthew.brost@intel.com>
    Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
    Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
+ /mt/dim checkpatch 670383f0c62a6e0efb95b2f9300e6fc3927c323e drm-intel
3cf35a967c78 drm/xe/hw_engine_group: Fix resume racing a pending suspend
-:13: WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#13: 
  Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)' failed!

total: 0 errors, 1 warnings, 0 checks, 87 lines checked


