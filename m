Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802F7606A32D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JFWafScS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4664810E68C;
	Wed,  9 Dec 2026 10:48:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B15A110E52C
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796813330; x=1828349330;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=RMOiB+H/QCHJP4aLivjAodl/PqedYZ4aGUJc2OevWT4=;
 b=JFWafScS0Ol0JEHz0vdZ9B5YdZTasKcOsT/VGVg/0BzxnPSk3CxohTNh
 zkepW/Xhy933ddT9uc5JJ//bGoAm1s53QZKjzFEjQXUhxV6oFVCFqI65Q
 xZaHujcGbMH8WXziLF8ySs8Kf6+4i7dKyp0jhnohrK+PdqVNPPuBtxn+P
 D1huIQf8ojSkjzYMMO31lbW+enqPasnv+2KUrndat1Xfu4kMB2D22+Uba
 vTLNA/YbpTZkMVoQvEGq75E+LjvdHVbxC79B7gdY4dyDyZ8LgJAl+E1Vw
 YQNrwRtXSB/nmCzlDAk8Of/6m8+yZ8uhsG/37I5s5uAdbW5BXFfE2x1xi w==;
X-CSE-ConnectionGUID: 99ktzNABSX2lpxZzkHcIRw==
X-CSE-MsgGUID: lSPYj6EmRtWrTVNeI82JOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5761636"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5761636"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:48:49 -0800
X-CSE-ConnectionGUID: Pw5c3oVGSHaUgumjdiJ5uA==
X-CSE-MsgGUID: h7G2Pct1TYupKRh9V8612w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15838493"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:48:48 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com,
	umesh.nerlige.ramappa@intel.com
Subject: [PATCH 0/3] drm/xe/guc: Fix engine activity counters across VF mode
 switches
Date: Wed,  9 Dec 2026 11:48:33 +0100
Message-ID: <20261209104837.3165248-1-marcin.bernatowicz@linux.intel.com>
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

Marcin Bernatowicz (3):
  drm/xe/guc: Serialize engine activity reads with function buffer
    changes
  drm/xe/guc: Use separate engine activity caches per counter source
  drm/xe/guc: Test engine activity source selection and cache reset

 .../xe/tests/xe_guc_engine_activity_kunit.c   | 109 +++++++++++
 drivers/gpu/drm/xe/xe_guc_engine_activity.c   | 172 +++++++++++++-----
 .../gpu/drm/xe/xe_guc_engine_activity_types.h |  13 +-
 3 files changed, 250 insertions(+), 44 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_guc_engine_activity_kunit.c

-- 
2.53.0

