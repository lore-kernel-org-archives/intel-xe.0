Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F00606A335
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 14:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y9aSTJZA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A35811231A;
	Wed,  9 Dec 2026 14:36:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 555B6112308
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 14:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796826980; x=1828362980;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Hq416lvD2jh/DhR7W6gtevelUjCJWxXiInwno/xexEg=;
 b=Y9aSTJZAWkrndhgwi+WgTpOhtMXfH5hIZGzuf61Z/i3ov9FUzOUJa2q7
 65GFfGVCx1ZybU77V3TPM5Al8uFTIcnZDB3uRH6IhXAnq6rdhXu5/54OL
 4ICiTpIMi1BV0CPH09+zNLX7D+B0iMkBBKnDlsLLSb4MjPHtxHOxesjHM
 ldB3QtdmzST4LzIQO1bEGbPpad0qojaBvvwDKOLvykLfCXRD/vO5yU5y/
 NTxzBpyR9Am5NZfbRv82XUkI0LQIp5C4qSWF1j8LEE+XzwVBoqGZunvNp
 2zxi5IvOGiNjckKYm5i6/B9EHqrwMtp+zHd3CLcrgzrOWwc8XZ7u161G7 g==;
X-CSE-ConnectionGUID: uDgFzUMQTIylsKaFwczdxQ==
X-CSE-MsgGUID: T8XXqOSmTc2iJPxas50hGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5667593"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5667593"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 06:36:14 -0800
X-CSE-ConnectionGUID: jBiNl7UQSNyiOvBl4nwajw==
X-CSE-MsgGUID: gI35/Pn5SqKn9c2rfDs0Qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15601088"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 06:18:00 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com,
	umesh.nerlige.ramappa@intel.com
Subject: [PATCH v2 1/3] drm/xe/guc: Serialize engine activity reads with
 function buffer changes
Date: Wed,  9 Dec 2026 15:17:43 +0100
Message-ID: <20261209141748.3248864-2-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209141748.3248864-1-marcin.bernatowicz@linux.intel.com>
References: <20261209141748.3248864-1-marcin.bernatowicz@linux.intel.com>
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

The per-function engine activity buffer is allocated and freed from the
PF SR-IOV configuration path, while PMU reads select between that buffer
and the device buffer based on num_functions. Nothing orders the two:

 - enable publishes num_functions before the buffer is allocated, so a
   concurrent read can map a NULL function_buffer.activity_bo;
 - disable frees the buffer before clearing num_functions, so a
   concurrent read can map freed memory;
 - with VFs disabled, a read for fn_id > 0 passes is_function_valid()
   and reads the device buffer through that VF's software cache.

Protect buffer selection, the software cache updates and the
publish/unpublish of the function buffer with a spinlock. Publish
num_functions only after the buffer is allocated and registered with
GuC, and unpublish it before freeing the buffer. The GuC actions are
sent outside the lock as they can sleep. Pass the function count to
enable_function_engine_activity_stats() explicitly, since it is no
longer available in the structure at that point.

For a VF that has no entry in the function buffer (VFs disabled, or
fewer VFs enabled than the PMU allows to open), report the last
accumulated value without touching any buffer, and bound fn_id by the
number of allocated activity groups.

The lock is a raw spinlock as the PMU read callbacks can run from perf's
IPI context with a raw spinlock held, like xe_gt_idle's. Only the GT's
hardware engines are initialized under it, not the whole activity group.

Fixes: 2de3f38fbf89 ("drm/xe: Add support for per-function engine activity")
Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
v2:
 - Do not read the function buffer for a VF without an entry in it,
   also when only some of the VFs are enabled
 - Use a raw spinlock, perf can call the PMU read with a raw lock held
 - Set the CPU timestamps of the GT's hardware engines only

 drivers/gpu/drm/xe/xe_guc_engine_activity.c   | 97 ++++++++++++++-----
 .../gpu/drm/xe/xe_guc_engine_activity_types.h |  4 +
 2 files changed, 76 insertions(+), 25 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity.c b/drivers/gpu/drm/xe/xe_guc_engine_activity.c
index 729ce8ac140b..30f0257e4e19 100644
--- a/drivers/gpu/drm/xe/xe_guc_engine_activity.c
+++ b/drivers/gpu/drm/xe/xe_guc_engine_activity.c
@@ -278,18 +278,17 @@ static int enable_engine_activity_stats(struct xe_guc *guc)
 	return xe_guc_ct_send_block(&guc->ct, action, ARRAY_SIZE(action));
 }
 
-static int enable_function_engine_activity_stats(struct xe_guc *guc, bool enable)
+static int enable_function_engine_activity_stats(struct xe_guc *guc, u32 num_functions)
 {
 	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
-	u32 metadata_ggtt_addr = 0, ggtt_addr = 0, num_functions = 0;
+	u32 metadata_ggtt_addr = 0, ggtt_addr = 0;
 	struct engine_activity_buffer *buffer = &engine_activity->function_buffer;
 	u32 action[6];
 	int len = 0;
 
-	if (enable) {
+	if (num_functions) {
 		metadata_ggtt_addr = xe_bo_ggtt_addr(buffer->metadata_bo);
 		ggtt_addr = xe_bo_ggtt_addr(buffer->activity_bo);
-		num_functions = engine_activity->num_functions;
 	}
 
 	action[len++] = XE_GUC_ACTION_SET_FUNCTION_ENGINE_ACTIVITY_BUFFER;
@@ -306,14 +305,14 @@ static int enable_function_engine_activity_stats(struct xe_guc *guc, bool enable
 static void engine_activity_set_cpu_ts(struct xe_guc *guc, unsigned int index)
 {
 	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
-	struct engine_activity_group *eag = &engine_activity->eag[index];
-	int i, j;
+	struct xe_hw_engine *hwe;
+	enum xe_hw_engine_id id;
+	ktime_t now = ktime_get();
 
 	xe_gt_assert(guc_to_gt(guc), index < engine_activity->num_activity_group);
 
-	for (i = 0; i < GUC_MAX_ENGINE_CLASSES; i++)
-		for (j = 0; j < GUC_MAX_INSTANCES_PER_CLASS; j++)
-			eag->engine[i][j].last_cpu_ts = ktime_get();
+	for_each_hw_engine(hwe, guc_to_gt(guc), id)
+		hw_engine_to_engine_activity(hwe, index)->last_cpu_ts = now;
 }
 
 static u32 gpm_timestamp_shift(struct xe_gt *gt)
@@ -333,27 +332,38 @@ static bool is_function_valid(struct xe_guc *guc, unsigned int fn_id)
 	if (!IS_SRIOV_PF(xe) && fn_id)
 		return false;
 
-	if (engine_activity->num_functions && fn_id >= engine_activity->num_functions)
+	if (fn_id >= engine_activity->num_activity_group)
 		return false;
 
 	return true;
 }
 
+/* VFs beyond the registered functions have no entry in the function buffer */
+static bool function_inactive(struct xe_guc_engine_activity *engine_activity, unsigned int fn_id)
+{
+	return fn_id && fn_id >= engine_activity->num_functions;
+}
+
 static int engine_activity_disable_function_stats(struct xe_guc *guc)
 {
 	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
 	struct engine_activity_buffer *buffer = &engine_activity->function_buffer;
+	unsigned long flags;
 	int ret;
 
 	if (!engine_activity->num_functions)
 		return 0;
 
-	ret = enable_function_engine_activity_stats(guc, false);
+	ret = enable_function_engine_activity_stats(guc, 0);
 	if (ret)
 		return ret;
 
-	free_engine_activity_buffers(buffer);
+	/* Unpublish before freeing: readers map the buffers only under the lock */
+	raw_spin_lock_irqsave(&engine_activity->lock, flags);
 	engine_activity->num_functions = 0;
+	raw_spin_unlock_irqrestore(&engine_activity->lock, flags);
+
+	free_engine_activity_buffers(buffer);
 
 	return 0;
 }
@@ -362,28 +372,36 @@ static int engine_activity_enable_function_stats(struct xe_guc *guc, int num_vfs
 {
 	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
 	struct engine_activity_buffer *buffer = &engine_activity->function_buffer;
+	unsigned int num_functions;
+	unsigned long flags;
 	int ret, i;
 
 	if (!num_vfs)
 		return 0;
 
+	if (engine_activity->num_functions)
+		return -EBUSY;
+
 	/* This includes 1 PF and num_vfs */
-	engine_activity->num_functions = num_vfs + 1;
+	num_functions = num_vfs + 1;
 
-	ret = allocate_engine_activity_buffers(guc, buffer, engine_activity->num_functions);
+	ret = allocate_engine_activity_buffers(guc, buffer, num_functions);
 	if (ret)
 		return ret;
 
-	ret = enable_function_engine_activity_stats(guc, true);
+	ret = enable_function_engine_activity_stats(guc, num_functions);
 	if (ret) {
 		free_engine_activity_buffers(buffer);
-		engine_activity->num_functions = 0;
 		return ret;
 	}
 
+	/* Publish the buffer only once it is allocated and registered */
+	raw_spin_lock_irqsave(&engine_activity->lock, flags);
 	/* skip PF as it was already setup */
-	for (i = 1; i < engine_activity->num_functions; i++)
+	for (i = 1; i < num_functions; i++)
 		engine_activity_set_cpu_ts(guc, i);
+	engine_activity->num_functions = num_functions;
+	raw_spin_unlock_irqrestore(&engine_activity->lock, flags);
 
 	return 0;
 }
@@ -399,13 +417,26 @@ static int engine_activity_enable_function_stats(struct xe_guc *guc, int num_vfs
 u64 xe_guc_engine_activity_active_ticks(struct xe_guc *guc, struct xe_hw_engine *hwe,
 					unsigned int fn_id)
 {
+	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
+	unsigned long flags;
+	u64 ticks = 0;
+
 	if (!xe_guc_engine_activity_supported(guc))
 		return 0;
 
-	if (!is_function_valid(guc, fn_id))
-		return 0;
+	raw_spin_lock_irqsave(&engine_activity->lock, flags);
+	if (is_function_valid(guc, fn_id)) {
+		if (function_inactive(engine_activity, fn_id)) {
+			struct engine_activity *ea = hw_engine_to_engine_activity(hwe, fn_id);
 
-	return get_engine_active_ticks(guc, hwe, fn_id);
+			ticks = ea->total + ea->active;
+		} else {
+			ticks = get_engine_active_ticks(guc, hwe, fn_id);
+		}
+	}
+	raw_spin_unlock_irqrestore(&engine_activity->lock, flags);
+
+	return ticks;
 }
 
 /**
@@ -419,13 +450,23 @@ u64 xe_guc_engine_activity_active_ticks(struct xe_guc *guc, struct xe_hw_engine
 u64 xe_guc_engine_activity_total_ticks(struct xe_guc *guc, struct xe_hw_engine *hwe,
 				       unsigned int fn_id)
 {
+	struct xe_guc_engine_activity *engine_activity = &guc->engine_activity;
+	unsigned long flags;
+	u64 ticks = 0;
+
 	if (!xe_guc_engine_activity_supported(guc))
 		return 0;
 
-	if (!is_function_valid(guc, fn_id))
-		return 0;
+	raw_spin_lock_irqsave(&engine_activity->lock, flags);
+	if (is_function_valid(guc, fn_id)) {
+		if (function_inactive(engine_activity, fn_id))
+			ticks = hw_engine_to_engine_activity(hwe, fn_id)->quanta;
+		else
+			ticks = get_engine_total_ticks(guc, hwe, fn_id);
+	}
+	raw_spin_unlock_irqrestore(&engine_activity->lock, flags);
 
-	return get_engine_total_ticks(guc, hwe, fn_id);
+	return ticks;
 }
 
 /**
@@ -470,16 +511,20 @@ int xe_guc_engine_activity_function_stats(struct xe_guc *guc, int num_vfs, bool
  */
 void xe_guc_engine_activity_enable_stats(struct xe_guc *guc)
 {
+	unsigned long flags;
 	int ret;
 
 	if (!xe_guc_engine_activity_supported(guc))
 		return;
 
 	ret = enable_engine_activity_stats(guc);
-	if (ret)
+	if (ret) {
 		xe_gt_err(guc_to_gt(guc), "failed to enable activity stats: %pe\n", ERR_PTR(ret));
-	else
+	} else {
+		raw_spin_lock_irqsave(&guc->engine_activity.lock, flags);
 		engine_activity_set_cpu_ts(guc, 0);
+		raw_spin_unlock_irqrestore(&guc->engine_activity.lock, flags);
+	}
 }
 
 static void engine_activity_fini(void *arg)
@@ -502,6 +547,8 @@ int xe_guc_engine_activity_init(struct xe_guc *guc)
 	struct xe_gt *gt = guc_to_gt(guc);
 	int ret;
 
+	raw_spin_lock_init(&engine_activity->lock);
+
 	engine_activity->supported = is_engine_activity_supported(guc);
 	if (!engine_activity->supported)
 		return 0;
diff --git a/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h b/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
index 48f69ddefa36..add38842ab3b 100644
--- a/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_engine_activity_types.h
@@ -6,6 +6,7 @@
 #ifndef _XE_GUC_ENGINE_ACTIVITY_TYPES_H_
 #define _XE_GUC_ENGINE_ACTIVITY_TYPES_H_
 
+#include <linux/spinlock.h>
 #include <linux/types.h>
 
 #include "xe_guc_fwif.h"
@@ -73,6 +74,9 @@ struct engine_activity_buffer {
  * struct xe_guc_engine_activity - Data used by engine activity implementation
  */
 struct xe_guc_engine_activity {
+	/** @lock: serializes buffer selection and software cache updates with transitions */
+	raw_spinlock_t lock;
+
 	/** @gpm_timestamp_shift: Right shift value for the gpm timestamp */
 	u32 gpm_timestamp_shift;
 
-- 
2.53.0

