Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A68606A336
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LEbjgOjo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CCC810ED7D;
	Mon, 21 Dec 2026 08:19:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6119510ED79
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797841191; x=1829377191;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=cAs61raECu4w5zwN6+hVqTIlW2rk3jGvi7+eC4uAjjo=;
 b=LEbjgOjocrVVQlCmtsl+O95vUzT4iKcVKUPdcWSRD1R0uLT3SgZF6Nvq
 XXvsLoXPyYMHOivlzv1LrgkbYjo0gePQrwAgrFNVDQsKMEBBK+ScYF/FJ
 4MT4xulG0pWr3VTgBGFV0r7JfbzASPanTZNUugJ/3uxdhJAsuLJUT8aG4
 EW3bT4klpbdQkh96ZYpOi6OG6rnVmg1lFtmBGdpOY2rK0uhbND6028e3C
 t1XIc2hPfbMESqADOz/EjWSZDSNPecAkobUF5XEcwkLd07yTSwmSbnn1J
 0ybMKWv/aF0XI8PIbqoqTtxbApjFPo5ft0zbQ7HcJB3lL57Hlg65D3Lp6 w==;
X-CSE-ConnectionGUID: LZPkqKdcRKaX5mrmA2IP/w==
X-CSE-MsgGUID: atVpRsMDQT2QXCtMpX9acQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6837014"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6837014"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:45 -0800
X-CSE-ConnectionGUID: gQfIxJA1SMKbbeTu0CgXKw==
X-CSE-MsgGUID: v7RZNbxDQs+eXg/8vcP3Yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="10212362"
Received: from hchegond-desk.jf.intel.com ([10.24.80.219])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:19:46 -0800
From: Harish Chegondi <harish.chegondi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: matthew.d.roper@intel.com, umesh.nerlige.ramappa@intel.com,
 sujaritha.sundaresan@intel.com, Harish Chegondi <harish.chegondi@intel.com>
Subject: [PATCH v2 0/4] Support disabling of EU stall sampling at anytime
Date: Mon, 21 Dec 2026 00:19:34 -0800
Message-ID: <cover.1797839857.git.harish.chegondi@intel.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ideally, EU stall sampling should be disabled after the completion of
the workload being sampled. However, the userspace can disable it
anytime. If EU stall sampling is disabled in the middle of the
workload execution, it can cause issues with some HW transactions
in progress such as a TDL cache flush and EU stall data writes to
the memory buffer. In order for in progress transactions to continue
even after EU stall sampling has been disabled, TDL clock gating has
been disabled in a separate patch series:
https://patchwork.freedesktop.org/series/182071/

This patch series addresses the issues that can happen when
EU stall transactions complete after EU stall has been disabled.
After EU stall has been disabled, the driver should let any
new EU stall data to be written to the memory buffer.

v2: 1. Addressed review comments and Sashiko feedback from v1
    2. Dropped these two patches from this series. Will send them out
	later as a separate series:
	drm/xe/eu_stall: After disable, poll write ptrs until they stop
			changing
	drm/xe/eu_stall: Enable EU stall data read even if EU stall is
			disabled.
    3. Split this patch into two different patches for each workaround
	drm/xe/eu_stall: Apply and revert EU stall workarounds in open and
			close

Harish Chegondi (4):
  drm/xe/mcr: Add a function for multicast Read-Modify-Write
  drm/xe/eu_stall: Don't clear the buffer address when disabling EU
    stall
  drm/xe/eustall: Apply and revert WA 22016596838 in open and close
  drm/xe/eu_stall: Apply and revert WA 14027054324 in open and close

 drivers/gpu/drm/xe/xe_eu_stall.c | 93 +++++++++++++++++++++-----------
 drivers/gpu/drm/xe/xe_gt_mcr.c   | 42 +++++++++++++++
 drivers/gpu/drm/xe/xe_gt_mcr.h   |  3 ++
 3 files changed, 108 insertions(+), 30 deletions(-)

-- 
2.43.0

