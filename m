Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E905606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 16:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=chcl6ac4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 049FA10FD39;
	Wed, 23 Dec 2026 16:18:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C05BE10FD43
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 16:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798042681; x=1829578681;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=xNtJ23fOH/PxsFdnhvh0qlfvfTdLctkkZdUVz36flQ4=;
 b=chcl6ac4kmc74BxP2XIjSP7/YLL69CVIq2xI2ddIdIJUlM5BXi3tfee7
 wbQ9bxTZB7rbpQurk1p5ZrLSBE3lEwjvXgy6aaCHyKSds6W/iXWwrc4Nv
 iQkLHxFyjB5mmxCPfsOAa9WpD7AaW466pkiE0E+m3fkpDGa1JMDXQ2T2Q
 kffa8hJVrn9ON16AH6jUvOTos+I03KUyYgNxqDgRfYY7q+MFMboS9leS5
 MjUF4J4bmZ2EMGSR1eg4PXMs5c2jdNynJNvasEmgBienshBsqVe2LMdTB
 6ZOE9v+GSs/aU5KKOnyGql6AkHfCghTJBlSoBbBXo56iSULpMkrfOEJxp A==;
X-CSE-ConnectionGUID: DVmk+pRTScOXVh4lG6hKkw==
X-CSE-MsgGUID: Aa1/d+8sTLC47R+/ddg2Ug==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7181207"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7181207"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 08:18:00 -0800
X-CSE-ConnectionGUID: N3E5ZBMjTvu0uWRfBItG/w==
X-CSE-MsgGUID: evQ/iIuAQzGGAxAv5Evutw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21044391"
Received: from vbelgaum-desk1.fm.intel.com ([10.121.64.203])
 by fmviesa011.fm.intel.com with ESMTP; 23 Dec 2026 08:18:01 -0800
From: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v4] drm/xe: Restore min_freq/max_freq to defaults on zero write
Date: Wed, 23 Dec 2026 08:17:49 -0800
Message-ID: <20261223161748.1011450-2-vinay.belgaumkar@intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Writing 0 to min_freq and max_freq sysfs will reset the GT min/max freqs
to post driver load values. This is useful in scenarios where user wants
to reset the frequencies back to driver defaults.

v2: Also save the ignore_eff_freq value as it is closely tied to the
min_freq.
v3: Revert to fresh min(RPe) by using unset_param (Sashiko)
v4: Save min/max/ignore_eff_freq values in pc_adjust_freq_bounds()

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_freq.c      |  4 +-
 drivers/gpu/drm/xe/xe_guc_pc.c       | 77 +++++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_guc_pc_types.h |  8 +++
 3 files changed, 73 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_freq.c b/drivers/gpu/drm/xe/xe_gt_freq.c
index a40dd074106f..ad32082d69df 100644
--- a/drivers/gpu/drm/xe/xe_gt_freq.c
+++ b/drivers/gpu/drm/xe/xe_gt_freq.c
@@ -45,8 +45,8 @@
  *
  * **Read-write** attributes:
  *
- * - ``min_freq``: Min frequency request.
- * - ``max_freq``: Max frequency request.
+ * - ``min_freq``: Min frequency request. Write 0 to restore the default.
+ * - ``max_freq``: Max frequency request. Write 0 to restore the default.
  *                 If max <= min, then freq_min becomes a fixed frequency
  *                 request.
  */
diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
index 9637528a297a..3c476ab69eea 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.c
+++ b/drivers/gpu/drm/xe/xe_guc_pc.c
@@ -344,8 +344,11 @@ static void pc_set_cur_freq(struct xe_guc_pc *pc, u32 freq)
 	pc_set_manual_rp_ctrl(pc, false);
 }
 
-static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq)
+static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq, u32 *ignore_eff_freq)
 {
+	u32 ignore;
+	int ret;
+
 	/*
 	 * Let's only check for the rpn-rp0 range. If max < min,
 	 * min becomes a fixed request.
@@ -357,12 +360,16 @@ static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq)
 	 * GuC policy is to elevate minimum frequency to the efficient levels
 	 * Our goal is to have the admin choices respected.
 	 */
-	pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY,
-			    freq < xe_guc_pc_get_rpe_freq(pc));
+	ignore = freq < xe_guc_pc_get_rpe_freq(pc);
+	ret = pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY, ignore);
+	if (ret)
+		return ret;
 
-	return pc_action_set_param(pc,
-				   SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ,
-				   freq);
+	ret = pc_action_set_param(pc, SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ, freq);
+	if (!ret && ignore_eff_freq)
+		*ignore_eff_freq = ignore;
+
+	return ret;
 }
 
 static u32 pc_get_max_freq(struct xe_guc_pc *pc)
@@ -636,6 +643,29 @@ int xe_guc_pc_get_min_freq(struct xe_guc_pc *pc, u32 *freq)
 	return xe_guc_pc_get_min_freq_locked(pc, freq);
 }
 
+static int pc_restore_default_min_freq_locked(struct xe_guc_pc *pc)
+{
+	int ret;
+
+	lockdep_assert_held(&pc->freq_lock);
+
+	pc->user_requested_min = 0;
+	if (pc->default_ignore_eff_freq_set)
+		ret = pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY,
+					  pc->default_ignore_eff_freq);
+	else
+		ret = pc_action_unset_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY);
+	if (!ret) {
+		if (pc->default_min_freq)
+			return pc_action_set_param(pc, SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ,
+						   pc->default_min_freq);
+		else
+			return pc_action_unset_param(pc, SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ);
+	}
+
+	return ret;
+}
+
 static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 {
 	int ret;
@@ -646,7 +676,10 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 	if (!pc->freq_ready)
 		return -EAGAIN;
 
-	ret = pc_set_min_freq(pc, freq);
+	if (!freq)
+		return pc_restore_default_min_freq_locked(pc);
+
+	ret = pc_set_min_freq(pc, freq, NULL);
 	if (ret)
 		return ret;
 
@@ -658,7 +691,7 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 /**
  * xe_guc_pc_set_min_freq - Set the minimal operational frequency
  * @pc: The GuC PC
- * @freq: The selected minimal frequency
+ * @freq: The selected minimal frequency, or 0 to restore the default
  *
  * Returns: 0 on success,
  *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
@@ -715,6 +748,14 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
 	if (!pc->freq_ready)
 		return -EAGAIN;
 
+	if (!freq) {
+		pc->user_requested_max = 0;
+		if (pc->default_max_freq)
+			return pc_set_max_freq(pc, pc->default_max_freq);
+		else
+			return pc_action_unset_param(pc, SLPC_PARAM_GLOBAL_MAX_GT_UNSLICE_FREQ_MHZ);
+	}
+
 	ret = pc_set_max_freq(pc, freq);
 	if (ret)
 		return ret;
@@ -727,7 +768,7 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
 /**
  * xe_guc_pc_set_max_freq - Set the maximum operational frequency
  * @pc: The GuC PC
- * @freq: The selected maximum frequency value
+ * @freq: The selected maximum frequency value, or 0 to restore the default
  *
  * Returns: 0 on success,
  *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
@@ -957,10 +998,18 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 		ret = pc_set_max_freq(pc, max_freq);
 		if (ret)
 			goto out;
+
+		pc->default_max_freq = max_freq;
 	}
 
-	if (min_freq != pc_get_min_freq(pc))
-		ret = pc_set_min_freq(pc, min_freq);
+	if (min_freq != pc_get_min_freq(pc)) {
+		ret = pc_set_min_freq(pc, min_freq, &pc->default_ignore_eff_freq);
+		if (ret)
+			goto out;
+
+		pc->default_min_freq = min_freq;
+		pc->default_ignore_eff_freq_set = true;
+	}
 
 out:
 	return ret;
@@ -973,7 +1022,7 @@ static int pc_adjust_requested_freq(struct xe_guc_pc *pc)
 	lockdep_assert_held(&pc->freq_lock);
 
 	if (pc->user_requested_min != 0) {
-		ret = pc_set_min_freq(pc, pc->user_requested_min);
+		ret = pc_set_min_freq(pc, pc->user_requested_min, NULL);
 		if (ret)
 			return ret;
 	}
@@ -1094,7 +1143,7 @@ static int pc_set_mert_freq_cap(struct xe_guc_pc *pc)
 	/*
 	 * Ensure min and max are bound by MERT_FREQ_CAP until driver loads.
 	 */
-	ret = pc_set_min_freq(pc, min(xe_guc_pc_get_rpe_freq(pc), pc_max_freq_cap(pc)));
+	ret = pc_set_min_freq(pc, min(xe_guc_pc_get_rpe_freq(pc), pc_max_freq_cap(pc)), NULL);
 	if (!ret)
 		ret = pc_set_max_freq(pc, min(pc->rp0_freq, pc_max_freq_cap(pc)));
 
@@ -1118,7 +1167,7 @@ int xe_guc_pc_restore_stashed_freq(struct xe_guc_pc *pc)
 	mutex_lock(&pc->freq_lock);
 	ret = pc_set_max_freq(pc, pc->stashed_max_freq);
 	if (!ret)
-		ret = pc_set_min_freq(pc, pc->stashed_min_freq);
+		ret = pc_set_min_freq(pc, pc->stashed_min_freq, NULL);
 	mutex_unlock(&pc->freq_lock);
 
 	return ret;
diff --git a/drivers/gpu/drm/xe/xe_guc_pc_types.h b/drivers/gpu/drm/xe/xe_guc_pc_types.h
index 711bbcdcb0d3..1d7d453ad2b1 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_pc_types.h
@@ -29,6 +29,14 @@ struct xe_guc_pc {
 	u32 stashed_min_freq;
 	/** @stashed_max_freq: Stash the current maximum freq */
 	u32 stashed_max_freq;
+	/** @default_min_freq: Default minimum frequency after platform adjustments */
+	u32 default_min_freq;
+	/** @default_max_freq: Default maximum frequency after platform adjustments */
+	u32 default_max_freq;
+	/** @default_ignore_eff_freq: Default ignore efficient frequency setting */
+	u32 default_ignore_eff_freq;
+	/** @default_ignore_eff_freq_set: Indicates if the default is overridden */
+	bool default_ignore_eff_freq_set;
 	/** @freq_lock: Let's protect the frequencies */
 	struct mutex freq_lock;
 	/** @freq_ready: Only handle freq changes, if they are really ready */
-- 
2.53.0

