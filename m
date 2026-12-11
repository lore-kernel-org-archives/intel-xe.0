Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3F9606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 17:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KTJ7TgDq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6AF610EE4C;
	Fri, 11 Dec 2026 17:02:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 727C610EE10
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 17:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797008537; x=1828544537;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=E1OU2hAmjGv6pGYc5nWFhStm74KoNOC6fSqwnJGr82M=;
 b=KTJ7TgDqJF+cIAK3yTXxDFtQEy/qSHuO4u/FHxmkyHT5FMUgXYCrs4Tt
 mhJHmV29748ZmXCis9XWHtD49auYnHjN+C/z2c1V8E6XezF0xN65qONeo
 fwBUcvnPOrii1VMrl3GOjJzByEFKYfevBRWN8gqZdzpKiWn78mrQUqCtY
 Dn7zc27BNaCpeRQjIov47Sh8c0lEi49CSp4kpx/lHBbjZ+qppl04kt+4F
 wzheAId1Lqz3RgAZ9jo05fwJWpExQQASK/q557n2fxBFkgD1zP+CmUS+s
 JUblSy+Xp+WhQzEiqL/uHOFzNCvYBJyvJftj7RI2EwK8ZYKDTM/5wYlwc A==;
X-CSE-ConnectionGUID: yVpY2fcZQmCSIK+nx8ggFQ==
X-CSE-MsgGUID: N1LaaGgRTO+OSgBGVEoOfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5910131"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5910131"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:02:16 -0800
X-CSE-ConnectionGUID: 3imoy0XvRV2VVfcgINptmg==
X-CSE-MsgGUID: qgY4UVncSO+dQsND1lLqdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16085852"
Received: from bvivekan-desk.iind.intel.com ([10.190.238.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:02:15 -0800
From: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: vinay.belgaumkar@intel.com,
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Subject: [PATCH 1/2] drm/xe/guc_pc: Refactor pc_adjust_freq_bounds for new
 changes
Date: Fri, 11 Dec 2026 22:43:09 +0530
Message-ID: <20261211171307.2354707-5-balasubramani.vivekanandan@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
References: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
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

pc_adjust_freq_bounds fails when trying to adjust the minimum frequency
to BMG_MIN_FREQ if the rp0 is set below it.
pc_adjust_freq_bounds should be refactored to avoid sending GuC command
multiple times to set the frequency, when implementing the fix.

Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_pc.c | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
index 9558d7196a51a..7765b96264f5f 100644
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

