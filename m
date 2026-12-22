Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38FEF606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wr4DZAfq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0058B10EFE8;
	Tue, 22 Dec 2026 17:59:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAC3110EFE8
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962379; x=1829498379;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=dcfFUGM98ho+JfYbgiBwfyM1y1qelA0VkKQPhk7VJtw=;
 b=Wr4DZAfqZHb/1iiw+Qn9slMM6QYiMKs+hXL+yRBujsxm7x4QsRqkjCsz
 s6m/G9uUMubNDDxTmgT7GjCckjR2EgDXGvlEYJOp2nPKrllFvQr61vdNs
 LSbtJVUT9K2rG1V2tvwZm+gYF8mL8GFWHRAFKy3g/m1fFuv8lL7pUn1Qx
 7h5Um95exzGRHFZITLexDB18ggXWQXMurcAbCV8eiyFhTQlNxXTmASqD4
 +7rcTxFBajSHsNYmbbOtkDX7P+1s4EaulBi+nQcZXX+pbqE6qEbDXn3pS
 i4pD99PKGH+idHc0+bxanVIYS9tNWMcxK8GLAaqohbTfNTNcwuycAPvPk A==;
X-CSE-ConnectionGUID: Xm8THaTpRJGs0jLMFjkfZg==
X-CSE-MsgGUID: EH2/QnHDTf+nAg51k4VrLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6965757"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6965757"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:39 -0800
X-CSE-ConnectionGUID: mkzG2Dk0SLqM4aifFy35Pg==
X-CSE-MsgGUID: GMrW7vFVRUyghsuQjcjzyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19267167"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:59:37 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: piotr.piorkowski@intel.com, tejas.upadhyay@intel.com,
 lukasz.laguna@intel.com
Subject: [PATCH v5 00/13] drm/xe/vf: Add support for LMEM page offlining
Date: Tue, 22 Dec 2026 18:59:17 +0100
Message-ID: <20261222175933.888879-1-lukasz.laguna@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the VF side of LMEM page offlining. It relies on the PF to track
the bad LMEM pages and report them to the VF.

The VF learns about bad pages in two ways:

- At init, it queries them with VF2PF_QUERY_BAD_PAGES and reserves
  them in the VRAM manager. Each page that fails to be reserved is
  reported to the PF as FAILED with VF2PF_PAGE_OFFLINE_DONE.

- At runtime, the PF notifies it about a newly discovered bad page
  using PF2VF_OFFLINE_PAGE with the RESERVE flag. The VF reserves the
  page and replies with the retirement status.

The PF also drives the decay of soft-offlined pages. Once the
soft-offline interval of a page expires, the PF asks the VF to restore
it using PF2VF_OFFLINE_PAGE with the RESTORE flag. The VF returns
the page to the VRAM manager and replies with the restore status.

The new relay actions are part of VF/PF ABI 1.1. The ABI version is
shared with the PF, so it is not bumped in this series and the VF side
stays inactive until the PF support lands and bumps it.

Known limitations:

- The init query needs the VF/PF relay, which is only available once
  GuC communication is enabled. By then some pinned kernel BOs are
  already allocated in VRAM, and a bad page within one of them can't
  be reserved. Recovering from that, by resetting the VF and reserving
  the known bad pages before any allocation, is left as a TODO.

- Bad pages are only queried at probe. They are not queried again
  after a GT reset, VF FLR or VF migration, and the relay worker is not
  quiesced on suspend, FLR or shutdown. Handling this is left for a
  follow-up.


Lukasz Laguna (13):
  drm/xe: Update reset logs in VRAM page offlining
  drm/xe/vf: Make VF/PF ABI version check public
  drm/xe/vf: Document that page offlining configfs is ignored
  drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay action definitions
  drm/xe/vf: Query and reserve bad LMEM pages at init
  drm/xe/guc: Add PF2VF_OFFLINE_PAGE relay action definitions
  drm/xe/guc: Stop the relay worker on device teardown
  drm/xe: Add helper to restore an offlined VRAM page
  drm/xe/guc: Reserve relay pool element for PF requests on VF
  drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE
  drm/xe/guc: Don't reply to failed relay events
  drm/xe/guc: Add VF2PF_PAGE_OFFLINE_DONE relay action definitions
  drm/xe/vf: Report page retirement status to the PF

 drivers/gpu/drm/xe/Makefile                   |   2 +
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 230 ++++++++++++++
 drivers/gpu/drm/xe/tests/xe_guc_relay_test.c  |   6 +-
 drivers/gpu/drm/xe/xe_configfs.c              |   6 +-
 drivers/gpu/drm/xe/xe_device.h                |   9 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c           |  12 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 285 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  17 ++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   |  56 ++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   |  16 +
 drivers/gpu/drm/xe/xe_guc.c                   |   3 +
 drivers/gpu/drm/xe/xe_guc_relay.c             |  44 ++-
 drivers/gpu/drm/xe/xe_ras.c                   |  24 +-
 drivers/gpu/drm/xe/xe_sriov_vf.c              |  18 ++
 drivers/gpu/drm/xe/xe_sriov_vf.h              |   1 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          | 135 +++++++--
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |   1 +
 17 files changed, 800 insertions(+), 65 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h

-- 
2.43.0

