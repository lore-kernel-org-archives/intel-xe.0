Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98194606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 01:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bjFDT6EK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59DA910F1B2;
	Fri, 18 Dec 2026 01:30:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DF4010F1B8
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 01:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797557416; x=1829093416;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=TXTp9ShGxFdqQcnyPQN8KLTLlNxeVnsOTdLxH5aG02s=;
 b=bjFDT6EKVvusi0dt3sEtxY+N7F7oXSW1xCOdsPUoKj+qlJPm5EU79Vp/
 jfdgtU4CGLszJ+8OhjQ1j9Rkxyy4V0ftSHOaL6v8tB/UGqulFFX2bl6p6
 eFEtpt7HlRfXxuNtwJ4WW93CE0jbE9bZf0C106sb6ioG8PUA4civUxItT
 EJ0XsfHggvp20FOL7aW2iQqYemAKvhtqqLZDOZZJ1QDX6+KNIRw8rPGB5
 RnE/YGHvDNJtqkxi2FTg1b+tHRYaqhNIAd2sVQxi1VavtS/aLwaqqvWlw
 dmgY4UOBE9u6Ir3xSSob9R0qO8QM/u9hmmxv2UNRuKRrjK2K2/g/Iwah/ Q==;
X-CSE-ConnectionGUID: y9TqXwNSTKyHYxvddNkn/Q==
X-CSE-MsgGUID: 9yvosN/bSfuzrnhkcrMvtA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6731571"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6731571"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 17:30:16 -0800
X-CSE-ConnectionGUID: xgqkqYwmQC6QxcZwTxM/DQ==
X-CSE-MsgGUID: zhTjMJC0TW+die1OOCEA/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18093919"
Received: from vbelgaum-desk1.fm.intel.com ([10.121.64.203])
 by fmviesa009.fm.intel.com with ESMTP; 17 Dec 2026 17:30:15 -0800
From: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2] drm/xe: Restore min_freq/max_freq to defaults on zero write
Date: Thu, 17 Dec 2026 17:29:57 -0800
Message-ID: <20261218012956.476314-2-vinay.belgaumkar@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_freq.c      |  4 +-
 drivers/gpu/drm/xe/xe_guc_pc.c       | 74 ++++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_guc_pc_types.h |  6 +++
 3 files changed, 77 insertions(+), 7 deletions(-)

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
index 9558d7196a51..0c4925ffcde2 100644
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
@@ -636,6 +659,22 @@ int xe_guc_pc_get_min_freq(struct xe_guc_pc *pc, u32 *freq)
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
+	if (!ret)
+		return pc_action_set_param(pc, SLPC_PARAM_GLOBAL_MIN_GT_UNSLICE_FREQ_MHZ,
+					   pc->default_min_freq);
+
+	return ret;
+}
+
 static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 {
 	int ret;
@@ -646,6 +685,9 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 	if (!pc->freq_ready)
 		return -EAGAIN;
 
+	if (!freq)
+		return pc_restore_default_min_freq_locked(pc);
+
 	ret = pc_set_min_freq(pc, freq);
 	if (ret)
 		return ret;
@@ -658,7 +700,7 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 /**
  * xe_guc_pc_set_min_freq - Set the minimal operational frequency
  * @pc: The GuC PC
- * @freq: The selected minimal frequency
+ * @freq: The selected minimal frequency, or 0 to restore the default
  *
  * Returns: 0 on success,
  *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
@@ -715,6 +757,11 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
 	if (!pc->freq_ready)
 		return -EAGAIN;
 
+	if (!freq) {
+		pc->user_requested_max = 0;
+		return pc_set_max_freq(pc, pc->default_max_freq);
+	}
+
 	ret = pc_set_max_freq(pc, freq);
 	if (ret)
 		return ret;
@@ -727,7 +774,7 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
 /**
  * xe_guc_pc_set_max_freq - Set the maximum operational frequency
  * @pc: The GuC PC
- * @freq: The selected maximum frequency value
+ * @freq: The selected maximum frequency value, or 0 to restore the default
  *
  * Returns: 0 on success,
  *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
@@ -912,7 +959,7 @@ static bool pc_needs_min_freq_change(struct xe_guc_pc *pc)
 static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 {
 	int ret;
-	u32 min_freq;
+	u32 min_freq, max_freq;
 
 	lockdep_assert_held(&pc->freq_lock);
 
@@ -925,10 +972,13 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 	 * overclocking. Let's adjust it to the Hardware RP0, which is the
 	 * regular maximum
 	 */
-	if (pc_get_max_freq(pc) > pc->rp0_freq) {
+	max_freq = pc_get_max_freq(pc);
+	if (max_freq > pc->rp0_freq) {
 		ret = pc_set_max_freq(pc, pc->rp0_freq);
 		if (ret)
 			goto out;
+
+		max_freq = pc->rp0_freq;
 	}
 
 	/*
@@ -955,9 +1005,23 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 	 * we aren't expecting high power output across board
 	 *
 	 */
-	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
+	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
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
+		/* Unlikely scenario, ignore_eff_freq is an override param */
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

