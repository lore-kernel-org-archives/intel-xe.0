Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEB8606A69B
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cg9flnTH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79C5810F470;
	Mon, 14 Dec 2026 11:22:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB28910E4C3
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:22:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797247343; x=1828783343;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=9Xy8GEldns64Baeev+Uwww2s+ZfwsXy+SVNRXyFT7wk=;
 b=cg9flnTH8wU43RCptDcQeetWiyiW79h9Ac8ReEPGzsE8jd8pmPIhmP9E
 fdI1y4xtiuL3AOmbODlpohkIFNk7D1xrfktOIU6YA2b1m6DrvKyAP22as
 HQ87eJxRMjKK29APh4qSTHX3YdftHfkgQFDLrRaK0oEO5sSXGm+3Ks3KS
 P/5jILX3J3IpGfQS5yf4hvzDCOSC0SGM0DC3UHgrVTx4XbL+3FTwcQGCJ
 gBKl++yp0FsH/af9+RCDYFaKOZqI/8FAXBqTr7Xi6BfLqFsrgWdA4NXTu
 krNfBDwYUUIn22MVQ763vZdUv1uG38AyrIvF5BrGx89HeNy20cN7sou/I g==;
X-CSE-ConnectionGUID: uOLHbIi6SsKQVmQXSHi6aw==
X-CSE-MsgGUID: +rlpwB6ORo+a/4DWf/jUSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6156094"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6156094"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:22:17 -0800
X-CSE-ConnectionGUID: KTGU0Qx0TWOEfbm6hxhCNw==
X-CSE-MsgGUID: aeBK4vEpRhyh2rMrmgJL4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16701756"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 03:22:14 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v4 0/7] drm/xe: Generic compute preempt timeout with robust
 TDR handling
Date: Mon, 14 Dec 2026 16:57:19 +0530
Message-ID: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

-v2/v3:
Handle sashiko comments

-v4
Added new patch

Himal Prasad Ghimiray (7):
  drm/xe: Keep preempt timeout below job timeout for non-LR exec queues
  drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice
  drm/xe: Let the TDR wait out the preempt timeout before escalating
  drm/xe: Scale schedule-disable waits with the preempt timeout
  Revert "drm/xe/cri: Increase default CCS preempt timeout to 7.5s"
  drm/xe: Add a Kconfig default preempt timeout for compute engines
  drm/xe: Kick timed out jobs off the engine with the minimum preempt
    timeout

 drivers/gpu/drm/xe/Kconfig.profile      | 22 +++++++++-
 drivers/gpu/drm/xe/xe_exec_queue.c      | 20 ++++++++-
 drivers/gpu/drm/xe/xe_guc_submit.c      | 57 +++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_hw_engine.c       | 26 +++++++----
 drivers/gpu/drm/xe/xe_hw_engine.h       |  7 +++
 drivers/gpu/drm/xe/xe_oa.c              | 10 ++++-
 drivers/gpu/drm/xe/xe_oa_types.h        |  6 +++
 drivers/gpu/drm/xe/xe_sched_job_types.h |  3 ++
 8 files changed, 133 insertions(+), 18 deletions(-)

-- 
2.43.0

