Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61452606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 16:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bkOwidZC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2298610FB81;
	Tue, 22 Dec 2026 16:50:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 535E910FB81
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 16:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797958225; x=1829494225;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2KVy0R6FF0GicicbMgAqo2ZqJhqwR1cS+ZQApCDDzj0=;
 b=bkOwidZC3bc4yee1/kAu6sRiBQgH/gm8XCJRLOGRJrQv4Z7bv1kjFL1T
 dilsocY86pqqAbkt+fMmwpu1rC3VxFrbe0mv1DRcTuJQK1C2yJ9pZbgyp
 8HPH25kC8VSoSG3wuI/FSiLAy3R/gf6qu/7lDVKVb1HwiYusBgx89eZI+
 BG9pY5tIyJ87WBxXpi9Y0HsCuEk4OnKdIKw0vyOkEErPCP3kS2hX+Mqww
 vz4EqTlHJ3IUl69aXh/Z0s4RjIVUsbsf2Ky1RqLrh47e8ux1vksrIAd9g
 iIJY4OWQJkuGaGNIeiRAMHLTKVOTjItjQIHwoEyWlIWNYZe9ASCyTeoTZ w==;
X-CSE-ConnectionGUID: 7ob5uuXVTcmgSyzG9hzj0A==
X-CSE-MsgGUID: vYm4FTqSRPmVcttH5+/WwA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7007322"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7007322"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 08:50:24 -0800
X-CSE-ConnectionGUID: jFV1gpoPQYWsSSj6tSjICA==
X-CSE-MsgGUID: X09MlH2NQIKEfgDwkCpBvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20810303"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa011.fm.intel.com with ESMTP; 22 Dec 2026 08:50:22 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v6 8/8] drm/xe: Kick timed out jobs off the engine with the
 minimum preempt timeout
Date: Tue, 22 Dec 2026 22:25:27 +0530
Message-ID: <20261222165518.2200388-18-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TDR disables scheduling of a timed out queue with the minimum
preempt timeout only when the timeout check was skipped. This dates
back to when the schedule disable was issued before the timeout check,
to sample the context timestamp, and the job could still turn out to
be healthy, so it had to be preempted gracefully.

Since commit bb63e7257e63 ("drm/xe: Avoid toggling schedule state to
check LRC timestamp in TDR") the timeout check and capture are done
before the schedule disable, which is only reached once the job is
deemed hung and the queue banned. Nothing depends on the context
yielding anymore, but GuC still waits out its preempt timeout before
resetting the engine, delaying recovery by up to that timeout.

Use the minimum preempt timeout whenever the timed out queue is the
one being disabled. A multi-queue secondary timeout still disables the
primary gracefully, since the minimum preempt timeout stays in the
primary's GuC policy and an idle primary is not banned.

v2:
- Keep the graceful disable for a multi-queue secondary timeout (Sashiko)

Reviewed-by: Matthew Auld <matthew.auld@intel.com> (#v1)
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 38fe7f5223bd..2d4134a2c4e0 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1750,7 +1750,8 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 			if (!ret || xe_guc_read_stopped(guc))
 				goto trigger_reset;
 
-			disable_scheduling(primary, skip_timeout_check);
+			/* The minimum preempt timeout sticks, keep it off a reusable primary */
+			disable_scheduling(primary, skip_timeout_check || q == primary);
 		}
 
 		/*
-- 
2.43.0

