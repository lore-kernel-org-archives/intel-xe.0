Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5D7606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 09:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RGUztEYT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B97810E289;
	Mon, 28 Dec 2026 09:19:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BA1110E289
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 09:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798449556; x=1829985556;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=zPYrXB4eRMpZHM34O1lkQ2qzOHJ60p+x3lkgLdHgpzo=;
 b=RGUztEYTXNLAmQ1PPAf/diKb0X9TBcc45CTEOvKD1ihRCvQPIltSztPW
 thU9pf3P/RB7tKf6WIkjP7tYa7vud3yr4iMdj8aSzxtfyW3i40BJ5HC6I
 9ySil86uuQk5GExSn09uvklVAODR96Pp0lU8Fe/LGEVH11zZ9eFY/eN4K
 3jh9JJ8uH46EZ8xa6re/lhRChxAA/KXlw/LmS+kvXmAd4tlAuS3rEjFDx
 qMWA0ALueFa64xAKkB/wOclkDL8kLpN6DP+f7PuvEITsp6NdS+e3Lrkn/
 F75rzat+4pvu/7KR4XQ5kKO3RzepHpXPv5xKAk34gGiWKMR1zz1wHFBWq g==;
X-CSE-ConnectionGUID: lI2vYkoWRCKaipUfV6mH+Q==
X-CSE-MsgGUID: LOXHr7MPTGu7kHWlzMnpTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7412027"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7412027"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 01:12:35 -0800
X-CSE-ConnectionGUID: agqc5wf6Rh6XH4ca4aDahA==
X-CSE-MsgGUID: 1Mj9lbMvTIiUIsyt/eiQ9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20259724"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by fmviesa005.fm.intel.com with ESMTP; 28 Dec 2026 01:12:32 -0800
From: Raag Jadav <raag.jadav@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, ravi.kishore.koppuravuri@intel.com,
 Raag Jadav <raag.jadav@intel.com>, stable@vger.kernel.org
Subject: [PATCH v1] drm/xe/debugfs: Prevent forcewake UAF on driver unbind
Date: Mon, 28 Dec 2026 14:42:12 +0530
Message-ID: <20261228091212.15091-1-raag.jadav@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace application holding an open file descriptor of forcewake debugfs
entry beyond device lifetime causes a kernel panic when trying to access
forcewake MMIO registers on file closure.

Maintain a device reference across open()/release() calls and fix this.

 BUG: kernel NULL pointer dereference, address: 0000000000000068
 #PF: supervisor read access in kernel mode
 #PF: error_code(0x0000) - not-present page
 Call Trace:
  <TASK>
  ? mmio_available+0x42/0xa0 [xe]
  xe_mmio_write32+0x3f/0x2c0 [xe]
  ? __lock_acquire+0x763/0x2920
  xe_force_wake_put+0x111/0x700 [xe]
  forcewake_release+0x4f/0x90 [xe]

Cc: stable@vger.kernel.org
Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Raag Jadav <raag.jadav@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 036f7ad20183..0fc602a54da9 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -12,6 +12,7 @@
 #include <linux/string_helpers.h>
 
 #include <drm/drm_debugfs.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_file.h>
 #include <drm/drm_print.h>
 
@@ -367,6 +368,10 @@ static int forcewake_open(struct inode *inode, struct file *file)
 	struct xe_gt *gt;
 	u8 id, last_gt;
 	unsigned int fw_ref;
+	int idx;
+
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
 
 	xe_pm_runtime_get(xe);
 	for_each_gt(gt, xe, id) {
@@ -377,6 +382,9 @@ static int forcewake_open(struct inode *inode, struct file *file)
 			goto err_fw_get;
 	}
 
+	drm_dev_get(&xe->drm);
+	drm_dev_exit(idx);
+
 	return 0;
 
 err_fw_get:
@@ -390,6 +398,7 @@ static int forcewake_open(struct inode *inode, struct file *file)
 	}
 
 	xe_pm_runtime_put(xe);
+	drm_dev_exit(idx);
 	return -ETIMEDOUT;
 }
 
@@ -398,10 +407,16 @@ static int forcewake_release(struct inode *inode, struct file *file)
 	struct xe_device *xe = inode->i_private;
 	struct xe_gt *gt;
 	u8 id;
+	int idx;
+
+	if (drm_dev_enter(&xe->drm, &idx)) {
+		for_each_gt(gt, xe, id)
+			xe_force_wake_put(gt_to_fw(gt), XE_FORCEWAKE_ALL);
+		drm_dev_exit(idx);
+	}
 
-	for_each_gt(gt, xe, id)
-		xe_force_wake_put(gt_to_fw(gt), XE_FORCEWAKE_ALL);
 	xe_pm_runtime_put(xe);
+	drm_dev_put(&xe->drm);
 
 	return 0;
 }
-- 
2.43.0

