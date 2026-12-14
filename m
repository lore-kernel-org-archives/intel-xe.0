Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D858606A329
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 07:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OsSVNX8u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13E7510E18B;
	Mon, 14 Dec 2026 07:48:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D569B10E18B
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 07:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797234485; x=1828770485;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=E+RUxVmwZQZE9eVpJvAYOl2UxYnZ5I4WRpmYvBuBeB0=;
 b=OsSVNX8uu+Q2s74OVipfuIw+WAt8qKTuiHiC3b59snqfEDASAOUEH1kT
 UeO8rTrHdM1TAtxaHCq7KwXMccUoWIEpGimNOob12dGQhVQJuqxIfGHml
 nnMcuRzlYIdmJJzPWtLknI/D8cnjqq0htZtMBq5lUJQc5CgORurodwS7v
 8SXno5DYynr5mdvH+b04BL8ICzbsWn/OTUEheubiOy/nvf+mD78G9848+
 ojDHCWxG67puF6ICzosEzbi8234WW5wigaYGaGETuKF10DsGO4bFak8Z4
 RdofHC0+OzUyTJ3zy0hKHrLOT4XOnNN3I29EW+FZ1Cd4/7gyo5PENbDrL A==;
X-CSE-ConnectionGUID: Jd8f6DR4SAGG4t9paAnXJw==
X-CSE-MsgGUID: oZ+AXkeESSe/m/KVDRLp1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="567461"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="567461"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 23:48:04 -0800
X-CSE-ConnectionGUID: EJDduQ2hQCSs1fiP0e8N+w==
X-CSE-MsgGUID: KRZRPMb9RYOjQ62UAjThPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16312701"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa008.jf.intel.com with ESMTP; 13 Dec 2026 23:48:05 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, stable@vger.kernel.org
Subject: [PATCH 1/3] drm/xe/guc: Don't spin in the VF suspend wait when a
 signal is pending
Date: Sun, 13 Dec 2026 23:47:26 -0800
Message-ID: <71d0e7d61975e3529fee1efd5e824af365a99028.1797228394.git.shuicheng.lin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797228394.git.shuicheng.lin@intel.com>
References: <cover.1797228394.git.shuicheng.lin@intel.com>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a VF, the interruptible suspend wait retries whenever the wait
condition is still false, to catch vf_recovery() changing around RESFIX
DONE. That includes the wait being interrupted: with a signal pending,
wait_event_interruptible_timeout() returns -ERESTARTSYS at once, so the
wait spins until the suspend completes instead of returning to user
space.

Only retry when the wait returned with time left.

Fixes: a4dae94aad6a ("drm/xe/vf: Wakeup in GuC backend on VF post migration recovery")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2eb2e9ca3464..731189c5fcf7 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2616,7 +2616,7 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
 
 	if (!ret)
 		return -ETIME;
-	else if (!blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
+	else if (ret > 0 && !blocking && IS_SRIOV_VF(xe) && !WAIT_COND)
 		/* Corner case on RESFIX DONE where vf_recovery() changes */
 		goto retry;
 
-- 
2.43.0

