Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914A0606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 11:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HjgXHItf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57CDE10E1BD;
	Tue, 15 Dec 2026 11:40:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 578A010E1BD
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 11:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797334806; x=1828870806;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=WiTUXP3Df9LL4fl6EEjycKcZbEYq+/nNOSr0p584ewk=;
 b=HjgXHItf2U89o/4UnIvcsK2oBZ6CqKdp6hjrG5BOvw8ad8Yi+WMhO/6O
 IvgMXqQ/Xue+DLlcbZNlpOdS/3fem3w5gv/9OUTvtZNk1FtI+JqAyeh0J
 SoPSVR0bDRO402joR7foI0WvSm6VubE1gvyfh2k87lXEHSIfUM2klxWSE
 rgKDDGa3rG1vj/Fs1JfLvhvEoNRdcqYJ4ZMG3TIcuTEo9TQt9I7iHQyNX
 BUfgq3GaKWQ58izk5NmxQUV1U6pKg+5Np90GlwkPfUVck608VPo86Pdqp
 coVq5YIKbFE2QBdsWE5IBI+hrGANUCnB5t3QCMq3dUovkhmTcuKnNpFec g==;
X-CSE-ConnectionGUID: lqHWo4uXTAWz88w4S62zQQ==
X-CSE-MsgGUID: BDBx6OAPRhGOw4rbHdDISQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6275761"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6275761"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 03:40:06 -0800
X-CSE-ConnectionGUID: dbru/vASTwKYlCXZysoyCQ==
X-CSE-MsgGUID: wGjAHNAoT+uGj7sFIBOpzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17194262"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 03:39:19 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH] drm/xe/guc: Skip unallocated LRCs in exec queue snapshot
Date: Tue, 15 Dec 2026 17:14:24 +0530
Message-ID: <20261215114423.821391-2-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 3c1fa4aa60b1 ("drm/xe: Move queue init before LRC creation"),
a queue is in exec_queue_lookup before its LRCs are created, and on a
VF an LRC may be replaced after a migration fixup. Reading guc_info in
that window makes xe_guc_submit_print() snapshot a NULL or freed LRC:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:xe_lrc_snapshot_capture+0x58/0x3b0 [xe]
  Call Trace:
   xe_guc_exec_queue_snapshot_capture+0x112/0x1d0 [xe]
   xe_guc_submit_print+0xb4/0x110 [xe]

Capture each LRC under q->lrc_lookup_lock, which xe_exec_queue_set_lrc()
publishes it under, and skip LRCs that are not set yet.

Fixes: 3c1fa4aa60b1 ("drm/xe: Move queue init before LRC creation")
Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index e68ed3cbbdea..4f0965ccf351 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -3986,9 +3986,10 @@ xe_guc_exec_queue_snapshot_capture(struct xe_exec_queue *q)
 
 	if (snapshot->lrc) {
 		for (i = 0; i < q->width; ++i) {
-			struct xe_lrc *lrc = q->lrc[i];
-
-			snapshot->lrc[i] = xe_lrc_snapshot_capture(lrc);
+			/* LRCs are created and replaced after the queue is in the lookup */
+			guard(spinlock)(&q->lrc_lookup_lock);
+			snapshot->lrc[i] = q->lrc[i] ?
+				xe_lrc_snapshot_capture(q->lrc[i]) : NULL;
 		}
 	}
 
-- 
2.43.0

