Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A008C606A698
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cUDkwV0N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68E0610E743;
	Mon, 14 Dec 2026 11:34:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A330710E743
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:34:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797248081; x=1828784081;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=0dj2tBjwK3BD6OfqV+LoLWwxfVFGWKGiWpWt1fEhBfI=;
 b=cUDkwV0Nu1tW+DdwxhrHjjBu3c1Zu569W3RWmhbK+v446AYFBjU2sHr9
 yxSbZFKM4YPBcjf+K7vmu4oHKBcaPGo6mENbZEDZN+4xx/DrkXZa4jgIf
 UsbJZW/6rajTrecssYAOgF8fnFKGAwx4fTN6D20YIdSPD+MZ7t/duKPRx
 w1gy+QTKf94eHUKQR+VVfrTiHsljL0S+iDYaBY+Y0dqrL1xbr9smRafCJ
 qkZoZ4A4+QtNA0A7QQz9JZcHvRwQg0fixK4k5N4vBVB3VKAA6c8lZXvZe
 Fmrki6XCSEVopB7CiC3fokn4abnZ4HdfMIe7rfd17NZsZ9IbjZqw6qwL5 A==;
X-CSE-ConnectionGUID: fpg3WlWKRFGubg2TmI9yvA==
X-CSE-MsgGUID: yb1n3MKMRr6Z4tjWLS4qPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6288562"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6288562"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:34:41 -0800
X-CSE-ConnectionGUID: a6A39OJmSHeUxysP3ej2vQ==
X-CSE-MsgGUID: nBwqsvUxTOWJewqf5hGcEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16372227"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 03:34:41 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 0/3] drm/xe/guc: Fix suspend wait racing a GT reset
Date: Mon, 14 Dec 2026 03:34:33 -0800
Message-ID: <cover.1797239233.git.shuicheng.lin@intel.com>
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

When a GT reset is queued, GuC submission is marked stopped before the
reset worker walks the exec queues. guc_exec_queue_wait_suspend_done()
treats "stopped" as "suspend done", so a suspend issued in that window,
or after the walk, is reported complete while suspend_pending is still
set. The hw engine group mode switch then resumes the queue and trips:

  Assertion `!ge->suspend_pending || exec_queue_killed_or_banned_or_wedged(q)` failed!

CI has hit this on BMG (see the Link tags in patch 3). With that assert
out of the way, a second one shows up, a stale SUSPEND message left
queued by the reset walk:

  Assertion `added` failed!

Patch 1 fixes a VF busy-loop in the interruptible suspend wait when a
signal is pending. It is independent, but patch 3 removes the "stopped"
exit that currently ends that loop at a reset, so it goes first.

Patch 2 drops the stale SUSPEND (and any RESUME ahead of it) when the
reset walk completes a suspend. It does not depend on patch 3, and goes
before it so no commit in the series has patch 3 without it.

Patch 3 is the main fix. The wait no longer ends on "stopped". If a GT
reset is in flight it waits on ct.wq for submission to restart, then
restarts the suspend timeout, so a slow reset does not ban the queue.
The time spent waiting for resets is bounded by one suspend timeout, so
a stuck reset can't block the preempt fence worker or the hw engine
group indefinitely. Waiters are also woken when a queue is wedged
without a reset, and undoing a failed mode switch no longer waits again
for a queue that is already reset or banned.

Changes in v2, all for Sashiko's review of v1:
- Patch 1: unchanged.
- Patch 2: keep a RESUME if the queue has been resumed again since,
  which can happen without patch 3.
- Patch 3: only allow the extra timeout for a stopped GuC on a device
  that is not wedged and with reset budget left; wake the waiters for
  the reset once after the reset walk and wedging without a reset
  rather than for each queue; fail the creation of a user exec queue
  that raced with wedging.

v1: https://lore.kernel.org/intel-xe/cover.1797228394.git.shuicheng.lin@intel.com/

Testing, on BMG with fault-mode IGT tests looped with concurrent GT
resets (debugfs force_reset and xe_exec_reset stress):
- Native, this series: 30 minutes with 921 GT resets: 0 asserts, 0 queue
  bans, no lockdep splats, hangs or wedges. Unpatched, the
  suspend_pending assert reproduces within a minute.
- Native, this series before the last change to the extra timeout (the
  same code otherwise): a suspend/resume phase, another 30 minute run
  with 937 GT resets, and runs with a 3s debug delay injected before and
  after the reset walk to widen the window (220 GT resets): 0 asserts, 0
  bans, no lockdep splats, hangs or wedges.
- SR-IOV PF, on an earlier revision with the same reset handling: the
  same stress plus VF enable/disable with LMEM provisioning.
  Unpatched: 4 suspend_pending and 3 `added` asserts. Patched: none, and
  no lockdep splats. This stress eventually hits an existing PF deadlock
  (VF LMEM provisioning holding the PF master mutex vs. the GT reset
  waiting for the PF restart worker), with or without this series; that
  will be reported separately.
- checkpatch --strict and W=1 build clean for each patch (except the
  long quoted assert line).

An AI coding assistant was used for the root-cause analysis, drafting the
code and commit messages, review iterations and running the tests on the
DUTs. All changes were reviewed and tested by the author.

Shuicheng Lin (3):
  drm/xe/guc: Don't spin in the VF suspend wait when a signal is pending
  drm/xe/guc: Drop a stale SUSPEND when the reset walk completes a
    suspend
  drm/xe/guc: Don't end a suspend wait while a GT reset is pending

 drivers/gpu/drm/xe/xe_exec_queue.c      |  14 ++
 drivers/gpu/drm/xe/xe_gt.h              |  12 ++
 drivers/gpu/drm/xe/xe_guc_submit.c      | 229 ++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_hw_engine_group.c |  17 +-
 4 files changed, 247 insertions(+), 25 deletions(-)


base-commit: 9d9f429ed638b953f817678dda9d258e2283eab7
-- 
2.43.0

