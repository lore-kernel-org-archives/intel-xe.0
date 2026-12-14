Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6036606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgZMnz/I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4EB510F0E0;
	Mon, 14 Dec 2026 08:21:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8CAF310F2D4
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797236457; x=1828772457;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2026CADIh9npRLYUzmDeA77LSCvnfxtCL0mUkPK+ceE=;
 b=WgZMnz/IKpmLzqYxVOHhq1X5GXBkiVF4FsEEvWBpEk607vdgWr5pX1Ds
 4eux+UbXa2RLpw8Jo+9L8BmFzArJPEuQiuLJfIORP1dS3Go1oFeXP3/oD
 +/7TEvO9zEA+u24wr8Ify+yTNteNivqpBj62xuZk753ioUvcN6+N7Y+PQ
 SiB00BIcDURkH1vnhljx+IY3nqMGdVvk9GokMmNlzQJFkOSSfrvvxrqDS
 3u2UeKWLAgSr7JIIn5tgDoCyQnEGAZiYOFH5Tywma6+xL9vveEJTNehRN
 4iWZNESmauA1l+IlLN3CvAaX/+3zbqxJRXsWIm7WMkEHERCqZD61pw0vN w==;
X-CSE-ConnectionGUID: T+YX993+TXO2J+1iU7mP9g==
X-CSE-MsgGUID: jI2x2s7WRJe/WjvukYRx7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6363806"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6363806"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:20:55 -0800
X-CSE-ConnectionGUID: mBenL0aBRTuJpTZ0iTRK2A==
X-CSE-MsgGUID: WYcO4cCBQCK6r+gAOFPxDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16758433"
Received: from bvivekan-desk.iind.intel.com ([10.190.238.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:20:53 -0800
From: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: vinay.belgaumkar@intel.com,
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Subject: [PATCH v2 3/3] drm/xe/guc_pc: Clamp the minimum frequency to RP0
Date: Mon, 14 Dec 2026 14:01:50 +0530
Message-ID: <20261214083146.2454582-8-balasubramani.vivekanandan@intel.com>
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

CRI and BMG platforms set the minimum frequency to BMG_MIN_FREQ. The
fused RP0 can be lower than BMG_MIN_FREQ. In that case, pc_set_min_freq
fails to set the frequency to BMG_MIN_FREQ leading to driver load
failure.
Clamp the minimum frequency to RP0.

Fixes: 0305271b007d3 ("drm/xe/cri: Drop force_probe requirement")
Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
---

v2:
Remove the check for max_freq (Vinay)
Add a debug print if min frequency gets clamped by RP0.

---
 drivers/gpu/drm/xe/xe_guc_pc.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
index 77defd820dde1..9637528a297ad 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.c
+++ b/drivers/gpu/drm/xe/xe_guc_pc.c
@@ -944,8 +944,14 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 	 * we aren't expecting high power output across board
 	 *
 	 */
-	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
-		min_freq = BMG_MIN_FREQ;
+	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
+		min_freq = min(BMG_MIN_FREQ, pc->rp0_freq);
+
+		if (pc->rp0_freq < BMG_MIN_FREQ)
+			xe_gt_info(pc_to_gt(pc),
+				   "Minimum frequency is clamped by RP0 to %u MHz\n",
+				   pc->rp0_freq);
+	}
 
 	if (max_freq != pc_get_max_freq(pc)) {
 		ret = pc_set_max_freq(pc, max_freq);
-- 
2.53.0

