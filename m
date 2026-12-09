Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA25B606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Uzjgr78Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7073810E5AF;
	Wed,  9 Dec 2026 10:33:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4449010E5AF
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796812383; x=1828348383;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=hjq9mcLO2ybGLFn+6NoyE+uGHxnEjCT08Yl65V3jC5w=;
 b=Uzjgr78ZaVhaDHpYVEl/4BM7vIWoc1l39nlrE1pK31kQ/pTsVNFEn/+s
 MX4Dv4+OWd+CFRgRuy03z7jiHrmfxc9wlvEfQV8F1slGNE2H1g5XfaqUb
 +fs13t4ZOC4Ce3IlqVv6j/qU2KM0/AzfeSJs9BLLQ09p5xn5lxq9qzBEO
 Hx3iHaaMPyInKVaipmPiBcdiafbds0ZMCcJWwqGUqYTAF74DSlZeT9UJ7
 vnZv1bUy8E0aYF2KATg9RE7dtcBnVJo/P8kaUfzn+PbMSH4wGJWvZFVC+
 oXPlrmslzgdtSdwZaCLtrxEBDtsHpjtAkA4lCX5MGrHZNUpPnfzfTYZcG g==;
X-CSE-ConnectionGUID: /pClTs+LQwiw3goabXgI/g==
X-CSE-MsgGUID: so+tN2krQGK/2DYNhjnzEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5667100"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5667100"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:33:03 -0800
X-CSE-ConnectionGUID: BW4A9um9RAum755UqjH5gA==
X-CSE-MsgGUID: /iGM7u4PTS+7a9UmnUi9AQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15339809"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa003.fm.intel.com with ESMTP; 09 Dec 2026 02:33:01 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH 4/4] drm/xe: Add a Kconfig default preempt timeout for compute
 engines
Date: Wed,  9 Dec 2026 16:07:55 +0530
Message-ID: <20261209103750.3701714-10-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
References: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compute contexts using thread-group preemption can only be preempted
once the thread groups already dispatched complete, so preemption
latency is the remaining run time of those thread groups. With the
640ms default, well behaved compute work is reset whenever another
context needs the engine. The preemption granularity is selected by
userspace per context, so this is not specific to one platform.

Add DRM_XE_PREEMPT_TIMEOUT_CCS, defaulting to 7.5s as recommended by
the compute side and matching i915's DRM_I915_PREEMPT_TIMEOUT_COMPUTE,
and use it as the initial preempt timeout of the compute engine class
on all platforms.

A compute job can sit unscheduled behind another context for up to
that preempt timeout, so default the compute job timeout to the preempt
timeout plus one second, capped at DRM_XE_JOB_TIMEOUT_MAX, to keep it
from being reported as hung (8.5s with the defaults).

Both can still be changed at runtime through the sysfs
preempt_timeout_us and job_timeout_ms knobs.

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/Kconfig.profile | 14 ++++++++++++++
 drivers/gpu/drm/xe/xe_hw_engine.c  | 14 ++++++++++++--
 drivers/gpu/drm/xe/xe_hw_engine.h  |  5 +++++
 3 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
index dd3985e502b8..4e3c27a37085 100644
--- a/drivers/gpu/drm/xe/Kconfig.profile
+++ b/drivers/gpu/drm/xe/Kconfig.profile
@@ -52,6 +52,20 @@ config DRM_XE_PREEMPT_TIMEOUT
 
 	  The range userspace may write via sysfs is bounded by
 	  DRM_XE_PREEMPT_TIMEOUT_MIN and DRM_XE_PREEMPT_TIMEOUT_MAX.
+config DRM_XE_PREEMPT_TIMEOUT_CCS
+	int "Default preempt timeout for compute engines (us, jiffy granularity)"
+	default 7500000 # microseconds
+	help
+	  Initial preemption timeout (in microseconds) for the compute engine
+	  class, used instead of DRM_XE_PREEMPT_TIMEOUT.
+
+	  Compute contexts using thread-group preemption can only be
+	  preempted once the dispatched thread groups complete, so a short
+	  timeout resets well behaved compute work under concurrency.
+
+	  It can be changed at runtime via the sysfs preempt_timeout_us knob
+	  and must be within DRM_XE_PREEMPT_TIMEOUT_MIN and
+	  DRM_XE_PREEMPT_TIMEOUT_MAX.
 config DRM_XE_PREEMPT_TIMEOUT_MAX
 	int "Hard upper limit for preempt timeout (us)"
 	default 10000000 # microseconds
diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index 7f304b9fe0e1..5cff35a47e70 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -546,13 +546,21 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
 
 	hwe->eclass = &gt->eclass[hwe->class];
 	if (!hwe->eclass->sched_props.job_timeout_ms) {
-		hwe->eclass->sched_props.job_timeout_ms = 5 * 1000;
+		/* A CCS job may wait out another context's preempt timeout before running */
+		hwe->eclass->sched_props.job_timeout_ms =
+			hwe->class == XE_ENGINE_CLASS_COMPUTE ?
+			min_t(u32, XE_HW_ENGINE_JOB_TIMEOUT_MAX,
+			      max_t(u32, 5 * 1000,
+				    XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS / USEC_PER_MSEC + 1000)) :
+			5 * 1000;
 		hwe->eclass->sched_props.job_timeout_min = XE_HW_ENGINE_JOB_TIMEOUT_MIN;
 		hwe->eclass->sched_props.job_timeout_max = XE_HW_ENGINE_JOB_TIMEOUT_MAX;
 		hwe->eclass->sched_props.timeslice_us = 1 * 1000;
 		hwe->eclass->sched_props.timeslice_min = XE_HW_ENGINE_TIMESLICE_MIN;
 		hwe->eclass->sched_props.timeslice_max = XE_HW_ENGINE_TIMESLICE_MAX;
-		hwe->eclass->sched_props.preempt_timeout_us = XE_HW_ENGINE_PREEMPT_TIMEOUT;
+		hwe->eclass->sched_props.preempt_timeout_us =
+			hwe->class == XE_ENGINE_CLASS_COMPUTE ?
+			XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS : XE_HW_ENGINE_PREEMPT_TIMEOUT;
 		hwe->eclass->sched_props.preempt_timeout_min = XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN;
 		hwe->eclass->sched_props.preempt_timeout_max = XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX;
 
@@ -1027,6 +1035,8 @@ int xe_hw_engines_init_early(struct xe_gt *gt)
 
 	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT < XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN);
 	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT > XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX);
+	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS < XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN);
+	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS > XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX);
 
 	for (i = 0; i < ARRAY_SIZE(gt->hw_engines); i++)
 		hw_engine_init_early(gt, &gt->hw_engines[i], i);
diff --git a/drivers/gpu/drm/xe/xe_hw_engine.h b/drivers/gpu/drm/xe/xe_hw_engine.h
index c3ee37f8cfc0..3924fce9617f 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.h
+++ b/drivers/gpu/drm/xe/xe_hw_engine.h
@@ -38,6 +38,11 @@ struct xe_exec_queue;
 #else
 #define XE_HW_ENGINE_PREEMPT_TIMEOUT (640 * 1000)
 #endif
+#ifdef CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS
+#define XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS
+#else
+#define XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS (7500 * 1000)
+#endif
 #ifdef CONFIG_DRM_XE_PREEMPT_TIMEOUT_MIN
 #define XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN CONFIG_DRM_XE_PREEMPT_TIMEOUT_MIN
 #else
-- 
2.43.0

