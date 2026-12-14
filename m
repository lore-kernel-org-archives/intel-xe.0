Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFCB606A336
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:23:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kMP/sV3c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7C4D10F313;
	Mon, 14 Dec 2026 08:23:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8354E10F0E0
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797236455; x=1828772455;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=NuINzyTdI0zhZ7YxGfzauG/jFcrV7Vb1GRF+tyEcqxY=;
 b=kMP/sV3cTYOzDCsiAMQDK27qW/CHpj31eujRpP0rl0IW7EdV8xwpvpNv
 FchePRAe1eUWyoXsPydICwC8DQErPt4lY6jdnV+dpKUeErJPIuc+ZwGS8
 AHGE0gbSqY65oFvlXc1t8Q4xzvjQ3HNDj8BWZ3UTyHta7rNxAaG/zE0KI
 2MOULkUPEMe8tabZUMedApATmUcMra7O0lnV/58+mcZZA6JItbNxAd8Go
 Q7VGNZ4b1Rc/p2n+EDICQOwU9yAHGWOXfIaKNjQVPRKcDdZKn2tC6uWFL
 xyKGyHkxgG5T3TN2wtn4SeML1gqHcjJ2ktzmVrdaURJGKKjgX8FP85Eth w==;
X-CSE-ConnectionGUID: 3YOKVY/dSI2aXGJ+wiGGqw==
X-CSE-MsgGUID: SrMwJ3/NS9+qCHusMgxngQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6363805"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6363805"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:20:53 -0800
X-CSE-ConnectionGUID: 3rm1su0LRwuriMNjcOeNIQ==
X-CSE-MsgGUID: BwwbTeLBRKqhPcfO7vEOMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16758429"
Received: from bvivekan-desk.iind.intel.com ([10.190.238.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:20:52 -0800
From: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: vinay.belgaumkar@intel.com,
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Subject: [PATCH v2 2/3] drm/xe/guc_pc: Refactor pc_adjust_freq_bounds
Date: Mon, 14 Dec 2026 14:01:49 +0530
Message-ID: <20261214083146.2454582-7-balasubramani.vivekanandan@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214083146.2454582-5-balasubramani.vivekanandan@intel.com>
References: <20261214083146.2454582-5-balasubramani.vivekanandan@intel.com>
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

Refactor pc_adjust_freq_bounds to avoid sending GuC command multiple
times to set the frequency.
This is a preparation patch for an upcoming fix related to setting the
minimum frequency to BMG_MIN_FREQ if rp0 is set to a value below it.

Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---

v2:
Improve commit description (Vinay)
Fix the signedness error in min() (sashiko)

---
 drivers/gpu/drm/xe/xe_guc_pc.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
index f6c77fa8395a2..77defd820dde1 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.c
+++ b/drivers/gpu/drm/xe/xe_guc_pc.c
@@ -912,7 +912,7 @@ static bool pc_needs_min_freq_change(struct xe_guc_pc *pc)
 static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 {
 	int ret;
-	u32 min_freq;
+	u32 min_freq, max_freq;
 
 	lockdep_assert_held(&pc->freq_lock);
 
@@ -925,24 +925,13 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 	 * overclocking. Let's adjust it to the Hardware RP0, which is the
 	 * regular maximum
 	 */
-	if (pc_get_max_freq(pc) > pc->rp0_freq) {
-		ret = pc_set_max_freq(pc, pc->rp0_freq);
-		if (ret)
-			goto out;
-	}
+	max_freq = min(pc_get_max_freq(pc), pc->rp0_freq);
 
 	/*
 	 * Same thing happens for Server platforms where min is listed as
 	 * RPMax
 	 */
-	min_freq = pc_get_min_freq(pc);
-	if (min_freq > pc->rp0_freq) {
-		ret = pc_set_min_freq(pc, pc->rp0_freq);
-		if (ret)
-			goto out;
-
-		min_freq = pc->rp0_freq;
-	}
+	min_freq = min(pc_get_min_freq(pc), pc->rp0_freq);
 
 	/*
 	 * Setting GT RP min frequency to 1.2GHz by default for
@@ -956,7 +945,16 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 	 *
 	 */
 	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
-		ret = pc_set_min_freq(pc, BMG_MIN_FREQ);
+		min_freq = BMG_MIN_FREQ;
+
+	if (max_freq != pc_get_max_freq(pc)) {
+		ret = pc_set_max_freq(pc, max_freq);
+		if (ret)
+			goto out;
+	}
+
+	if (min_freq != pc_get_min_freq(pc))
+		ret = pc_set_min_freq(pc, min_freq);
 
 out:
 	return ret;
-- 
2.53.0

