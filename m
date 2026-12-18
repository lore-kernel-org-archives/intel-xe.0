Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4E4606A32C
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 05:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndB5s0Wh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC78C10F1F0;
	Fri, 18 Dec 2026 05:27:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A924B10E48A
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 05:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797571632; x=1829107632;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=bq/JZ5fE4wl3k9APhbdBMJ5JiTOveqGxR8fJMHiTr/M=;
 b=ndB5s0WhFBb1I5fx/fRM68y4rZSa3ut8Atrje2rkEzbXpUXjMzYtLH/F
 +tl79kmUnZlTZGIMEGOhWGeJo6FwuUZILOmHqfzmUDVLRK+4vuddWPBM7
 6I0nuA6KBsnzr/6AQ2DnR1MFY5OoeKKKfzJyrcwj/6nL+rMV1Losj69xs
 r4hrlBfEGTMu3egCe3HDUWut3vR7lYj1pp27ZD2Mkeadaac56f2f733Hi
 MYrfyakWRrb5dsK7HxFC7SYlmd/lZD/nlJtgRe/R8FOtuheJY0kCY0A+I
 AJNCDEhzm+edQIDTJfhtasIk26WbsqrOVFqErwptQsqf4zIsjAdUNih/9 w==;
X-CSE-ConnectionGUID: coV8g0aIRdu6T0MCYf6NdA==
X-CSE-MsgGUID: 6aNtX0nURv6muqIBnwqw2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="181660"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="181660"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:27:12 -0800
X-CSE-ConnectionGUID: y9eCE6x1RWCRk/Usgl0asA==
X-CSE-MsgGUID: jiZw1Dn5SHWb9lsGoFwZMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17642897"
Received: from vbelgaum-desk1.fm.intel.com ([10.121.64.203])
 by orviesa005.jf.intel.com with ESMTP; 17 Dec 2026 21:27:11 -0800
From: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3] drm/xe: Restore min_freq/max_freq to defaults on zero write
Date: Thu, 17 Dec 2026 21:27:02 -0800
Message-ID: <20261218052701.556524-2-vinay.belgaumkar@intel.com>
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow a way for user to reset the GT min/max frequencies to post driver
load values. This also restores the efficient freq flag in case it was
modified as a consequence. Add a helper to retrieve SLPC override params.

v2: Also save the ignore_eff_freq value as it is closely tied to the
min_freq.
v3: Revert to fresh min(RPe) by using unset_param (Sashiko)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_freq.c      |  4 +-
 drivers/gpu/drm/xe/xe_guc_pc.c       | 80 +++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_guc_pc_types.h |  6 +++
 3 files changed, 82 insertions(+), 8 deletions(-)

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
index 9558d7196a51..29b5b2b13559 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.c
+++ b/drivers/gpu/drm/xe/xe_guc_pc.c
@@ -318,6 +318,29 @@ static u32 pc_get_min_freq(struct xe_guc_pc *pc)
 	return decode_freq(freq);
 }
 
+static int pc_get_override_param_locked(struct xe_guc_pc *pc, u32 id, u32 *val)
+{
+	u32 bits;
+	int ret;
+
+	if (id >= SLPC_MAX_OVERRIDE_PARAMETERS)
+		return -EINVAL;
+
+	lockdep_assert_held(&pc->freq_lock);
+
+	ret = pc_action_query_task_state(pc);
+	if (ret)
+		return ret;
+
+	bits = slpc_shared_data_read(pc, override_params.bits[id / 32]);
+	if (!(bits & BIT(id % 32)))
+		return -ENOENT;
+
+	*val = slpc_shared_data_read(pc, override_params.values[id]);
+
+	return 0;
+}
+
 static void pc_set_manual_rp_ctrl(struct xe_guc_pc *pc, bool enable)
 {
 	struct xe_gt *gt = pc_to_gt(pc);
@@ -636,6 +659,26 @@ int xe_guc_pc_get_min_freq(struct xe_guc_pc *pc, u32 *freq)
 	return xe_guc_pc_get_min_freq_locked(pc, freq);
 }
 
+static int pc_restore_default_min_freq_locked(struct xe_guc_pc *pc)
+{
+	int ret;
+
+	lockdep_assert_held(&pc->freq_lock);
+
+	pc->user_requested_min = 0;
+	ret = pc_action_set_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY,
+				  pc->default_ignore_eff_freq);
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
@@ -646,6 +689,9 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 	if (!pc->freq_ready)
 		return -EAGAIN;
 
+	if (!freq)
+		return pc_restore_default_min_freq_locked(pc);
+
 	ret = pc_set_min_freq(pc, freq);
 	if (ret)
 		return ret;
@@ -658,7 +704,7 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 /**
  * xe_guc_pc_set_min_freq - Set the minimal operational frequency
  * @pc: The GuC PC
- * @freq: The selected minimal frequency
+ * @freq: The selected minimal frequency, or 0 to restore the default
  *
  * Returns: 0 on success,
  *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
@@ -715,6 +761,14 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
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
@@ -727,7 +781,7 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
 /**
  * xe_guc_pc_set_max_freq - Set the maximum operational frequency
  * @pc: The GuC PC
- * @freq: The selected maximum frequency value
+ * @freq: The selected maximum frequency value, or 0 to restore the default
  *
  * Returns: 0 on success,
  *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
@@ -912,7 +966,7 @@ static bool pc_needs_min_freq_change(struct xe_guc_pc *pc)
 static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 {
 	int ret;
-	u32 min_freq;
+	u32 min_freq = 0, max_freq = 0;
 
 	lockdep_assert_held(&pc->freq_lock);
 
@@ -929,14 +983,15 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 		ret = pc_set_max_freq(pc, pc->rp0_freq);
 		if (ret)
 			goto out;
+
+		max_freq = pc->rp0_freq;
 	}
 
 	/*
 	 * Same thing happens for Server platforms where min is listed as
 	 * RPMax
 	 */
-	min_freq = pc_get_min_freq(pc);
-	if (min_freq > pc->rp0_freq) {
+	if (pc_get_min_freq(pc) > pc->rp0_freq) {
 		ret = pc_set_min_freq(pc, pc->rp0_freq);
 		if (ret)
 			goto out;
@@ -955,9 +1010,22 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 	 * we aren't expecting high power output across board
 	 *
 	 */
-	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
+	if (pc_needs_min_freq_change(pc) && pc_get_min_freq(pc) < BMG_MIN_FREQ) {
 		ret = pc_set_min_freq(pc, BMG_MIN_FREQ);
+		if (ret)
+			goto out;
+
+		min_freq = BMG_MIN_FREQ;
+	}
 
+	pc->default_min_freq = min_freq;
+	pc->default_max_freq = max_freq;
+	ret = pc_get_override_param_locked(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY,
+					   &pc->default_ignore_eff_freq);
+	if (ret == -ENOENT) {
+		pc->default_ignore_eff_freq = 0;
+		ret = 0;
+	}
 out:
 	return ret;
 }
diff --git a/drivers/gpu/drm/xe/xe_guc_pc_types.h b/drivers/gpu/drm/xe/xe_guc_pc_types.h
index 711bbcdcb0d3..8322bb85c668 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_pc_types.h
@@ -29,6 +29,12 @@ struct xe_guc_pc {
 	u32 stashed_min_freq;
 	/** @stashed_max_freq: Stash the current maximum freq */
 	u32 stashed_max_freq;
+	/** @default_min_freq: Default minimum frequency after platform adjustments */
+	u32 default_min_freq;
+	/** @default_max_freq: Default maximum frequency after platform adjustments */
+	u32 default_max_freq;
+	/** @default_ignore_eff_freq: Default ignore efficient frequency setting */
+	u32 default_ignore_eff_freq;
 	/** @freq_lock: Let's protect the frequencies */
 	struct mutex freq_lock;
 	/** @freq_ready: Only handle freq changes, if they are really ready */
-- 
2.53.0

