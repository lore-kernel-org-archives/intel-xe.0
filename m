Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D1C606A32D
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 16:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BLL21z+e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B28BB10E6BB;
	Thu,  3 Dec 2026 16:35:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E749710E6BB
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 16:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796315705; x=1827851705;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=kzUuosF5Ih4Bo0xGaAsRGB+ReEGweUEoB0F71rg+Ar8=;
 b=BLL21z+e/gV//g+cvu+D79U0ulm/7qSQYxuIY42ln8sRnAzwRtZZ/cXI
 pwzQfwhnYrdvLI/cxYFxYe2bQczPhV0vU3O3pkLH3IjdYBih/jd7L6/yE
 fwzO1OnJox2CaH7AQsk4TjJ6qI8y4ZDM+L/PbdjTrr9TeHrPaAucigFzN
 P0x1JPfjLsei4iGRJDZEUNiXbFmw0+tc5ynoi3r8Y84V/QQv0ka7Xcq6q
 /ASjrDJpVqBymFfRij6vY1e3RqyMgWJIm/k9+ViV1t2FBc0THURLio1O8
 gNioQTE6dbcwaFQoQY6XXAWJOLH1bSzbCGYLPQxNcbNm6kmJc6agCn7XU Q==;
X-CSE-ConnectionGUID: CXXRB66bSraaJwYCQvIrRg==
X-CSE-MsgGUID: tpx/TQMJQkW+8KcoBAZAUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5278392"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5278392"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 08:35:04 -0800
X-CSE-ConnectionGUID: +j4SY23hSTGgniagb5vUXg==
X-CSE-MsgGUID: 2wFVjd/sR+uuGRONCMD5rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="15601500"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 08:35:01 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH] drm/xe/xe_late_bind_fw: Correct fan count parsing
Date: Thu,  3 Dec 2026 22:06:46 +0530
Message-Id: <20261203163646.2672136-1-karthik.poosa@intel.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FSC_READ_NUM_FANS returns a bitmask of enabled fans rather than the fan
count. Count the set bits in the mask to determine the number of fans.

Fixes: 45832bf9c10f ("drm/xe/xe_late_bind_fw: Initialize late binding firmware")
Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
---
 drivers/gpu/drm/xe/xe_late_bind_fw.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
index ad39383a7e41..13516b3a1be3 100644
--- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
+++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
@@ -226,9 +226,17 @@ static int xe_late_bind_fw_num_fans(struct xe_late_bind *late_bind, u32 *num_fan
 {
 	struct xe_device *xe = late_bind_to_xe(late_bind);
 	struct xe_tile *root_tile = xe_device_get_root_tile(xe);
+	int ret = 0;
 
-	return xe_pcode_read(root_tile,
-			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
+	ret = xe_pcode_read(root_tile,
+			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
+	if (ret) {
+		*num_fans = 0;
+		return ret;
+	}
+	*num_fans = hweight32(*num_fans);
+
+	return 0;
 }
 
 static void wait_for_worker_completion(struct xe_late_bind *late_bind)
-- 
2.34.1

