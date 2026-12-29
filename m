Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D60606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 17:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F2DVBDDk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 982E810E596;
	Tue, 29 Dec 2026 17:44:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C11F10E596
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 17:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798566238; x=1830102238;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=a7e0GObSekEO+pMbAlpyyHSgEwWw4S+CrshReT1TmMs=;
 b=F2DVBDDkG9UYwW8yztK1NCkTBEeHcYM7HlLStHtXY5PmZKJ0PpmkU9a6
 duEMGSNA3lKFbHXntHp9XjNOsigTmg0kNVM2NTkxeJTMidxosAQW3kkVD
 c0FBKsKRxNkzbIcSdikkbK5PmvdvEaHxPnCVNoTw8Vo029Qo6P2Wp1lGk
 gCYSl/OhXhbYvdeKGQwgiCal9GGXJ1S2w10wdw5fIBQOP9GT4a94sK2P1
 0D18sk3xXy/RwVZQVx/tgiKeG3kAzla+W5z51SX34w09mszIojm/ljOmc
 +aA+N3J5OzZseMgVfyLIQXZdxfCxlBca1+N8iaA97fd3no4+L0e5Ev2Fx g==;
X-CSE-ConnectionGUID: DK4Edn18QiaPXQlXjyfUrQ==
X-CSE-MsgGUID: 1F+eoQMOTn28w0xZKbvFVg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7408350"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7408350"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 09:43:58 -0800
X-CSE-ConnectionGUID: 79bIhEgiQDWwGBnnP4aJeA==
X-CSE-MsgGUID: exRsU+WwQ4OyNdRgIBgN+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20271693"
Received: from cyp05.fm.intel.com ([10.36.55.41])
 by orviesa004.jf.intel.com with ESMTP; 29 Dec 2026 09:43:57 -0800
From: Shuicheng Lin <shuicheng.lin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Shuicheng Lin <shuicheng.lin@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>,
 kernel test robot <lkp@intel.com>
Subject: [PATCH] drm/xe/configfs: Fix clang out-of-range compare warning
Date: Tue, 29 Dec 2026 09:41:32 -0800
Message-ID: <20261229174139.3847760-2-shuicheng.lin@intel.com>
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clang warns that comparing the u32 bad_page_decay_secs value against
MAX_JIFFY_OFFSET / HZ is always false on 64-bit:

  xe_configfs.c:1223:10: warning: result of comparison of constant
  4611686018427387 with expression of type 'u32' is always false
  [-Wtautological-constant-out-of-range-compare]

The check is still needed on 32-bit to keep decay_secs * HZ within
MAX_JIFFY_OFFSET, so cast the value to unsigned long instead of
dropping the check.

Fixes: 13c06626da71 ("drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203103339.QKWQS3oC-lkp@intel.com
Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
---
 drivers/gpu/drm/xe/xe_configfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 3a05e1cd9dda..3d7180e419d4 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -1220,7 +1220,7 @@ static ssize_t bad_page_decay_secs_store(struct config_item *item,
 	if (ret)
 		return ret;
 
-	if (val > MAX_JIFFY_OFFSET / HZ)
+	if ((unsigned long)val > MAX_JIFFY_OFFSET / HZ)
 		return -EINVAL;
 
 	guard(mutex)(&dev->lock);

base-commit: 956b03b2ecdd6305e204079df5d78236c049da40
-- 
2.43.0

