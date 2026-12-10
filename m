Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9161606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zn7peChr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C864112864;
	Thu, 10 Dec 2026 10:27:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1FEE11223E
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796898453; x=1828434453;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=AoilAVbMd+Ev3VICJlmP8h3F68nLvoYQLeefmOhH7C0=;
 b=Zn7peChrTkJ9DzrhytAnSIrkqXmw6I6zMMCaIHER+O0qzYHtQuW7tJtW
 /4vcBWKZSsv0U9xM61SO9vtejpDg/qrMWqVYc0whgf1/ITtdPrb7Oq1Gb
 OThwLxau5pEqZ4JR/2hBbEtlCoYwyJE0VzcytcveRTPMtasADW8kTzUBT
 kPnkMAo06RRX4QMnvAPeT73MxT/6XbwUFTC4YUTPfuVQqB/s91ftwlgLW
 WV6C9MbHEaRQ1kgspUf88GlCVjajYLZ+L/F0Q0MjnEB5/Pu2WkkI8k2pg
 QTWqWUk4j5hDvU9F6Jsu5Z95HI5rpoujS9biafqx13Z0ntcVZIto1JJbN w==;
X-CSE-ConnectionGUID: Sti0M9GbT5O5imJcq2fvkw==
X-CSE-MsgGUID: B6Ed2ZJyQm2MU0X1DnldVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="364126"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="364126"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:27:33 -0800
X-CSE-ConnectionGUID: MnyBNLUZTJ+cTrb5ylgOSw==
X-CSE-MsgGUID: S4xvXCyVTbuI50L7flHM3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15446407"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:27:31 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com,
	umesh.nerlige.ramappa@intel.com
Subject: [PATCH v3 0/3] drm/xe/guc: Fix engine activity counters across VF
 mode switches
Date: Thu, 10 Dec 2026 11:27:23 +0100
Message-ID: <20261210102727.3389940-1-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marcin Bernatowicz <marcin.bernatowicz@intel.com>

Engine active/total ticks are exposed through the Xe PMU. With no VFs
enabled, function 0 reads the device-wide GuC activity buffer. With VFs
enabled, it reads the PF entry of the per-function buffer. These are
independent cumulative counters, but both are cached in the same
software slot, so a delta can be computed across the two sources. On
PTL, a cached device count of 38515173 ticks followed by a PF count of
42394497 ticks produced a delta of 3879324 ticks, and a PF active/total
ratio of 0.0909 despite equal throughput.

The series is split in three:

 1. Serialize reads with function buffer changes. This is independent
    of the cache problem and fixes existing races: num_functions is
    published before the buffer is allocated (NULL bo for a concurrent
    read), the buffer is freed before num_functions is cleared (use
    after free), and a VF id read with VFs disabled goes through the
    device buffer.

 2. Give the device-wide source its own cache and reset the function
    caches whenever the function buffer is registered, as that starts a
    new counter epoch.

 3. KUnit tests for the source/cache selection and the cache reset.

Limitation: an event that stays open across a VF configuration change
still holds a prev_count from the other source and reports a bogus delta.
The driver does not enforce this, the events have to be closed before
reconfiguring VFs and reopened afterwards. Enforcing it (e.g. an epoch
re-baseline in xe_pmu_event_update(), or refusing VF enable with open
engine events) is left for a follow-up.

Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9771

v3:
 - Keep the GuC TSC frequency when resetting the caches, so the quanta
   cannot drop to zero before GuC fills in the new buffer (patch 2).
 - Read the clock once per reset instead of once per entry (patch 2).
 - Narrow the reset KUnit test to a single engine, a bare GT is not
   enough to run the per-GT reset loop (patch 3).

v2:
 - Do not read the function buffer for a VF that has no entry in it,
   also when only some of the VFs are enabled (patch 1, regression of
   the v1 bound check; patch 3 test covers a partial VF count).
 - Make the lock a raw spinlock, as the PMU read callbacks can run from
   perf's IPI context with a raw spinlock held (patch 1).
 - Initialize and reset only the GT's hardware engines under the lock
   instead of whole activity groups (patches 1 and 2).
 - Fold the in-flight active estimate into the total when the caches are
   reset, so VF counters do not step back (patch 2).
 - Allocate the extra device activity group only on a PF (patch 2).
 - Use a vmalloc based allocation for the KUnit test groups (patch 3).

Marcin Bernatowicz (3):
  drm/xe/guc: Serialize engine activity reads with function buffer
    changes
  drm/xe/guc: Use separate engine activity caches per counter source
  drm/xe/guc: Test engine activity source selection and cache reset

 .../xe/tests/xe_guc_engine_activity_kunit.c   | 122 ++++++++++
 drivers/gpu/drm/xe/xe_guc_engine_activity.c   | 209 ++++++++++++++----
 .../gpu/drm/xe/xe_guc_engine_activity_types.h |  13 +-
 3 files changed, 295 insertions(+), 49 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c

-- 
2.53.0

