Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9233D606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DiinIQ2V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5063F10E103;
	Wed, 23 Dec 2026 11:22:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4B5210E0D7
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798024948; x=1829560948;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=isyUqbL9o9MvsewxPIbW/DGbaNf7kzNb5Dv6RwFa5Io=;
 b=DiinIQ2V/ZRedZWAH8XYUDZE6pithI79kMonTEq7ChwdqoPzSjs8riCv
 fGgwCSCbG6oX6PvCjtNInJxyYjDdY023trMXkfTkkSJNWM8ln9j/X0Obt
 fOMnBo3HOR6B/QoHkX9HJkKnc4rGCXsAbPr+bYBT+nAvOjpAFC2fr/c0r
 IR0i8HBJKqnJsV4Am2TboDRmgNJFkySpMApgJoEnSCrzbbVW5ATdLSWOL
 4vZGz4O+ofj+tqxWGkMJj5TRd/ROqjCvsA41NnCLdJoSUdsq2suqDAorM
 5Zj4SGIBYOMplXlnw/WME7dr7IMSwZgoNCLR5Tit/eygctEHrwOMaQh67 g==;
X-CSE-ConnectionGUID: CC1GjSs7T+qARIUxR8Pqog==
X-CSE-MsgGUID: X7X2q6LFTzWj8iwjHT7Qhg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7179113"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7179113"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:22:26 -0800
X-CSE-ConnectionGUID: YpG4SSifRre2UE6PSW1B4g==
X-CSE-MsgGUID: uJnDxo9PTdWjnNXAjTstLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="21215193"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 03:19:25 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, Lukasz Laguna <lukasz.laguna@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Tejas Upadhyay <tejas.upadhyay@intel.com>
Subject: [PATCH v2 00/19] drm/xe/pf: Add support for VF LMEM page offlining
Date: Wed, 23 Dec 2026 16:48:58 +0530
Message-ID: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Patches 1-13 are the VF side from Lukasz Laguna, included unchanged as
[DO_NOT_MERGE] only so that CI can build and test this series:

  [PATCH v5 00/13] drm/xe/vf: Add support for LMEM page offlining
  (Lukasz Laguna)
  https://patchwork.freedesktop.org/series/181239/

Please review patches 14-19 only.

The VF/PF ABI minor version is not bumped by this series.

v2 (Piotr):
- Mark VF LMEM BOs with a dedicated flag at creation, so a fault right
  after allocation isn't treated as a purgeable PF BO
- Hand VF bad pages over to the PF VRAM manager when the VF LMEM is
  released, store the page address instead of looking it up again
- Follow the v5 ABI: START is the lowest VF PFN, PFNs are reported in
  ascending order
- Report a page as pending until the VF knows about it, reset it to
  retired when the VF queries it again
- Hold the master mutex while sending PF2VF_OFFLINE_PAGE, against LMEM
  reprovisioning and between the notify and decay workers
- Retry failed notifications with a delayed work
- Drop decayed pages without RESTORE if the VF isn't running or never
  learned about them
- Validate the VF reply status against the request flags
- Use xe_device_has_vram_page_offline() from Lukasz's series, -EPROTO
  for invalid status
- Clear the relay sent flag on resend, add the !CONFIG_PCI_IOV stub
- Stop the workers before freeing the records
- Report VF pages in PAGE_SIZE units

Lukasz Laguna (13):
  [DO_NOT_MERGE] drm/xe: Update reset logs in VRAM page offlining
  [DO_NOT_MERGE] drm/xe/vf: Make VF/PF ABI version check public
  [DO_NOT_MERGE] drm/xe/vf: Document that page offlining configfs is
    ignored
  [DO_NOT_MERGE] drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay action
    definitions
  [DO_NOT_MERGE] drm/xe/vf: Query and reserve bad LMEM pages at init
  [DO_NOT_MERGE] drm/xe/guc: Add PF2VF_OFFLINE_PAGE relay action
    definitions
  [DO_NOT_MERGE] drm/xe/guc: Stop the relay worker on device teardown
  [DO_NOT_MERGE] drm/xe: Add helper to restore an offlined VRAM page
  [DO_NOT_MERGE] drm/xe/guc: Reserve relay pool element for PF requests
    on VF
  [DO_NOT_MERGE] drm/xe/vf: Add relay service and handle
    PF2VF_OFFLINE_PAGE
  [DO_NOT_MERGE] drm/xe/guc: Don't reply to failed relay events
  [DO_NOT_MERGE] drm/xe/guc: Add VF2PF_PAGE_OFFLINE_DONE relay action
    definitions
  [DO_NOT_MERGE] drm/xe/vf: Report page retirement status to the PF

Tejas Upadhyay (6):
  drm/xe/pf: Track bad pages in VF LMEM
  drm/xe/pf: Handle VF2PF_QUERY_BAD_PAGES relay action
  drm/xe/pf: Notify VFs about new bad pages in their LMEM
  drm/xe/guc: Tell whether a relay message to a VF was sent
  drm/xe/pf: Restore decayed soft-offlined pages in VF LMEM
  drm/xe/pf: Include VF-owned bad pages in the retired VRAM pages

 drivers/gpu/drm/xe/Makefile                   |   3 +
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 230 +++++++
 drivers/gpu/drm/xe/tests/xe_guc_relay_test.c  |   8 +-
 drivers/gpu/drm/xe/xe_bo.h                    |   1 +
 drivers/gpu/drm/xe/xe_configfs.c              |   6 +-
 drivers/gpu/drm/xe/xe_device.h                |   9 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   7 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 597 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |  47 ++
 .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |  47 ++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |  52 +-
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |   3 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c   |  86 +++
 drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h   |   9 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   8 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c           |  12 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 285 +++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  17 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   |  56 ++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   |  16 +
 drivers/gpu/drm/xe/xe_guc.c                   |   3 +
 drivers/gpu/drm/xe/xe_guc_relay.c             |  93 ++-
 drivers/gpu/drm/xe/xe_guc_relay.h             |  12 +
 drivers/gpu/drm/xe/xe_ras.c                   |  24 +-
 drivers/gpu/drm/xe/xe_sriov_vf.c              |  18 +
 drivers/gpu/drm/xe/xe_sriov_vf.h              |   1 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          | 248 ++++++--
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |   3 +
 28 files changed, 1822 insertions(+), 79 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h


base-commit: e01fa3523da0eecd03ae028b0ad9f5114de8580a
-- 
2.52.0

