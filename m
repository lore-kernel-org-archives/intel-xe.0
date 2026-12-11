Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59263606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VjbsoYQR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 223A31132E1;
	Fri, 11 Dec 2026 10:13:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 590DD1132BA
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 10:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796984012; x=1828520012;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=GhSy6n9YXlCJ6Ojd2Cza1jpMdjXS0OCaeEwtYiYZZeM=;
 b=VjbsoYQR3B84r73eCILskEISNDNUaIGI1zGctb22Mpg9no+ZPaZFSnWO
 rG2RDC9/1cmY1F1TgcPLUzrurXcB5L5JRElaZuLyg7/5dEmCBsCxmcB8k
 REYHJ9nYYlG+2PC5zVpyZ/snjyJH2NshOZmGkzJsK5Gaplg3JwRQipy5H
 7Hz6v7kgQrWyA1laqkFY5ZfKrmfj43aM6utp0JNr1xPmaN4ZfyL12f/Ud
 nfsSR6KufHUaiqlY1J7dmJxoG6OHJEP3XkqMMhS9ZnAGTo5PRRcfGdf8U
 KlhE1aGVSbjs5cHiMMyykqjU+dgkOUI5GoCGsC8zXHnzoygq5otl/HT7l A==;
X-CSE-ConnectionGUID: hSgdkj63S9qVx8X8xKY58A==
X-CSE-MsgGUID: 0qHiRaedRcypZM43Ikzj6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891609"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5891609"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:13:31 -0800
X-CSE-ConnectionGUID: qkLQZf6nRwWVH6ny2+7pkA==
X-CSE-MsgGUID: SOqmRExaQLicGb52RJRmMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15629636"
Received: from dev-150.igk.intel.com (HELO localhost) ([10.91.214.40])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:13:29 -0800
From: Lukasz Laguna <lukasz.laguna@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: michal.winiarski@intel.com, piotr.piorkowski@intel.com,
 tejas.upadhyay@intel.com, lukasz.laguna@intel.com
Subject: [PATCH 0/7] drm/xe/vf: Add support for LMEM page offlining
Date: Fri, 11 Dec 2026 11:12:31 +0100
Message-ID: <20261211101318.3556727-1-lukasz.laguna@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
  with PF2VF_OFFLINE_PAGE. The VF reserves the page and replies with
  the retirement status.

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
  after a GT reset, VF FLR or VF migration. Handling this is left for
  a follow-up.

Lukasz Laguna (7):
  drm/xe/abi: Add VF2PF_QUERY_BAD_PAGES relay action definitions
  drm/xe/vf: Make VF/PF ABI version check public
  drm/xe/vf: Query and reserve bad LMEM pages at init
  drm/xe/abi: Add PF2VF_OFFLINE_PAGE relay action definitions
  drm/xe/vf: Add relay service and handle PF2VF_OFFLINE_PAGE
  drm/xe/abi: Add VF2PF_PAGE_OFFLINE_DONE relay action definitions
  drm/xe/vf: Report page retirement status to the PF

 drivers/gpu/drm/xe/Makefile                   |   2 +
 .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 216 ++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c           |  14 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h           |   1 +
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 235 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  17 ++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   |  56 +++++
 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   |  16 ++
 drivers/gpu/drm/xe/xe_guc.c                   |   3 +
 drivers/gpu/drm/xe/xe_guc_relay.c             |   7 +-
 10 files changed, 562 insertions(+), 5 deletions(-)
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
 create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h

-- 
2.43.0

