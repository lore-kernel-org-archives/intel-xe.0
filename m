Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F13606A698
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dM0/2WQ6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE9E510F518;
	Mon, 14 Dec 2026 11:22:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70A1010E4C3
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:22:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797247356; x=1828783356;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=VlYDcUHFozt4Jql6Y85yjhTFnszhXhvU8pFAxv9DIJE=;
 b=dM0/2WQ6ui42mp/LsAFp43wSLsdC0ZflY3oPFEuFlLWAK4j1zgEIZZS5
 r/jVXKvdIEqXYG3xEdexIQnNuNPJTvFyJgopq1AbMgkpY5Cl/uAEsFUdH
 jEmpvV5rk4uXC211VEeK1Ad5BXx7FZcji1t7pUzbDFPN6R4Bd+BUOwSJ/
 4KN69iWSSUWwMvR3Ms6niUQSse/p7ounOWB5Z73O9kKITc5d6Sr/z1OQ5
 q5S3UO/Yqvv62Cic0qPmVW8pZAjVxf61Gsfobhbkg8USXXW/SzJc3od9W
 3q9vKh8N8bOjj3jYpqMBr6OMZ9LO5tCNLnyYjGjWW/gmzuzJdIdlgJQ4b Q==;
X-CSE-ConnectionGUID: ArxLJ/duScaNsI4ZdHKOOA==
X-CSE-MsgGUID: DuznNEqRSQuwGGkB0riSOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6156112"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6156112"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:22:31 -0800
X-CSE-ConnectionGUID: PpKHTUA3QdSPL4assOpxfg==
X-CSE-MsgGUID: y1T3S3OTS+e4Du1uKgDfhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16701788"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 03:22:29 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Matt Roper <matthew.d.roper@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v4 7/7] drm/xe: Kick timed out jobs off the engine with the
 minimum preempt timeout
Date: Mon, 14 Dec 2026 16:57:26 +0530
Message-ID: <20261214112718.4100250-16-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Always use the minimum preempt timeout.

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 6071ca25bdd9..e68ed3cbbdea 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1758,7 +1758,8 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 			if (!ret || xe_guc_read_stopped(guc))
 				goto trigger_reset;
 
-			disable_scheduling(primary, skip_timeout_check);
+			/* The queue is banned, don't wait out its preempt timeout */
+			disable_scheduling(primary, true);
 		}
 
 		/*
-- 
2.43.0

