Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF3E606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 17:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zb7gIHzr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8527510FB41;
	Tue,  1 Dec 2026 17:59:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADFBF10FB41
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 17:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796147975; x=1827683975;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=enQ2eTanfS2pZH1D2FSyOrxik5ssQvU6IxufcAdxBb8=;
 b=Zb7gIHzr9Kzwb4umxer0DsWSe2X+v4KpYQQjW4+jw8xNzRj8v3D1rpEr
 gdblMAU7IchLpgwr9qvFnajCZb9AxjY8SWnKn2xvINYn70e8C5p99IrLI
 1g/CS3jzlnow0ahb7693bIcR7Dzi/ZFCjioqUWHsBbus6m81GXiz1y37w
 D3/WDk4sbwj6m6mFH9zRcOEwMeqFLhfrUI0TyjvQwRywaUK86lkdST1Tg
 527GkOPyi7miHpxLJJ/YlrZdxISmE4kTO0XZJhwiZLIzrX0mjeH3gFXt6
 cFTLBrL+LnDoq1KxIsK2z7Nqh3lDVp9K+c6hUEUBchw/VhJpmAcjGDy42 Q==;
X-CSE-ConnectionGUID: VTG2lpFdRMK1RtkdVN7pMQ==
X-CSE-MsgGUID: 1gkwzJnlTh+Y9ntwxnz6Pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5140915"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5140915"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 09:59:34 -0800
X-CSE-ConnectionGUID: +P8FhuduR+OziqOhmQHhYQ==
X-CSE-MsgGUID: 9soWEKsARei2tfd/5g2ZFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13688320"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa009.fm.intel.com with ESMTP; 01 Dec 2026 09:59:32 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH] drm/xe/guc: Restore TDR timeout when resubmitting jobs after
 GT reset
Date: Tue,  1 Dec 2026 23:34:20 +0530
Message-ID: <20261201180419.3211018-2-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_sched_tdr_queue_imm() permanently zeroes the scheduler timeout.
Kernel queues survive a GT reset and have their jobs replayed, but the
timeout is never restored, so the TDR fires on the replayed job
immediately and burns its retry budget, eventually wedging the device.

Restore the timeout via xe_sched_reinit() before resubmitting jobs.

Cc: Matthew Brost <matthew.brost@intel.com>
Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 3b8c0e84d632..0a209fd8a906 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -3157,6 +3157,8 @@ static void guc_exec_queue_start(struct xe_exec_queue *q)
 						     xe_lrc_ring_head(q->lrc[i]));
 			}
 		}
+		/* Undo a prior xe_sched_tdr_queue_imm() zeroing the timeout */
+		xe_sched_reinit(sched);
 		xe_sched_resubmit_jobs(sched);
 	}
 
-- 
2.43.0

