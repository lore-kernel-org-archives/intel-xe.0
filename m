Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946FF606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 06:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IneJz3Dq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5813D10FC36;
	Wed,  2 Dec 2026 06:46:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E73E110FC36
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 06:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796193969; x=1827729969;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=UFMuuz0aJ+C1jv8HXS6FqerQbukV6ThRIDn8btOAAro=;
 b=IneJz3Dq3gi2NJWbF6DMPh9bDVJj8o6WZtBNFiJ4vogADjczZI+vu1JO
 OQb8pllTAyTKOmbgqOTmVf2HeHmVOagodfn4S/sFE4IuAzCb6hWEUaap9
 92gt5onrFzJzWqE/BIAk38k0YypPsiW+yjBKrS/kqC/fJAYrTm1VxT1mS
 z5U+mnff3XOFD2iY5vZItbe49NTdXsOG00yft0CgSD650uTru+JOZ2guz
 66Uqb0buTTgXZq1k01qdF7lOHnGISXQFCmF9yOm/op0k+98DwTdhaloPb
 icTmG/odiuW5LHqlXrai2OrmJ29y/s3sSTn4ho67GuPPHeRK9KOXpEo2d g==;
X-CSE-ConnectionGUID: 6fmPdmizQ26lp6sTJn6qXQ==
X-CSE-MsgGUID: ux9RflspQJKrBw8pdtipFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5106187"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5106187"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:46:08 -0800
X-CSE-ConnectionGUID: 7GCGtXMoQ6yxO7M1hz1zpQ==
X-CSE-MsgGUID: pcbelD7YTWG/Noi8qIMSwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4897385"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:46:05 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 arvind.yadav@intel.com, Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH V5 0/3] drm/xe/vram: decay-based reinstatement of
 soft-offlined VRAM pages
Date: Wed,  2 Dec 2026 12:15:51 +0530
Message-ID: <20261202064557.181451-5-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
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

The existing bad-page flow soft-offlines a VRAM page on the first HW
report and promotes it to a permanent (hard) retirement on the second
report at the same address. Once soft-offlined, a page stays reserved
forever, which over-punishes a single transient DBE caused by a
one-off environmental disturbance -- the page remains unusable until
the next reboot/probe even if it never faults again.

This series adds a per-VRAM-manager decay timer so a SOFT-offlined
page is automatically reinstated after a configurable window (default
24h) of no further reports at that address, configurable via configfs
(bad_page_decay_secs, 0 disables). HARD-offlined pages -- i.e. pages
that have faulted a second time, or that are reloaded from firmware's
non-volatile permanent list at probe -- are never eligible for decay
and remain permanently retired, as before.

Patch 1 introduces the core feature. Patches 2 and 3 are fixes for two
issues found during internal review before this series was ever
posted:

  - Patch 2 : Pages reloaded from firmware's permanent
    list at boot were being created as SOFT instead of HARD, making
    already-confirmed-bad memory silently eligible for reinstatement
    once the decay window elapsed.

  - Patch 3 : The decay GC worker rescheduled itself
    unconditionally, so once started it never went idle even after
    every tracked page had decayed away or been promoted to HARD.

IGT coverage:
https://patchwork.freedesktop.org/patch/765064/


Tejas Upadhyay (3):
  drm/xe/vram: add decay-based reinstatement of soft-offlined VRAM pages
  drm/xe/vram: don't let firmware-confirmed permanent bad pages decay
    back in
  drm/xe/vram: stop decay worker from rescheduling itself forever

 drivers/gpu/drm/xe/xe_configfs.c           |  69 +++++++++++++-
 drivers/gpu/drm/xe/xe_configfs.h           |   1 +
 drivers/gpu/drm/xe/xe_configfs_types.h     |   1 +
 drivers/gpu/drm/xe/xe_debugfs.c            |   2 +-
 drivers/gpu/drm/xe/xe_ras.c                |   7 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c       | 103 +++++++++++++++++++--
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h       |   2 +-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr_types.h |  16 ++++
 8 files changed, 191 insertions(+), 10 deletions(-)

-- 
2.52.0

