Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465EE606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:34:10 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07AE510E337;
	Mon, 14 Dec 2026 08:34:10 +0000 (UTC)
Received: from 6630a4f26a2b (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38E6910F352;
 Mon, 14 Dec 2026 08:34:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_CI=2Echeckpatch=3A_warning_for_drm/xe=3A_Generic_compute?=
 =?utf-8?q?_preempt_timeout_with_robust_TDR_handling_=28rev3=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 14 Dec 2026 08:34:08 -0000
Message-ID: <179723724822.5474.14341053103264208639@6630a4f26a2b>
X-Patchwork-Hint: ignore
References: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261214075436.4095065-8-himal.prasad.ghimiray@intel.com>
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

Series: drm/xe: Generic compute preempt timeout with robust TDR handling (rev3)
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
commit 31e694ae2dd9f36eb4303dc84576fa43c8904284
Author: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Date:   Mon Dec 14 13:24:43 2026 +0530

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
    timeout plus one second, but no less than 5s and no more than
    DRM_XE_JOB_TIMEOUT_MAX, to keep it from being reported as hung (8.5s
    with the defaults).
    
    Both can still be changed at runtime through the sysfs
    preempt_timeout_us and job_timeout_ms knobs.
    
    v2:
    - Also apply to RCS on GTs without CCS
    - Add Kconfig range for DRM_XE_PREEMPT_TIMEOUT_CCS (Sashiko)
    - Round up the derived job timeout using the margin define (Sashiko)
    - Update Kconfig help texts (Sashiko)
    - Use DIV_ROUND_UP_ULL() to avoid a 32-bit overflow (Sashiko)
    - Mention the 5s job timeout floor (Sashiko)
    
    Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
+ /mt/dim checkpatch 3a454572bff94eafc06b0d9969dac9f244d2001f drm-intel
b2e2ec623f64 drm/xe: Keep preempt timeout below job timeout for non-LR exec queues
c76c33e7692f drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice
86b625417cf4 drm/xe: Let the TDR wait out the preempt timeout before escalating
-:58: WARNING:LONG_LINE: line length of 102 exceeds 100 columns
#58: FILE: drivers/gpu/drm/xe/xe_guc_submit.c:1494:
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_us),

-:59: WARNING:LONG_LINE: line length of 104 exceeds 100 columns
#59: FILE: drivers/gpu/drm/xe/xe_guc_submit.c:1495:
+			     READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout_us));

total: 0 errors, 2 warnings, 0 checks, 82 lines checked
f1d35bc0d11e drm/xe: Scale schedule-disable waits with the preempt timeout
74c613d2095b Revert "drm/xe/cri: Increase default CCS preempt timeout to 7.5s"
31e694ae2dd9 drm/xe: Add a Kconfig default preempt timeout for compute engines
-:105: WARNING:LONG_LINE: line length of 103 exceeds 100 columns
#105: FILE: drivers/gpu/drm/xe/xe_hw_engine.c:558:
+				    DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC) +

total: 0 errors, 1 warnings, 0 checks, 88 lines checked


