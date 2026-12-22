Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27CA606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GI0JQjf9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E18210E843;
	Tue, 22 Dec 2026 15:33:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 557BB10E843
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 15:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797953625; x=1829489625;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=gv/VKzEJlmfldOXA0dBX2aknh3E/YEW+zCOwVDrJWcY=;
 b=GI0JQjf9hvaE8qosSgjDNLE3YtHIJnuCKrWNcOvNVNlJDmtqm7jcvafj
 QNS5s5WmdK2eCxkl+B7jIesWZzQR54XbJpLaJ9N4p/7P8JEx6sA0Bog24
 rj2tDVbDuoQi0UF8q/beFcperSZbbjiyR/Xgi95RbEWw4ZJZksNkFFpjD
 PgypAuBmgzAPDKjguaUNG+YsEm3di3steSauzv6c9e00ybT7amlr303EZ
 HASQ0f/u6BxqWct+dV0maFrkcUpZNQyy4e8dAWpwIWSzVcnbpmyczJQiz
 ovI0lF4InXbjgTrBsI5eWKhxfAzVDkTMPpLBQ84zCarHJHMy/iZn0o/RF A==;
X-CSE-ConnectionGUID: x9/E6Ye7RPmlF8bWIRAWSg==
X-CSE-MsgGUID: AyuruG6RTUeIKFX0ZzBMGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7035912"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7035912"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:33:45 -0800
X-CSE-ConnectionGUID: Uv8PiUEeSViWEy/11Snx7A==
X-CSE-MsgGUID: vMwDd7N4T2C2153T5F5/BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18846412"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by orviesa004.jf.intel.com with ESMTP; 22 Dec 2026 07:33:43 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v5 7/7] drm/xe: Kick timed out jobs off the engine with the
 minimum preempt timeout
Date: Tue, 22 Dec 2026 21:08:50 +0530
Message-ID: <20261222153843.2172841-16-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
References: <20261222153843.2172841-9-himal.prasad.ghimiray@intel.com>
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

Always use the minimum preempt timeout.

Reviewed-by: Matthew Auld <matthew.auld@intel.com>
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2f278b997b29..19cd2340c9b0 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1764,7 +1764,8 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 			if (!ret || xe_guc_read_stopped(guc))
 				goto trigger_reset;
 
-			disable_scheduling(primary, skip_timeout_check);
+			/* The queue is banned, don't wait out its preempt timeout */
+			disable_scheduling(primary, true);
 		}
 
 		/*
-- 
2.43.0

