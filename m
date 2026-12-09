Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4122606A333
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 02:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzGtbi5j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD21C10E4DA;
	Wed,  9 Dec 2026 02:49:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D20410E4DA
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 02:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796784585; x=1828320585;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=yA11MSuW6u4XwF8myfcnQoxcOzoqNhB4XHFy5FCbPn0=;
 b=gzGtbi5jL0jW0AfjYOn1s+4LIrqZdZFCm8IFx9pJIDAs6ODn4kPXaLU4
 oftyKLuqZhqY4x/1xCGXY2pPJZ2X2FnqROWjEqic13ktLGjsMSAgvv4Fa
 eFiq//dhTx3TnTI46UUgbtfw3Qy1xYJRcufJAFUToiGxgkE0Gm7I9nj1j
 urS92+K9QWJ8H/r8oqu5tDlmRbbuv2jg9ekYRKJnVnGmvoiNZEyHV7gDi
 fngYbbyee6aP91AGG+8FyiLD7Pul8sPSuVNVAqx4FTMPzdwFCNbTM+4WY
 EPtGvH09yyb2Oa4yTAsSl5vbDQOEfeoUp7DtsNTVg1V1qWOUOJO677KCj A==;
X-CSE-ConnectionGUID: KJr2WJuCRtCtXkiDnGWXVw==
X-CSE-MsgGUID: WaFjX8AaRyWEb1QqvofqtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5669621"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5669621"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:49:45 -0800
X-CSE-ConnectionGUID: Y3c19veqT5mNjZWGmMJ8Ew==
X-CSE-MsgGUID: +34/N3v9TZ2qSbsaU6S7fA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15046052"
Received: from vbelgaum-desk1.fm.intel.com ([10.121.64.203])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 18:49:42 -0800
From: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Sk Anirban <sk.anirban@intel.com>
Subject: [PATCH v9 2/2] drm/xe: Add sysfs to disable RPe
Date: Tue,  8 Dec 2026 18:49:25 -0800
Message-ID: <20261209024923.3219499-4-vinay.belgaumkar@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209024923.3219499-3-vinay.belgaumkar@intel.com>
References: <20261209024923.3219499-3-vinay.belgaumkar@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When SLPC is initialized, GuC sets the GT min freq to RPe(efficient) by
default. This frequency is desgined for optimal perf/power ratio. However,
certain use cases may want to run at lower frequencies. This sysfs allows
user to disable use of default RPe behavior. When RPe is enabled, GuC
raises min_freq to RPe and lowers it back to the last set value when
disabled.

The initial interface of disabling efficient freq by setting min below RPe
will continue to work as before.

Update pc_set_mert_freq_cap() to now disable RPe before stashing min freq.
This ensures we are saving the real min_freq instead of the elevated one.

$ cat /sys/class/drm/card0/device/tile0/gt1/freq0/ignore_eff_freq
0

v2: Address Sashiko comments.
v3: Disable RPe before stashing freq before mert cap (Sashiko)
v4: Disable RPe inside pc_adjust_freq_bounds (Sashiko), make use_rpe a
bool (Anirban)
v5: Restore use_rpe while under pc->freq_lock(Sashiko)
v6: Fix bug in pc_init_freqs (Sashiko)
v7: During mert_cap return the correct min (Sashiko)
v8: Rename use_rpe to ignore_eff_freq (Rodrigo)
v9: Retain old behavior of disabling eff freq when min < RPe (Rodrigo) to
maintain ABI. Add DOC for new function (Anirban)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Sk Anirban <sk.anirban@intel.com>
Reviewed-by: Sk Anirban <sk.anirban@intel.com>
Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_freq.c      |  37 ++++++++
 drivers/gpu/drm/xe/xe_guc_pc.c       | 130 ++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_guc_pc.h       |   1 +
 drivers/gpu/drm/xe/xe_guc_pc_types.h |   2 +
 4 files changed, 158 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_freq.c b/drivers/gpu/drm/xe/xe_gt_freq.c
index a40dd074106f..fab47868c905 100644
--- a/drivers/gpu/drm/xe/xe_gt_freq.c
+++ b/drivers/gpu/drm/xe/xe_gt_freq.c
@@ -49,6 +49,8 @@
  * - ``max_freq``: Max frequency request.
  *                 If max <= min, then freq_min becomes a fixed frequency
  *                 request.
+ * - ``ignore_eff_freq``: Toggle use of efficient freq. The indirect way of disabling
+ *                        use of efficient freq when min < RPe is still retained.
  */
 
 static struct xe_guc_pc *
@@ -242,6 +244,40 @@ static ssize_t power_profile_store(struct kobject *kobj,
 }
 static struct kobj_attribute attr_power_profile = __ATTR_RW(power_profile);
 
+static ssize_t ignore_eff_freq_show(struct kobject *kobj,
+				    struct kobj_attribute *attr,
+				    char *buff)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct xe_guc_pc *pc = dev_to_pc(dev);
+
+	return sysfs_emit(buff, "%u\n", pc->ignore_eff_freq);
+}
+
+static ssize_t ignore_eff_freq_store(struct kobject *kobj,
+				     struct kobj_attribute *attr,
+				     const char *buff, size_t count)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct xe_guc_pc *pc = dev_to_pc(dev);
+	int err;
+	u32 val;
+
+	err = kstrtou32(buff, 0, &val);
+	if (err)
+		return err;
+
+	if (val > 1)
+		return -EINVAL;
+
+	guard(xe_pm_runtime)(dev_to_xe(dev));
+	err = xe_guc_pc_set_ignore_eff_freq(pc, val);
+
+	return err ?: count;
+}
+
+static struct kobj_attribute attr_ignore_eff_freq = __ATTR_RW(ignore_eff_freq);
+
 static const struct attribute *freq_attrs[] = {
 	&attr_act_freq.attr,
 	&attr_cur_freq.attr,
@@ -252,6 +288,7 @@ static const struct attribute *freq_attrs[] = {
 	&attr_min_freq.attr,
 	&attr_max_freq.attr,
 	&attr_power_profile.attr,
+	&attr_ignore_eff_freq.attr,
 	NULL
 };
 
diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
index 5efd5aa786c2..066dbea74a7d 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.c
+++ b/drivers/gpu/drm/xe/xe_guc_pc.c
@@ -344,6 +344,21 @@ static void pc_set_cur_freq(struct xe_guc_pc *pc, u32 freq)
 	pc_set_manual_rp_ctrl(pc, false);
 }
 
+static int pc_set_ignore_eff_freq(struct xe_guc_pc *pc, u32 val)
+{
+	struct xe_gt *gt = pc_to_gt(pc);
+	int ret;
+
+	xe_device_assert_mem_access(pc_to_xe(pc));
+
+	ret = pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY, val);
+	if (ret)
+		xe_gt_err_once(gt, "Failed to set ignore_eff_freq to %u, %pe\n",
+			       val, ERR_PTR(ret));
+
+	return ret;
+}
+
 static bool pc_freq_in_range(struct xe_guc_pc *pc, u32 freq)
 {
 	/*
@@ -358,13 +373,6 @@ static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq)
 	if (!pc_freq_in_range(pc, freq))
 		return -EINVAL;
 
-	/*
-	 * GuC policy is to elevate minimum frequency to the efficient levels
-	 * Our goal is to have the admin choices respected.
-	 */
-	pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY,
-			    freq < xe_guc_pc_get_rpe_freq(pc));
-
 	return pc_action_set_param(pc,
 				   SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ,
 				   freq);
@@ -615,7 +623,10 @@ static int xe_guc_pc_get_min_freq_locked(struct xe_guc_pc *pc, u32 *freq)
 
 	/* In the middle of a temporary freq cap, return stashed or min freq */
 	if (pc->mert_freq_cap_active) {
-		*freq = pc->user_requested_min ?: pc->stashed_min_freq;
+		u32 min = pc->user_requested_min ?: pc->stashed_min_freq;
+
+		/* Return what GuC would report based on ignore_eff_freq */
+		*freq = !pc->ignore_eff_freq ? max(min, xe_guc_pc_get_rpe_freq(pc)) : min;
 		return 0;
 	}
 
@@ -660,8 +671,19 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 		if (!pc_freq_in_range(pc, freq))
 			return -EINVAL;
 	} else {
-		int ret = pc_set_min_freq(pc, freq);
+		int ret;
+
+		/*
+		 * GuC elevates min_freq to RPe whenever ignore_eff_freq is
+		 * disabled, so auto-ignore when freq is below RPe. This keeps
+		 * min_freq requests below RPe working on top of the knob.
+		 */
+		ret = pc_set_ignore_eff_freq(pc, pc->ignore_eff_freq ||
+					     freq < xe_guc_pc_get_rpe_freq(pc));
+		if (ret)
+			return ret;
 
+		ret = pc_set_min_freq(pc, freq);
 		if (ret)
 			return ret;
 	}
@@ -947,6 +969,15 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 
 	lockdep_assert_held(&pc->freq_lock);
 
+	/*
+	 * GuC enables RPe by default during SLPC reset, regardless of
+	 * ignore_eff_freq. Disable it so min_freq below reflects the true GT
+	 * min freq.
+	 */
+	ret = pc_set_ignore_eff_freq(pc, 1);
+	if (ret)
+		goto out;
+
 	ret = pc_action_query_task_state(pc);
 	if (ret)
 		goto out;
@@ -1103,12 +1134,23 @@ void xe_guc_pc_remove_flush_freq_limit(struct xe_guc_pc *pc)
 static int pc_set_mert_freq_cap(struct xe_guc_pc *pc)
 {
 	int ret;
+	u32 mert_freq_cap;
 
 	if (!XE_GT_WA(pc_to_gt(pc), 22019338487))
 		return 0;
 
 	guard(mutex)(&pc->freq_lock);
 
+	/*
+	 * Disable the RPe floor so the min queried below reflects the real
+	 * underlying minimum (RPn or user_requested_min) instead of a value
+	 * GuC may have elevated to RPe. This stays disabled until
+	 * xe_guc_pc_restore_stashed_freq() reinstates it.
+	 */
+	ret = pc_set_ignore_eff_freq(pc, 1);
+	if (ret)
+		return ret;
+
 	/*
 	 * Get updated min/max and stash them.
 	 */
@@ -1121,7 +1163,9 @@ static int pc_set_mert_freq_cap(struct xe_guc_pc *pc)
 	/*
 	 * Ensure min and max are bound by MERT_FREQ_CAP until driver loads.
 	 */
-	ret = pc_set_min_freq(pc, min(xe_guc_pc_get_rpe_freq(pc), pc_max_freq_cap(pc)));
+	mert_freq_cap = min(xe_guc_pc_get_rpe_freq(pc), pc_max_freq_cap(pc));
+
+	ret = pc_set_min_freq(pc, mert_freq_cap);
 	if (!ret)
 		ret = pc_set_max_freq(pc, min(pc->rp0_freq, pc_max_freq_cap(pc)));
 
@@ -1140,6 +1184,7 @@ static int pc_set_mert_freq_cap(struct xe_guc_pc *pc)
  */
 int xe_guc_pc_restore_stashed_freq(struct xe_guc_pc *pc)
 {
+	u32 min_freq;
 	int ret = 0;
 
 	if (IS_SRIOV_VF(pc_to_xe(pc)) || pc_to_xe(pc)->info.skip_guc_pc)
@@ -1151,16 +1196,29 @@ int xe_guc_pc_restore_stashed_freq(struct xe_guc_pc *pc)
 	if (!pc->freq_ready || !pc->mert_freq_cap_active)
 		goto done;
 
+	min_freq = pc->user_requested_min ?: pc->stashed_min_freq;
+
+	/*
+	 * Restore ignore_eff_freq before min, same as xe_guc_pc_set_min_freq(),
+	 * so GuC doesn't elevate the restored min back up to RPe in between.
+	 */
+	ret = pc_set_ignore_eff_freq(pc, pc->ignore_eff_freq ||
+				     min_freq < xe_guc_pc_get_rpe_freq(pc));
+	if (ret) {
+		xe_gt_err_once(pc_to_gt(pc), "Failed to restore ignore_eff_freq override:%d", ret);
+		goto done;
+	}
+
 	/* Apply any user min/max request made while the cap was active, else the stash. */
 	ret = pc_set_max_freq(pc, pc->user_requested_max ?: pc->stashed_max_freq);
 	if (ret) {
 		xe_gt_err_once(pc_to_gt(pc), "Failed to restore stashed max freq %u:%d",
 			       pc->user_requested_max ?: pc->stashed_max_freq, ret);
 	} else {
-		ret = pc_set_min_freq(pc, pc->user_requested_min ?: pc->stashed_min_freq);
+		ret = pc_set_min_freq(pc, min_freq);
 		if (ret)
 			xe_gt_err_once(pc_to_gt(pc), "Failed to restore stashed min freq %u:%d",
-				       pc->user_requested_min ?: pc->stashed_min_freq, ret);
+				       min_freq, ret);
 	}
 
 	if (!ret)
@@ -1200,6 +1258,11 @@ static int pc_init_freqs(struct xe_guc_pc *pc)
 
 	pc_init_pcode_freq(pc);
 
+	/* Restore ignore_eff_freq */
+	ret = pc_set_ignore_eff_freq(pc, pc->ignore_eff_freq);
+	if (ret)
+		goto out;
+
 	/*
 	 * The frequencies are really ready for use only after the user
 	 * requested ones got restored.
@@ -1222,6 +1285,48 @@ static int pc_action_set_strategy(struct xe_guc_pc *pc, u32 val)
 	return ret;
 }
 
+/**
+ * xe_guc_pc_set_ignore_eff_freq - Toggle use of efficient freq
+ * @pc: The GuC PC
+ * @val: 0 or 1
+ *
+ * Returns: 0 on success,
+ *          error code on failure
+ */
+int xe_guc_pc_set_ignore_eff_freq(struct xe_guc_pc *pc, u32 val)
+{
+	int ret = 0;
+
+	guard(mutex)(&pc->freq_lock);
+
+	/* Might be in the middle of a gt reset */
+	if (!pc->freq_ready)
+		return -EAGAIN;
+
+	if (!pc->mert_freq_cap_active) {
+		u32 min_freq;
+
+		ret = pc_action_query_task_state(pc);
+		if (ret)
+			return ret;
+
+		min_freq = pc_get_min_freq(pc);
+
+		/*
+		 * GuC elevates min_freq to RPe when ignore_eff_freq is
+		 * set to 0. Skip doing that if current min_freq is already below
+		 * RPe. It will get restored when min_freq is restored back
+		 * to something above RPe.
+		 */
+		ret = pc_set_ignore_eff_freq(pc, val || min_freq < xe_guc_pc_get_rpe_freq(pc));
+	}
+
+	if (!ret)
+		pc->ignore_eff_freq = val;
+
+	return ret;
+}
+
 static const char *power_profile_to_string(struct xe_guc_pc *pc)
 {
 	switch (pc->power_profile) {
@@ -1458,6 +1563,7 @@ int xe_guc_pc_init(struct xe_guc_pc *pc)
 	pc->bo = bo;
 
 	pc->power_profile = SLPC_POWER_PROFILE_BASE;
+	pc->ignore_eff_freq = false;
 
 	return devm_add_action_or_reset(xe->drm.dev, xe_guc_pc_fini_hw, pc);
 }
diff --git a/drivers/gpu/drm/xe/xe_guc_pc.h b/drivers/gpu/drm/xe/xe_guc_pc.h
index 1025a2b15f5f..4638465b8c74 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.h
+++ b/drivers/gpu/drm/xe/xe_guc_pc.h
@@ -31,6 +31,7 @@ int xe_guc_pc_get_max_freq(struct xe_guc_pc *pc, u32 *freq);
 int xe_guc_pc_set_max_freq(struct xe_guc_pc *pc, u32 freq);
 int xe_guc_pc_set_power_profile(struct xe_guc_pc *pc, const char *buf);
 void xe_guc_pc_get_power_profile(struct xe_guc_pc *pc, char *profile);
+int xe_guc_pc_set_ignore_eff_freq(struct xe_guc_pc *pc, u32 val);
 
 enum xe_gt_idle_state xe_guc_pc_c_status(struct xe_guc_pc *pc);
 u64 xe_guc_pc_rc6_residency(struct xe_guc_pc *pc);
diff --git a/drivers/gpu/drm/xe/xe_guc_pc_types.h b/drivers/gpu/drm/xe/xe_guc_pc_types.h
index 9a6ea2904e33..71b13183e951 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_pc_types.h
@@ -37,6 +37,8 @@ struct xe_guc_pc {
 	u32 power_profile;
 	/** @mert_freq_cap_active: Wa_22019338487 min/max cap is currently in force */
 	bool mert_freq_cap_active;
+	/** @ignore_eff_freq: Tell GuC to ignore efficient frequency (RPe) */
+	bool ignore_eff_freq;
 };
 
 #endif	/* _XE_GUC_PC_TYPES_H_ */
-- 
2.53.0

