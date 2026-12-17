Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA9C606A320
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 02:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZPgZMOI8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D61F910E20C;
	Thu, 17 Dec 2026 02:07:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD43010E20C
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 02:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797473247; x=1829009247;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ggX3rGRkm3IqgGwYUjOl7R8vp3VEbOF1tN2ivZqfBQY=;
 b=ZPgZMOI8lElWZjd/0N/H73eMrtniiNdkr92CMDNdDFFky5tKrnxkOVLy
 CmJLyzi/TTRz26OKR9TQ9kB+KIp65HXu0one9w1PusLG24rEmauCYr7+P
 DMZUWTBH6P6wDALA1DJM0MxTiayNEsVBHvOtLpMPQIIqwtehKP6EjqncT
 foge2IfB+Jc10n1/Jp7Dfk9EIzHg22y53mVee7i9dWt6I5jcAH6E/wedw
 duHU23r15cqLeAltea3kkPCXY2HRxOUFCaMp2rHGg/jnN93M6swop/Lga
 q3DozrcqaoLGdRaSp/c7ODx/XEqiXcsQypq+XdTYLCdSZfT+lDXrl+KDF w==;
X-CSE-ConnectionGUID: mJzcO1VrQJSq72jvVcPx9Q==
X-CSE-MsgGUID: f3ZEv+27QKafh2v6Kn3b6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6461965"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6461965"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 18:07:19 -0800
X-CSE-ConnectionGUID: bsnVRTH0RnGlQl8FAoWSeg==
X-CSE-MsgGUID: 1icoEe0dS4OoYYRWE+ykMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17768157"
Received: from vbelgaum-desk1.fm.intel.com ([10.121.64.203])
 by fmviesa007.fm.intel.com with ESMTP; 16 Dec 2026 18:07:18 -0800
From: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Vinay Belgaumkar <vinay.belgaumkar@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH] drm/xe: Restore min_freq/max_freq to defaults on zero write
Date: Wed, 16 Dec 2026 18:06:41 -0800
Message-ID: <20261217020640.215468-2-vinay.belgaumkar@intel.com>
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

This also restores the use of efficient freq to the platform default
value.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_freq.c      |  4 +--
 drivers/gpu/drm/xe/xe_guc_pc.c       | 37 ++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_guc_pc_types.h |  4 +++
 3 files changed, 38 insertions(+), 7 deletions(-)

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
index 9558d7196a51..36e3763a17a8 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.c
+++ b/drivers/gpu/drm/xe/xe_guc_pc.c
@@ -646,6 +646,16 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 	if (!pc->freq_ready)
 		return -EAGAIN;
 
+	if (!freq) {
+		pc->user_requested_min = 0;
+
+		ret = pc_set_min_freq(pc, pc->default_min_freq);
+		if (ret)
+			return ret;
+
+		return pc_action_unset_param(pc, SLPC_PARAM_IGNORE_EFFICIENT_FREQUENCY);
+	}
+
 	ret = pc_set_min_freq(pc, freq);
 	if (ret)
 		return ret;
@@ -658,7 +668,7 @@ static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
 /**
  * xe_guc_pc_set_min_freq - Set the minimal operational frequency
  * @pc: The GuC PC
- * @freq: The selected minimal frequency
+ * @freq: The selected minimal frequency, or 0 to restore the default
  *
  * Returns: 0 on success,
  *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
@@ -715,6 +725,12 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
 	if (!pc->freq_ready)
 		return -EAGAIN;
 
+	if (!freq) {
+		pc->user_requested_max = 0;
+
+		return pc_set_max_freq(pc, pc->default_max_freq);
+	}
+
 	ret = pc_set_max_freq(pc, freq);
 	if (ret)
 		return ret;
@@ -727,7 +743,7 @@ static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
 /**
  * xe_guc_pc_set_max_freq - Set the maximum operational frequency
  * @pc: The GuC PC
- * @freq: The selected maximum frequency value
+ * @freq: The selected maximum frequency value, or 0 to restore the default
  *
  * Returns: 0 on success,
  *         -EAGAIN if GuC PC not ready (likely in middle of a reset),
@@ -912,7 +928,7 @@ static bool pc_needs_min_freq_change(struct xe_guc_pc *pc)
 static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 {
 	int ret;
-	u32 min_freq;
+	u32 min_freq, max_freq;
 
 	lockdep_assert_held(&pc->freq_lock);
 
@@ -925,10 +941,13 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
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
@@ -955,8 +974,16 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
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
+
+	pc->default_min_freq = min_freq;
+	pc->default_max_freq = max_freq;
 
 out:
 	return ret;
diff --git a/drivers/gpu/drm/xe/xe_guc_pc_types.h b/drivers/gpu/drm/xe/xe_guc_pc_types.h
index 711bbcdcb0d3..d3639896589d 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc_types.h
+++ b/drivers/gpu/drm/xe/xe_guc_pc_types.h
@@ -29,6 +29,10 @@ struct xe_guc_pc {
 	u32 stashed_min_freq;
 	/** @stashed_max_freq: Stash the current maximum freq */
 	u32 stashed_max_freq;
+	/** @default_min_freq: Default minimum frequency after platform adjustments */
+	u32 default_min_freq;
+	/** @default_max_freq: Default maximum frequency after platform adjustments */
+	u32 default_max_freq;
 	/** @freq_lock: Let's protect the frequencies */
 	struct mutex freq_lock;
 	/** @freq_ready: Only handle freq changes, if they are really ready */
-- 
2.53.0

