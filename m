Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E7C606A330
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 11:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JuVEQe8M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E117910E236;
	Tue, 29 Dec 2026 11:28:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA0A610F555
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 11:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798543697; x=1830079697;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=/vJ+jOkTk07uYyFK0GXr5pDRXIyX58uhwfzoxTarSyQ=;
 b=JuVEQe8MJ9xPNvg8rghYR0MY0pGk8h6EcVa9g1HT44L57eIXOZ54uHYb
 L3FAdhdzdmIu3rCZRzhOuqldfNAVClkHL/uVu7Ad2lM6BMh8FJC8TlVW0
 88zkxJQ7HV1H28WyOnMNvv/ko0j17AewhTvE3QmN3duU+Z1eJWrKXIrHv
 0BFkX6D1XPeRasYF+VB2+SLOqaOx2a1yqg59XRV8nFPgfqn4H49mTeR7z
 46yoFPqwz8ECcC4PCeWdM9cWseAprB8BhYLOPgcGpQaAwNcjF5mEDtdku
 gCbfNAiPzNaftuABEXLR1QsileadM9lYhAjt1aF6EnUOiMl9ZGyQkesj4 g==;
X-CSE-ConnectionGUID: MhvXyZpVRTOlZgLR+Vq7XQ==
X-CSE-MsgGUID: JoOZxeaMS1WsoRQXCh/28w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7476598"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7476598"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:28:15 -0800
X-CSE-ConnectionGUID: fBPkeR3hTnmZLHdHTJspzQ==
X-CSE-MsgGUID: zJbU3uQKSjKQtDOQjTLdYg==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22392441"
Received: from ksatya-dev.iind.intel.com ([10.190.229.72])
 by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 03:28:14 -0800
From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>
Subject: [RFC v3 10/11] drm/xe/guc: Allow VF to process error state from
 captured list
Date: Tue, 29 Dec 2026 16:57:56 +0530
Message-ID: <20261229112745.3342836-23-satyanarayana.k.v.p@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Starting with GuC 70.85.0 (VF compatibility version 1.48.0), a VF can
be given access to its own debug state capture buffers. Allow VF to
process the captured data and show MMIO data in the devcoredump.

Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
---
V2 -> V3:
- Fixed review comments (Daniele & Sashiko).

V1 -> V2:
- New commit.
---
 drivers/gpu/drm/xe/xe_guc_capture.c | 6 ------
 drivers/gpu/drm/xe/xe_hw_engine.c   | 8 ++++----
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
index 95fad3762090..f982a7d9f848 100644
--- a/drivers/gpu/drm/xe/xe_guc_capture.c
+++ b/drivers/gpu/drm/xe/xe_guc_capture.c
@@ -2122,9 +2122,6 @@ xe_guc_capture_get_matching_and_lock(struct xe_exec_queue *q)
 	if (!xe_device_uc_enabled(xe))
 		return NULL;
 
-	if (IS_SRIOV_VF(xe))
-		return NULL;
-
 	ss = &xe->devcoredump.snapshot;
 	if (ss->matched_node && ss->matched_node->source == XE_ENGINE_CAPTURE_SOURCE_GUC)
 		return ss->matched_node;
@@ -2185,9 +2182,6 @@ xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q)
 	enum xe_hw_engine_id id;
 	u32 adj_logical_mask = q->logical_mask;
 
-	if (IS_SRIOV_VF(xe))
-		return;
-
 	for_each_hw_engine(hwe, q->gt, id) {
 		if (hwe->class != q->hwe->class ||
 		    !(BIT(hwe->logical_instance) & adj_logical_mask)) {
diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index c578afb54966..5d481ca7336e 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -1126,10 +1126,6 @@ xe_hw_engine_snapshot_capture(struct xe_hw_engine *hwe, struct xe_exec_queue *q)
 	snapshot->mmio_base = hwe->mmio_base;
 	snapshot->kernel_reserved = xe_hw_engine_is_reserved(hwe);
 
-	/* no more VF accessible data below this point */
-	if (IS_SRIOV_VF(gt_to_xe(hwe->gt)))
-		return snapshot;
-
 	if (q) {
 		/* If got guc capture, set source to GuC */
 		node = xe_guc_capture_get_matching_and_lock(q);
@@ -1143,6 +1139,10 @@ xe_hw_engine_snapshot_capture(struct xe_hw_engine *hwe, struct xe_exec_queue *q)
 		}
 	}
 
+	/* no more VF accessible data below this point */
+	if (IS_SRIOV_VF(gt_to_xe(hwe->gt)))
+		return snapshot;
+
 	/* otherwise, do manual capture */
 	xe_engine_manual_capture(hwe, snapshot);
 	xe_gt_dbg(hwe->gt, "Proceeding with manual engine snapshot");
-- 
2.53.0

