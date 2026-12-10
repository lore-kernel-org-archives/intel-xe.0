Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8527606A325
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 16:35:20 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C0A5112C60;
	Thu, 10 Dec 2026 16:35:20 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA2CD112C60;
 Thu, 10 Dec 2026 16:35:18 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Generic_compute?=
 =?utf-8?q?_preempt_timeout_with_robust_TDR_handling_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 10 Dec 2026 16:35:18 -0000
Message-ID: <179692051882.1708.8841276892184806842@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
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

Series: drm/xe: Generic compute preempt timeout with robust TDR handling (rev2)
URL   : https://patchwork.freedesktop.org/series/180973/
State : warning

== Summary ==

+ KERNEL=/kernel
+ git clone https://gitlab.freedesktop.org/drm/maintainer-tools mt
Cloning into 'mt'...
warning: redirecting to https://gitlab.freedesktop.org/drm/maintainer-tools.git/
+ git -C mt rev-list -n1 origin/master
c593932d3e7102ad0c425e48a633ca82ece28500
+ cd /kernel
+ git config --global --add safe.directory /kernel
+ git log -n1
commit 47a3f0a6ad928fa108b9abb1dd99b61ddb02379c
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Date:   Thu Dec 10 17:33:38 2026 +0530

    drm/xe: Add a Kconfig default preempt timeout for compute engines
    
    Compute contexts using thread-group preemption can only be preempted
    once the thread groups already dispatched complete, so preemption
    latency is the remaining run time of those thread groups. With the
    640ms default, well behaved compute work is reset whenever another
    context needs the engine. The preemption granularity is selected by
    userspace per context, so this is not specific to one platform.
    
    Add DRM_XE_PREEMPT_TIMEOUT_CCS, defaulting to 7.5s as recommended by
    the compute side and matching i915's DRM_I915_PREEMPT_TIMEOUT_COMPUTE,
    and use it as the initial preempt timeout of the compute engine class
    on all platforms, and of the render engine class on GTs without CCS
    where compute work runs on RCS.
    
    A compute job can sit unscheduled behind another context for up to
    that preempt timeout, so default the compute job timeout to the preempt
    timeout plus one second, capped at DRM_XE_JOB_TIMEOUT_MAX, to keep it
    from being reported as hung (8.5s with the defaults).
    
    Both can still be changed at runtime through the sysfs
    preempt_timeout_us and job_timeout_ms knobs.
    
    v2:
    - Also apply to RCS on GTs without CCS
    - Add Kconfig range for DRM_XE_PREEMPT_TIMEOUT_CCS (Sashiko)
    - Round up the derived job timeout using the margin define (Sashiko)
    - Update Kconfig help texts (Sashiko)
    
    Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
+ /mt/dim checkpatch 7267c0e6c5547a8b12fa565adbdf422fe0a0b42a drm-intel
7bb9bc4a44e8 drm/xe: Keep preempt timeout below job timeout for non-LR exec queues
1104a96cb457 drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice
c00384d3deb9 drm/xe: Let the TDR wait out the preempt timeout before escalating
-:58: WARNING:LONG_LINE: line length of 102 exceeds 100 columns
#58: FILE: drivers/gpu/drm/xe/xe_guc_submit.c:1494:
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_us),

-:59: WARNING:LONG_LINE: line length of 104 exceeds 100 columns
#59: FILE: drivers/gpu/drm/xe/xe_guc_submit.c:1495:
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout_us));

total: 0 errors, 2 warnings, 0 checks, 82 lines checked
faab5823bf81 drm/xe: Scale schedule-disable waits with the preempt timeout
498f1927546b Revert "drm/xe/cri: Increase default CCS preempt timeout to 7.5s"
47a3f0a6ad92 drm/xe: Add a Kconfig default preempt timeout for compute engines


