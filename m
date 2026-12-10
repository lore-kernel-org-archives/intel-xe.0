Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C04B9606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KDep3I1x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8722411294F;
	Thu, 10 Dec 2026 10:27:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF562112920
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796898462; x=1828434462;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yh6g8vuhlKvL6G16kQDA0aEsLhurERI8POOj5Taut2k=;
 b=KDep3I1x5z93itEC4rUI5zd2+0+/jb50t/zBBNcRCUo7WKZ1KQt3Ef6K
 c+u5BOjEsQJomre2+8Fi2pISiBboJ3PDb7/6DK/M+fNPmG+T88TtFPccH
 Rfc1rT2Do5yaFafO9QGaLerRat/0zjkg8KfxOfHraYJlJCDxOFQjErfSk
 Q5oVijQci2S5JJPd3SuAKzTMfQEOLvRl1315fY6n0uP/EOk4wgwhKPktu
 t591JadkKRsvDRrvZqI4+M7w0U6rUSlVrE9S0Do9Dv0ZXXEkqD8+/KU/l
 Qal+QsJ9VGvjwa+u6oIxyJYNKoB1idtuXYwm0RL5MWnoU+p7Gk2oqhtfm A==;
X-CSE-ConnectionGUID: 5oOKNsnCSU2wCjiTp60fTA==
X-CSE-MsgGUID: Hba3UOc/SxezKH8Sw8+xkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="364134"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="364134"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:27:42 -0800
X-CSE-ConnectionGUID: LuhSOV0ESnmKAqe7wf16kw==
X-CSE-MsgGUID: SCwTnCKxShaDKY7uPMuCzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15446471"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:27:40 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com,
	umesh.nerlige.ramappa@intel.com
Subject: [PATCH v3 2/3] drm/xe/guc: Use separate engine activity caches per
 counter source
Date: Thu, 10 Dec 2026 11:27:25 +0100
Message-ID: <20261210102727.3389940-3-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210102727.3389940-1-marcin.bernatowicz@linux.intel.com>
References: <20261210102727.3389940-1-marcin.bernatowicz@linux.intel.com>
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
kept so they stay monotonic, and an in-flight estimate already reported
is folded into them. The TSC frequency, a device constant, is kept so
the quanta cannot drop to zero before GuC fills in the new buffer. Only
the GT's hardware engines are reset. Refresh the device cache CPU
timestamp when switching back, so the VF period is not accounted as one
large quanta delta.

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
v3:
 - Keep the GuC TSC frequency when resetting, so the quanta cannot drop
   to zero before GuC fills in the new buffer
 - Read the clock once per reset, not once per entry
v2:
 - Fold the in-flight active estimate into the total when resetting
 - Reset only the GT's hardware engines
 - Allocate the extra device activity group only on a PF

 drivers/gpu/drm/xe/xe_guc_engine_activity.c   | 114 ++++++++++++++----
 .../gpu/drm/xe/xe_guc_engine_activity_types.h |   9 +-
 2 files changed, 96 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity.c b/drivers/gpu/drm/xe/xe_guc_engine_activity.c
index 30f0257e4e19..0d89fee6a2f4 100644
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
@@ -67,20 +79,27 @@ static int allocate_engine_activity_group(struct xe_guc *guc)
 {
 	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
 	struct xe_device *xe = guc_to_xe(guc);
-	u32 num_activity_group;
+	u32 num_activity_group, num_groups;
 
 	/*
 	 * An additional activity group is allocated for PF
 	 */
 	num_activity_group = IS_SRIOV_PF(xe) ? xe_sriov_pf_get_totalvfs(xe) + 1 : 1;
 
-	engine_activity->eag  = drmm_kcalloc(&xe->drm, num_activity_group,
+	/*
+	 * On a PF one more trailing group holds the device-wide source, independent
+	 * of the function ones. Otherwise group 0 is only ever used for it.
+	 */
+	num_groups = IS_SRIOV_PF(xe) ? num_activity_group + 1 : 1;
+
+	engine_activity->eag  = drmm_kcalloc(&xe->drm, num_groups,
 					     sizeof(struct engine_activity_group), GFP_KERNEL);
 
 	if (!engine_activity->eag)
 		return -ENOMEM;
 
 	engine_activity->num_activity_group = num_activity_group;
+	engine_activity->device_eag = &engine_activity->eag[num_groups - 1];
 
 	return 0;
 }
@@ -148,17 +167,31 @@ static bool is_engine_activity_supported(struct xe_guc *guc)
 	return true;
 }
 
-static struct engine_activity *hw_engine_to_engine_activity(struct xe_hw_engine *hwe,
-							    unsigned int index)
+static struct engine_activity_group *
+engine_activity_group(struct xe_guc_engine_activity *engine_activity, unsigned int index)
+{
+	return use_device_source(engine_activity, index) ?
+		engine_activity->device_eag : &engine_activity->eag[index];
+}
+
+static struct engine_activity *engine_activity_get(struct engine_activity_group *eag,
+						   struct xe_hw_engine *hwe)
 {
-	struct xe_guc *guc = &hwe->gt->uc.guc;
-	struct engine_activity_group *eag = &guc->engine_activity.eag[index];
 	u16 guc_class = xe_hwe_to_guc_class(hwe);
 	u16 guc_logical_instance = xe_hwe_guc_logical_instance(hwe);
 
 	return &eag->engine[guc_class][guc_logical_instance];
 }
 
+static struct engine_activity *hw_engine_to_engine_activity(struct xe_hw_engine *hwe,
+							    unsigned int index)
+{
+	struct engine_activity_group *eag =
+		engine_activity_group(&hwe->gt->uc.guc.engine_activity, index);
+
+	return engine_activity_get(eag, hwe);
+}
+
 static u64 cpu_ns_to_guc_tsc_tick(ktime_t ns, u32 freq)
 {
 	return mul_u64_u32_div(ns, freq, NSEC_PER_SEC);
@@ -302,17 +335,51 @@ static int enable_function_engine_activity_stats(struct xe_guc *guc, u32 num_fun
 	return xe_guc_ct_send_block(&guc->ct, action, ARRAY_SIZE(action));
 }
 
-static void engine_activity_set_cpu_ts(struct xe_guc *guc, unsigned int index)
+static void engine_activity_set_cpu_ts(struct xe_guc *guc, struct engine_activity_group *eag)
 {
-	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
 	struct xe_hw_engine *hwe;
 	enum xe_hw_engine_id id;
 	ktime_t now = ktime_get();
 
-	xe_gt_assert(guc_to_gt(guc), index < engine_activity->num_activity_group);
+	for_each_hw_engine(hwe, guc_to_gt(guc), id)
+		engine_activity_get(eag, hwe)->last_cpu_ts = now;
+}
+
+/*
+ * A newly registered function buffer is a new counter epoch: drop everything
+ * cached from the previous one, otherwise stale change numbers can suppress
+ * updates and stale counters produce bogus deltas. What was already reported
+ * (the in-flight estimate included) is folded into the software accumulators,
+ * which are kept so they stay monotonic.
+ */
+static void engine_activity_reset(struct engine_activity *ea, ktime_t now)
+{
+	u32 tsc_freq_hz = ea->metadata.guc_tsc_frequency_hz;
+
+	ea->total += ea->active;
+	ea->active = 0;
+	ea->running = false;
+	ea->quanta_remainder_ns = 0;
+	ea->last_cpu_ts = now;
+	memset(&ea->activity, 0, sizeof(ea->activity));
+	memset(&ea->metadata, 0, sizeof(ea->metadata));
+
+	/* The TSC frequency is a device constant, the quanta depend on it */
+	ea->metadata.guc_tsc_frequency_hz = tsc_freq_hz;
+}
+
+static void engine_activity_reset_function_caches(struct xe_guc *guc, unsigned int count)
+{
+	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
+	struct xe_hw_engine *hwe;
+	enum xe_hw_engine_id id;
+	ktime_t now = ktime_get();
+	unsigned int n;
 
 	for_each_hw_engine(hwe, guc_to_gt(guc), id)
-		hw_engine_to_engine_activity(hwe, index)->last_cpu_ts = now;
+		for (n = 0; n < count; n++)
+			engine_activity_reset(engine_activity_get(&engine_activity->eag[n], hwe),
+					      now);
 }
 
 static u32 gpm_timestamp_shift(struct xe_gt *gt)
@@ -361,6 +428,7 @@ static int engine_activity_disable_function_stats(struct xe_guc *guc)
 	/* Unpublish before freeing: readers map the buffers only under the lock */
 	raw_spin_lock_irqsave(&engine_activity->lock, flags);
 	engine_activity->num_functions = 0;
+	engine_activity_set_cpu_ts(guc, engine_activity->device_eag);
 	raw_spin_unlock_irqrestore(&engine_activity->lock, flags);
 
 	free_engine_activity_buffers(buffer);
@@ -374,7 +442,7 @@ static int engine_activity_enable_function_stats(struct xe_guc *guc, int num_vfs
 	struct engine_activity_buffer *buffer = &engine_activity->function_buffer;
 	unsigned int num_functions;
 	unsigned long flags;
-	int ret, i;
+	int ret;
 
 	if (!num_vfs)
 		return 0;
@@ -395,11 +463,9 @@ static int engine_activity_enable_function_stats(struct xe_guc *guc, int num_vfs
 		return ret;
 	}
 
-	/* Publish the buffer only once it is allocated and registered */
+	/* Start a fresh epoch for all functions, then publish the buffer */
 	raw_spin_lock_irqsave(&engine_activity->lock, flags);
-	/* skip PF as it was already setup */
-	for (i = 1; i < num_functions; i++)
-		engine_activity_set_cpu_ts(guc, i);
+	engine_activity_reset_function_caches(guc, num_functions);
 	engine_activity->num_functions = num_functions;
 	raw_spin_unlock_irqrestore(&engine_activity->lock, flags);
 
@@ -522,7 +588,7 @@ void xe_guc_engine_activity_enable_stats(struct xe_guc *guc)
 		xe_gt_err(guc_to_gt(guc), "failed to enable activity stats: %pe\n", ERR_PTR(ret));
 	} else {
 		raw_spin_lock_irqsave(&guc->engine_activity.lock, flags);
-		engine_activity_set_cpu_ts(guc, 0);
+		engine_activity_set_cpu_ts(guc, guc->engine_activity.device_eag);
 		raw_spin_unlock_irqrestore(&guc->engine_activity.lock, flags);
 	}
 }
diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h b/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
index add38842ab3b..e2d3d900144e 100644
--- a/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
@@ -90,12 +90,15 @@ struct xe_guc_engine_activity {
 	bool supported;
 
 	/**
-	 * @eag: holds the device level engine activity data in native mode.
-	 * In SRIOV mode, points to an array with entries which holds the engine
-	 * activity data for PF and VF's
+	 * @eag: per-function engine activity caches (index 0 is the PF)
+	 * while the function buffer is registered. On a PF one extra trailing
+	 * group backs @device_eag, otherwise group 0 does.
 	 */
 	struct engine_activity_group *eag;
 
+	/** @device_eag: cache for the device-wide source, used by function 0 without VFs */
+	struct engine_activity_group *device_eag;
+
 	/** @device_buffer: buffer object for global engine activity */
 	struct engine_activity_buffer device_buffer;
 
-- 
2.53.0

