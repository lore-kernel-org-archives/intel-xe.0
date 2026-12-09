Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E08606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 10:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kRGjX/as
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A7C311216E;
	Wed,  9 Dec 2026 10:49:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E56C112154
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 10:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796813340; x=1828349340;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=CS9Z67LhJS4DpbzOO4D8kfVPAqB7db+3HMuDDJeR0mA=;
 b=kRGjX/aslpgkU1/hG7Sv2qgLifZL0YzabtXIh2oF5txGsa5ay7e77qED
 8to4bWQQC18IgTkax8HfdypFfNccduQPPfUQSA49QsyfOWQsjnfVFtk0R
 FUnQIk+/J4+ilerND6Oh9QAFuBwFZ+3IqbDKHwCA/rCNvosxb5WgtFV/q
 4zoRKOveDK3cddHNDr0xeUh9Pab8aRfszwf+onSz/Z5I1JHjCPAUFs0fu
 vU+aXMc8iYYzYuwp45B4/unIpZYEp53d9DLlebf3FEm2CG/ETMnluENuk
 qBk+TbaiBrOECrrrcUZ7+j8XVzpujyffh/fQey81HlxyGjCviqGfeCVHs w==;
X-CSE-ConnectionGUID: gONQAOwdT4W16sFiA7FNhA==
X-CSE-MsgGUID: kGZvmbdjR0uQ+x0nMtZdsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5761639"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5761639"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:48:59 -0800
X-CSE-ConnectionGUID: cWCPkcgMRpugd2z1wZUtkQ==
X-CSE-MsgGUID: jlioyV6WQLWfK4eZzTiHEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15838554"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 02:48:58 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com,
	umesh.nerlige.ramappa@intel.com
Subject: [PATCH 2/3] drm/xe/guc: Use separate engine activity caches per
 counter source
Date: Wed,  9 Dec 2026 11:48:35 +0100
Message-ID: <20261209104837.3165248-3-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209104837.3165248-1-marcin.bernatowicz@linux.intel.com>
References: <20261209104837.3165248-1-marcin.bernatowicz@linux.intel.com>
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marcin Bernatowicz <marcin.bernatowicz@intel.com>

Function 0 reads the device-wide GuC activity buffer when no VFs are
enabled and the PF entry of the per-function buffer once VFs are
enabled. These are independent cumulative counters, but both are cached
in the same software slot. After a switch, the delta is computed between
values from different sources. On PTL, a cached device count of
38515173 ticks followed by a PF count of 42394497 ticks produced a
bogus delta of 3879324 ticks, and a PF active/total ratio of 0.0909
despite equal throughput. Newly opened events are affected too, as the
cache is shared.

Give the device-wide source its own cache and select the cache and the
buffer with a single helper, so they can never disagree.

The function buffer is freed when VFs are disabled and a later
registration is a new counter epoch. Reset the raw caches of all
functions (cached GuC records, change numbers, running state, quanta
remainder and CPU timestamp) when the buffer is registered, before it
is published. Stale change numbers could otherwise match the new
buffer's and suppress updates. The accumulated total and quanta are
kept so they stay monotonic. Refresh the device cache CPU timestamp when
switching back, so the VF period is not accounted as one large
quanta delta.

This makes events opened after a VF configuration change report correct
deltas. Events that stay open across such a change still mix counters
from different sources; they should be closed before reconfiguring VFs
and reopened afterwards.

Fixes: 2de3f38fbf89 ("drm/xe: Add support for per-function engine activity")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9771
Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_engine_activity.c   | 89 ++++++++++++++-----
 .../gpu/drm/xe/xe_guc_engine_activity_types.h |  9 +-
 2 files changed, 72 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity.c b/drivers/gpu/drm/xe/xe_guc_engine_activity.c
index cfef5d0073b1..92e2ddde6937 100644
--- a/drivers/gpu/drm/xe/xe_guc_engine_activity.c
+++ b/drivers/gpu/drm/xe/xe_guc_engine_activity.c
@@ -22,6 +22,18 @@
 
 #define TOTAL_QUANTA 0x8000
 
+/*
+ * With no VFs, function 0 reads the device-wide buffer. With VFs enabled, it
+ * reads the PF entry of the function buffer. These are independent counters, so
+ * each source has its own software cache. Always select buffer and cache with
+ * this helper, under engine_activity->lock.
+ */
+static bool use_device_source(struct xe_guc_engine_activity *engine_activity,
+			      unsigned int index)
+{
+	return !index && !engine_activity->num_functions;
+}
+
 static struct iosys_map engine_activity_map(struct xe_guc *guc, struct xe_hw_engine *hwe,
 					    unsigned int index)
 {
@@ -31,12 +43,12 @@ static struct iosys_map engine_activity_map(struct xe_guc *guc, struct xe_hw_eng
 	u16 guc_logical_instance = xe_hwe_guc_logical_instance(hwe);
 	size_t offset;
 
-	if (engine_activity->num_functions) {
-		buffer = &engine_activity->function_buffer;
-		offset = sizeof(struct guc_engine_activity_data) * index;
-	} else {
+	if (use_device_source(engine_activity, index)) {
 		buffer = &engine_activity->device_buffer;
 		offset = 0;
+	} else {
+		buffer = &engine_activity->function_buffer;
+		offset = sizeof(struct guc_engine_activity_data) * index;
 	}
 
 	offset += offsetof(struct guc_engine_activity_data,
@@ -52,12 +64,12 @@ static struct iosys_map engine_metadata_map(struct xe_guc *guc,
 	struct engine_activity_buffer *buffer;
 	size_t offset;
 
-	if (engine_activity->num_functions) {
-		buffer = &engine_activity->function_buffer;
-		offset = sizeof(struct guc_engine_activity_metadata) * index;
-	} else {
+	if (use_device_source(engine_activity, index)) {
 		buffer = &engine_activity->device_buffer;
 		offset = 0;
+	} else {
+		buffer = &engine_activity->function_buffer;
+		offset = sizeof(struct guc_engine_activity_metadata) * index;
 	}
 
 	return IOSYS_MAP_INIT_OFFSET(&buffer->metadata_bo->vmap, offset);
@@ -74,13 +86,15 @@ static int allocate_engine_activity_group(struct xe_guc *guc)
 	 */
 	num_activity_group = IS_SRIOV_PF(xe) ? xe_sriov_pf_get_totalvfs(xe) + 1 : 1;
 
-	engine_activity->eag  = drmm_kcalloc(&xe->drm, num_activity_group,
+	/* One more group holds the device-wide source, independent of the function ones */
+	engine_activity->eag  = drmm_kcalloc(&xe->drm, num_activity_group + 1,
 					     sizeof(struct engine_activity_group), GFP_KERNEL);
 
 	if (!engine_activity->eag)
 		return -ENOMEM;
 
 	engine_activity->num_activity_group = num_activity_group;
+	engine_activity->device_eag = &engine_activity->eag[num_activity_group];
 
 	return 0;
 }
@@ -148,11 +162,18 @@ static bool is_engine_activity_supported(struct xe_guc *guc)
 	return true;
 }
 
+static struct engine_activity_group *
+engine_activity_group(struct xe_guc_engine_activity *engine_activity, unsigned int index)
+{
+	return use_device_source(engine_activity, index) ?
+		engine_activity->device_eag : &engine_activity->eag[index];
+}
+
 static struct engine_activity *hw_engine_to_engine_activity(struct xe_hw_engine *hwe,
 							    unsigned int index)
 {
-	struct xe_guc *guc = &hwe->gt->uc.guc;
-	struct engine_activity_group *eag = &guc->engine_activity.eag[index];
+	struct engine_activity_group *eag =
+		engine_activity_group(&hwe->gt->uc.guc.engine_activity, index);
 	u16 guc_class = xe_hwe_to_guc_class(hwe);
 	u16 guc_logical_instance = xe_hwe_guc_logical_instance(hwe);
 
@@ -302,17 +323,40 @@ static int enable_function_engine_activity_stats(struct xe_guc *guc, u32 num_fun
 	return xe_guc_ct_send_block(&guc->ct, action, ARRAY_SIZE(action));
 }
 
-static void engine_activity_set_cpu_ts(struct xe_guc *guc, unsigned int index)
+static void engine_activity_set_cpu_ts(struct engine_activity_group *eag)
 {
-	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
-	struct engine_activity_group *eag = &engine_activity->eag[index];
+	ktime_t now = ktime_get();
 	int i, j;
 
-	xe_gt_assert(guc_to_gt(guc), index < engine_activity->num_activity_group);
-
 	for (i = 0; i < GUC_MAX_ENGINE_CLASSES; i++)
 		for (j = 0; j < GUC_MAX_INSTANCES_PER_CLASS; j++)
-			eag->engine[i][j].last_cpu_ts = ktime_get();
+			eag->engine[i][j].last_cpu_ts = now;
+}
+
+/*
+ * A newly registered function buffer is a new counter epoch: drop everything
+ * cached from the previous one, otherwise stale change numbers can suppress
+ * updates and stale counters produce bogus deltas. Software accumulators
+ * (total, quanta*) are kept so they stay monotonic.
+ */
+static void engine_activity_reset_function_caches(struct xe_guc_engine_activity *engine_activity,
+						  unsigned int count)
+{
+	unsigned int n, i, j;
+
+	for (n = 0; n < count; n++) {
+		for (i = 0; i < GUC_MAX_ENGINE_CLASSES; i++)
+			for (j = 0; j < GUC_MAX_INSTANCES_PER_CLASS; j++) {
+				struct engine_activity *ea = &engine_activity->eag[n].engine[i][j];
+
+				memset(&ea->activity, 0, sizeof(ea->activity));
+				memset(&ea->metadata, 0, sizeof(ea->metadata));
+				ea->running = false;
+				ea->active = 0;
+				ea->quanta_remainder_ns = 0;
+			}
+		engine_activity_set_cpu_ts(&engine_activity->eag[n]);
+	}
 }
 
 static u32 gpm_timestamp_shift(struct xe_gt *gt)
@@ -356,6 +400,7 @@ static int engine_activity_disable_function_stats(struct xe_guc *guc)
 	/* Unpublish before freeing: readers map the buffers only under the lock */
 	spin_lock_irqsave(&engine_activity->lock, flags);
 	engine_activity->num_functions = 0;
+	engine_activity_set_cpu_ts(engine_activity->device_eag);
 	spin_unlock_irqrestore(&engine_activity->lock, flags);
 
 	free_engine_activity_buffers(buffer);
@@ -369,7 +414,7 @@ static int engine_activity_enable_function_stats(struct xe_guc *guc, int num_vfs
 	struct engine_activity_buffer *buffer = &engine_activity->function_buffer;
 	unsigned int num_functions;
 	unsigned long flags;
-	int ret, i;
+	int ret;
 
 	if (!num_vfs)
 		return 0;
@@ -390,11 +435,9 @@ static int engine_activity_enable_function_stats(struct xe_guc *guc, int num_vfs
 		return ret;
 	}
 
-	/* Publish the buffer only once it is allocated and registered */
+	/* Start a fresh epoch for all functions, then publish the buffer */
 	spin_lock_irqsave(&engine_activity->lock, flags);
-	/* skip PF as it was already setup */
-	for (i = 1; i < num_functions; i++)
-		engine_activity_set_cpu_ts(guc, i);
+	engine_activity_reset_function_caches(engine_activity, num_functions);
 	engine_activity->num_functions = num_functions;
 	spin_unlock_irqrestore(&engine_activity->lock, flags);
 
@@ -518,7 +561,7 @@ void xe_guc_engine_activity_enable_stats(struct xe_guc *guc)
 		xe_gt_err(guc_to_gt(guc), "failed to enable activity stats: %pe\n", ERR_PTR(ret));
 	} else {
 		spin_lock_irqsave(&guc->engine_activity.lock, flags);
-		engine_activity_set_cpu_ts(guc, 0);
+		engine_activity_set_cpu_ts(guc->engine_activity.device_eag);
 		spin_unlock_irqrestore(&guc->engine_activity.lock, flags);
 	}
 }
diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h b/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
index 6b73fb816167..4f4f0b544408 100644
--- a/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
@@ -90,12 +90,15 @@ struct xe_guc_engine_activity {
 	bool supported;
 
 	/**
-	 * @eag: holds the device level engine activity data in native mode.
-	 * In SRIOV mode, points to an array with entries which holds the engine
-	 * activity data for PF and VF's
+	 * @eag: per-function engine activity caches (index 0 is the PF)
+	 * while the function buffer is registered. One extra trailing group
+	 * backs @device_eag.
 	 */
 	struct engine_activity_group *eag;
 
+	/** @device_eag: cache for the device-wide source, used by function 0 without VFs */
+	struct engine_activity_group *device_eag;
+
 	/** @device_buffer: buffer object for global engine activity */
 	struct engine_activity_buffer device_buffer;
 
-- 
2.53.0

