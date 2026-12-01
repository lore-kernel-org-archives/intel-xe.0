Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC02606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 11:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NqS7EVRG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA9AD10F80D;
	Tue,  1 Dec 2026 11:35:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36CB310F80D
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 11:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796124935; x=1827660935;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=YMLNvZEhX0VBXkpa3P2GbvOZ+aOAkCt8qgkXdAWpNnE=;
 b=NqS7EVRGuZVEKhrCDH+OELjDLCVIAG4faKNCdO8Zg+Q5vAk27k6ujckS
 XzKA8acDSxO7yDrzG/ugt3PM3LYQRmE1rhfmIv9nITIoRVh1SSANFICgV
 AURct4/69wa5z9iMMdA5atYXID4G9kHcRzSNd5B6uP5MGVJIFtHGzsYdT
 FBOBNM6+YBxGt8Bkzhiqk/p366SF7EoiApOPbod3pZuC2/t5pU8zmM+cE
 bFeqnfVjmdJhazq3Rd2XtHchm5F9gpdMci4s6HeynDXs7k000bkqqYP2K
 q7e1OpZs3lndBxTx/Ngq66/DVoC6x5lljejdul3VGRH+L00gXiMsa72F8 Q==;
X-CSE-ConnectionGUID: 4sCfUU8pQlWqDI6pr0zLkQ==
X-CSE-MsgGUID: lqGFnCeoRTuBDqPwAqTrjg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4934409"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4934409"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:35:35 -0800
X-CSE-ConnectionGUID: BGSQEBn2Rfuq1zvuv+7D+w==
X-CSE-MsgGUID: FeqFvl4iS4eo5brOEXkTbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13704946"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:35:33 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 arvind.yadav@intel.com, Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH V4 3/3] drm/xe/vram: stop decay worker from rescheduling
 itself forever
Date: Tue,  1 Dec 2026 17:05:22 +0530
Message-ID: <20261201113518.146130-8-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261201113518.146130-5-tejas.upadhyay@intel.com>
References: <20261201113518.146130-5-tejas.upadhyay@intel.com>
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

xe_ttm_vram_decay_gc_worker() unconditionally called
schedule_delayed_work() at its tail, so once the worker started (on
the first SOFT-offlined page) it kept waking up forever at the decay
period, even after every SOFT entry had long since decayed away or
been promoted to HARD. The reservation path already re-arms the worker
appears, so the perpetual self-reschedule serves no purpose once the
list has nothing left to track.

Track whether any SOFT entries remain after the sweep and only
reschedule in that case, letting the worker go idle otherwise.

v4:
- Rebased on the time_before() deadline check from patch 1

Reviewed-by: Arvind Yadav <arvind.yadav@intel.com>
Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 2083f1592d0f..ca0bd081dfa3 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -383,17 +383,20 @@ static void xe_ttm_vram_decay_gc_worker(struct work_struct *work)
 	struct xe_device *xe = ttm_to_xe_device(mgr->manager.bdev);
 	unsigned long now = jiffies;
 	unsigned long decay;
+	bool soft_remaining = false;
 
 	mutex_lock(&mgr->lock);
 	decay = mgr->decay_interval_jiffies;
 	if (!decay)
-		goto reschedule;
+		goto unlock;
 
 	list_for_each_entry_safe(pos, n, &mgr->offlined_pages, offlined_link) {
 		if (pos->mode != XE_PAGE_OFFLINE_SOFT)
 			continue;
-		if (time_before(now, pos->last_seen + decay))
+		if (time_before(now, pos->last_seen + decay)) {
+			soft_remaining = true;
 			continue;
+		}
 
 		list_del(&pos->offlined_link);
 		xe_ttm_vram_buddy_free(mgr, &pos->blocks, pos->used_visible_size);
@@ -404,9 +407,11 @@ static void xe_ttm_vram_decay_gc_worker(struct work_struct *work)
 		kfree(pos);
 	}
 
-reschedule:
-	schedule_delayed_work(&mgr->decay_gc_work,
-			      xe_ttm_vram_decay_gc_period(mgr));
+	/* Nothing left to track; re-armed on demand when a new SOFT entry appears */
+	if (soft_remaining)
+		schedule_delayed_work(&mgr->decay_gc_work,
+				      xe_ttm_vram_decay_gc_period(mgr));
+unlock:
 	mutex_unlock(&mgr->lock);
 }
 
-- 
2.52.0

