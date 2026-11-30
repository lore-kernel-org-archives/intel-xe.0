Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5232606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 23:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=honSTMVK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A59910F54B;
	Mon, 30 Nov 2026 23:24:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 081FF10F54B
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 23:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796081081; x=1827617081;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=INRxKqV1T1sjdnTGoUq6EltCktMKlF30kBns8FsqFqU=;
 b=honSTMVK0H/dZQkvhAF9QGXsssdy0xgAYyAb5QSeimCSfkMJJO3g1WAT
 NiqUCgJIR6TEPwV2DJXGEEmMAz6XU4BpnRt/d55bh1eJVU2iCFvtXQdKs
 QtNL/4ZGNt98C2yv3wNEgGVRTw1aMiSIvXW25q8JILGT9oS1LFJQ+G+Yw
 OmD+Bz81G2oKUxewB/mrXIbpCp2pPgYqIsjMP8+TUdehhLF9QvXH2V/y9
 sp0ZmQvUTilnd++5SxFRyybDmViztb0UqmsbdrcSoaYM1HfSt58LvpLPL
 DibTVQhf8J6aBc7XZHn9C57/E53Y4LI05Dzd2vwOIKLErpv613Hgmymua A==;
X-CSE-ConnectionGUID: KQmwMAM2TvyJopEh5DR3QQ==
X-CSE-MsgGUID: 6o4mfJsRQtCLSiAVOWUYOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4935704"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4935704"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:24:41 -0800
X-CSE-ConnectionGUID: iou7KumtTsy9jgFDvirTzw==
X-CSE-MsgGUID: K5PgjmUOS1Gi6Y7igvVuyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13562116"
Received: from dut4599nvls.fm.intel.com ([10.80.95.137])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:24:40 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org, rodrigo.vivi@intel.com,
 matthew.d.roper@intel.com, gustavo.sousa@intel.com,
 Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 0/8] Set up for debug configfs group
Date: Mon, 30 Nov 2026 23:24:38 +0000
Message-ID: <20261130232438.584409-10-stuart.summers@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Splitting out patches from [1] which have already been
reviewed to get CI results and get these merged. I'll
send out an updated series with the rest of the patches
after.

Note that I removed the "Assisted-by: LLM" attribution
per latest requirements. I also made some minor changes
around the rebase - mostly dropping the fallback functions
since those were removed. There was also a new function
added for the disable vram page offline configfs, so that
function was rebased in to this series as well.

Everything here has an R-B already.

v2: Rebase and add the new force_ocode_load entry to the
    various refactors
v3: Don't check CONFIGFS_FS since this is now always
    selected for xe

[1]: https://patchwork.freedesktop.org/series/165879/#rev10

Stuart Summers (8):
  drm/xe: Guard configfs attribute reads in getters
  drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()
  drm/xe/configfs: Copy wa_bb out under the configfs lock
  drm/xe: Invert vram_page_offline configfs attribute
  drm/xe: Make survivability_mode configfs attribute a bitmap
  drm/xe: Sort xe_config_device fields
  drm/xe: Split out configfs data structures
  drm/xe: Add a new debug focused configfs group

 drivers/gpu/drm/xe/Makefile                |    1 +
 drivers/gpu/drm/xe/xe_configfs.c           | 1364 ++++++++++----------
 drivers/gpu/drm/xe/xe_configfs.h           |   37 +-
 drivers/gpu/drm/xe/xe_configfs_debug.c     |   14 +
 drivers/gpu/drm/xe/xe_configfs_debug.h     |   13 +
 drivers/gpu/drm/xe/xe_configfs_types.h     |   59 +
 drivers/gpu/drm/xe/xe_lrc.c                |   38 +-
 drivers/gpu/drm/xe/xe_ras.c                |   18 +-
 drivers/gpu/drm/xe/xe_ras.h                |    2 +-
 drivers/gpu/drm/xe/xe_ras_types.h          |    4 +-
 drivers/gpu/drm/xe/xe_survivability_mode.c |    7 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c       |    2 +-
 12 files changed, 831 insertions(+), 728 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug.c
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug.h
 create mode 100644 drivers/gpu/drm/xe/xe_configfs_types.h

-- 
2.43.0

