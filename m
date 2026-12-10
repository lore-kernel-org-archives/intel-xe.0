Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88648606A325
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a8DzGCB9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 534B8112A08;
	Thu, 10 Dec 2026 11:58:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0CCF10E02F
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 11:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796903915; x=1828439915;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=3Ib1KyiMrZi0YA7l+++aKLLqjJa3RM0oUmhLN23joTg=;
 b=a8DzGCB9M8mmvwX1dK0Kh2L0TC4trkXhYfyomjsB2JQjV8gSoo9G56J9
 nbdE8gku9+YMp4wEekCIy5Stj4QJGs64dz/fuNJu2VK71l4b8NFsHwouN
 Qg5LhFBYaWXpd/pX0UuMz9P+iJv5u11nFyJD2wJvRHY6IR+VrzoCPF/s1
 QEFaR4ZQ85jfVAvhnOYBDu8aOEzqYdnYywPHgMZceZI2J+X0wurLtM44a
 amEtVomCRze51iXgxiD8v12Gs3Rf/poiXcusyAePdWl0v5LSiFolFmczN
 aEekcxGUsjcZuF1lDr8n+u5bNLtuTMrXE1CTULnMWdohKwVr/GkD8B4ql g==;
X-CSE-ConnectionGUID: 6MMPWHuES2O+qhZkAJME1Q==
X-CSE-MsgGUID: 9QLHwjhqQ1ylRaMutatzGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5771900"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5771900"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:58:34 -0800
X-CSE-ConnectionGUID: M5EHhIFlTlKkj5KS3hRglQ==
X-CSE-MsgGUID: fNkMWKXxS8eoofa2KqpCjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17217227"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa012.fm.intel.com with ESMTP; 10 Dec 2026 03:58:32 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v2 0/6] drm/xe: Generic compute preempt timeout with robust
 TDR handling
Date: Thu, 10 Dec 2026 17:33:32 +0530
Message-ID: <20261210120331.3741808-8-himal.prasad.ghimiray@intel.com>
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

-v2:
Handle sashiko comments

Himal Prasad Ghimiray (6):
  drm/xe: Keep preempt timeout below job timeout for non-LR exec queues
  drm/xe/oa: Restore the exec queue's own preempt timeout and timeslice
  drm/xe: Let the TDR wait out the preempt timeout before escalating
  drm/xe: Scale schedule-disable waits with the preempt timeout
  Revert "drm/xe/cri: Increase default CCS preempt timeout to 7.5s"
  drm/xe: Add a Kconfig default preempt timeout for compute engines

 drivers/gpu/drm/xe/Kconfig.profile      | 22 +++++++++-
 drivers/gpu/drm/xe/xe_exec_queue.c      | 20 ++++++++-
 drivers/gpu/drm/xe/xe_guc_submit.c      | 56 +++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_hw_engine.c       | 26 ++++++++----
 drivers/gpu/drm/xe/xe_hw_engine.h       |  7 ++++
 drivers/gpu/drm/xe/xe_oa.c              |  8 +++-
 drivers/gpu/drm/xe/xe_oa_types.h        |  6 +++
 drivers/gpu/drm/xe/xe_sched_job_types.h |  3 ++
 8 files changed, 131 insertions(+), 17 deletions(-)

-- 
2.43.0

