Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3C9606A695
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 09:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mCEEThbl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28B6810F0C4;
	Mon,  7 Dec 2026 09:10:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0087F10F0CD
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 09:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796634595; x=1828170595;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=A17zPq/xWMnP+6tAU7UU7rtT9c+i0iwTLyjiOO/66HY=;
 b=mCEEThbleNCUW2v8UgUN0Z+WZHI3Y+whwX7x9LH+usst482L7L4+UtnI
 LGwHww7FATXmnym9f/WpTXSOWQ7oTlKHPXa5GEONJhEkVb4KsXBjLEktC
 aHfrqsLzSrPa49tHsafap+b64mKy07BHZ386tU6X/xSBU37g8/mopy57r
 1iq/jseFQX2I5rYdtVPrEw4ZXeORxgElznQMUSo5k7G6BCUxM1zZ+VHdC
 RCcuAzhyhH6aO1//dRbSVK5P+8aw1W3SudSEe5SvUPzu5L/nuO17qh8Xh
 53vc7UhGOCrMd1azmRid9cZunBMPgdCg0I7BKkzFYEDm/zv980B0aBmRr Q==;
X-CSE-ConnectionGUID: NM00mYf/Sy6JAq8MTa5ofQ==
X-CSE-MsgGUID: JZADMkrWT0GIeGLAPSqKuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5517368"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5517368"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:09:54 -0800
X-CSE-ConnectionGUID: prsyNaVDQ2Ws3iPdkvcbMg==
X-CSE-MsgGUID: KAaVct3dQ9SOqswy15tyiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14453809"
Received: from sinjan-super-server.iind.intel.com ([10.190.239.39])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 01:09:51 -0800
From: Karthik Poosa <karthik.poosa@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 raag.jadav@intel.com, soham.purkait@intel.com, riana.tauro@intel.com,
 mallesh.koujalagi@intel.com, ravi.kishore.koppuravuri@intel.com,
 sk.anirban@intel.com, Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH] drm/xe/hwmon: Add temporary workaround for incorrect PWM
 values from PMT
Date: Mon,  7 Dec 2026 14:41:39 +0530
Message-Id: <20261207091139.3980515-1-karthik.poosa@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PWM values reported by PMT are currently twice the actual values.
Until the issue is fixed in firmware, divide the reported PWM values by 2
as a temporary workaround.

Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9884
---
 drivers/gpu/drm/xe/xe_hwmon.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 152699801e05..2db40cac20b5 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -2668,6 +2668,7 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 		return -EOPNOTSUPP;
 	}
 
+	pwm /= 2;
 	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
 
 	*val = pwm;
-- 
2.34.1

