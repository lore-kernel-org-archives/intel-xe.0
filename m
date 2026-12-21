Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD92606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DnrXke5J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFD7910E8E7;
	Mon, 21 Dec 2026 10:00:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B91B610E352
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797847224; x=1829383224;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=x7u1EiUC2Hpfn1aY6T9BNR3IWi/Z+C7AeezqN76KExI=;
 b=DnrXke5J189y28sV9fsQJgqACkiqw99CzFuWD8N5XyEl6pOIHDHryNBy
 n57tGZ84A9IWj/AS09PJdHYko0BB/OMhzVAFezekVARSEDjBradQUsSFw
 tcIOJKdE4rz1iyRJkBuiHVNKarvQ1PL3+Lg1CaoNOJHSUWscP/jGKgz2u
 8vAca2snDW41/Fdd/3rWyRQuE1Ajwr02dHa0lYNg4PZJGU4y5WDFul2L6
 4haGcUBE57yU4Szq/9XMRD59njmTsbF41bVfonrEOe11B904cduR6a/Nd
 bRXD95/ViR0VF+Jx905x0FTiYMbcX9/hFRd6SAfzE+KMWJJ1xYQP+BOkT Q==;
X-CSE-ConnectionGUID: 3XL2KoFUTDe+Lcnb24EJmQ==
X-CSE-MsgGUID: jTAMs9DcTsSY9W9it/8jag==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6932289"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6932289"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:24 -0800
X-CSE-ConnectionGUID: bWqv1B4PQR2aLT3CkgS5PA==
X-CSE-MsgGUID: hER13R2WSSa/vxiQLJdLLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18595033"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 02:00:22 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH 0/6] drm/xe/pf: Add support for VF LMEM page offlining
Date: Mon, 21 Dec 2026 15:30:05 +0530
Message-ID: <20261221100005.980988-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the PF side of VRAM page offlining for pages that belong
to the LMEM provisioned to a VF.

When a bad page is found in VF LMEM, the PF does not purge the VF LMEM
object nor reserve the page in its own VRAM manager. Instead it:

 - records the page per VF, as a VF PFN in 4K units within the VF LMEM,
 - answers VF2PF_QUERY_BAD_PAGES so a VF can retire known bad pages at
   init,
 - notifies the VF with PF2VF_OFFLINE_PAGE when a new bad page is found,
   and handles VF2PF_PAGE_OFFLINE_DONE for status telemetry,
 - sends PF2VF_OFFLINE_PAGE with the RESTORE flag for soft-offlined pages
   that decayed, dropping the record once the message is sent,
 - reports VF-owned bad pages in the retired VRAM pages exposed via
   drm-ras and debugfs.

All relay messages go through the primary GuC of the tile, as required
by the ABI.

Dependency: this series relies on the relay ABI definitions and the VF
side from:

  [PATCH v3 00/13] drm/xe/vf: Add support for LMEM page offlining
  (Lukasz Laguna)
  https://patchwork.freedesktop.org/series/181239/

and must be applied on top of it.

The VF/PF ABI minor version is not bumped by this series.

Tejas Upadhyay (6):
  drm/xe/pf: Track bad pages in VF LMEM
  drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action
  drm/xe/pf: Notify VFs about new bad pages in their LMEM
  drm/xe/guc: Tell whether a relay message to a VF was sent
  drm/xe/pf: Restore decayed soft-offlined pages in VF LMEM
  drm/xe/pf: Include VF-owned bad pages in the retired VRAM pages

 drivers/gpu/drm/xe/Makefile                   |   1 +
 drivers/gpu/drm/xe/tests/xe_guc_relay_test.c  |   2 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   7 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 601 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |  47 ++
 .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |  41 ++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |  67 ++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |   4 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c   |  87 +++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h   |   9 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   8 +
 drivers/gpu/drm/xe/xe_guc_relay.c             |  46 +-
 drivers/gpu/drm/xe/xe_guc_relay.h             |   2 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |  81 ++-
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |   1 +
 15 files changed, 994 insertions(+), 10 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h

-- 
2.52.0

