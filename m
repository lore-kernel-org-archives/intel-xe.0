Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034526071B4F
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:18 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA36F10E59E;
	Tue, 22 Dec 2026 16:10:17 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B17210E59E;
 Tue, 22 Dec 2026 16:10:16 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Generic_compute?=
 =?utf-8?q?_preempt_timeout_with_robust_TDR_handling_=28rev5=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 22 Dec 2026 16:10:16 -0000
Message-ID: <179795581617.49272.4493274509656944038@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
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

Series: drm/xe: Generic compute preempt timeout with robust TDR handling (rev5)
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
commit 2f54b970bd16cd9cc7113f29f1aaf469ea22948c
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Date:   Tue Dec 22 21:08:50 2026 +0530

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
    
    Reviewed-by: Matthew Auld <matthew.auld@intel.com>
    Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
+ /mt/dim checkpatch 04fe7e13e4a989e268e4c5d590bfff9cca9e64df drm-intel
7ca7f1a3abf8 drm/xe: Keep preempt timeout below job timeout for non-LR exec queues
e49edd47f07c drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice
bb011fc40d1d drm/xe: Let the TDR wait out the preempt timeout before escalating
-:62: WARNING:LONG_LINE: line length of 102 exceeds 100 columns
#62: FILE: drivers/gpu/drm/xe/xe_guc_submit.c:1498:
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_us),

-:63: WARNING:LONG_LINE: line length of 104 exceeds 100 columns
#63: FILE: drivers/gpu/drm/xe/xe_guc_submit.c:1499:
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout_us));

total: 0 errors, 2 warnings, 0 checks, 84 lines checked
6294c0d17b14 drm/xe: Scale schedule-disable waits with the preempt timeout
1fa6b6c776c1 Revert "drm/xe/cri: Increase default CCS preempt timeout to 7.5s"
1bd70cb5ab13 drm/xe: Add a Kconfig default preempt timeout for compute engines
2f54b970bd16 drm/xe: Kick timed out jobs off the engine with the minimum preempt timeout


