Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCC0606A698
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W/A/GQjA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7589C10E756;
	Mon, 14 Dec 2026 11:34:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20F8810E792
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797248083; x=1828784083;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=qhprQ6MLdM+ZxUZ5uME3/h6r5LJ6ZkPs1X0AKSgNXzY=;
 b=W/A/GQjAiq8BVj8byZEEggBLNfddI3IN6MSEzNngDKSZUmrBKJI5j4vz
 0byNMnMzNyMKWe4S9/Awnp0qEVDLK/hV2b5kMdKLyzM/jodkpCXjmqXjh
 KCn8XwK9F9utR/WRplEd30xpmJNWCtwIVKkaLWRORkTyOg07AyYq7+Eub
 gfmQbxCVqc9s8TNXfhh8XXJGhVY/LzjEV0iVHXvG5/5Iyon7uRkuiUsqc
 zx87xD5fZ5TiCyFyA9X2FarswNYhJzwMTPZIqAb0EsZB1B337Mor63YAu
 eG83ugJDaEAjrKSjNksbeJ4WhSNkBKTBZGbPoTyVZdWnImfaU8GoCuOFY A==;
X-CSE-ConnectionGUID: kk/UqOgiQWqWDIJc/anoLA==
X-CSE-MsgGUID: 3RUy7oqHSCaGzcCOs0aoTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6288563"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6288563"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:34:43 -0800
X-CSE-ConnectionGUID: EGperGXRRim7meR4HZ6zNg==
X-CSE-MsgGUID: s0My15adTEypHwbKRIk5hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16372234"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 03:34:43 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, stable@vger.kernel.org
Subject: [PATCH v2 1/3] drm/xe/guc: Don't spin in the VF suspend wait when a
 signal is pending
Date: Mon, 14 Dec 2026 03:34:34 -0800
Message-ID: <71d0e7d61975e3529fee1efd5e824af365a99028.1797239233.git.shuicheng.lin@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797239233.git.shuicheng.lin@intel.com>
References: <cover.1797239233.git.shuicheng.lin@intel.com>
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

