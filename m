Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9DB606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T1yHuX4K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 146C810E691;
	Wed,  9 Dec 2026 10:33:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 726BE10E6F6
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796812375; x=1828348375;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=CFIUjZckA/DhuhLhigbw/JrdwIrO5AH3JTQ4o6fxLtM=;
 b=T1yHuX4KV5esrK7s+8rAJyKKDvIdDFqWM7Q/hxajoZTaBE4PbZFv96hE
 5bsBiipfTBl86K5Pzuf7PTUyXTOH2+tmTvrmp2CApyGE8KirvikTJRkK+
 0YZ8CdOolWg9LfmAn6AohAaGJvY0FZ7qODgC71sraYgPLZD9EsJpmeDvt
 3Ht1gJUTcY/Hm0ZJV5mUYGf0Mb872Q9ug1Us1+EzvOIRA1k5PtQXbvSYS
 A3rdCz0FrcJQuGleXT+s+9axxZioYRjMUUoh78gzEq7+OfjKmlPzaYbCN
 f3c3fuX3lVbca4xQkqQ6g08FAH5MhXv6zb03oDt/EXrw6TvyWtCUepQhM Q==;
X-CSE-ConnectionGUID: p2gHOY2oTNaXwZTqeDSuIw==
X-CSE-MsgGUID: h9tQ7RAQSM2l1+FsPyvWjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5667093"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5667093"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:32:54 -0800
X-CSE-ConnectionGUID: 2QDVHMSVSoekz8/f+BGrng==
X-CSE-MsgGUID: LMFg3dafSJ67HDkGQHw4zw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15339776"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa003.fm.intel.com with ESMTP; 09 Dec 2026 02:32:52 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH 0/4] drm/xe: Generic compute preempt timeout with robust TDR
 handling
Date: Wed,  9 Dec 2026 16:07:51 +0530
Message-ID: <20261209103750.3701714-6-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Compute contexts using thread-group preemption can only be preempted
once the thread groups already dispatched complete, so a short preempt
timeout resets well behaved compute work under concurrency. Commit
2868e2fa60eb ("drm/xe/cri: Increase default CCS preempt timeout to
7.5s") addressed this for CRI only. However, the preemption granularity
is selected by userspace per context and is not tied to a platform, so
the same problem applies everywhere compute runs.

That commit also exposed a fragility in the TDR: it assumes a job that
has not started within the job timeout means GuC stopped scheduling.
Once the preempt timeout exceeds the job timeout, a healthy job waiting
behind a context that is slow to preempt escalates to a GT reset and
takes unrelated queues down with it
(igt@xe_exec_threads@threads-hang-basic). The same happens on any
platform if an administrator raises preempt_timeout_us through sysfs.

This series makes the long compute preempt timeout generic and makes
hang detection robust against it, regardless of how the timeouts are
configured.

Himal Prasad Ghimiray (4):
  drm/xe: Clamp preempt timeout to job timeout for non-LR exec queues
  drm/xe: Let the TDR wait out the preempt timeout before escalating
  Revert "drm/xe/cri: Increase default CCS preempt timeout to 7.5s"
  drm/xe: Add a Kconfig default preempt timeout for compute engines

 drivers/gpu/drm/xe/Kconfig.profile      | 14 ++++++++++++++
 drivers/gpu/drm/xe/xe_exec_queue.c      | 17 +++++++++++++++++
 drivers/gpu/drm/xe/xe_guc_submit.c      | 20 ++++++++++++++++++++
 drivers/gpu/drm/xe/xe_hw_engine.c       | 21 ++++++++++++---------
 drivers/gpu/drm/xe/xe_hw_engine.h       |  5 +++++
 drivers/gpu/drm/xe/xe_sched_job_types.h |  2 ++
 6 files changed, 70 insertions(+), 9 deletions(-)

-- 
2.43.0

