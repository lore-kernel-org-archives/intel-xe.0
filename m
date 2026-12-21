Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75957606A330
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 20:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jsk6Wp8O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B2C710EA04;
	Mon, 21 Dec 2026 20:01:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8166B10EA04
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 20:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797883256; x=1829419256;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:to:cc;
 bh=Hp/217TFTSpb2OVH48slo3ge+9f1+ubib1mUwen3fTA=;
 b=Jsk6Wp8OsU9L6i51WY7z5tTOPNPKT3jS0YpeK5RsRkyJ90z+38CFdYEP
 5TLw4CYXRnk9oMgoMAUFglKlHmDPPRy+XAwCRrzIFcfEKcI8d9QDjRrGk
 oaBOSxTeTjVUQ0BhAQIi8W2njh6eraH0C5zJcyr/wDjSAOvzemgZlYWhE
 zn9EadS2FqXwxtutt5Dp+x1ChAgoGcuTWkwyF5qC4e3krnnZSCARuFgzX
 wbnSgvVvvrtS2+2hXgtVho30vO03O8O9Oaz8NtJMKaGxnmqiNMQbFBPn6
 4cpUyvpwDN38gyjBwf29gG+gP86f6VqLVG2bNtcz+PGoLgXzSAI5kiWVk Q==;
X-CSE-ConnectionGUID: JnQPLevtTYCo7fg53AQJmQ==
X-CSE-MsgGUID: WOXBj5GsTSGOkU6luKK2PQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6986861"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6986861"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:00:56 -0800
X-CSE-ConnectionGUID: bAcVM2p5RIasX2IQbrOsqw==
X-CSE-MsgGUID: OFZfmx9gQ7iBry3qH1kywg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18932734"
Received: from gabaabhi-mobl2.amr.corp.intel.com (HELO [192.168.1.16])
 ([10.124.223.67])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 12:00:54 -0800
From: Gustavo Sousa <gustavo.sousa@intel.com>
Date: Mon, 21 Dec 2026 17:00:03 -0300
Subject: [PATCH v2] drm/xe/xe3p: Interpret resource copy fuse as mask of
 sub-copies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-xe3p-res-copy-fuse-subcopy-v2-1-37959a03188f@intel.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NTQ6CMBCG4auQWTum00YirrwHYcHPVCZRSjpAI
 IS7WzmBy+dbvN8OylFY4ZHtEHkRlTAk2EsGbV8PL0bpksEamxOZAld2I0ZWbMO4oZ+VUefmxL3
 g3N2IXe1qSIExspf1jJdVci86hbidXwv91r+yCyFhYwwZ03FD3j9lmPh9bcMHquM4vvudrwrEA
 AAA
X-Change-ID: 20261109-xe3p-res-copy-fuse-subcopy-89e6351e3a3a
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>, 
 Gustavo Sousa <gustavo.sousa@intel.com>
X-Mailer: b4 0.15-dev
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There was a Bspec update to the RESOURCE_COPY_ENABLE register noting
that the fuse value is a bitmask of sub-copies.  Reflect that update
in our driver by updating read_rescopy_fuses() treat any non-zero
value as an indication that the resource copy is present.

Bspec: 74623
Fixes: dd7707871f1e ("drm/xe/xe3p: Read resource copy presence from fuse register")
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
Signed-off-by: Gustavo Sousa <gustavo.sousa@intel.com>
---
Changes in v2:
- Rebase onto latest drm-tip.
- Link to v1: https://patch.msgid.link/20261109-xe3p-res-copy-fuse-subcopy-v1-1-b00100deb1ff@intel.com
---
 drivers/gpu/drm/xe/xe_hw_engine.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index 959661ecb1a2..83bf5b649825 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -891,12 +891,12 @@ static u32 read_rescopy_fuses(struct xe_gt *gt)
 				 xe_mmio_read32(&gt->mmio, RESOURCE_COPY_ENABLE));
 
 	/*
-	 * Although the register field is 16-bits wide, we don't expect to ever
-	 * see more than one resource copy engine (BCS0 in bit 0) enabled.
+	 * There is only one resource copy and each bit in the mask
+	 * represents a sub-copy.  We detect the presence of the
+	 * resource copy engine by checking that at least one sub-copy
+	 * is present.
 	 */
-	xe_gt_WARN(gt, fuse & GENMASK(15, 1), "Unexpected resource copy fuse (%#x)\n", fuse);
-
-	return fuse & BIT(0);
+	return fuse ? 0x1 : 0x0;
 }
 
 static void read_copy_fuses(struct xe_gt *gt)

---
base-commit: 5225e9c039454a90a54581bbf9964542b4e8423a
change-id: 20261109-xe3p-res-copy-fuse-subcopy-89e6351e3a3a

Best regards,
--  
Gustavo Sousa <gustavo.sousa@intel.com>

