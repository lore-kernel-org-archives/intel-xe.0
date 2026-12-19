Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EAF606A32F
	for <intel-xe@archiver.kernel.org>; Sat, 19 Dec 2026 07:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AzzlCzpc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF5D410E13D;
	Sat, 19 Dec 2026 07:31:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36BDD10E13D
 for <intel-xe@lists.freedesktop.org>; Sat, 19 Dec 2026 07:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797665470; x=1829201470;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ySnrQ1m/SbRAuL6MUIT5lv3jD+GATiB+3afybDxVEVM=;
 b=AzzlCzpcpUdOZUoED3AWslj1LBXtDRIZnYer9VO1Coki1H0M5oPtKe4Y
 v8oyIepWj5nIMOP3wVKVG93w53nYZpYYnZ7fhqbJ6vThxPwkqvrKcAKoW
 YVBqwLb+zgDfe5M4MnKHgiffL65s18JZx3EkCE5fTBXnr9lJIBLFx7vvP
 ZHCTvDo8IOOKrms/H0K0n0MNocf1WnRPTf0fHfQqEqxp1NjsEkYtF/5av
 xxTizcq5lPRusTqzC7NbdpIphvOUyGhNrtdvPEDMEPP5zAj4O7GsVb6BM
 MFweppOFnFo3MBtqvxxWHileMJRDVqSxWi76sNcJeMB0cx8pw4YBS9Afc g==;
X-CSE-ConnectionGUID: Hrh2tFgITfOHxtthzbmJMw==
X-CSE-MsgGUID: 5o74bvIOQ7udYlQLKNKaTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6832378"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6832378"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 23:31:09 -0800
X-CSE-ConnectionGUID: +zsu+4rSTA+EiKJVFvASAQ==
X-CSE-MsgGUID: GTvSyBRzQUqPNB5y7h2lsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18348976"
Received: from rtauro-desk.iind.intel.com ([10.190.238.50])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 23:31:07 -0800
From: Riana Tauro <riana.tauro@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: riana.tauro@intel.com, anshuman.gupta@intel.com,
 aravind.iddamsetty@linux.intel.com, raag.jadav@intel.com,
 badal.nilawar@intel.com, mallesh.koujalagi@intel.com,
 ravi.kishore.koppuravuri@intel.com
Subject: [PATCH 0/2] Ignore errors in reserved stolen memory
Date: Sat, 19 Dec 2026 13:00:52 +0530
Message-ID: <20261219073053.3005934-4-riana.tauro@intel.com>
X-Mailer: git-send-email 2.47.1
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An uncorrectable error in active stolen memory causes the driver to
request a reset. Firmware then handles the faulty page, adding it to
the permanent offline list and removing it from the queue.

After the reset, the faulty page lies within reserved stolen memory and
is no longer in use. When reading the permanent list or handling a later
report for the same page, the VRAM fault handler returns -EEXIST. Ignore
the error in this case, since the page is already in firmware's permanent
offline list and is not in use.

Patch 1 is taken from 
https://lore.kernel.org/intel-xe/20261210095135.313773-2-tejas.upadhyay@intel.com/
and is only added for compilation and CI. 
Will be dropped once merged
 
Riana Tauro (1):
  drm/xe/ras: Ignore errors in reserved stolen memory

Tejas Upadhyay (1):
  drm/xe/ras: Record stolen reserved bad pages without triggering SBR

 drivers/gpu/drm/xe/regs/xe_regs.h    |   1 +
 drivers/gpu/drm/xe/xe_ras.c          |  13 ++-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 122 +++++++++++++++++++++++++--
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |   1 +
 4 files changed, 126 insertions(+), 11 deletions(-)

-- 
2.47.1

