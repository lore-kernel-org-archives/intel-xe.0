Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD03606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 23:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hFDYrlya
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8535A10EAEE;
	Wed,  2 Dec 2026 23:23:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AEEA11260D
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 23:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796253795; x=1827789795;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=zhjue72YzM9uZnHNY50PTF4vSBN+Ng6nV5mgFJfzjHo=;
 b=hFDYrlyaILpBufOH+DhNIhhwkMRc/AghpPDYkAefvZv1tJuoKAxW+kgE
 l8XHCH9PI0Stnc0nmI916OwUtZzorQmfFRDJrCs9Ys4QoADifqYQbgHY9
 5DgdoLDyTnrZIuf3f9929arK2xCc9knfKYlPXZtM3z+ahvPCC3gPKc4Ai
 mwAL4j6qC5l9jfKDYrP4B6n1xkPlg9SpJc2Ip8LCiHS20ScEHqfOddA6k
 avUKik6arWbiVAObfFvSaiHfa5n8mAvFbleHeeIJfYP5r63OsxvDcSfh+
 xtjc6H+/fZl7xnmKBR+HN+oihyU7S+5kOR9a1haJSkUkqPgxFMoQ3di3c g==;
X-CSE-ConnectionGUID: +3h5RjoJQ8uIs4J1H1q+Mw==
X-CSE-MsgGUID: oQrbw0j6RsuLUrx83KTgfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5113019"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5113019"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:23:10 -0800
X-CSE-ConnectionGUID: FX6t+eAeSceE6QU4E9T6Vw==
X-CSE-MsgGUID: 7VHTldFvTs6/a+ohhrIAfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13895530"
Received: from dut4072bmgfrd.fm.intel.com ([10.105.8.119])
 by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 15:23:10 -0800
From: Zongyao Bai <zongyao.bai@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Zongyao Bai <zongyao.bai@intel.com>
Subject: [PATCH v4 0/3] drm/xe/forcewake: add delayed release for engine-cycle
 queries
Date: Wed,  2 Dec 2026 23:23:05 +0000
Message-ID: <20261202232308.917828-1-zongyao.bai@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Engine-cycle queries are issued repeatedly by profilers such as VTune
and PTI to correlate CPU and GPU timestamps, for example through Level
Zero zeDeviceGetGlobalTimestamps(). Each query wakes the engine
forcewake domain and puts it to sleep again, and waiting for both
acknowledgments dominates the query latency.

This series adds an opt-in delayed release to forcewake. After the
final reference to a domain is dropped with xe_force_wake_put_delay(),
the domain stays awake for a short hold time, and a get within that
time reuses it without another wake request or ACK wait. The domain is
put to sleep from a delayed work in process context, so the sleep ACK
is waited for as in a regular put. The work sleeps only domains whose
hold time expired and that are still unreferenced, and requeues itself
for the rest. The hold time is 5 ms, and never less than two jiffies.

Delayed release must not outlive the device being powered off, reset
or removed. System suspend, runtime suspend and PCIe FLR preparation
flush it: the pending work is canceled and the held domains are put to
sleep, while delayed release stays available after resume. GT shutdown,
device removal and post-registration probe failure stop it: the work is
disabled for good, and a later delayed put puts the domain to sleep
right away.

Only engine-cycle queries opt in. All other forcewake users keep
releasing immediately.

v4 (from Sashiko review):
- A PCIe FLR prepared through xe_device_suspend(flr) skips
  xe_gt_suspend(), so the delayed release was not flushed before the
  reset. The work could fire while the device is being reset and time
  out waiting for the sleep ACK, or a domain could stay marked awake in
  software after the FLR put it to sleep, making the next get skip the
  wake. Flush delayed release in xe_gt_flr_prepare(). It is flushed
  rather than stopped, as the device is used again after the FLR.
- Warn once if a delayed release is still outstanding at the points
  where the GT MMIO is about to become inaccessible (system suspend,
  hibernation, FLR preparation and runtime suspend). A new path that
  misses the flush is then caught in testing.
- Rebase on drm-xe-next (264ec299c700). Handle the change of
  drm_dev_unregister() to drm_dev_unplug() in the xe_device_probe()
  error path.

v3 (all from Sashiko review):
- xe_pm_runtime_get_if_active() only returns true/false, so the delayed
  release work could not tell "suspend in progress" from "runtime PM
  disabled" and returned early in both. Use pm_runtime_get_if_active()
  instead and do not drop the work while a runtime suspend is in
  progress. The work never resumes the device and handles three cases:
  a. runtime PM active: put the expired domains to sleep as before.
  b. runtime suspend in progress: requeue and retry later.
     b1. If the suspend completes, xe_force_wake_flush() cancels the
         work and settles the delayed domains.
     b2. If it aborts, the device returns to RPM_ACTIVE and the next
         run puts the expired domains to sleep.
  c. runtime PM disabled (e.g. CONFIG_PM=n): the device stays powered,
     so release the domains without a runtime PM reference.

- Do not count domains in delayed release as held in
  xe_force_wake_assert_held(), since they are awake with no reference
  and may be put to sleep by the delayed release work at any time.


v2 (all suggested by Rodrigo Vivi):
- Define the hold time in milliseconds and convert it with
  msecs_to_jiffies(), keeping it at least two jiffies. (Rodrigo)
- Pass the hold time to __xe_force_wake_put() instead of a bool, with
  0 meaning an immediate release. (Rodrigo)
- Replace the queue_delayed_work()/delayed_work_pending() check with a
  delayed_enabled flag protected by the forcewake lock and cleared by
  xe_force_wake_stop(). (Rodrigo)
- Use xe_pm_runtime_get_if_active() in the delayed work instead of
  asserting that the device is not runtime suspended. (Rodrigo)
- Rebase on drm-xe-next (4af7fae27dc6).

Zongyao Bai (3):
  drm/xe/forcewake: add delayed release with hysteresis
  drm/xe/forcewake: flush delayed release at power and teardown
    boundaries
  drm/xe/query: use delayed forcewake release for engine-cycle queries

 drivers/gpu/drm/xe/xe_device.c           |  14 ++
 drivers/gpu/drm/xe/xe_force_wake.c       | 271 +++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_force_wake.h       |  43 +++-
 drivers/gpu/drm/xe/xe_force_wake_types.h |  48 ++++
 drivers/gpu/drm/xe/xe_gt.c               |  16 +-
 drivers/gpu/drm/xe/xe_pm.c               |   4 +
 drivers/gpu/drm/xe/xe_query.c            |   2 +-
 7 files changed, 365 insertions(+), 33 deletions(-)

-- 
2.43.0

