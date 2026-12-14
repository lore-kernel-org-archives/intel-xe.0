Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423CD606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 12:49:35 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07DF210F58C;
	Mon, 14 Dec 2026 12:49:35 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2EB210F58C;
 Mon, 14 Dec 2026 12:49:33 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Generic_compute?=
 =?utf-8?q?_preempt_timeout_with_robust_TDR_handling_=28rev4=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 12:49:33 -0000
Message-ID: <179725257392.7019.12053110679030021353@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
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

Series: drm/xe: Generic compute preempt timeout with robust TDR handling (rev4)
URL   : https://patchwork.freedesktop.org/series/180973/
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
commit 51df95b85b3556558447c5c5ab24a758e6e9bd96
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Date:   Mon Dec 14 16:57:26 2026 +0530

    drm/xe: Kick timed out jobs off the engine with the minimum preempt timeout
    
    The TDR disables scheduling of a timed out queue with the minimum
    preempt timeout only when the timeout check was skipped. This dates
    back to when the schedule disable was issued before the timeout check,
    to sample the context timestamp, and the job could still turn out to
    be healthy, so it had to be preempted gracefully.
    
    Since commit bb63e7257e63 ("drm/xe: Avoid toggling schedule state to
    check LRC timestamp in TDR") the timeout check and capture are done
    before the schedule disable, which is only reached once the job is
    deemed hung and the queue banned. Nothing depends on the context
    yielding anymore, but GuC still waits out its preempt timeout before
    resetting the engine, delaying recovery by up to that timeout.
    
    Always use the minimum preempt timeout.
    
    Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
+ /mt/dim checkpatch 00d0aa8acb7caedd407e7d6ddcd7981e9c75944a drm-intel
d80814a84440 drm/xe: Keep preempt timeout below job timeout for non-LR exec queues
f1a5ac655b20 drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice
3bf5972ecb36 drm/xe: Let the TDR wait out the preempt timeout before escalating
-:58: WARNING:LONG_LINE: line length of 102 exceeds 100 columns
#58: FILE: drivers/gpu/drm/xe/xe_guc_submit.c:1494:
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_us),

-:59: WARNING:LONG_LINE: line length of 104 exceeds 100 columns
#59: FILE: drivers/gpu/drm/xe/xe_guc_submit.c:1495:
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout_us));

total: 0 errors, 2 warnings, 0 checks, 82 lines checked
f1388c8aef98 drm/xe: Scale schedule-disable waits with the preempt timeout
396b07573557 Revert "drm/xe/cri: Increase default CCS preempt timeout to 7.5s"
1e3f67770a9a drm/xe: Add a Kconfig default preempt timeout for compute engines
-:105: WARNING:LONG_LINE: line length of 103 exceeds 100 columns
#105: FILE: drivers/gpu/drm/xe/xe_hw_engine.c:558:
+				    DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC) +

total: 0 errors, 1 warnings, 0 checks, 88 lines checked
51df95b85b35 drm/xe: Kick timed out jobs off the engine with the minimum preempt timeout


