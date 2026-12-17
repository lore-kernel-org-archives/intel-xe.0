Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4035F606A323
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 12:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d9buTNls
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3FDC10EFAD;
	Thu, 17 Dec 2026 12:17:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F402710EFAD
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 12:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797509868; x=1829045868;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=vCPEih1Ud9b15pSJe8Jc9EeVlvXfPHTFuMQ4H1X6yaM=;
 b=d9buTNlsADumrmSyn1xGjvsJSE8m9bI1ldxUicRw/JCF/69Iu/Pu+xPK
 vglX8Xscf5sHPl37I6jNe+ehnp56JSxy5ZBHom60HCgIoR8w6h3tKZ3v6
 us1byYcvoJ5vGLmo/iQpUNLtaPlHFauLIkXa14z9lB1NJDWjm5SlYmn7Q
 GqrPlkn65woqp+aliSd0LlYWZcf9pj5Wf61brdXL4eWHYq3RIgSxwYAcp
 uDenIxPv1YZ7qvEBx9+q6xMTlPVHGA/5fF+xFmOIe6gc1XiyS1MPa0Jvq
 9UWuYRRr5qp7qwxvZ7W1XyXgfEfJXYO4ZI/j+YWIl6MBuIjOYziwtJ3FI A==;
X-CSE-ConnectionGUID: nlnPIAlhS+aahRjcU2480w==
X-CSE-MsgGUID: 5A0N2+zfTr6eeLwfAsc2HA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6568031"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6568031"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 04:17:47 -0800
X-CSE-ConnectionGUID: azuU1Vo4SQCxVnq2zqQuzA==
X-CSE-MsgGUID: L7yzcp5ARVSPJGL96elqSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19399011"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa011.fm.intel.com with ESMTP; 17 Dec 2026 04:17:45 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH] drm/xe/guc: Skip parallel WQ snapshot when LRC is unallocated
Date: Thu, 17 Dec 2026 17:52:52 +0530
Message-ID: <20261217122251.1241939-2-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

guc_exec_queue_wq_snapshot_capture() reads the parallel work queue via
q->lrc[0] without q->lrc_lookup_lock or a NULL check. Reading guc_info
for a parallel queue before xe_exec_queue_set_lrc() publishes q->lrc[0],
or while a VF migration fixup replaces it, can dereference a NULL or
freed LRC.

Capture the parallel WQ under q->lrc_lookup_lock and skip it when
q->lrc[0] is not set yet.

Fixes: 3c1fa4aa60b1 ("drm/xe: Move queue init before LRC creation")
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 4f0965ccf351..5d6086e9611d 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -3996,9 +3996,12 @@ xe_guc_exec_queue_snapshot_capture(struct xe_exec_queue *q)
 	snapshot->schedule_state = atomic_read(&q->guc->state);
 	snapshot->exec_queue_flags = q->flags;
 
-	snapshot->parallel_execution = xe_exec_queue_is_parallel(q);
-	if (snapshot->parallel_execution)
-		guc_exec_queue_wq_snapshot_capture(q, snapshot);
+	if (xe_exec_queue_is_parallel(q)) {
+		guard(spinlock)(&q->lrc_lookup_lock);
+		snapshot->parallel_execution = !!q->lrc[0];
+		if (snapshot->parallel_execution)
+			guc_exec_queue_wq_snapshot_capture(q, snapshot);
+	}
 
 	if (xe_exec_queue_is_multi_queue(q)) {
 		snapshot->multi_queue.valid = true;
-- 
2.43.0

